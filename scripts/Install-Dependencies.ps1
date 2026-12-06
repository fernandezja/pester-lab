#Requires -Version 7.4

[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"

$dependencies = Import-PowerShellDataFile `
    "$PSScriptRoot/Dependencies.psd1"

foreach ($name in $dependencies.Keys) {

    $version = [version]$dependencies[$name]

    $installed = Get-Module -Name $name -ListAvailable |
        Where-Object { $_.Version -eq $version }

    if (-not $installed) {
        Write-Host "Installing $name $version..." -ForegroundColor Cyan

        Install-Module `
            -Name $name `
            -RequiredVersion $version `
            -Repository PSGallery `
            -Scope CurrentUser `
            -Force
    }
    else {
        Write-Host "$name $version is already installed." `
            -ForegroundColor Green
    }
}

Write-Host "Dependencies are ready." -ForegroundColor Green