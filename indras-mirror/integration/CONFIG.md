# Configuration Reference

## System Overview

```
┌─────────────────────────────────────────────────────────────────┐
│                     AI AGENT CONTROL SYSTEM                       │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│   ┌─────────────────────────┐    ┌─────────────────────────┐  │
│   │   BROWSER AGENT         │    │   DESKTOP AGENT         │  │
│   │   agent-browser        │    │   desktop-agent        │  │
│   │   Refs (@e1, @e2)       │    │   Coords (100, 200)    │  │
│   │   Web browsers          │    │   Linux desktop        │  │
│   └─────────────────────────┘    └─────────────────────────┘  │
│                                                                  │
│   ┌──────────────────────────────────────────────────────┐  │
│   │  Chrome Profile: ~/.config/google-chrome/Default       │  │
│   │  - Google (Gmail, Drive, Gemini, YouTube)             │  │
│   │  - Facebook (Messenger)                               │  │
│   │  - Reddit, ChatGPT                                  │  │
│   │  - 1358 bookmarks                                    │  │
│   └──────────────────────────────────────────────────────┘  │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

---

## Installed Commands

### browser-agent / agent-browser

| Command | Location | Purpose |
|---------|----------|---------|
| `browser-agent` | `~/.local/bin/browser-agent` | Help wrapper |
| `agent-browser` | npm global | Main CLI |
| `chrome-headed` | `~/.local/bin/chrome-headed` | Headed launcher |

### desktop-agent

| Command | Location | Purpose |
|---------|----------|---------|
| `desktop-agent` | `~/.local/bin/desktop-agent` | Main CLI (bash) |
| `desktop-agent.py` | `~/.local/bin/desktop-agent.py` | Python backend |

---

## File Paths

### Chrome Profile

```
~/.config/google-chrome/Default/
├── Bookmarks                      # Chrome bookmarks
├── Bookmarks.bak                  # Backup
├── Cookies                        # Session cookies
├── Local State                    # Browser state
└── ...
```

### Agent Browser Docs

```
~/.claude/skills/agent-browser/
├── SKILL.md                       # Main skill file
├── HELP.md                        # Comprehensive help
└── skill.json                    # Skill metadata

~/.claude/hooks/
└── agent-browser-helper.sh       # Session start hook

~/.config/opencode/
├── opencode.json                  # Opencode config
└── commands/
    └── browser-agent.md          # Opencode command ref
```

### Desktop Agent

```
~/.local/bin/
├── browser-agent                  # Browser help wrapper
├── chrome-headed                  # Headed browser launcher
├── desktop-agent                  # Desktop CLI (bash)
└── desktop-agent.py               # Desktop Python backend
```

### Screenshots

```
/tmp/
├── agent-browser/                # Browser screenshots
│   └── screen.png
└── desktop-agent/               # Desktop screenshots
    ├── screen.png
    ├── interactive.png
    └── interactive_annotated.png
```

### Project

```
~/AI/desktop-browser-agent/
├── README.md                     # Quick start
├── HANDOFF.md                    # Comprehensive handoff
├── QUICKREF.md                   # Quick reference
├── BROWSER_AGENT.md              # Browser agent docs
├── DESKTOP_AGENT.md              # Desktop agent docs
└── CONFIG.md                     # This file
```

### Downloads

```
~/Downloads/
└── bookmarks.html                # Firefox bookmarks export (1358)
~/Downloads/malich_photo.png     # Downloaded Facebook photo
```

---

## Environment Variables

```bash
# Add to .bashrc if needed
export PATH="$HOME/.local/bin:$PATH"
```

---

## Claude Code Integration

### Hooks

```
~/.claude/hooks/
└── agent-browser-helper.sh       # Auto-loads on session start
```

**Contents:**
- Full agent-browser command reference
- Chrome profile info
- Quick workflow examples
- Authenticated site list

### Skills

```
~/.claude/skills/agent-browser/
├── SKILL.md                      # Full skill documentation
├── HELP.md                       # Command reference
└── skill.json                   # Skill metadata (name, version, etc)
```

---

## Opencode Integration

### MCP Servers

```json
// ~/.config/opencode/opencode.json
{
  "mcp": {
    "googlesearch": { ... },
    "odin": { ... },
    "hf-mcp-server": { ... },
    "pocket-tts": { ... }
  }
}
```

### Commands

```
~/.config/opencode/commands/
└── browser-agent.md              # Browser agent reference
```

### Opencode-Local Tools

```
~/AI/opencode-local-custom/.opencode/
└── tool/
    └── browser-agent.ts          # TypeScript tool for browser
```

---

## Dependencies

### Browser Agent

| Package | Status | Purpose |
|---------|--------|---------|
| Node.js | ✅ Installed | Runtime |
| npm | ✅ Installed | Package manager |
| agent-browser | ✅ v0.21.4 | Main CLI |
| Chromium | ✅ Installed | Browser engine |

### Desktop Agent

| Package | Status | Purpose |
|---------|--------|---------|
| Python 3 | ✅ Installed | Runtime |
| pyautogui | ✅ Installed | Automation |
| pillow | ✅ Installed | Image processing |
| xdotool | ✅ Installed | Window/input control |
| scrot | ✅ Installed | Screenshot fallback |
| pyatspi | ❌ Not installed | Accessibility tree |
| pytesseract | ❌ Not installed | OCR |

### Install Missing Desktop Dependencies

```bash
# Accessibility (for element tree)
pip install pyatspi
# or
sudo apt install python3-pyatspi2

# OCR (for text recognition)
pip install pytesseract
sudo apt install tesseract-ocr
```

---

## User Profile

| Field | Value |
|-------|-------|
| Name | Mal |
| Email | excido@gmail.com |
| Location | Melbourne, Australia |
| Reddit | ExcidoMusic |
| Chrome Profile | Default |

---

## Session State

### Active Sessions

| Session | Status |
|---------|--------|
| Chrome Profile | ✅ Authenticated |
| Firefox Bookmarks | ✅ Exported |
| Desktop Screenshots | ✅ Working |

### Known Working Sites

| Site | Account | Status |
|------|---------|--------|
| Google | Malich Coory | ✅ |
| Gmail | excido@gmail.com | ✅ |
| Facebook | Malich Coory | ✅ |
| Messenger | Malich Coory | ✅ |
| Reddit | ExcidoMusic | ✅ |
| ChatGPT | Malich Coory | ✅ |
| Gemini | Malich Coory | ✅ |
| Discord | (not configured) | ⚠️ |

---

## Security Notes

- **Chrome profile contains session cookies** - Do not share
- **Bookmarks may contain sensitive sites** - Keep private
- **Firefox export at ~/Downloads/** - Should remain secure

---

## Version Information

| Component | Version |
|-----------|---------|
| agent-browser | 0.21.4 |
| Node.js | v20.18.3 |
| Python | (base conda env) |
| pyautogui | latest |
| Chromium | (via agent-browser install) |

---

Last Updated: 2026-03-22
