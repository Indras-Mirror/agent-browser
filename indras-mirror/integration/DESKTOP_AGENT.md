# desktop-agent - Desktop Automation CLI

## Overview

`desktop-agent` is a desktop automation CLI for AI agents, built with similar mechanics to `agent-browser` but for Linux desktop environments. It uses screenshots and coordinates instead of accessibility trees.

**Status:** IN DEVELOPMENT - Basic functionality working, accessibility tree not available

## Installation

```bash
# Already installed at:
~/.local/bin/desktop-agent
~/.local/bin/desktop-agent.py

# Dependencies:
pip install pyautogui pillow

# Optional (for OCR):
pip install pytesseract
sudo apt install tesseract-ocr
```

## Quick Start

```bash
# Get UI state
desktop-agent snapshot

# Take screenshot
desktop-agent screenshot

# Click at coordinates
desktop-agent click 100 200

# Type text
desktop-agent type "Hello World"

# Press key
desktop-agent key Enter
```

## Core Workflow

```
1. desktop-agent snapshot           # Get window/mouse state
2. desktop-agent screenshot         # Capture visual
3. desktop-agent click 100 200    # Use coordinates
4. Re-snapshot                     # Verify result
```

## Commands Reference

### Screenshot

```bash
desktop-agent screenshot [path]         # Full screen
desktop-agent region x,y,w,h [path]    # Region only
```

### UI State

```bash
desktop-agent snapshot                  # Full UI snapshot
desktop-agent windows                   # List all windows
desktop-agent active                    # Active window info
desktop-agent mouse                     # Mouse position
```

### Mouse Actions

```bash
desktop-agent click <x> <y>            # Left click
desktop-agent dblclick <x> <y>         # Double click
desktop-agent move <x> <y>              # Move mouse
```

### Keyboard Actions

```bash
desktop-agent type "<text>"            # Type text
desktop-agent key <keyname>              # Press key
# Examples:
desktop-agent key Enter
desktop-agent key Ctrl+c
desktop-agent key Ctrl+v
desktop-agent key Alt+Tab
desktop-agent key Escape
desktop-agent key Delete
desktop-agent key Tab
```

### Window Management

```bash
desktop-agent focus <name>              # Focus window by name
desktop-agent windows                    # List all windows
```

### Advanced

```bash
desktop-agent find-image <template.png>  # Find image on screen
desktop-agent annotate <screenshot>      # Add annotations
```

## Examples

### Open Application and Click

```bash
# Focus Firefox
desktop-agent focus Firefox

# Click URL bar (coordinates from screenshot)
desktop-agent click 300 50

# Type URL
desktop-agent type "https://google.com"
desktop-agent key Enter
```

### Form Filling

```bash
# Click form field
desktop-agent click 400 300

# Type text
desktop-agent type "search query"
desktop-agent key Enter
```

### Take Screenshot of Region

```bash
# Take screenshot of specific area
desktop-agent region 100,100,800,600 ~/screenshot.png
```

### List Windows and Focus

```bash
desktop-agent windows
# Output:
# 37748752 | 3879 | Firefox
# 52428807 | 3867 | Terminal
# ...

desktop-agent focus Firefox
```

## Technical Details

### Dependencies

| Package | Purpose | Status |
|---------|---------|--------|
| pyautogui | Screenshot, click, type | ✅ Installed |
| pillow | Image annotation | ✅ Installed |
| xdotool | Window management | ✅ Installed |
| scrot/maim | Screenshot fallback | ✅ Installed |
| pyatspi | Accessibility tree | ❌ Not installed |
| pytesseract | OCR text recognition | ❌ Not installed |

### How It Works

1. **Screenshot** - Uses `pyautogui.screenshot()` or `scrot`
2. **Coordinate System** - Pixel coordinates (0,0 is top-left)
3. **Click** - Uses `pyautogui.click()` or `xdotool`
4. **Type** - Uses `pyautogui.typewrite()` or `xdotool`

### Limitations

1. **No Accessibility Tree** - Can't query UI elements directly
2. **Coordinate-Based** - Must know pixel coordinates
3. **Single Monitor** - Multi-monitor not fully supported
4. **No OCR** - Can't read text from screen (yet)

### Comparison to Browser Agent

| Feature | Browser Agent | Desktop Agent |
|---------|--------------|---------------|
| Element Detection | ✅ Refs (@e1, @e2) | ❌ Coordinates |
| Accessibility Tree | ✅ Yes | ❌ No |
| Screenshot | ✅ Yes | ✅ Yes |
| Click/Type | ✅ Yes | ✅ Yes |
| OCR | N/A | ❌ Not installed |
| Web Control | ✅ Full | ❌ None |

## Future Enhancements

### High Priority
1. **Install pyatspi** - Enable accessibility tree
2. **Install pytesseract** - Enable OCR text search
3. **Hybrid approach** - Browser for web, desktop for native

### Medium Priority
1. **Grid-based regions** - Divide screen into logical regions
2. **Window state tracking** - Remember window positions
3. **Template matching** - Find buttons/icons by image

## File Paths

```
~/.local/bin/desktop-agent          # Main CLI (bash wrapper)
~/.local/bin/desktop-agent.py        # Python backend
/tmp/desktop-agent/                  # Screenshot storage
```

## Integration

Currently standalone. Can be integrated with:
- Claude Code hooks
- Opencode tools
- Any AI agent framework

## Troubleshooting

### "Command not found"
```bash
export PATH="$HOME/.local/bin:$PATH"
```

### Screenshot fails
```bash
pip install pyautogui pillow
```

### Mouse clicks wrong position
Check coordinates with:
```bash
desktop-agent mouse
desktop-agent active
```

### Window not focusable
```bash
desktop-agent windows  # Find exact window name
desktop-agent focus "exact-name"
```

---

Last Updated: 2026-03-22
