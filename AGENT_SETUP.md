# Agent Setup Guide (`google-drive-mcp`)

> **Target Audience**: Any AI Agent (Antigravity, Claude Code, Codex, Cursor, Gemini CLI) deploying or connecting `google-drive-mcp`.

## 1. Prerequisites

- Python 3.10+ (standard library only; no `pip install` needed).
- `rclone` installed and available in `PATH`.
- A Google account + (strongly recommended) your own Google Cloud OAuth Client ID & Secret.

## 2. Step-by-Step Setup

1. **Clone the repository** and enter the directory.
2. **Copy `.env.example` to `.env`** (if running HTTP mode) and adjust `RCLONE_CONFIG`, `GDRIVE_REMOTE`, or `GDRIVE_MCP_PORT`.
3. **Authorize `rclone` for Google Drive**:
   - **Local desktop**:
     ```bash
     rclone --config ./rclone.conf config create gdrive drive scope=drive
     ```
   - **Headless VPS** (no browser on server):
     - Run `bash setup_gdrive.sh auth` on the VPS (`config_is_local=false`), OR run `rclone authorize "drive"` on your local PC and paste the resulting JSON token into `rclone.conf`.
4. **Register in `mcp_config.json` (Local `--stdio` mode)**:
   ```json
   {
     "mcpServers": {
       "google-drive": {
         "command": "python",
         "args": ["-X", "utf8", "/ABS/PATH/TO/google_drive_mcp.py", "--stdio"],
         "env": {
           "RCLONE_CONFIG": "/ABS/PATH/TO/rclone.conf"
         }
       }
     }
   }
   ```
5. **Or run as VPS Streamable HTTP service**:
   ```bash
   python3 google_drive_mcp.py
   ```
   Expose `http://127.0.0.1:3096/mcp` via Cloudflare Tunnel (`cloudflared`) or Nginx TLS.

## 3. Verification Smoke Test

```bash
python -X utf8 -m py_compile google_drive_mcp.py
printf '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2024-11-05","capabilities":{},"clientInfo":{"name":"test","version":"1.0"}}}\n{"jsonrpc":"2.0","id":2,"method":"tools/list","params":{}}\n' | python -X utf8 google_drive_mcp.py --stdio
```

Expected: `initialize` returns `google-drive-mcp`, `tools/list` returns 5 tools (`gdrive_status`, `gdrive_list`, `gdrive_mkdir`, `gdrive_upload`, `gdrive_download`).

## 4. Known Pitfalls & Fixes

| Pitfall | Symptom | Fix |
| :--- | :--- | :--- |
| **Google OAuth 7-day token expiry** | `invalid_grant: Token has been expired or revoked` after 7 days | In Google Cloud Console -> OAuth consent screen, click **Publish App** (Testing mode expires refresh tokens every 7 days). |
| **Shared `rclone` client rate limits** | HTTP 403 / 429 `rateLimitExceeded` | Create your own Google Cloud OAuth Client ID & Secret and pass them during `rclone config`. |
| **Windows GBK encoding crash** | `UnicodeEncodeError` on Chinese filenames/content | Always launch with `python -X utf8`. |
| **Headerless HTTP MCP clients** | 401 Unauthorized when client strips `Authorization` header | Connect using `https://your-host/mcp/<BEARER_TOKEN>` or `?token=<BEARER_TOKEN>`. |
| **4MB inline MCP payload limit** | Large files fail or truncate in chat | Files `>4MB` intentionally return an `rclone link` share URL instead of base64. |
