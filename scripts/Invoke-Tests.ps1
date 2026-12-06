#Requires -Version 7.4

[CmdletBinding()]
param(
    [string]$Example,

    [string[]]$Tag,

    [switch]$CodeCoverage,

    [switch]$CI,

    [ValidateSet("None", "Normal", "Detailed", "Diagnostic")]
    [string]$Verbosity = "Detailed"
)

$ErrorActionPreference = "Stop"

$rootPath = Split-Path -Parent $PSScriptRoot
$examplesPath = Join-Path $rootPath "examples"
$resultsPath = Join-Path $rootPath "TestResults"

# Import the required Pester version
$dependencies = Import-PowerShellDataFile `
    "$PSScriptRoot/Dependencies.psd1"

Import-Module Pester `
    -RequiredVersion $dependencies.Pester `
    -ErrorAction Stop

# Select tests
$testPath = $examplesPath

if ($Example) {
    $testPath = Join-Path $examplesPath $Example
}

if (-not (Test-Path -LiteralPath $testPath)) {
    throw "Test path not found: $testPath"
}

# Create results directory
New-Item -Path $resultsPath `
    -ItemType Directory -Force | Out-Null

# Configure Pester
$config = New-PesterConfiguration

$config.Run.Path = $testPath
$config.Run.PassThru = $true
$config.Run.Exit = $CI.IsPresent

$config.Output.Verbosity = $Verbosity

# Test results
$config.TestResult.Enabled = $true
$config.TestResult.OutputFormat = "NUnitXml"
$config.TestResult.OutputPath = Join-Path `
    $resultsPath "pester-results.xml"

# Filter by tags
if ($Tag) {
    $config.Filter.Tag = $Tag
}

# Code coverage
if ($CodeCoverage) {
    $config.CodeCoverage.Enabled = $true
    $config.CodeCoverage.Path = $testPath
    $config.CodeCoverage.OutputFormat = "Cobertura"
    $config.CodeCoverage.OutputPath = Join-Path `
        $resultsPath "coverage.xml"
}

Write-Host "Running Pester tests..." -ForegroundColor Cyan
Write-Host "Path: $testPath"

# Execute tests
Invoke-Pester -Configuration $config