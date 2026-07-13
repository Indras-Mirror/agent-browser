# agent-browser — Indra's Mirror Fork

**Fork of:** [vercel-labs/agent-browser](https://github.com/vercel-labs/agent-browser)
**License:** Apache 2.0

## What's Different

This fork adds Indra's Mirror customizations for AI agent automation on Linux:

- `indras-mirror/skills/` — Claude Code + QuetzaCodetl skill definitions
- `indras-mirror/hooks/` — Session startup hook with escalation strategies
- `indras-mirror/integration/` — Desktop + Browser unified automation guide (desktop-agent integration)

## Structure

```
cli/                    # Rust CLI source (upstream)
packages/               # npm packages (upstream)
skills/                 # Upstream skill data
indras-mirror/          # Our customizations
  skills/               # Claude Code skill (SKILL.md, HELP.md, skill.json)
  hooks/                # agent-browser-helper.sh startup hook
  integration/          # Desktop+Browser integration docs (from desktop-browser-agent)
```

## Building

```bash
pnpm install
cd cli && cargo build --release
```

## Key Customizations

### Skill teaches agents the REAL command set
The upstream skill only advertises 7 commands. Our SKILL.md exposes all 50+:
`open, snapshot, find, fill, select, eval, click, type, wait, get, hover, screenshot, close`

### Form-fill recipes
Single-command patterns that replace click→snapshot→click loops:
- `find label "Email" fill "user@example.com"`
- `select @e5 "Victoria"`
- `wait --text "Success"`

### Desktop integration
Cross-tool escalation with desktop-agent (AT-SPI + OCR):
desktop-agent AT-SPI → desktop-agent OCR → agent-browser (for web content) → coordinates

### Conductor mode support
- visionproxy MCP integration (safe screenshot analysis without session poisoning)
- Relay reporting patterns for conductor-dispatched workers
