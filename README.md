# neurostack pi config

Portable backup of my pi coding-agent config: theme, global prompt/personality, package-backed extensions, and MCP config.

## What is tracked

- `pi/agent/settings.json` — default model/provider, selected theme, installed pi packages/extensions.
- `pi/agent/APPEND_SYSTEM.md` — global appended system prompt/personality.
- `pi/agent/themes/neurostack.json` — custom `neurostack` TUI theme.
- `pi/agent/mcp.json.template` — MCP server config.
- `pi/agent/extensions/` — local/global extensions, if any are added later. Currently no local extension files; extension packages are listed in `settings.json`.

## Install on a new machine

```bash
git clone <this-repo-url> neurostack-pi
cd neurostack-pi
./install.sh
```

Then restart pi, or run `/reload` inside pi.

If package-backed extensions don't auto-install, run:

```bash
pi update --extensions
```

## Not tracked intentionally

Secrets, auth, sessions, caches, downloaded binaries, and ephemeral update state are excluded, e.g.:

- `~/.pi/agent/auth.json`
- `~/.pi/agent/sessions/`
- `~/.pi/agent/mcp-cache.json`
- `~/.pi/agent/bin/`
- `~/.pi/agent/.update-check`

