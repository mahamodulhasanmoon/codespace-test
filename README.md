# codespace-test

Test repo: static HTML, VS Code/Codespace (`.devcontainer`), and project MCP (`.cursor/mcp.json`).

- **GitHub Codespace:** push this repo, then **Code → Open in GitHub Codespace** (or **... → Reopen in container** if you already have the folder open). Extensions install from the devcontainer.
- **File icons / extensions:** in **devcontainer** / Codespace, extensions (including `vscode-icons`) install from `devcontainer.json` automatically. **Locally,** opening this folder in VS Code / Cursor runs `install-extensions.sh` once on folder open (`.vscode/tasks.json` + `task.allowAutomaticTasks`), and the script is skipped in Codespaces. You can also run `./install-extensions.sh` yourself, or use **Install all recommended** from the extension recommendations banner.
- **Page preview:** open `index.html` → use the Live Server extension, or any static file server. Port `5500` is set to forward in the devcontainer.
- **Cursor MCP:** open the same project in **Cursor** → **Settings → Tools & MCP**; the `everything` server is defined for a quick connectivity check (needs `npx`, provided via Node in the devcontainer).