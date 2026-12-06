<#
.SYNOPSIS
Export a Markdown manuscript to DOCX, PDF, or LaTeX using Pandoc.

.DESCRIPTION
Converts a Markdown manuscript without modifying the original source file.
Supports optional BibTeX bibliography (--citeproc), CSL style, and DOCX reference template.
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$InputFile,

    [Parameter(Mandatory = $false)]
    [ValidateSet("docx", "pdf", "tex")]
    [string]$Format = "docx",

    [Parameter(Mandatory = $false)]
    [string]$OutputFile,

    [Parameter(Mandatory = $false)]
    [string]$Bibliography,

    [Parameter(Mandatory = $false)]
    [string]$Csl,

    [Parameter(Mandatory = $false)]
    [string]$ReferenceDoc
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path -Path $InputFile -PathType Leaf)) {
    Write-Error "Input file not found: $InputFile"
    exit 1
}

$pandoc = Get-Command pandoc -ErrorAction SilentlyContinue
if (-not $pandoc) {
    Write-Error "Pandoc is not installed or not on PATH. Install it from https://pandoc.org/installing.html and try again."
    exit 1
}

$resolvedInput = (Resolve-Path -Path $InputFile).Path
if ([string]::IsNullOrWhiteSpace($OutputFile)) {
    $stem = [System.IO.Path]::Combine(
        [System.IO.Path]::GetDirectoryName($resolvedInput),
        [System.IO.Path]::GetFileNameWithoutExtension($resolvedInput)
    )
    $OutputFile = "$stem.$Format"
}

$outDir = [System.IO.Path]::GetDirectoryName([System.IO.Path]::GetFullPath($OutputFile))
if (-not [string]::IsNullOrWhiteSpace($outDir) -and -not (Test-Path -Path $outDir -PathType Container)) {
    New-Item -ItemType Directory -Path $outDir -Force | Out-Null
}

$argsList = @($resolvedInput, "-o", $OutputFile)

if (-not [string]::IsNullOrWhiteSpace($Bibliography)) {
    if (-not (Test-Path -Path $Bibliography -PathType Leaf)) {
        Write-Error "Bibliography file not found: $Bibliography"
        exit 1
    }
    $argsList += @("--citeproc", "--bibliography", (Resolve-Path -Path $Bibliography).Path)
}

if (-not [string]::IsNullOrWhiteSpace($Csl)) {
    if (-not (Test-Path -Path $Csl -PathType Leaf)) {
        Write-Error "CSL file not found: $Csl"
        exit 1
    }
    $argsList += @("--csl", (Resolve-Path -Path $Csl).Path)
}

if (-not [string]::IsNullOrWhiteSpace($ReferenceDoc)) {
    if (-not (Test-Path -Path $ReferenceDoc -PathType Leaf)) {
        Write-Error "Reference DOCX not found: $ReferenceDoc"
        exit 1
    }
    $argsList += @("--reference-doc", (Resolve-Path -Path $ReferenceDoc).Path)
}

& $pandoc.Source @argsList
if ($LASTEXITCODE -ne 0) {
    Write-Error "Pandoc failed with exit code $LASTEXITCODE."
    exit $LASTEXITCODE
}

if (-not (Test-Path -Path $OutputFile -PathType Leaf) -or ((Get-Item -Path $OutputFile).Length -eq 0)) {
    Write-Error "Export did not produce a non-empty output file: $OutputFile"
    exit 1
}

Write-Output "Exported: $OutputFile"
if ($Format -eq "docx") {
    Write-Output "Tip: Open this .docx file in Orca with the Word Document Viewer plugin to preview layout, tables, and references."
}
