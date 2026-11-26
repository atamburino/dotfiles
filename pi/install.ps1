#Requires -Version 5.1
<#
.SYNOPSIS
    Installs Pi agent configuration from this dotfiles repo into ~/.pi/agent.
#>
[CmdletBinding()]
param(
    [switch]$Copy
)

$ErrorActionPreference = 'Stop'

$RepoPiAgent = Join-Path $PSScriptRoot 'agent'
$TargetPiAgent = Join-Path $HOME '.pi\agent'
$TargetPiNpm = Join-Path $TargetPiAgent 'npm'

New-Item -ItemType Directory -Force -Path $TargetPiAgent | Out-Null
New-Item -ItemType Directory -Force -Path $TargetPiNpm | Out-Null

function Install-Dotfile {
    param(
        [Parameter(Mandatory)][string]$Source,
        [Parameter(Mandatory)][string]$Destination
    )

    if (Test-Path -LiteralPath $Destination) {
        $item = Get-Item -LiteralPath $Destination -Force
        if ($item.LinkType -eq 'SymbolicLink' -and $item.Target -contains $Source) {
            Write-Host "OK (already linked): $Destination"
            return
        }
        $backup = "$Destination.bak"
        Write-Host "Backing up existing $Destination -> $backup"
        Move-Item -LiteralPath $Destination -Destination $backup -Force
    }

    if ($Copy) {
        Copy-Item -LiteralPath $Source -Destination $Destination -Force
        Write-Host "Copied: $Destination"
        return
    }

    try {
        New-Item -ItemType SymbolicLink -Path $Destination -Target $Source -ErrorAction Stop | Out-Null
        Write-Host "Linked: $Destination -> $Source"
    } catch {
        Write-Warning "Symlink failed (enable Developer Mode or run as Admin for symlinks); falling back to copy for $Destination"
        Copy-Item -LiteralPath $Source -Destination $Destination -Force
        Write-Host "Copied: $Destination"
    }
}

Install-Dotfile -Source (Join-Path $RepoPiAgent 'settings.json') -Destination (Join-Path $TargetPiAgent 'settings.json')
Install-Dotfile -Source (Join-Path $RepoPiAgent 'mcp.json') -Destination (Join-Path $TargetPiAgent 'mcp.json')
Install-Dotfile -Source (Join-Path $RepoPiAgent 'npm\package.json') -Destination (Join-Path $TargetPiNpm 'package.json')

if (Get-Command npm -ErrorAction SilentlyContinue) {
    Write-Host "Installing Pi npm packages in $TargetPiNpm..."
    npm install --prefix $TargetPiNpm
} else {
    Write-Warning "npm not found on PATH; run 'npm install --prefix $TargetPiNpm' after installing Node.js."
}

Write-Host "`nDone! Run 'pi' and log in to your providers (auth.json is intentionally not tracked in dotfiles)."
