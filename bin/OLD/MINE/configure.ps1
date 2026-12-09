
$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $PSScriptRoot

# Hardcoded game folder
$GameDir = 'D:\Games\Grand Theft Auto VI\Game'

# Validate game folder
if (-not (Test-Path (Join-Path $GameDir 'game_scarlett_master.exe'))) {
    throw "no game_scarlett_master.exe in $GameDir"
}

$GameDir = (Resolve-Path $GameDir).Path

# Save game folder
$file = Join-Path $here 'game-dir.txt'
$GameDir | Set-Content -Encoding utf8 $file

Write-Host "game folder: $GameDir"
Write-Host 'Starting series-S.cmd...'

# Automatically launch the other batch file
$Launcher = Join-Path $here 'series-s.cmd'
& $Launcher
