# agent-browser CLI - Complete Reference Guide

## Overview
`agent-browser` is a headless browser automation CLI (v0.21.4) built for AI agents. It controls Chromium via CDP (Chrome DevTools Protocol).

---

## Installation & Setup

### Install
```bash
npm install -g agent-browser
agent-browser install  # Download Chromium
```

### Your Configuration
```bash
PROFILE_DIR=~/.config/google-chrome/Default
SESSION_DIR=~/.agent-browser
ALIAS=chrome-headed  # Headed browser launcher
```

---

## Authenticated Sessions (CRITICAL)

**ALWAYS use your Chrome profile for login-required sites:**

```bash
agent-browser open <url> --profile ~/.config/google-chrome/Default
```

### Your Chrome Profile Contains:
- **Google**: Gmail, Drive, Gemini, YouTube, etc.
- **Facebook**: Messenger, profile, photos
- **Reddit**: Logged in as ExcidoMusic
- **ChatGPT**: Logged in as Malich Coory
- **Firefox Bookmarks**: Imported (1358 bookmarks)
- **Chrome Bookmarks**: All your bookmarks

### Headless vs Headed
```bash
# Headless (default, for AI agents)
agent-browser open <url> --profile ~/.config/google-chrome/Default

# Headed (visible browser, for manual tasks/logins)
chrome-headed                    # Opens Google
chrome-headed <url>              # Opens specific URL
```

---

## Core Workflow

```
1. agent-browser open <url> --profile ~/.config/google-chrome/Default
2. agent-browser snapshot -i         # Get interactive elements
3. Use refs from output (@e1, @e2, @e3, etc.)
4. Interact with elements
5. Re-snapshot after navigation/DOM changes
```

---

## Essential Commands

### Navigation
```bash
agent-browser open <url>                    # Navigate (auto-https)
agent-browser open <url> --profile ~/.config/google-chrome/Default   # With auth
agent-browser back                          # Go back
agent-browser forward                       # Go forward
agent-browser reload                        # Refresh page
agent-browser close                         # Close browser
```

### Page Analysis
```bash
agent-browser snapshot                      # Full accessibility tree
agent-browser snapshot -i                    # Interactive elements ONLY (BEST)
agent-browser snapshot -c                    # Compact output
agent-browser snapshot -d 3                 # Limit depth
agent-browser snapshot -s "selector"        # Scope to CSS selector
agent-browser screenshot [path]            # Take screenshot
agent-browser screenshot --full            # Full page screenshot
agent-browser screenshot --annotate         # Labeled for AI
```

### Element Interaction (use @refs from snapshot)
```bash
agent-browser click @e1                    # Click element
agent-browser dblclick @e1                 # Double-click
agent-browser fill @e2 "text"            # Clear and type
agent-browser type @e2 "text"             # Type without clearing
agent-browser press Enter                  # Press key
agent-browser select @e1 "option"         # Dropdown
agent-browser scroll down 500              # Scroll (default 300px)
agent-browser scroll up 200
agent-browser scrollintoview @e1           # Scroll element into view
agent-browser hover @e1                    # Hover
agent-browser check @e1                   # Check checkbox
agent-browser uncheck @e1                 # Uncheck
agent-browser upload @e1 file.png          # Upload file
```

### Finding Elements by Text
```bash
agent-browser find text "Sign In" click
agent-browser find text "Sign In" click --exact
agent-browser find role button click --name Submit
agent-browser find label "Email" fill "test@test.com"
agent-browser find placeholder "Search" type "query"
agent-browser find nth 2 "a" click         # Nth element
```

### Get Information
```bash
agent-browser get text @e1                 # Element text
agent-browser get value @e1               # Input value
agent-browser get attr @e1 href           # Attribute value
agent-browser get html @e1               # InnerHTML
agent-browser get title                   # Page title
agent-browser get url                     # Current URL
agent-browser get count ".item"           # Count elements
agent-browser get box @e1                # Bounding box {x, y, width, height}
agent-browser get styles @e1              # Computed styles
```

### State Checks
```bash
agent-browser is visible @e1
agent-browser is enabled @e1
agent-browser is checked @e1
```

### JavaScript Execution
```bash
agent-browser eval "document.title"
agent-browser eval "navigator.userAgent"
agent-browser eval "document.querySelector('img').src"
```

### Wait Conditions
```bash
agent-browser wait @e1                    # Wait for element to appear
agent-browser wait 2000                   # Wait milliseconds
agent-browser wait --text "Success"      # Wait for text
agent-browser wait --url "**/dashboard" # Wait for URL
agent-browser wait --load networkidle     # Wait for network idle
```

