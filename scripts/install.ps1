# Installs the playbook into OpenCode's global config folder.
# Usage:  powershell -ExecutionPolicy Bypass -File scripts\install.ps1 [-Target <folder>]
param(
    [string]$Target = (Join-Path $HOME ".config\opencode")
)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
$Stamp = Get-Date -Format "yyyyMMdd-HHmmss"

function Install-PlaybookFile([string]$Source, [string]$Destination) {
    $dir = Split-Path -Parent $Destination
    if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }
    if (Test-Path $Destination) {
        if ((Get-FileHash $Source).Hash -eq (Get-FileHash $Destination).Hash) {
            Write-Host "  unchanged  $Destination"
            return
        }
        Copy-Item $Destination "$Destination.bak-$Stamp"
        Write-Host "  backed up  $Destination -> .bak-$Stamp"
    }
    Copy-Item $Source $Destination
    Write-Host "  installed  $Destination"
}

Write-Host "Installing playbook into $Target"

Install-PlaybookFile (Join-Path $Root "AGENTS.md") (Join-Path $Target "AGENTS.md")

Get-ChildItem (Join-Path $Root "opencode\command") -Filter *.md | ForEach-Object {
    Install-PlaybookFile $_.FullName (Join-Path $Target "command\$($_.Name)")
}

$hasConfig = (Test-Path (Join-Path $Target "opencode.json")) -or (Test-Path (Join-Path $Target "opencode.jsonc"))
if ($hasConfig) {
    Write-Host "  skipped    opencode config already exists; merge opencode\opencode.jsonc by hand if needed"
} else {
    Install-PlaybookFile (Join-Path $Root "opencode\opencode.jsonc") (Join-Path $Target "opencode.jsonc")
}

if (-not [Environment]::GetEnvironmentVariable("FPT_API_KEY", "User") -and -not $env:FPT_API_KEY) {
    Write-Host ""
    Write-Host "FPT_API_KEY is not set. Set it once, then restart OpenCode completely:"
    Write-Host '  setx FPT_API_KEY "your-key"'
}

Write-Host "Done."
