#!/usr/bin/env bash
# Tải 3 file TOML từ OpenSteam001/steam-monitor khi đã publish.
# Chạy từ repo root: ./scripts/sync-from-upstream.sh

set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
BASE="${UPSTREAM_BASE:-https://raw.githubusercontent.com/OpenSteam001/steam-monitor}"

SC_SHA="27eab06c1a9312ae6f436b99c9754c5181b99a7e0ac15cefd5a080678972b467"
UI_SHA="16a0c0317a4569fbc88bda2415e01611ebde7f50de56a9fe189b6a97d4b8d763"

download() {
  local channel="$1" component="$2" sha="$3" dest="$4"
  local url="${BASE}/${channel}/${component}/${sha}.toml"
  echo "GET $url"
  if curl -fsSL "$url" -o "$dest"; then
    echo "  OK -> $dest"
    return 0
  fi
  echo "  SKIP (404 or error) — upstream chưa có file này"
  rm -f "$dest"
  return 1
}

mkdir -p "$ROOT/pattern/steamclient" "$ROOT/pattern/steamui" "$ROOT/ipc/steamclient"

ok=0
download pattern steamclient "$SC_SHA" "$ROOT/pattern/steamclient/${SC_SHA}.toml" && ((ok++)) || true
download pattern steamui "$UI_SHA" "$ROOT/pattern/steamui/${UI_SHA}.toml" && ((ok++)) || true
download ipc steamclient "$SC_SHA" "$ROOT/ipc/steamclient/${SC_SHA}.toml" && ((ok++)) || true

echo ""
echo "Downloaded $ok/3 files."
if [[ "$ok" -eq 3 ]]; then
  echo "Commit và push lên GitHub mirror của bạn."
else
  echo "Thử lại sau vài ngày hoặc copy từ Steam\\goslynk\\ trên máy đã cache."
  exit 1
fi
