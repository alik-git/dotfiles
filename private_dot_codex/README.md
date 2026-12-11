# Codex settings

For click → Chrome and ⌘-click → the in-app browser:

- Make Chrome the macOS default browser.
- In the app, set **Web URL and link open destination** to **Default browser**
  (and **Local URL open destination** if desired).
- Leave **Open web link in default browser** under keyboard shortcuts **Unassigned**.

Chezmoi leaves these app preferences alone. `modify_private_config.toml.tmpl` updates
our other shared settings without replacing the rest of `config.toml`.

Optional MCP servers use definitions in the private companion's
`dot_codex/mcp_servers.json`. Each entry gives a server name, a credential
filename and the expected HTTPS URL prefix. Keep complete URLs in owner-only
files under `~/.codex/secrets/` on each enrolled machine. Missing or invalid
files leave existing settings alone. A rendered config or diff can contain
credentials. Keep both out of logs and Git.
