<#
.SYNOPSIS
    Transplant the AI Vibe Coding 7-doc suite & .agents/ rules into an existing project directory.
.EXAMPLE
    .\apply.ps1 -Target "C:\path\to\your-project"
    .\apply.ps1 -Target "C:\path\to\your-project" -AddGitignore
    .\apply.ps1 -Target "C:\path\to\your-project" -Force -AddGitignore
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$Target,
    [switch]$Force,
    [switch]$AddGitignore
)

$ErrorActionPreference = "Stop"
$SourceRoot = $PSScriptRoot

if (-not (Test-Path -LiteralPath $Target)) {
    New-Item -ItemType Directory -Path $Target -Force | Out-Null
}
$TargetFull = (Resolve-Path -LiteralPath $Target).Path

$Docs = @(
    "AGENTS.md",
    "README.md",
    "ARCHITECTURE.md",
    "TASKS.md",
    "PROGRESS.md",
    "DECISIONS.md",
    "HANDOFF.md"
)

foreach ($doc in $Docs) {
    $src = Join-Path $SourceRoot $doc
    $dst = Join-Path $TargetFull $doc
    if ((Test-Path -LiteralPath $dst) -and (-not $Force)) {
        Write-Host "[skip] $doc already exists (use -Force to overwrite)" -ForegroundColor Yellow
    } else {
        Copy-Item -LiteralPath $src -Destination $dst -Force
        Write-Host "[copy] $doc" -ForegroundColor Green
    }
}

$AgentFiles = @(
    ".agents\rules\vibe-coding.md",
    ".agents\rules\karpathy-guidelines.md",
    ".agents\skills\karpathy-guidelines\SKILL.md"
)

foreach ($rel in $AgentFiles) {
    $src = Join-Path $SourceRoot $rel
    $dst = Join-Path $TargetFull $rel
    $dstDir = Split-Path -Parent $dst
    if (-not (Test-Path -LiteralPath $dstDir)) {
        New-Item -ItemType Directory -Path $dstDir -Force | Out-Null
    }
    if ((Test-Path -LiteralPath $dst) -and (-not $Force)) {
        Write-Host "[skip] $rel already exists (use -Force to overwrite)" -ForegroundColor Yellow
    } else {
        Copy-Item -LiteralPath $src -Destination $dst -Force
        Write-Host "[copy] $rel" -ForegroundColor Green
    }
}

if ($AddGitignore) {
    $giPath = Join-Path $TargetFull ".gitignore"
    $marker = "# === AI Vibe Coding Prompt Suite & Agent Rules (Local Only) ==="
    $existing = if (Test-Path -LiteralPath $giPath) { Get-Content -LiteralPath $giPath -Raw } else { "" }
    if ($existing -notmatch [regex]::Escape($marker)) {
        $block = @"

$marker
/AGENTS.md
/README.md
/ARCHITECTURE.md
/TASKS.md
/PROGRESS.md
/DECISIONS.md
/HANDOFF.md
/.agents/
"@
        Add-Content -LiteralPath $giPath -Value $block -Encoding UTF8
        Write-Host "[update] Appended Vibe Coding ignore rules to .gitignore" -ForegroundColor Cyan
    } else {
        Write-Host "[skip] .gitignore already contains Vibe Coding ignore rules" -ForegroundColor Yellow
    }
}

Write-Host "`nDone! Next: fill in Part B of $TargetFull\AGENTS.md for your project." -ForegroundColor Cyan
