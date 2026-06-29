# Copy file da cache tu may Windows (da chay Goslynk thanh cong).
# Chay tren may co file trong Steam\goslynk\:
#   powershell -ExecutionPolicy Bypass -File scripts\copy-from-steam-cache.ps1 -SteamPath "C:\Program Files (x86)\Steam"

param(
    [string]$SteamPath = "C:\Program Files (x86)\Steam"
)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$Goslynk = Join-Path $SteamPath "goslynk"

$ScSha = "27eab06c1a9312ae6f436b99c9754c5181b99a7e0ac15cefd5a080678972b467"
$UiSha = "16a0c0317a4569fbc88bda2415e01611ebde7f50de56a9fe189b6a97d4b8d763"

$pairs = @(
    @("pattern\steamclient\$ScSha.toml", "pattern\steamclient\$ScSha.toml"),
    @("pattern\steamui\$UiSha.toml", "pattern\steamui\$UiSha.toml"),
    @("ipc\steamclient\$ScSha.toml", "ipc\steamclient\$ScSha.toml")
)

New-Item -ItemType Directory -Force -Path "$Root\pattern\steamclient" | Out-Null
New-Item -ItemType Directory -Force -Path "$Root\pattern\steamui" | Out-Null
New-Item -ItemType Directory -Force -Path "$Root\ipc\steamclient" | Out-Null

$ok = 0
foreach ($p in $pairs) {
    $src = Join-Path $Goslynk $p[0]
    $dst = Join-Path $Root $p[1]
    if (Test-Path $src) {
        Copy-Item $src $dst -Force
        Write-Host "OK $dst"
        $ok++
    } else {
        Write-Host "MISSING $src"
    }
}

Write-Host "Copied $ok/3 files."
if ($ok -lt 3) { exit 1 }
