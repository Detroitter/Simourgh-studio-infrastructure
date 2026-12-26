
# Inventory-Models.ps1
# Version: 1.2
# Purpose: Read-only ComfyUI model inventory with curated manifest integration.

$ErrorActionPreference = "Stop"

$ScannerVersion = "1.2"
$RepoRoot = Split-Path -Parent $PSScriptRoot

$ModelRoots = @(
    [PSCustomObject]@{
        Name = "Shared"
        Path = "D:\Comfy-Desktop\ComfyUI-Shared\models"
    },
    [PSCustomObject]@{
        Name = "Local"
        Path = "D:\Comfy-Desktop\ComfyUI-Installs\ComfyUI\ComfyUI\models"
    }
)

$OutputDir = Join-Path $RepoRoot "reports\inventory"
$ManifestPath = Join-Path $RepoRoot "inventory\model-manifest.json"

New-Item -ItemType Directory -Path $OutputDir -Force | Out-Null

$DateStamp = Get-Date -Format "yyyy-MM-dd_HHmmss"
$CsvPath = Join-Path $OutputDir "models-$DateStamp.csv"
$ReportPath = Join-Path $OutputDir "models-$DateStamp.md"

function Get-FileClass {
    param(
        [System.IO.FileInfo]$File,
        [string]$RelativePath
    )

    if ($File.Length -eq 0) { return "Placeholder" }

    if (
        $RelativePath -match '(^|\\)\.cache(\\|$)' -or
        $File.Extension -eq ".metadata" -or
        $File.Name -in @(".gitignore", "CACHEDIR.TAG")
    ) {
        return "CacheMetadata"
    }

    if ($RelativePath -match '^configs\\') {
        return "Configuration"
    }

    $WeightExtensions = @(
        ".safetensors", ".ckpt", ".pth", ".onnx",
        ".gguf", ".engine", ".plan", ".tflite", ".pb"
    )

    if ($File.Extension.ToLowerInvariant() -in $WeightExtensions) {
        return "ModelWeight"
    }

    $SupportingExtensions = @(
        ".pt", ".bin", ".json", ".yaml", ".yml",
        ".txt", ".vocab", ".merges", ".model"
    )

    if ($File.Extension.ToLowerInvariant() -in $SupportingExtensions) {
        return "SupportingAsset"
    }

    return "Other"
}

function Format-GB {
    param([long]$Bytes)
    return [math]::Round($Bytes / 1GB, 2)
}

# Load curated manifest if present.
$Manifest = @()

if (Test-Path -LiteralPath $ManifestPath -PathType Leaf) {
    try {
        $ManifestData = Get-Content -LiteralPath $ManifestPath -Raw |
            ConvertFrom-Json

        $Manifest = @($ManifestData.models)
    }
    catch {
        throw "Could not parse model manifest: $($_.Exception.Message)"
    }
}
else {
    Write-Warning "Model manifest not found. Inventory will run without curated model metadata."
}

$Inventory = [System.Collections.Generic.List[object]]::new()

