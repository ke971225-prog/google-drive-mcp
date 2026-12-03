# Google Drive MCP (`google-drive-mcp`)

Standalone `stdio` and Streamable HTTP MCP server for **Google Drive**, backed by `rclone` with 16MB streaming chunks and zero persistent disk cache.

## Features

- `gdrive_status`: Check Google Drive authorization and `rclone.conf` health
- `gdrive_list`: List files and folders inside Google Drive
- `gdrive_mkdir`: Create folders on Google Drive
- `gdrive_upload`: Upload local files, HTTP(S) media URLs, inline UTF-8 text, or base64 payloads
- `gdrive_download`: Pull files as UTF-8 text, base64 (<=4MB), or share links (`rclone link`)
- **Dual Transport**: Run locally over `--stdio` or host on a VPS over Streamable HTTP (`/mcp`, `/mcp/<token>`, or `?token=<token>`)

## Quick Start

1. Install `rclone` (`https://rclone.org/install/`).
2. Authorize Google Drive: `bash setup_gdrive.sh auth`
3. Run locally with `--stdio` or on a VPS over HTTP.
4. For full step-by-step instructions for AI Agents (including Google Cloud OAuth 7-day expiry pitfalls), see [`AGENT_SETUP.md`](./AGENT_SETUP.md).

## License

MIT — see [`LICENSE`](./LICENSE).
