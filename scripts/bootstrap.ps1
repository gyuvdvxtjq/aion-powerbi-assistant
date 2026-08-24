[CmdletBinding()]
param(
    [switch]$InstallPbiCli
)

$ErrorActionPreference = "Stop"

function Require-Command {
    param([Parameter(Mandatory)][string]$Name)
    if (-not (Get-Command "$Name" -ErrorAction SilentlyContinue)) {
        throw "Missing required command: $Name"
    }
}

Require-Command "python"
Require-Command "node"
Require-Command "npx"

if ($InstallPbiCli) {
    & python -m pip install "pbi-cli-tool==3.11.1"
    if ($LASTEXITCODE -ne 0) {
        throw "Failed to install pbi-cli-tool."
    }
}

$packageVersion = & python -c "import importlib.metadata; print(importlib.metadata.version('pbi-cli-tool'))" 2>$null
if ($LASTEXITCODE -ne 0) {
    throw "pbi-cli-tool is not installed. Run: ./scripts/bootstrap.ps1 -InstallPbiCli"
}

Write-Host "pbi-cli-tool: $packageVersion"
Write-Host "Node.js: $(& node --version)"
Write-Host "Power BI skills: $((Get-ChildItem -LiteralPath "$PSScriptRoot/../skills" -Directory).Count)"
Write-Host "Prerequisite check passed. Follow INSTALL_AIONUI.md to import the assistant."
