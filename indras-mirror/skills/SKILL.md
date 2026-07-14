---
name: agent-browser
description: Headless browser automation CLI for AI agents (v0.31.1 Indra's Mirror fork). Use agent-browser for web automation, scraping, form filling, screenshots, and testing. Commands: open, snapshot, find, fill, select, eval/execute, click, type, wait, get, hover, screenshot, close. Run `agent-browser --help` for full list (50+ commands). Also available as MCP server via `agent-browser mcp --tools core`.
allowed-tools: Bash(agent-browser:*)
---

# agent-browser CLI - v0.31.1 (Indra's Mirror fork)

Fast Rust CLI for AI browser automation. Token-efficient, deterministic, reliable.

## Core Workflow

1. **Open**: `agent-browser open <url>`
2. **Snapshot**: `agent-browser snapshot -i` (interactive elements with refs)
3. **Interact**: Use refs from snapshot (`@e1`, `@e2`, etc.)
4. **Re-snapshot**: After navigation or DOM changes

---

## Smart Strategies — Pivoting When Things Don't Work

**CRITICAL: Don't keep retrying a failing approach.** If one method doesn't find what you need after 1-2 attempts, switch to an alternative. Here's the escalation ladder:

### Escalation Order

1. **`snapshot -i`** — Interactive elements with refs. Best first attempt.
2. **`find text "..."`** — Search by visible text. Good when snapshot is noisy.
3. **`get text @eN` / `get html @eN`** — Extract content from specific elements found.
4. **`eval "..."`** — Run arbitrary JS in the page. MOST POWERFUL fallback.
5. **`screenshot` + vision model** — Last resort for canvas/image-only UIs.

### Common Failure Patterns & Fixes

| Symptom | Likely Cause | Fix |
|---------|-------------|-----|
| `snapshot -i` returns empty/irrelevant | Page still loading / JS not rendered | `wait --load networkidle` then retry |
| Element ref not found (`@eN` stale) | DOM changed after interaction | Re-run `snapshot -i` after every action |
| `fill @eN` doesn't work | Wrong input field or field disabled | Use `is enabled @eN` to verify, or `eval` to find the real input |
| Search yields wrong results | Gmail/SPA replaced URL silently | Check `get url`, re-navigate if needed |
| Iframe content invisible | Content inside iframe (Gmail, Google Play) | Elements still appear in snapshot but roles may differ |
| `--profile` warning "daemon already running" | Previous session not closed | `agent-browser close` then reopen with profile |
| Gmail search doesn't update | Gmail uses client-side routing | `wait 2000` after search fill, or `press Enter` explicitly |
| Page content different from snapshot | Infinite scroll / lazy loading | `scroll down 500`, wait, re-snapshot |

### When to Use `eval` (JS Injection)

`eval` is your trump card. Use it when the accessibility tree is insufficient:

```bash
# Extract structured data from a table
agent-browser eval "JSON.stringify([...document.querySelectorAll('tr')].map(r => [...r.querySelectorAll('td')].map(td => td.textContent)))"

# Find all links matching text
agent-browser eval "JSON.stringify([...document.querySelectorAll('a')].filter(a => a.textContent.includes('Subscription')).map(a => ({text: a.textContent.trim(), href: a.href})))"

# Get all visible text from a region
agent-browser eval "document.querySelector('main')?.innerText?.slice(0, 3000)"

# Check if an element exists
agent-browser eval "!!document.querySelector('.error-message')"

# Get input values (which snapshot can't always show)
agent-browser eval "document.querySelector('input[type=search]')?.value"
```

### Token Efficiency

- **`snapshot -i` > `snapshot`** — Interactive only, saves 60%+ tokens
- **`get text @eN`** for specific content instead of full snapshot
- **`eval` with targeted selectors** — Extract exactly what you need
- **Screenshot only for verification**, not primary info gathering
- **Don't re-snapshot the same page** — snapshot once, extract multiple elements

### Verify Pattern

After any important action, verify the result:

```bash
# Verify navigation
agent-browser get url
agent-browser get title

# Verify form submission
agent-browser wait --text "Success"
# OR
agent-browser screenshot /tmp/verify.png  # Visual check

# Verify data extraction
agent-browser get text @eN  # Read specific element
```

---

## Site-Specific Patterns

### Gmail

Gmail uses iframes and client-side routing. Key gotchas:
- Search via `fill @eN "query"` then `press Enter` — wait 2-3s for results
- Gmail search uses `#search/...` URLs — use `open <full-search-url>` to navigate directly
- Email content is in gridcells with role information
- The "Payments" label and "Purchases" category track subscription receipts
- For subscription details: search `from:spotify subject:receipt` or similar

### GitHub

Clean accessibility tree, straightforward:
- `snapshot -i` gives clear repo names and links
- Trending page: `open https://github.com/trending`
- Use `get text @eN` for individual repo details

### Google Play / Google Accounts

- Subscription center: `open https://play.google.com/store/account/subscriptions`
- May require `--profile ~/.config/google-chrome/Default` for auth
- Content often in iframes but accessible via snapshot

### General Web Apps

- SPAs (React, etc.): `wait --load networkidle` after navigation
- Infinite scroll: `scroll down 500`, wait, re-snapshot
- Lazy-loaded content: `scrollintoview @eN` before interacting
- Modal dialogs: Re-snapshot after modal appears (refs change)

---

## Essential Commands

| Command | Description |
|---------|-------------|
| `agent-browser open <url>` | Navigate to URL |
| `agent-browser snapshot -i` | Interactive elements only (BEST) |
| `agent-browser click @e1` | Click by ref |
| `agent-browser fill @e2 "text"` | Fill input |
| `agent-browser screenshot [path]` | Take screenshot |
| `agent-browser close` | Close browser |

## Form-Fill Patterns (prefer these over click→snapshot→click loops)

### Direct fill by label/placeholder
```bash
agent-browser find label "Email" fill "user@example.com"
agent-browser find placeholder "Search" type "query"
```

### Select dropdown option (native <select> AND custom ARIA comboboxes)
```bash
agent-browser select @e5 "Victoria"    # by ref — auto-detects native vs ARIA
agent-browser select "select#state" "VIC"  # by CSS selector
```
Smart select: automatically detects native `<select>` vs custom DIV-based comboboxes (Google, React, Angular). For custom comboboxes, clicks to open dropdown, finds matching `role="option"` in the listbox, and clicks it.

### JS evaluation (`eval` or `execute` — both work)
```bash
agent-browser eval "document.title"
agent-browser execute "document.querySelector('#price').textContent"
agent-browser eval --frame <frameId> "document.body.innerText"  # eval in iframe
```

### Wait for state changes (instead of sleep + snapshot)
```bash
agent-browser wait --text "Success"     # wait for text to appear
agent-browser wait --url "/dashboard"   # wait for navigation
agent-browser wait --load networkidle   # wait for page load
```

### Verify form state (instead of screenshot)
```bash
agent-browser get text @e5             # read element text
agent-browser get value @e5            # read input value
agent-browser get url                  # check current URL
agent-browser is visible @e5           # check element visibility
```

### Custom comboboxes (DIV-based, not native <select>)
`select` now auto-detects ARIA comboboxes (click→find option→click). If that fails, manual fallback:
```bash
agent-browser click @e13               # open dropdown
agent-browser wait --text "Victoria"   # wait for option
agent-browser click @e24               # click option
agent-browser get text @e13            # verify selection took
```

### Cross-origin iframes
`eval` cannot reach cross-origin iframe content. Use click/fill by ref instead — `snapshot -i` can see into iframes via accessibility tree.

## Screenshots & Vision (conductor mode)
To analyze a screenshot without poisoning your session context, save it to a file and use the visionproxy MCP:
```bash
agent-browser screenshot /tmp/page.png
# Then call: mcp__visionproxy__describe_image({image_path: "/tmp/page.png"})
```
Do NOT paste screenshots into your own context when running as a conductor worker.

## Reporting Back (conductor mode)
If dispatched by a conductor, relay your result via `relay_ask` to the conductor peer:
- Include: final URL, key findings, screenshot path (NOT the image itself)
- Keep relay message ≤ 20 lines
- Write full report to `~/.quetza-data/conductor/reports/<slice>.md`

## Navigation

```bash
agent-browser open <url>      # Auto-prepends https://
agent-browser back            # Go back
agent-browser forward         # Go forward
agent-browser reload          # Refresh
agent-browser close           # Close (quit, exit)
```

## Page Analysis

```bash
agent-browser snapshot            # Full accessibility tree
agent-browser snapshot -i         # Interactive elements ONLY (recommended)
agent-browser snapshot -c         # Compact output
agent-browser snapshot -d 3       # Limit depth
agent-browser snapshot -s "#main" # Scope to selector
```

## Interactions (use @refs from snapshot)

```bash
agent-browser click @e1           # Click
agent-browser dblclick @e1        # Double-click
agent-browser fill @e2 "text"     # Clear and type
agent-browser type @e2 "text"     # Type without clearing
agent-browser press Enter         # Press key
agent-browser press Control+a     # Key combo
agent-browser hover @e1          # Hover
agent-browser check @e1          # Check checkbox
agent-browser uncheck @e1        # Uncheck
agent-browser select @e1 "value"  # Dropdown
agent-browser scroll down 500     # Scroll (default 300px)
agent-browser scrollintoview @e1 # Scroll element into view
```

## Finding Elements

```bash
agent-browser find text "Sign In" click
agent-browser find text "Sign In" click --exact   # Exact match
agent-browser find role button click --name Submit
agent-browser find label "Email" fill "test@test.com"
agent-browser find placeholder "Search" type "query"
agent-browser find nth 2 "a" click               # Nth element
```

## Get Information

```bash
agent-browser get text @e1        # Element text
agent-browser get html @e1        # InnerHTML
agent-browser get value @e1       # Input value
agent-browser get attr @e1 href   # Attribute value
agent-browser get title           # Page title
agent-browser get url             # Current URL
agent-browser get count ".item"   # Count elements
agent-browser get box @e1        # Bounding box
agent-browser get styles @e1      # Computed styles
```

## Check State

```bash
agent-browser is visible @e1
agent-browser is enabled @e1
agent-browser is checked @e1
```

## Screenshots & Video

```bash
agent-browser screenshot                    # Save to temp
agent-browser screenshot path.png           # Specific path
agent-browser screenshot --full            # Full page
agent-browser screenshot --annotate         # Labeled for AI
agent-browser record start ./demo.webm      # Start recording
agent-browser record stop                   # Stop and save
```

## JavaScript

```bash
agent-browser eval "document.title"        # Run JS
agent-browser eval "navigator.userAgent"  # Get value
```

## Wait Conditions

```bash
agent-browser wait @e1                     # Wait for element
agent-browser wait 2000                    # Wait ms
agent-browser wait --text "Success"       # Wait for text
agent-browser wait --url "**/dashboard"   # Wait for URL
agent-browser wait --load networkidle      # Wait for network idle
```

## Cookies & Storage

```bash
agent-browser cookies              # Get all
agent-browser cookies set n v      # Set cookie
agent-browser cookies clear        # Clear all
agent-browser storage local         # Get localStorage
agent-browser storage local set k v # Set value
```

## Network

```bash
agent-browser network requests              # View requests
agent-browser network requests --filter api # Filter
agent-browser network route <url> --abort  # Block
agent-browser network route <url> --body '{}' # Mock
```

## Tabs

```bash
agent-browser tab              # List tabs
agent-browser tab new [url]   # New tab
agent-browser tab 2           # Switch to tab 2
agent-browser tab close       # Close current
agent-browser tab close 2     # Close tab 2
```

## Browser Settings

```bash
agent-browser set viewport 1920 1080         # Viewport
agent-browser set device "iPhone 14"         # Emulate device
agent-browser set geo 37.7749 -122.4194     # Geolocation
agent-browser set headers '{"X-Key":"v"}'   # HTTP headers
agent-browser set credentials user pass      # Basic auth
agent-browser set media dark                 # Dark mode
agent-browser set offline on                # Offline mode
```

## Sessions (persistent state)

```bash
agent-browser --session test1 open site.com  # Isolated session
agent-browser --session-name myapp           # Auto-save state
agent-browser --profile ./data              # Persistent profile
```

## AUTHENTICATED SESSIONS (IMPORTANT)

For websites requiring login (Google, Facebook, etc.), ALWAYS use your Chrome profile:

```bash
agent-browser open <url> --profile ~/.config/google-chrome/Default
```

Your Chrome profile is pre-logged into:
- Google (Gmail, etc.)
- Facebook (Messenger)

This enables the agent to access authenticated content.

## Bot Detection Avoidance

```bash
agent-browser open <url> --args "--disable-blink-features=AutomationControlled"
agent-browser open <url> --user-agent "Mozilla/5.0..."
```

## Batch Mode (fast automation)

```bash
echo '[["open", "https://example.com"], ["snapshot", "-i"]]' | agent-browser batch
```

## Debugging

```bash
agent-browser --headed               # Show browser window
agent-browser --cdp 9222 snapshot   # Connect via CDP
agent-browser console                # View console logs
agent-browser errors                 # View page errors
agent-browser highlight @e1          # Highlight element
agent-browser trace start/stop       # Performance trace
```

## Proxy

```bash
agent-browser --proxy http://proxy.com:8080 open example.com
agent-browser --proxy socks5://proxy.com:1080 open example.com
```

## Options

```bash
agent-browser --json              # JSON output
agent-browser --headed           # Visible browser
agent-browser --full             # Full page screenshot
agent-browser --ignore-https-errors  # Skip cert errors
```

## Example Workflow

```bash
# Search DuckDuckGo
agent-browser open https://duckduckgo.com
agent-browser snapshot -i
# Output: combobox "Search" [ref=e129], button "search" [ref=e130]
agent-browser fill @e129 "browser automation"
agent-browser click @e130
agent-browser wait --load networkidle
agent-browser snapshot -i
agent-browser screenshot results.png

# Or use find command
agent-browser find text "browser automation" fill
agent-browser find role button click --name "Search"
```

## When to Use

| Task | Tool |
|------|------|
| Static data / APIs | odin_synthesize, googlesearch |
| JS-rendered pages | agent-browser |
| Reddit content | **reddit-fetch** (agent-browser is blocked by Reddit) |
| Form automation | agent-browser |
| Screenshots | agent-browser |
| Cross-browser testing | agent-browser |

## Global Options (prefix any command)

```bash
agent-browser --session <name>     # Isolated session
agent-browser --json              # JSON output
agent-browser --headed            # Show browser
agent-browser --cdp <port>       # CDP connection
agent-browser --proxy <url>      # Proxy server
agent-browser --user-agent <ua>  # Custom UA
agent-browser --download-path <p> # Download dir
```

---

## MCP Server Mode

agent-browser includes a built-in MCP server for tool-based integration:

```bash
agent-browser mcp --tools core      # Minimal tool set (recommended)
agent-browser mcp --tools all       # Full tool set
agent-browser mcp --tools network   # Network-focused tools
```

**Tool profiles:** core, network, state, debug, tabs, react, all

The MCP server is already configured in `~/.claude/settings.json` and `~/.quetza/settings.json`. When available, agents can use typed MCP tools (`agent_browser_*`) instead of raw bash commands.

---

## Comparison: agent-browser vs desktop-agent

| Feature | agent-browser | desktop-agent |
|---------|---------------|---------------|
| Platform | Web (Chrome CDP) | Linux Desktop |
| Detection | Accessibility tree (always available) | AT-SPI + OCR (varies by app) |
| Element Refs | @e1, @e2... | @e1, @e2... |
| Text Finding | DOM / `find text` | OCR |
| Best Fallback | `eval` (JS injection) | OCR + keyboard shortcuts |
| Auth | Chrome profile | System-wide |
| Scope | Single browser | Multiple apps |

**When to use:**
- **agent-browser**: Web automation, authenticated sites, scraping, Gmail, GitHub
- **desktop-agent**: Native apps, multi-app workflows, system automation

---

## General Rules

1. **Re-snapshot after every action** — refs go stale when DOM changes
2. **`eval` beats guessing** — if you can't find an element, query the DOM directly
3. **Don't retry the same failing search query** — change approach (eval, find text, different URL)
4. **Use `get text` for specific content** — faster and fewer tokens than full snapshot
5. **Verify with `get url` or `get title`** — confirm you're on the right page
6. **`wait --load networkidle`** after SPA navigation — content loads async
7. **Close browser when done** — `agent-browser close` frees the daemon
8. **Prefer data extraction over interpretation** — `eval` to get actual text, don't guess amounts from screenshots
