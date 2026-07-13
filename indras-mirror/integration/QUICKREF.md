# Desktop + Browser Agent System - Quick Reference

## The Two Agent Systems

```
┌─────────────────────────────────────────────────────────────────┐
│                     AI AGENT CONTROL SYSTEM                       │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│   ┌─────────────────────────┐    ┌─────────────────────────┐  │
│   │   BROWSER AGENT         │    │   DESKTOP AGENT         │  │
│   │                         │    │                         │  │
│   │   agent-browser         │    │   desktop-agent         │  │
│   │   browser-agent         │    │                         │  │
│   │   chrome-headed         │    │   Screenshot-based       │  │
│   │                         │    │   Coordinate-based        │  │
│   │   Refs: @e1, @e2        │    │   Points: (100, 200)    │  │
│   │   Accessibility tree     │    │   Visual-based           │  │
│   │   DOM elements           │    │   Grid regions          │  │
│   │                         │    │                         │  │
│   │   FOR: Web browsers     │    │   FOR: Linux desktop     │  │
│   │   GitHub, Gmail, etc    │    │   File managers, etc    │  │
│   └─────────────────────────┘    └─────────────────────────┘  │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

---

## BROWSER AGENT Commands

### Installed Commands

| Command | Location | Purpose |
|---------|----------|---------|
| `browser-agent` | `~/.local/bin/browser-agent` | Help wrapper |
| `agent-browser` | npm global | Main CLI |
| `chrome-headed` | `~/.local/bin/chrome-headed` | Visible browser |

### Quick Start

```bash
# Open with authentication
browser-agent open <url> --profile ~/.config/google-chrome/Default

# Get interactive elements
browser-agent snapshot -i

# Click/interact with refs
browser-agent click @e1
browser-agent fill @e2 "text"

# Screenshot
browser-agent screenshot [path]
```

### Core Workflow

```
1. browser-agent open <url>
2. browser-agent snapshot -i          # Get refs
3. browser-agent click @e5            # Use refs
4. browser-agent snapshot -i          # Re-snapshot
```

### Finding Elements

```bash
browser-agent find text "Sign In" click
browser-agent find role button --name Submit
browser-agent find label "Email" fill "test@test.com"
```

### Get Info

```bash
browser-agent get title
browser-agent get url
browser-agent get text @e1
browser-agent get attr @e1 href
```

### JavaScript

```bash
browser-agent eval "document.title"
browser-agent eval "document.querySelector('img').src"
```

---

## DESKTOP AGENT Commands

### Installed Command

| Command | Location | Purpose |
|---------|----------|---------|
| `desktop-agent` | `~/.local/bin/desktop-agent` | Main CLI |

### Quick Start

```bash
# Get UI state
desktop-agent snapshot

# Screenshot
desktop-agent screenshot [path]

# Click at coordinates
desktop-agent click 100 200
desktop-agent dblclick 100 200

# Type text
desktop-agent type "Hello World"

# Press keys
desktop-agent key Enter
desktop-agent key Ctrl+l
```

### Core Workflow

```
1. desktop-agent snapshot           # Get window/mouse state
2. desktop-agent screenshot         # Capture visual
3. desktop-agent click 100 200    # Use coordinates
4. desktop-agent snapshot           # Re-snapshot
```

### Window Management

```bash
desktop-agent windows              # List all windows
desktop-agent focus "Firefox"      # Focus window
desktop-agent active              # Active window info
desktop-agent mouse              # Mouse position
```

---

## CHROME HEADED (Visible Browser)

```bash
chrome-headed                    # Open Google
chrome-headed <url>            # Open URL
chrome-headed https://facebook.com
```

**Use for:** Manual logins, watching browser automation, debugging

---

## AUTHENTICATED SITES

Chrome Profile: `~/.config/google-chrome/Default`

**ALWAYS use:** `--profile ~/.config/google-chrome/Default`

| Site | Status |
|------|--------|
| Google (Gmail, Drive, Gemini, YouTube) | ✅ Logged in |
| Facebook (Messenger) | ✅ Logged in |
| Reddit | ✅ Logged in as ExcidoMusic |
| ChatGPT | ✅ Logged in as Malich Coory |

---

## FILE PATHS

```
# Browser Agent
~/.config/google-chrome/Default                      # Chrome profile
~/.config/google-chrome/Default/Bookmarks            # Bookmarks
~/Downloads/bookmarks.html                           # Firefox export (1358)
~/.claude/skills/agent-browser/SKILL.md             # Full docs
~/.claude/skills/agent-browser/HELP.md              # Help docs
~/.claude/hooks/agent-browser-helper.sh              # Hook script

# Desktop Agent
~/.local/bin/desktop-agent                         # Main CLI
~/.local/bin/desktop-agent.py                       # Python backend
~/.local/bin/chrome-headed                         # Browser launcher
~/.local/bin/browser-agent                          # Help wrapper
/tmp/desktop-agent/                                 # Screenshots
/tmp/agent-browser/                                # Browser screenshots

# Project
~/AI/desktop-browser-agent/                          # Project folder
```

---

## IMPORTANT NOTES

### Browser Agent
1. Always use `--profile ~/.config/google-chrome/Default`
2. Re-snapshot after navigation
3. Use refs from last snapshot
4. Close with `browser-agent close` before changing options

### Desktop Agent
1. Screenshot-based (no element tree yet)
2. Use coordinates from screenshot
3. Works with any window
4. Can combine with browser-agent

### Chrome-Headed
1. Use for manual tasks
2. Any login persists to Chrome profile
3. Auto-closes existing daemon
4. Run `chrome-headed` anytime

---

## TROUBLESHOOTING

### Browser Agent

```bash
# Daemon already running
browser-agent close && browser-agent open <url>

# Element not found
browser-agent snapshot -i  # Re-get refs

# Upload file
# Use xdotool after clicking upload button:
xdotool type --delay 50 /path/to/file.png
xdotool key Return
```

### Desktop Agent

```bash
# Screenshot not working
pip install pyautogui pillow

# OCR not working
pip install pytesseract
sudo apt install tesseract-ocr

# Mouse not clicking right spot
# Check coordinates with:
desktop-agent mouse
desktop-agent active
```

---

## TESTING QUICK COMMANDS

```bash
# Browser Agent
browser-agent --version
browser-agent open https://google.com --profile ~/.config/google-chrome/Default
browser-agent snapshot -i
browser-agent screenshot ~/test.png

# Desktop Agent  
desktop-agent snapshot
desktop-agent screenshot ~/desktop.png
desktop-agent windows
desktop-agent click 100 100

# Chrome Headed
chrome-headed https://facebook.com
```

---

Last Updated: 2026-03-22
