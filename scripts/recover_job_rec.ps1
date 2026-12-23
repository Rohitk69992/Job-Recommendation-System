<#
.SYNOPSIS
    Non-destructive, idempotent recovery helper for Job-Recommendation-System (PS 5.1 & 7+).
#>
[CmdletBinding()]
param(
    [ValidateSet("Check", "Bootstrap", "Verify")]
    [string]$Mode = "Check",
    [string]$ExternalArtifactsRoot = "",
    [switch]$ApproveInstall
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$ExtRoot = if ($ExternalArtifactsRoot) { $ExternalArtifactsRoot } else { $RepoRoot }

function Add-Check([string]$Item, [bool]$Ok, [string]$Detail) {
    $status = if ($Ok) { "OK" } else { "MISSING/WARN" }
    Write-Host ("[{0}] {1} -- {2}" -f $status, $Item, $Detail)
}

Write-Host "=== Job-Recommendation-System Recovery Helper ==="
Write-Host "RepoRoot : $RepoRoot"
Write-Host "Branch   : $((git -C $RepoRoot rev-parse --abbrev-ref HEAD 2>$null | Out-String).Trim())"
Write-Host "Commit   : $((git -C $RepoRoot rev-parse HEAD 2>$null | Out-String).Trim())"

$hasPy311 = $false
if (Get-Command py -ErrorAction SilentlyContinue) {
    $v = (& py -3.11 --version 2>&1 | Out-String).Trim()
    if ($LASTEXITCODE -eq 0) { $hasPy311 = $true }
    Add-Check "py -3.11" $hasPy311 $v
} else {
    Add-Check "py -3.11" $false "Python launcher not found"
}
Add-Check "node" ($null -ne (Get-Command node -ErrorAction SilentlyContinue)) "Frontend runtime"
foreach ($rel in @("artifacts\recruitment_3db.sqlite", "artifacts\_kaggle_staging.sqlite", "data")) {
    $p = Join-Path $ExtRoot $rel
    Add-Check $rel (Test-Path -LiteralPath $p) ($(if (Test-Path -LiteralPath $p) { "Present" } else { "Restore from approved external backup (not in Git)" }))
}

if ($Mode -eq "Bootstrap") {
    if (-not $ApproveInstall) {
        Write-Host "DRY-RUN: Pass -ApproveInstall to create .venv and install requirements."
        exit 0
    }
    $venv = Join-Path $RepoRoot ".venv"
    if (-not (Test-Path -LiteralPath $venv)) {
        if (-not $hasPy311) { throw "Python 3.11 required" }
        & py -3.11 -m venv $venv
        if ($LASTEXITCODE -ne 0) { throw "venv creation failed" }
    }
    $pyExe = Join-Path $venv "Scripts\python.exe"
    & $pyExe -m pip install -r (Join-Path $RepoRoot "requirements.txt")
    if ($LASTEXITCODE -ne 0) { throw "pip install failed" }
    if (Test-Path -LiteralPath (Join-Path $RepoRoot "frontend\package-lock.json")) {
        Push-Location (Join-Path $RepoRoot "frontend")
        try {
            if (-not (Test-Path -LiteralPath "node_modules")) { & npm ci }
        } finally { Pop-Location }
    }
}

if ($Mode -eq "Verify") {
    $pyExe = Join-Path $RepoRoot ".venv\Scripts\python.exe"
    if (Test-Path -LiteralPath $pyExe) {
        Push-Location $RepoRoot
        try { & $pyExe -m pytest -q } finally { Pop-Location }
    } else {
        Write-Host "[INFO] .venv not present yet; run -Mode Bootstrap -ApproveInstall first."
    }
}
exit 0