foreach ($Root in $ModelRoots) {

    if (-not (Test-Path -LiteralPath $Root.Path -PathType Container)) {
        throw "Model directory not found: $($Root.Path)"
    }

    Write-Host "Scanning $($Root.Name): $($Root.Path)" -ForegroundColor Cyan

    $Files = Get-ChildItem -LiteralPath $Root.Path -File -Recurse -Force -ErrorAction SilentlyContinue

    foreach ($File in $Files) {

        $RelativePath = $File.FullName.Substring(
            $Root.Path.TrimEnd('\').Length
        ).TrimStart('\')

        $Category = ($RelativePath -split '\\')[0]
        $FileClass = Get-FileClass -File $File -RelativePath $RelativePath

        $Inventory.Add([PSCustomObject]@{
            StorageRoot   = $Root.Name
            Category      = $Category
            FileClass     = $FileClass
            RelativePath  = $RelativePath
            FullPath      = $File.FullName
            FileName      = $File.Name
            Extension     = $File.Extension
            SizeBytes     = [long]$File.Length
            SizeMB        = [math]::Round($File.Length / 1MB, 2)
            LastWriteTime = $File.LastWriteTime.ToString("yyyy-MM-dd HH:mm:ss")
        })
    }
}

$Inventory = @($Inventory | Sort-Object StorageRoot, RelativePath)

# Export complete machine-readable inventory.
$Inventory | Export-Csv -LiteralPath $CsvPath -NoTypeInformation -Encoding UTF8

$TotalFiles = $Inventory.Count
$TotalBytes = [long](($Inventory | Measure-Object -Property SizeBytes -Sum).Sum)
$TotalGB = Format-GB $TotalBytes

$Report = [System.Collections.Generic.List[string]]::new()

$Report.Add("# ComfyUI Model Inventory")
$Report.Add("")
$Report.Add("- Generated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')")
$Report.Add("- Scanner version: $ScannerVersion")
$Report.Add("- Total files: $TotalFiles")
$Report.Add("- Total storage: $TotalGB GB")
$Report.Add("")

# Storage roots.
$Report.Add("## Storage roots")
$Report.Add("")

foreach ($Root in $ModelRoots) {

    $RootFiles = @($Inventory | Where-Object StorageRoot -eq $Root.Name)
    $RootBytes = [long](($RootFiles | Measure-Object -Property SizeBytes -Sum).Sum)

    $Report.Add("### $($Root.Name)")
    $Report.Add("- Files: $($RootFiles.Count)")
    $Report.Add("- Storage: $(Format-GB $RootBytes) GB")
    $Report.Add("- Path: ``$($Root.Path)``")
    $Report.Add("")
}

# File-class summary.
$Report.Add("## Classification summary")
$Report.Add("")

$ClassOrder = @(
    "ModelWeight", "SupportingAsset", "Configuration",
    "CacheMetadata", "Placeholder", "Other"
)

foreach ($Class in $ClassOrder) {

    $ClassFiles = @($Inventory | Where-Object FileClass -eq $Class)
    $ClassBytes = [long](($ClassFiles | Measure-Object -Property SizeBytes -Sum).Sum)

    $Report.Add("- **$Class**: $($ClassFiles.Count) files, $(Format-GB $ClassBytes) GB")
}

$Report.Add("")

# Category summary.
$Report.Add("## Category breakdown")
$Report.Add("")

$Groups = $Inventory | Group-Object StorageRoot, Category | Sort-Object Name

foreach ($Group in $Groups) {

    $GroupBytes = [long](($Group.Group | Measure-Object -Property SizeBytes -Sum).Sum)

    $Report.Add("- $($Group.Name): $($Group.Count) files, $(Format-GB $GroupBytes) GB")
}

$Report.Add("")

# Curated manifest validation.
$Report.Add("## Curated manifest validation")
$Report.Add("")

if ($Manifest.Count -eq 0) {
    $Report.Add("No curated model entries are currently defined.")
}
else {
    foreach ($Model in $Manifest) {

        $Report.Add("### $($Model.name)")
        $Report.Add("- Status: $($Model.status)")
        $Report.Add("- Purpose: $($Model.purpose)")

        foreach ($Component in @($Model.components)) {

            $Found = @(
                $Inventory | Where-Object {
                    $_.StorageRoot -eq $Component.storageRoot -and
                    $_.RelativePath -eq $Component.relativePath
                }
            ).Count -gt 0

            $Result = if ($Found) { "Present" } else { "NOT FOUND" }

            $Report.Add("- Component: ``$($Component.relativePath)`` — $Result")
        }

        $Report.Add("")
    }
}

# Full file listing.
$Report.Add("## Complete file inventory")
$Report.Add("")
$Report.Add("| Root | Category | Class | Relative path | Size (MB) |")
$Report.Add("|---|---|---|---|---:|")

foreach ($File in $Inventory) {

    $SafePath = $File.RelativePath.Replace("|", "\|")

    $Report.Add(
        "| $($File.StorageRoot) | $($File.Category) | $($File.FileClass) | ``$SafePath`` | $($File.SizeMB) |"
    )
}

$Report.Add("")
$Report.Add("## Notes")
$Report.Add("")
$Report.Add("- Read-only scan of model roots.")
$Report.Add("- Model files are not modified, moved, or copied.")
$Report.Add("- ModelWeight classification is based on file extension.")
$Report.Add("- File presence does not prove successful installation or workflow testing.")
$Report.Add("- Verification statuses are maintained separately in the curated manifest.")
$Report.Add("- File hashes are not calculated.")

$Report | Set-Content -LiteralPath $ReportPath -Encoding UTF8

Write-Host ""
Write-Host "Inventory completed." -ForegroundColor Green
Write-Host "Scanner version: $ScannerVersion"
Write-Host "Files scanned: $TotalFiles"
Write-Host "Total storage: $TotalGB GB"
Write-Host "CSV: $CsvPath"
Write-Host "Report: $ReportPath"
