param(
    [string]$SkillName = "aspen-edr-shell-tube-verify"
)

$repoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$sourceDir = Join-Path $repoRoot "skills\$SkillName"

if (-not (Test-Path $sourceDir)) {
    throw "Skill source directory not found: $sourceDir"
}

$targetRoot = if ($env:CODEX_HOME) {
    Join-Path $env:CODEX_HOME "skills"
} else {
    Join-Path $env:USERPROFILE ".codex\skills"
}

$targetDir = Join-Path $targetRoot $SkillName

New-Item -ItemType Directory -Force $targetRoot | Out-Null

if (Test-Path $targetDir) {
    Remove-Item -LiteralPath $targetDir -Recurse -Force
}

Copy-Item -LiteralPath $sourceDir -Destination $targetDir -Recurse -Force

Write-Output "Installed skill to: $targetDir"
Write-Output "You can now invoke: `$$SkillName"
