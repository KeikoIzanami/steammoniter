# Tải 3 file TOML từ OpenSteam001/steam-monitor khi đã publish.
# Chạy: powershell -ExecutionPolicy Bypass -File scripts\sync-from-upstream.ps1

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$Base = if ($env:UPSTREAM_BASE) { $env:UPSTREAM_BASE } else {
    "https://raw.githubusercontent.com/OpenSteam001/steam-monitor"
}

$ScSha = "27eab06c1a9312ae6f436b99c9754c5181b99a7e0ac15cefd5a080678972b467"
$UiSha = "16a0c0317a4569fbc88bda2415e01611ebde7f50de56a9fe189b6a97d4b8d763"

function Download-Toml {
    param([string]$Channel, [string]$Component, [string]$Sha, [string]$Dest)
    $url = "$Base/$Channel/$Component/$Sha.toml"
    Write-Host "GET $url"
    try {
        Invoke-WebRequest -Uri $url -OutFile $Dest -UseBasicParsing
        Write-Host "  OK -> $Dest"
        return $true
    } catch {
        Write-Host "  SKIP (404 or error) — upstream chua co file nay"
        if (Test-Path $Dest) { Remove-Item $Dest -Force }
        return $false
    }
}

New-Item -ItemType Directory -Force -Path "$Root\pattern\steamclient" | Out-Null
New-Item -ItemType Directory -Force -Path "$Root\pattern\steamui" | Out-Null
New-Item -ItemType Directory -Force -Path "$Root\ipc\steamclient" | Out-Null

$ok = 0
if (Download-Toml pattern steamclient $ScSha "$Root\pattern\steamclient\$ScSha.toml") { $ok++ }
if (Download-Toml pattern steamui $UiSha "$Root\pattern\steamui\$UiSha.toml") { $ok++ }
if (Download-Toml ipc steamclient $ScSha "$Root\ipc\steamclient\$ScSha.toml") { $ok++ }

Write-Host ""
Write-Host "Downloaded $ok/3 files."
if ($ok -eq 3) {
    Write-Host "Commit va push len GitHub mirror cua ban."
} else {
    Write-Host "Thu lai sau hoac copy tu Steam\goslynk\ tren may da cache."
    exit 1
}
