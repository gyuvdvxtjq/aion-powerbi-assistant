param(
    [Parameter(Mandatory=$true)][string]$Title,
    [Parameter(Mandatory=$true)][string]$Trigger,
    [Parameter(Mandatory=$true)][string]$Symptom,
    [Parameter(Mandatory=$true)][string]$Cause,
    [Parameter(Mandatory=$true)][string]$Fix,
    [Parameter(Mandatory=$true)][string]$Verification
)

$ErrorActionPreference = 'Stop'
$path = Join-Path $PSScriptRoot '../references/lessons.md'
$date = Get-Date -Format 'yyyy-MM-dd'
$entry = @"

## $date / $Title

- 触发：$Trigger
- 现象：$Symptom
- 原因：$Cause
- 修复：$Fix
- 验证：$Verification
"@
Add-Content -LiteralPath $path -Value $entry -Encoding UTF8
Write-Output "Recorded lesson: $Title"
