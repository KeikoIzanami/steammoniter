# Goslynk Steam metadata mirror

Repo này host file TOML cho Goslynk (pattern + ipc), cấu trúc giống [OpenSteam001/steam-monitor](https://github.com/OpenSteam001/steam-monitor).

## Cấu trúc

```
pattern/steamclient/<sha256>.toml   ← hook byte pattern (steamclient64.dll)
pattern/steamui/<sha256>.toml       ← hook byte pattern (steamui.dll)
ipc/steamclient/<sha256>.toml       ← IPC funcHash metadata
```

## Build Steam đang chờ (1782533657)

| Loại | SHA-256 | File trong repo |
|------|---------|-----------------|
| pattern / steamclient | `27eab06c1a9312ae6f436b99c9754c5181b99a7e0ac15cefd5a080678972b467` | `pattern/steamclient/27eab06c....toml` |
| pattern / steamui | `16a0c0317a4569fbc88bda2415e01611ebde7f50de56a9fe189b6a97d4b8d763` | `pattern/steamui/16a0c031....toml` |
| ipc / steamclient | `27eab06c1a9312ae6f436b99c9754c5181b99a7e0ac15cefd5a080678972b467` | `ipc/steamclient/27eab06c....toml` |

Thư mục `pending/` giữ placeholder — chạy script tải file khi upstream publish.

## Upload lên GitHub

1. Tạo repo public (ví dụ `goslynk-steam-metadata`).
2. Copy toàn bộ nội dung folder này vào repo root.
3. Chạy `scripts/sync-from-upstream.ps1` (Windows) hoặc `scripts/sync-from-upstream.sh` (macOS/Linux).
4. Commit + push khi có file `.toml` thật (không commit file rỗng).

```bash
git init
git add pattern ipc scripts README.md goslynk.toml.example
git commit -m "Add steam metadata mirror layout for build 1782533657"
git remote add origin https://github.com/YOUR_USER/goslynk-steam-metadata.git
git push -u origin main
```

## Cấu hình Goslynk (máy chơi game)

Sửa `C:\Program Files (x86)\Steam\goslynk.toml`:

```toml
[remote]
url_template = "https://raw.githubusercontent.com/YOUR_USER/goslynk-steam-metadata/main/{channel}/{component}/{sha256}.toml"
```

Hoặc jsDelivr:

```toml
[remote]
url_template = "https://cdn.jsdelivr.net/gh/YOUR_USER/goslynk-steam-metadata@main/{channel}/{component}/{sha256}.toml"
```

Restart Steam sau khi đổi.

## Gợi ý: fork đầy đủ steam-monitor

Để hỗ trợ nhiều bản Steam, fork [OpenSteam001/steam-monitor](https://github.com/OpenSteam001/steam-monitor) rồi merge thêm file build mới vào branch `pattern` / `ipc` tương ứng.

## Kiểm tra URL

Mở trình duyệt (phải thấy text TOML, không 404):

```
https://raw.githubusercontent.com/YOUR_USER/goslynk-steam-metadata/main/pattern/steamclient/27eab06c1a9312ae6f436b99c9754c5181b99a7e0ac15cefd5a080678972b467.toml
```
