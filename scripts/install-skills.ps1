[CmdletBinding()]
param(
    [ValidateSet("codex", "claude")]
    [string]$Agent = "codex",
    [switch]$Force
)

$ErrorActionPreference = "Stop"
$sourceRoot = (Resolve-Path -LiteralPath "$PSScriptRoot/../.agents/skills").Path
$targetRoot = if ($Agent -eq "codex") {
    Join-Path "$HOME" ".agents/skills"
} else {
    Join-Path "$HOME" ".claude/skills"
}

New-Item -ItemType Directory -Force -Path "$targetRoot" | Out-Null

foreach ($skill in Get-ChildItem -LiteralPath "$sourceRoot" -Directory) {
    $target = Join-Path "$targetRoot" $skill.Name
    if (Test-Path -LiteralPath "$target") {
        if (-not $Force) {
            Write-Host "Skip existing skill: $($skill.Name)"
            continue
        }
        $resolvedTarget = (Resolve-Path -LiteralPath "$target").Path
        $resolvedRoot = (Resolve-Path -LiteralPath "$targetRoot").Path
        if (-not $resolvedTarget.StartsWith($resolvedRoot, [System.StringComparison]::OrdinalIgnoreCase)) {
            throw "Unsafe target path: $resolvedTarget"
        }
        Remove-Item -LiteralPath "$resolvedTarget" -Recurse -Force
    }
    Copy-Item -LiteralPath $skill.FullName -Destination "$target" -Recurse
    Write-Host "Installed skill: $($skill.Name)"
}

Write-Host "Installed Power BI skills for $Agent in $targetRoot"
