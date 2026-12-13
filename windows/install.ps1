#Requires -Version 5.1
<#
.SYNOPSIS
    Links the Windows configs in this repo (fish, bash, git, NvChad, Rex, YASB, GlazeWM/Zebar) into place.
.DESCRIPTION
    Each target is symlinked to the repo copy; an existing file/folder is moved
    to *.bak first. Use -Copy if symlinks are not available (needs Developer
    Mode or an elevated shell).

    Not handled here: the Rex `leaf` plugin (run `leaf rex install`), and
    Pi (run pi\install.ps1).
#>
[CmdletBinding()]
param([switch]$Copy)

$ErrorActionPreference = 'Stop'
$Here = $PSScriptRoot
$LocalAppData = if ($env:LOCALAPPDATA) { $env:LOCALAPPDATA } else { Join-Path $HOME 'AppData\Local' }
$AppData = if ($env:APPDATA) { $env:APPDATA } else { Join-Path $HOME 'AppData\Roaming' }

function Install-Dotfile {
    param([string]$Source, [string]$Destination)

    New-Item -ItemType Directory -Force -Path (Split-Path $Destination) | Out-Null

    if (Test-Path -LiteralPath $Destination) {
        $item = Get-Item -LiteralPath $Destination -Force
        if ($item.LinkType -eq 'SymbolicLink' -and $item.Target -contains $Source) {
            Write-Host "OK (already linked): $Destination"
            return
        }
        $backup = "$Destination.bak"
        if (Test-Path -LiteralPath $backup) { Remove-Item -LiteralPath $backup -Recurse -Force }
        Write-Host "Backing up $Destination -> $backup"
        Move-Item -LiteralPath $Destination -Destination $backup -Force
    }

    if (-not $Copy) {
        try {
            New-Item -ItemType SymbolicLink -Path $Destination -Target $Source -ErrorAction Stop | Out-Null
            Write-Host "Linked: $Destination -> $Source"
            return
        } catch {
            Write-Warning "Symlink failed (enable Developer Mode or run as Admin); copying $Destination"
        }
    }
    Copy-Item -LiteralPath $Source -Destination $Destination -Recurse -Force
    Write-Host "Copied: $Destination"
}

# fish (Git Bash / MSYS fish reads ~/.config/fish)
$fishDir = Join-Path $HOME '.config\fish'
Install-Dotfile (Join-Path $Here 'fish\config.fish')  (Join-Path $fishDir 'config.fish')
Install-Dotfile (Join-Path $Here 'fish\conf.d')       (Join-Path $fishDir 'conf.d')
Install-Dotfile (Join-Path $Here 'fish\functions')    (Join-Path $fishDir 'functions')

# bash + git
Install-Dotfile (Join-Path $Here '.bashrc')    (Join-Path $HOME '.bashrc')
Install-Dotfile (Join-Path $Here '.gitconfig') (Join-Path $HOME '.gitconfig')

# YASB bar and GlazeWM / Zebar
Install-Dotfile (Join-Path $Here 'yasb\config.yaml')                (Join-Path $HOME '.yasb\config.yaml')
Install-Dotfile (Join-Path $Here 'yasb\styles.css')                 (Join-Path $HOME '.yasb\styles.css')
Install-Dotfile (Join-Path $Here 'glzr\glazewm\config.yaml')        (Join-Path $HOME '.glzr\glazewm\config.yaml')
Install-Dotfile (Join-Path $Here 'glzr\zebar\settings.json')        (Join-Path $HOME '.glzr\zebar\settings.json')
Install-Dotfile (Join-Path $Here 'glzr\zebar\.marketplace')         (Join-Path $HOME '.glzr\zebar\.marketplace')

# NvChad (config only; NvChad itself and plugins are pulled by lazy.nvim on first launch)
$nvim = Join-Path $LocalAppData 'nvim'
foreach ($name in 'init.lua', 'lazy-lock.json', '.stylua.toml', 'lua') {
    Install-Dotfile (Join-Path $Here "nvim\$name") (Join-Path $nvim $name)
}

# Rex (the leaf plugin under rex\plugins\ is managed by `leaf rex install`)
$rex = Join-Path $AppData 'rex'
Install-Dotfile (Join-Path $Here 'rex\init.lua')          (Join-Path $rex 'init.lua')
Install-Dotfile (Join-Path $Here 'rex\milo-sidebar.lua')  (Join-Path $rex 'milo-sidebar.lua')

Write-Host "`nDone. Next: run 'leaf rex install' for the Rex leaf plugin, and open nvim once to let lazy.nvim sync."