### Cookies & Storage
```bash
agent-browser cookies get                 # Get all cookies
agent-browser cookies set name value     # Set cookie
agent-browser cookies clear              # Clear all
agent-browser storage local              # Get localStorage
agent-browser storage local set k v      # Set localStorage
```

### Network Monitoring
```bash
agent-browser network requests            # View requests
agent-browser network requests --filter api
agent-browser network route <url> --abort
agent-browser network route <url> --body '{}'
```

### Tabs
```bash
agent-browser tab                        # List tabs
agent-browser tab new [url]              # New tab
agent-browser tab 2                      # Switch to tab 2
agent-browser tab close                  # Close current
agent-browser tab close 2               # Close tab 2
```

### Screenshots & Video
```bash
agent-browser screenshot                          # Save to temp
agent-browser screenshot path.png                # Specific path
agent-browser screenshot --full                   # Full page
agent-browser screenshot --annotate              # Labeled for AI
agent-browser record start ./demo.webm            # Start recording
agent-browser record stop                         # Stop and save
agent-browser pdf output.pdf                     # Save as PDF
```

---

## Browser Settings

```bash
agent-browser set viewport 1920 1080         # Viewport size
agent-browser set device "iPhone 14"         # Emulate device
agent-browser set geo 37.7749 -122.4194     # Geolocation
agent-browser set headers '{"X-Key":"v"}'   # HTTP headers
agent-browser set credentials user pass      # Basic auth
agent-browser set media dark                 # Dark mode
agent-browser set offline on                 # Offline mode
```

---

## Sessions (Persistent State)

```bash
# Isolated session with state
agent-browser --session test1 open site.com

# Auto-save state
agent-browser --session-name myapp open site.com

# Connect to existing browser
agent-browser connect 9222
agent-browser connect ws://localhost:9222
```

---

## Bot Detection Avoidance

```bash
agent-browser open <url> \
  --user-agent "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122.0.0.0 Safari/537.36" \
  --args "--disable-blink-features=AutomationControlled"
```

---

## Advanced

```bash
agent-browser --headed                      # Visible browser window
agent-browser --cdp 9222                    # Connect via CDP
agent-browser --proxy http://proxy:8080      # Proxy
agent-browser --download-path ~/Downloads    # Download directory
agent-browser --ignore-https-errors         # Skip cert errors
agent-browser highlight @e1                  # Highlight element
agent-browser trace start/stop              # Performance trace
```

---

## Batch Mode (Fast Automation)

```bash
echo '[["open", "https://example.com"], ["snapshot", "-i"], ["get", "title"]]' | agent-browser batch
```

---

## Common Workflows

### Extract Data from Page
```bash
agent-browser open <url> --profile ~/.config/google-chrome/Default
agent-browser snapshot -i
# Find element refs
agent-browser get text @e5
agent-browser get attr @e6 href
```

### Fill Form and Submit
```bash
agent-browser fill @e1 "username"
agent-browser fill @e2 "password"
agent-browser click @e3  # Submit button
agent-browser wait 2000
agent-browser snapshot -i  # Check result
```

### Search and Navigate
```bash
agent-browser find text "Search" fill "query"
agent-browser press Enter
agent-browser wait --load networkidle
agent-browser snapshot -i
```

### Download File
```bash
agent-browser click @e1  # Click download link/button
# Or use download command
agent-browser download @e1 ./output/
```

---

## File Paths Reference

```bash
CHROME_PROFILE=~/.config/google-chrome/Default
FIREFOX_BOOKMARKS=~/Downloads/bookmarks.html
AGENT_BROWSER_STATE=~/.agent-browser/
CHROME_HEADED_ALIAS=~/.local/bin/chrome-headed
```

---

## Troubleshooting

### "Daemon already running"
```bash
agent-browser close
# Then reopen
```

### Element not found
- Re-run `agent-browser snapshot -i` after navigation
- Elements may have changed refs

### Upload file not working
- Use xdotool for file picker interaction:
  ```bash
  xdotool type --delay 50 /path/to/file.png
  xdotool key Return
  ```

### Headless vs Headed
- Headless: No visible window, faster
- Headed: Visible browser, for debugging/logging in

---

## When to Use

| Task | Tool |
|------|------|
| Static data/APIs | odin_synthesize, googlesearch |
| JS-rendered pages | agent-browser |
| Form automation | agent-browser |
| Screenshots | agent-browser |
| Login-required sites | agent-browser + --profile |
| Cross-browser testing | agent-browser |
| Web scraping | agent-browser |

---

## MCP vs CLI Efficiency

Per benchmarks, CLI tools use **37% fewer tokens** than MCP:
- MCP: Sends full JSON schemas on every call
- CLI: Single tool definition, simpler execution
- **Recommendation**: Use CLI (agent-browser) over MCP for browser automation
