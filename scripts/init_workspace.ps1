<#
.SYNOPSIS
    Initialize the RaWu AI-Playground five-zone workspace skeleton.
.DESCRIPTION
    Strictly non-destructive and idempotent: creates missing folders and starter
    templates only. Never deletes, moves, or overwrites any existing file.
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File scripts\init_workspace.ps1 -Root "C:\AI" -Lang en -DryRun
    powershell -ExecutionPolicy Bypass -File scripts\init_workspace.ps1 -Root "C:\AI" -Lang zh
#>

param(
    [string]$Root = "C:\AI",
    [ValidateSet("en", "zh")]
    [string]$Lang = "en",
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"
$tplDir = Join-Path (Split-Path -Parent $PSScriptRoot) "templates"

function U([int[]]$codes) {
    return -join ($codes | ForEach-Object { [char]$_ })
}

function Ensure-Dir([string]$Path) {
    if (Test-Path -LiteralPath $Path) {
        Write-Host "[SKIP] Exists dir : $Path"
    } elseif ($DryRun) {
        Write-Host "[PLAN] Create dir : $Path"
    } else {
        New-Item -ItemType Directory -Path $Path -Force | Out-Null
        Write-Host "[MAKE] Created dir: $Path"
    }
}

function Ensure-Copy([string]$Src, [string]$Dst) {
    if (Test-Path -LiteralPath $Dst) {
        Write-Host "[SKIP] Exists file: $Dst"
    } elseif ($DryRun) {
        Write-Host "[PLAN] Create file: $Dst"
    } else {
        $parent = Split-Path -Parent $Dst
        if (-not (Test-Path -LiteralPath $parent)) {
            New-Item -ItemType Directory -Path $parent -Force | Out-Null
        }
        Copy-Item -LiteralPath $Src -Destination $Dst
        Write-Host "[MAKE] Created file: $Dst"
    }
}

if ($Lang -eq "zh") {
    $dRules    = "00_" + (U @(0x898F, 0x5247))
    $dProjects = U @(0x5C08, 0x6848, 0x6C60)
    $dOpenSrc  = U @(0x958B, 0x6E90, 0x6C60)
    $dModels   = U @(0x6A21, 0x578B, 0x8207, 0x74B0, 0x5883)
    $dStaging  = U @(0x66AB, 0x5B58, 0x5340)
    $dTpl      = U @(0x7BC4, 0x672C)
    $dNewProj  = U @(0x65B0, 0x5C08, 0x6848, 0x7BC4, 0x672C)
    $dRaw      = U @(0x539F, 0x59CB, 0x7D20, 0x6750)
    $dWork     = U @(0x904E, 0x7A0B)
    $dScripts  = U @(0x8173, 0x672C)
    $dOutput   = U @(0x6210, 0x54C1)
    $fEntry    = (U @(0x5165, 0x53E3)) + ".md"
    $fNote     = (U @(0x66AB, 0x5B58, 0x5C0F, 0x7D19, 0x689D, 0x7BC4, 0x672C)) + ".md"
    $fProjDoc  = (U @(0x8AAA, 0x660E)) + ".md"
    $zhTag     = "_" + (U @(0x7E41, 0x4E2D)) + ".md"
    $srcEntry  = Join-Path $tplDir ("00_rules\" + (U @(0x5165, 0x53E3)) + $zhTag)
    $srcDoc    = Join-Path $tplDir ("project\" + (U @(0x8AAA, 0x660E)) + $zhTag)
    $srcState  = Join-Path $tplDir ("project\STATE" + $zhTag)
    $srcNote   = Join-Path $tplDir ("staging\" + (U @(0x5C0F, 0x7D19, 0x689D)) + $zhTag)
} else {
    $dRules    = "00_rules"
    $dProjects = "projects"
    $dOpenSrc  = "opensource"
    $dModels   = "models_env"
    $dStaging  = "staging"
    $dTpl      = "templates"
    $dNewProj  = "new_project"
    $dRaw      = "raw_assets"
    $dWork     = "work"
    $dScripts  = "scripts"
    $dOutput   = "output"
    $fEntry    = "ENTRY.md"
    $fNote     = "STAGING_NOTE.md"
    $fProjDoc  = "README.md"
    $srcEntry  = Join-Path $tplDir "00_rules\ENTRY.md"
    $srcDoc    = Join-Path $tplDir "project\README.md"
    $srcState  = Join-Path $tplDir "project\STATE.md"
    $srcNote   = Join-Path $tplDir "staging\NOTE.md"
}

$folders = @(
    $dRules,
    (Join-Path $dRules $dTpl),
    (Join-Path (Join-Path $dRules $dTpl) $dNewProj),
    (Join-Path (Join-Path (Join-Path $dRules $dTpl) $dNewProj) $dRaw),
    (Join-Path (Join-Path (Join-Path $dRules $dTpl) $dNewProj) $dWork),
    (Join-Path (Join-Path (Join-Path $dRules $dTpl) $dNewProj) $dScripts),
    (Join-Path (Join-Path (Join-Path $dRules $dTpl) $dNewProj) $dOutput),
    $dProjects,
    $dOpenSrc,
    $dModels,
    $dStaging
)

foreach ($f in $folders) {
    Ensure-Dir (Join-Path $Root $f)
}

$dstRules   = Join-Path $Root $dRules
$dstTpl     = Join-Path $dstRules $dTpl
$dstNewProj = Join-Path $dstTpl $dNewProj

Ensure-Copy $srcEntry (Join-Path $dstRules $fEntry)
Ensure-Copy $srcDoc (Join-Path $dstNewProj $fProjDoc)
Ensure-Copy $srcState (Join-Path $dstNewProj "STATE.md")
Ensure-Copy $srcNote (Join-Path $dstTpl $fNote)

Write-Host ""
if ($DryRun) {
    Write-Host "[DRY-RUN] Preview complete. Zero files or folders were created or modified."
} else {
    Write-Host "[PASS] RaWu AI-Playground skeleton ready at: $Root (non-destructive; existing files untouched)."
}
