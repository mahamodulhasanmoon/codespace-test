# codespace-test

Test repo: static HTML, VS Code/Codespace (`.devcontainer`), and project MCP (`.cursor/mcp.json`).

- **GitHub Codespace:** push this repo, then **Code → Open in GitHub Codespace** (or **... → Reopen in container** if you already have the folder open). Extensions install from the devcontainer.
- **File / product icons:** the workspace uses the built-in **Seti** file icon theme and **Default** product icons, so you do not need a separate icon extension. After installing a recommended pack (e.g. **Material** or **VSCode Icons**), you can set **File Icon Theme** to that pack if you want.
- **Page preview:** open `index.html` → use the Live Server extension, or any static file server. Port `5500` is set to forward in the devcontainer.
- **Cursor MCP:** open the same project in **Cursor** → **Settings → Tools & MCP**; the `everything` server is defined for a quick connectivity check (needs `npx`, provided via Node in the devcontainer).