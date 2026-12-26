[CmdletBinding()]
param(
    [string]$ProxyToolDirectory = '',
    [string]$ConfigRoot = 'D:\DayZModding\DZ',
    [string]$InputFile = '',
    [string]$NativeScanFile = '',
    [ValidateSet('chernarusplus','enoch','sakhal','nasdara')][string]$World='chernarusplus'
)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$taskProject = Split-Path -Parent $PSScriptRoot
$taskWorldDefinition = & (Join-Path $PSScriptRoot 'Get-WorldDefinition.ps1') -World $World
$World = $taskWorldDefinition.World
if (!$InputFile) {
    $InputFile = Join-Path $taskProject ('inputs\'+$World+'-mapgrouppos.xml')
    if ($NativeScanFile) { $InputFile = Join-Path (Split-Path -Parent $NativeScanFile) 'installed-mapgrouppos.xml' }
}
$taskBundled = !$ProxyToolDirectory
if ($taskBundled) {
    $taskCatalogFile = Join-Path $taskProject 'catalog\IOTCatalogAsset.c'
    $taskLocaleFile = Join-Path $taskProject 'catalog\strings.json'
} else {
    $taskCatalogFile = Join-Path $ProxyToolDirectory 'scene_browser.c'
    $taskLocaleFile = Join-Path $ProxyToolDirectory 'localization\strings.json'
}
$taskSource = [IO.File]::ReadAllText($taskCatalogFile)
$taskAsset = [regex]::Match($taskSource,'(?s)class IOTCatalogAsset\s*\{.*?(?=\r?\nclass IOTItemCatalog|\z)').Value
if (!$taskAsset) { throw 'IOTCatalogAsset block was not found in the editor source.' }

# The editor's classifier is string-only Enforce code. Adapt its syntax to C#
# and execute the actual rules, rather than maintaining a second set of rules.
$taskCode = $taskAsset.Replace('array<string>','List<string>')
$taskCode = $taskCode.Replace('class IOTCatalogAsset','public class IOTCatalogAsset')
$taskCode = [regex]::Replace($taskCode,'\bstatic\s+','public static ')
$taskCode = [regex]::Replace($taskCode,'\bnew List<string>\s*;','new List<string>();')
$taskCode = [regex]::Replace($taskCode,'(List<string>\s+\w+\s*=\s*)\{','$1new List<string> {')
$taskCode = [regex]::Replace($taskCode,'\.Count\(\)','.Count')
$taskCode = [regex]::Replace($taskCode,'\.Length\(\)','.Length')
$taskCode = [regex]::Replace($taskCode,'(\w+)\.ToLower\(\);','$1 = $1.ToLowerInvariant();')
$taskCode = [regex]::Replace($taskCode,'(?m)^(\s*)(\w+)\.Replace\(([^\r\n]*)\);','$1$2 = $2.Replace($3);')
$taskCode = $taskCode.Replace('model.Split("/",raw);','raw.AddRange(model.Split(''/'', StringSplitOptions.None));')
$taskCode = [regex]::Replace($taskCode,'foreach\s*\(string\s+(\w+)\s*:\s*(\w+)\)','foreach (string $1 in $2)')
$taskCode = [regex]::Replace($taskCode,'\.Insert\(','.Add(')
$taskHelpers = @'
using System;
using System.IO;
using System.Collections.Generic;
using System.Text.RegularExpressions;
namespace MBSGrouping {
public static class IOTL {
    public static Dictionary<string,string> Text = new Dictionary<string,string>(StringComparer.Ordinal);
    public static string T(string key) {
        string text;
        if (!Text.TryGetValue(key,out text)) throw new InvalidDataException("Missing catalog label: " + key);
        return text;
    }
}
public class ModelDefinition {
    public string Name;
    public string Parent;
    public string Model;
    public string Source;
    public bool Ambiguous;
}
public static class ConfigModels {
    // Tokens keep quoted braces/comments out of structural nesting. Only direct
    // model properties on top-level CfgVehicles classes are collected.
    static readonly Regex Tokens = new Regex(
        @"(?<comment>//[^\r\n]*|/\*[\s\S]*?\*/)|\bclass\s+(?<name>[A-Za-z_][A-Za-z0-9_]*)(?:\s*:\s*(?<parent>[A-Za-z_][A-Za-z0-9_]*))?\s*(?<end>[{;])|\bmodel\s*=\s*""(?<model>(?:[^""]|"""")*)""\s*;|""(?:[^""]|"""")*""|(?<open>\{)|(?<close>\})",
        RegexOptions.Compiled);
    public static Dictionary<string,ModelDefinition> Read(string[] paths) {
        var result = new Dictionary<string,ModelDefinition>(StringComparer.OrdinalIgnoreCase);
        foreach (string path in paths) {
            int depth = 0;
            bool vehicles = false;
            ModelDefinition current = null;
            foreach (Match token in Tokens.Matches(File.ReadAllText(path))) {
                if (token.Groups["comment"].Success) continue;
                if (token.Groups["name"].Success) {
                    if (token.Groups["end"].Value != "{") continue;
                    string name = token.Groups["name"].Value;
                    if (depth == 0) vehicles = name == "CfgVehicles";
                    else if (vehicles && depth == 1) {
                        current = new ModelDefinition { Name=name, Parent=token.Groups["parent"].Value, Source=path };
                    }
                    depth++;
                }
                else if (token.Groups["open"].Success) depth++;
                else if (token.Groups["close"].Success) {
                    if (vehicles && depth == 2 && current != null) {
                        ModelDefinition existing;
                        if (result.TryGetValue(current.Name,out existing)) {
                            if (!string.Equals(existing.Model,current.Model,StringComparison.OrdinalIgnoreCase) ||
                                !string.Equals(existing.Parent,current.Parent,StringComparison.OrdinalIgnoreCase)) existing.Ambiguous = true;
                        }
                        else result.Add(current.Name,current);
                        current = null;
                    }
                    if (--depth == 0) vehicles = false;
                    if (depth < 0) throw new InvalidDataException("Unbalanced config: " + path);
                }
                else if (vehicles && depth == 2 && current != null && token.Groups["model"].Success)
                    current.Model = token.Groups["model"].Value.Replace("\"\"","\"");
            }
            if (depth != 0) throw new InvalidDataException("Unbalanced config: " + path);
        }
        return result;
    }
    public static ModelDefinition Resolve(Dictionary<string,ModelDefinition> definitions,string name) {
        var seen = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
        ModelDefinition current;
        while (definitions.TryGetValue(name,out current)) {
            if (!seen.Add(name)) throw new InvalidDataException("Config inheritance cycle: " + name);
            if (current.Ambiguous) throw new InvalidDataException("Ambiguous model definitions for class " + name);
            if (!string.IsNullOrEmpty(current.Model)) return current;
            name = current.Parent;
        }
        throw new InvalidDataException("No model found for class " + name);
    }
}
'@
Add-Type -TypeDefinition ($taskHelpers+"`n"+$taskCode+"`n}")
[MBSGrouping.IOTL]::Text.Clear()
$taskLocale = [IO.File]::ReadAllText($taskLocaleFile) | ConvertFrom-Json
foreach ($taskText in $taskLocale) { [MBSGrouping.IOTL]::Text.Add([string]$taskText[0],[string]$taskText[2]) }

# Reuse the editor's existing literal reference cases as a parity check for
# the syntax adapter, including cases for other maps and explicit fallbacks.
$taskFixtures = @()
if ($taskBundled) {
    $taskFixtures = @(Get-Content -LiteralPath (Join-Path $taskProject 'catalog\reference-cases.json') -Raw | ConvertFrom-Json)
} else {
    $taskTestSource = [IO.File]::ReadAllText((Join-Path $ProxyToolDirectory 'proxy_tool_v2.c'))
    $taskCases = [regex]::Matches($taskTestSource,'IOTCatalogAsset\.(?<method>Category|FamilyMask|ResidentialSubcategory|ResidentialFamily|IndustrialSubcategory|SpecificSubcategory|WreckSubcategory|VehicleSubcategory)\("(?<input>(?:\\.|[^"\\])*)"\)\s*==\s*(?:"(?<text>[^"]*)"|(?<number>\d+))')
    $taskFixtures = @($taskCases | ForEach-Object {
        $taskExpected=$_.Groups['text'].Value
        if ($_.Groups['number'].Success) { $taskExpected=$_.Groups['number'].Value }
        [pscustomobject]@{Method=$_.Groups['method'].Value;Input=$_.Groups['input'].Value.Replace('\\','\').Replace('\"','"');Expected=$taskExpected}
    })
}
$taskChecks = 0
foreach ($taskCase in $taskFixtures) {
    $taskMethod = [MBSGrouping.IOTCatalogAsset].GetMethod($taskCase.Method)
    $taskModel = $taskCase.Input
    $taskActual = $taskMethod.Invoke($null,@($taskModel))
    $taskExpected = $taskCase.Expected
    if ([string]$taskActual -cne $taskExpected) { throw "Classifier parity failed for $taskModel : $taskActual != $taskExpected" }
    $taskChecks++
}
if ($taskChecks -lt 30) { throw 'Too few editor reference cases found to verify the classifier adapter.' }

$taskStructureRoots = @()
if (Test-Path -LiteralPath $ConfigRoot) {
    $taskStructureRoots = @(Get-ChildItem -LiteralPath $ConfigRoot -Directory -Filter 'structures*')
    if ((Split-Path -Leaf $ConfigRoot) -like 'structures*') { $taskStructureRoots = @(Get-Item -LiteralPath $ConfigRoot) }
}
[string[]]$taskConfigPaths = @($taskStructureRoots | ForEach-Object {Get-ChildItem -LiteralPath $_.FullName -Filter 'config.cpp' -Recurse -File} | Sort-Object FullName | ForEach-Object {$_.FullName})
if (!$taskConfigPaths.Count -and !$NativeScanFile) { throw "No extracted config.cpp files in $ConfigRoot; alternatively pass a complete -NativeScanFile." }
$taskDefinitions = [MBSGrouping.ConfigModels]::Read($taskConfigPaths)
[xml]$taskCE = [IO.File]::ReadAllText($InputFile)
$taskClasses = @($taskCE.SelectNodes('/map/group') | ForEach-Object {$_.GetAttribute('name')} | Sort-Object -Unique -CaseSensitive)
$taskNativeModels = @{}
if ($NativeScanFile) {
    $taskNativeScan = Get-Content -LiteralPath $NativeScanFile -Raw | ConvertFrom-Json
    if ($taskNativeScan.Status -ne 'COMPLETE' -or $taskNativeScan.WorldName -ne $World) { throw ('Expected a completed native scan of '+$taskWorldDefinition.Name) }
    foreach ($taskBuilding in $taskNativeScan.Buildings) { $taskNativeModels[$taskBuilding.Classname] = $taskBuilding.Model }
    $taskClasses = @(@($taskClasses)+@($taskNativeModels.Keys) | Sort-Object -Unique -CaseSensitive)
}
$taskRows = @()
foreach ($taskClass in $taskClasses) {
    $taskDefinition = $null
    if ($taskNativeModels.ContainsKey($taskClass)) {
        $taskModel = $taskNativeModels[$taskClass]
        $taskDefinition = [pscustomobject]@{Source='native scan: CfgVehicles model';Name=$taskClass}
    } else {
        $taskDefinition = [MBSGrouping.ConfigModels]::Resolve($taskDefinitions,$taskClass)
        $taskModel = $taskDefinition.Model
    }
    $taskCategory = [MBSGrouping.IOTCatalogAsset]::Category($taskModel)
    $taskSub = ''
    $taskFamily = ''
    $taskSubLabel = ''
    $taskFamilyLabel = ''
    switch ($taskCategory) {
        'RESIDENTIAL' {
            $taskSub = [MBSGrouping.IOTCatalogAsset]::ResidentialSubcategory($taskModel)
            $taskSubLabel = [MBSGrouping.IOTCatalogAsset]::ResidentialLabel($taskSub)
            $taskFamily = [MBSGrouping.IOTCatalogAsset]::ResidentialFamily($taskModel)
            if ($taskFamily) { $taskFamilyLabel = [MBSGrouping.IOTCatalogAsset]::ResidentialFamilyLabel($taskSub,$taskFamily) }
        }
        'INDUSTRIAL' {
            $taskSub = [MBSGrouping.IOTCatalogAsset]::IndustrialSubcategory($taskModel)
            $taskSubLabel = [MBSGrouping.IOTCatalogAsset]::IndustrialLabel($taskSub)
        }
        'SPECIFIC' {
            $taskSub = [MBSGrouping.IOTCatalogAsset]::SpecificSubcategory($taskModel)
            $taskSubLabel = [MBSGrouping.IOTCatalogAsset]::SpecificLabel($taskSub)
        }
        'WRECKS' {
            $taskSub = [MBSGrouping.IOTCatalogAsset]::WreckSubcategory($taskModel)
            $taskSubLabel = [MBSGrouping.IOTCatalogAsset]::WreckLabel($taskSub)
            if ($taskSub -eq 'VEHICLES') {
                $taskFamily = [MBSGrouping.IOTCatalogAsset]::VehicleSubcategory($taskModel)
                $taskFamilyLabel = [MBSGrouping.IOTCatalogAsset]::VehicleLabel($taskFamily)
            }
        }
    }
    $taskCategoryLabel = [MBSGrouping.IOTCatalogAsset]::CategoryLabel($taskCategory)
    $taskGroupKey = (@($taskCategory,$taskSub,$taskFamily) | Where-Object {$_}) -join '/'
    $taskGroupLabel = (@($taskCategoryLabel,$taskSubLabel,$taskFamilyLabel) | Where-Object {$_}) -join ' → '
    $taskRows += [pscustomobject][ordered]@{
        Classname=$taskClass; Model=$taskModel; Category=$taskCategory; CategoryLabel=$taskCategoryLabel;
        Subcategory=$taskSub; SubcategoryLabel=$taskSubLabel; Family=$taskFamily; FamilyLabel=$taskFamilyLabel;
        GroupKey=$taskGroupKey; GroupLabel=$taskGroupLabel; ModelSource=$taskDefinition.Source; ModelDefinedBy=$taskDefinition.Name
    }
}
# Ordering is read from the editor, including house, city and wreck families.
function Get-EditorArray([string]$Name) {
    $taskMatch = [regex]::Match($taskSource,'\b'+[regex]::Escape($Name)+'\s*=\s*\{(?<values>[^}]+)\}')
    if (!$taskMatch.Success) { throw "Editor array not found: $Name" }
    return @([regex]::Matches($taskMatch.Groups['values'].Value,'"([^"]+)"') | ForEach-Object {$_.Groups[1].Value})
}
$taskOrdering = $null
if ($taskBundled) {
    $taskOrdering = Get-Content -LiteralPath (Join-Path $taskProject 'catalog\order.json') -Raw | ConvertFrom-Json
} else {
    $taskOrdering = [ordered]@{
        Categories=@(Get-EditorArray 'm_Categories'); Residential=@(Get-EditorArray 'm_ResidentialSubcategories');
        Industrial=@(Get-EditorArray 'm_IndustrialSubcategories'); Specific=@(Get-EditorArray 'm_SpecificSubcategories');
        Wrecks=@(Get-EditorArray 'm_WreckSubcategories'); Vehicles=@(Get-EditorArray 'm_VehicleTypes');
        Houses=@([MBSGrouping.IOTCatalogAsset]::ResidentialFamilies('HOUSE')); City=@([MBSGrouping.IOTCatalogAsset]::ResidentialFamilies('CITY'))
    }
}
$taskSnapshot = [ordered]@{
    SchemaVersion=1; World=$World; MapName=$taskWorldDefinition.Name; Classifier='Proxy Placement Tool IOTCatalogAsset (same rules executed through syntax adapter)';
    ClassifierSource=$taskCatalogFile; ClassifierSourceSHA256=(Get-FileHash -LiteralPath $taskCatalogFile).Hash;
    LocalizationSource=$taskLocaleFile; LocalizationSHA256=(Get-FileHash -LiteralPath $taskLocaleFile).Hash;
    EditorReferenceChecks=$taskChecks; CEInputSHA256=(Get-FileHash -LiteralPath $InputFile).Hash;
    ModelSource='CfgVehicles model paths, preferring the native scan when supplied, with locally extracted configs as fallback; model paths establish grouping, not counts';
    ConfigSources=@($taskConfigPaths | ForEach-Object {[ordered]@{Path=$_;SHA256=(Get-FileHash -LiteralPath $_).Hash}});
    Order=$taskOrdering;
    GeneratedAt=(Get-Date -Format o); Classes=$taskRows
}
$taskDestination = Join-Path $taskProject ('inputs\'+$World+'-catalog-groups.json')
$taskSnapshot | ConvertTo-Json -Depth 7 | Set-Content -LiteralPath $taskDestination -Encoding UTF8
[pscustomobject]@{Status='CATALOG_GROUPS_COMPLETE';World=$World;Classes=$taskRows.Count;LeafGroups=@($taskRows.GroupKey | Sort-Object -Unique).Count;EditorReferenceChecks=$taskChecks;Output=$taskDestination} | ConvertTo-Json
