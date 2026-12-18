#requires -Version 5.1
<#
.SYNOPSIS
  Offline installer for the win64-tooling bundle.
.DESCRIPTION
  Installs Semgrep (offline wheels) and Sublime Text portable.
.PARAMETER ToolsRoot
  Base directory for tools. Default: %LOCALAPPDATA%\Tools
.PARAMETER SkipSemgrep, $SkipSublime
  Skip individual components.
#>
param(
  [string]$ToolsRoot = "$env:LOCALAPPDATA\Tools",
  [switch]$SkipSemgrep,
  [switch]$SkipSublime
)

$ErrorActionPreference = "Stop"
$Repo = $PSScriptRoot

function Add-UserPath([string]$p) {
  $cur = [Environment]::GetEnvironmentVariable("Path", "User")
  if ($cur -notlike "*" + $p + "*") {
    [Environment]::SetEnvironmentVariable("Path", ($cur.TrimEnd(";") + ";" + $p), "User")
    Write-Host "[path] added to user PATH: $p"
  } else {
    Write-Host "[path] already on PATH: $p"
  }
}

if (-not $SkipSemgrep) {
  Write-Host "=== Semgrep ==="
  $wheels = Join-Path $Repo "tools\semgrep\wheels"
  if (-not (Get-Command python -ErrorAction SilentlyContinue)) {
    Write-Warning "python not found on PATH - install Python 3.10-3.15 first, or re-run with -SkipSemgrep."
  } else {
    python -m pip install --no-index --find-links $wheels semgrep
    semgrep --version
    # rules stay inside the repo; reference them via $Repo\tools\semgrep\rules
    Write-Host "Rules at: $Repo\tools\semgrep\rules"
  }
}

if (-not $SkipSublime) {
  Write-Host "=== Sublime Text ==="
  $dst = Join-Path $env:LOCALAPPDATA "Programs\SublimeText"
  New-Item -ItemType Directory -Force $dst | Out-Null
  tar -xzf (Join-Path $Repo "tools\sublime\sublime_text_portable_x64.tar.gz") -C $dst --strip-components=1
  Write-Host "Sublime at: $dst\sublime_text.exe"
}

Write-Host "Done."
