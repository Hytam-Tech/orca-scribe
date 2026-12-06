<#
.SYNOPSIS
Mirror shared skills from .agents/skills/ to .claude/skills/, or verify parity with -Check.

.DESCRIPTION
Keeps .claude/skills/ byte-for-byte identical to .agents/skills/ for all shared
general-purpose skills. Excludes agent-specific skills (research-workflows-lite,
academic-research-suite).
#>
[CmdletBinding()]
param(
    [switch]$Check
)

$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Path $PSScriptRoot -Parent
$agentsDir = Join-Path $repoRoot ".agents\skills"
$claudeDir = Join-Path $repoRoot ".claude\skills"
$excluded = @("research-workflows-lite", "academic-research-suite")

if (-not (Test-Path -Path $agentsDir -PathType Container)) {
    Write-Error "Missing directory: $agentsDir"
    exit 1
}

$sharedSkills = Get-ChildItem -Path $agentsDir -Directory |
    Where-Object { $excluded -notcontains $_.Name } |
    Sort-Object Name

if ($Check) {
    if (-not (Test-Path -Path $claudeDir -PathType Container)) {
        Write-Error "Missing directory: $claudeDir"
        exit 1
    }

    $errors = @()
    $claudeSkills = Get-ChildItem -Path $claudeDir -Directory | Sort-Object Name

    $missingInClaude = Compare-Object -ReferenceObject $sharedSkills.Name -DifferenceObject $claudeSkills.Name |
        Where-Object { $_.SideIndicator -eq "<=" }
    foreach ($m in $missingInClaude) {
        $errors += "Missing in .claude/skills/: $($m.InputObject)"
    }

    $extraInClaude = Compare-Object -ReferenceObject $sharedSkills.Name -DifferenceObject $claudeSkills.Name |
        Where-Object { $_.SideIndicator -eq "=>" }
    foreach ($e in $extraInClaude) {
        $errors += "Unexpected skill in .claude/skills/: $($e.InputObject)"
    }

    foreach ($s in $sharedSkills) {
        $aSkill = $s.FullName
        $cSkill = Join-Path $claudeDir $s.Name
        if (-not (Test-Path -Path $cSkill -PathType Container)) { continue }

        $aFiles = Get-ChildItem -Path $aSkill -Recurse -File | ForEach-Object { $_.FullName.Substring($aSkill.Length + 1) } | Sort-Object
        $cFiles = Get-ChildItem -Path $cSkill -Recurse -File | ForEach-Object { $_.FullName.Substring($cSkill.Length + 1) } | Sort-Object

        $fileDiff = Compare-Object -ReferenceObject $aFiles -DifferenceObject $cFiles
        if ($fileDiff) {
            $errors += "File list mismatch in $($s.Name)"
            continue
        }

        foreach ($rel in $aFiles) {
            $ab = [System.IO.File]::ReadAllBytes((Join-Path $aSkill $rel))
            $cb = [System.IO.File]::ReadAllBytes((Join-Path $cSkill $rel))
            if ($ab.Length -ne $cb.Length) {
                $errors += "Size mismatch in $($s.Name)/$rel"
                continue
            }
            for ($i = 0; $i -lt $ab.Length; $i++) {
                if ($ab[$i] -ne $cb[$i]) {
                    $errors += "Byte mismatch in $($s.Name)/$rel"
                    break
                }
            }
        }
    }

    if ($errors.Count -gt 0) {
        $errors | ForEach-Object { Write-Error $_ }
        exit 1
    }

    Write-Output "OK: $($sharedSkills.Count) shared skills are byte-for-byte synced ($($sharedSkills.Name -join ', '))."
    exit 0
}

if (-not (Test-Path -Path $claudeDir -PathType Container)) {
    New-Item -ItemType Directory -Path $claudeDir -Force | Out-Null
}

foreach ($s in $sharedSkills) {
    $dest = Join-Path $claudeDir $s.Name
    if (Test-Path -Path $dest) {
        Remove-Item -Path $dest -Recurse -Force
    }
    Copy-Item -Path $s.FullName -Destination $dest -Recurse -Force
}

Write-Output "Synced $($sharedSkills.Count) shared skills from .agents/skills/ to .claude/skills/."
