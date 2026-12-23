# Dotfiles

Keyboard-centric development environment, unified across macOS and Linux.

## Quick start

```bash
# ── macOS / Linux desktop ───────────────────────────
just bootstrap         # full setup: packages + dotfiles
just link              # re-link dotfiles only (detects OS)

# ── Servers ─────────────────────────────────────────
just server            # dotfiles: vim, zsh, git, zellij, starship
just homeserver        # same dotfiles as server (see packages-homeserver for Docker)

# ── Package install by profile (Linux only) ─────────
just packages-minimal     # headless server (Debian/ARM-safe)
just packages-server      # same as packages-minimal
just packages-homeserver  # server + Docker + btop
just packages             # full desktop (default)

# ── List all tasks ──────────────────────────────────
just
```

**macOS after bootstrap:** `bob use v0.12.5` (or `stable`) if `nvim` is missing; `just link-agents` once `vaults/Research` is cloned; Mason installs `prettierd` / `prettier` / `stylua` on first run. Finder defaults for `.json`, `.csv`, etc.: `just mac-neovim-defaults` (needs `duti` + `~/Applications/Neovim.app` from dotbot).

**Resetting or replacing a Mac:** follow [`docs/mac-reset.md`](docs/mac-reset.md) (what to back up, restore order, known traps).

### Profiles

```
Headless server       Home server (packages)   Pop!_OS Desktop
  vim, zsh, git       + Docker, btop           + WezTerm
  starship            (dotfiles = same         + Cursor
  zellij, tmux, mosh   as server)              + Obsidian
  bat, eza, fd                                   + Raycast (macOS) / Albert (Linux)
  fzf, ripgrep                                   + Raycast clipboard (mac) / Greenclip (Linux)
  zoxide                                         + fonts, apps…
```

`packages-homeserver` layers on `packages-server` (Docker + btop). Optional
Neovim/yazi/gitui/neogit-style configs remain in `server/install-full.conf.yaml`
for manual Dotbot if needed on a dev machine.

## Architecture

### Apps

| Layer | macOS | Linux (Pop!_OS) |
|-------|-------|-----------------|
| Launcher | Raycast | Rofi |
| Clipboard | Raycast (built-in) | Greenclip + Rofi |
| Window manager | AeroSpace | COSMIC (tiling) |
| Terminal | WezTerm | WezTerm |
| Editor (primary) | Neovim | Neovim |
| Editor (fallback / agent) | Cursor (vscode-neovim) | Cursor (vscode-neovim) |
| Editor (large projects, future) | Zed | Zed |
| Editor (server) | Vim (minimal) | Vim (minimal) |
| Multiplexer (server) | Zellij | Zellij |
| Notes | Obsidian (vim mode) | Obsidian (vim mode) |
| Shell | zsh + Prezto + Starship | zsh + Prezto + Starship |
| Theme | Dracula everywhere | Dracula everywhere |
| macOS RICE | `just mac-appearance` · [`DRACULA-RICE.md`](conf/mac-apps/DRACULA-RICE.md) | — |
| Font | FiraCode Nerd Font | FiraCode Nerd Font |

### Modifier keys

**macOS:** Cmd for apps, Ctrl+Cmd+Alt (LCAG) for AeroSpace.  
**Linux:** Ctrl for apps, Super for COSMIC WM — no OS-wide Cmd→Ctrl remap.

```
macOS                         Linux (Pop!_OS / COSMIC)
────────────────────────────────────────────────────────────
Cmd + key (apps)              Ctrl + key
Cmd + Space (launcher)        Super + Space
LCAG + arrows (WM focus)      Super + Ctrl + Alt + arrows
Cmd + Alt + N (workspace)     Super + Alt + N
Alt + arrows (word nav)       Alt + arrows (per-app: Cursor, zsh)
```

WezTerm maps authored `CMD` chords → `SUPER` on Linux via `conf/wezterm/platform.lua` (not system-wide).

### Keybinding layers

Same Kyria layout; platform-specific modifier semantics in each app/WM config.

```
┌─────────────────────────────────────────────────────────────┐
│ GLOBAL (window manager)                                     │
│   macOS: LCAG / Cmd+Alt          Linux: Super+Ctrl+Alt / Super+Alt │
├─────────────────────────────────────────────────────────────┤
│ IN-APP (WezTerm / Neovim / Cursor)                          │
│   macOS: Cmd splits/tabs         Linux: Ctrl splits/tabs    │
│   Both: Ctrl + arrows → pane nav                            │
├─────────────────────────────────────────────────────────────┤
│ TEXT EDITING                                                │
│   Option/Alt + arrows → word nav (both, per-app on Linux)   │
└─────────────────────────────────────────────────────────────┘
```

### CLI tools

| Tool | Replaces | Usage |
|------|----------|-------|
| atuin | `Ctrl+R` | Searchable shell history with context (dir, exit code, duration) |
| bat | cat | Syntax-highlighted file viewer |
| bottom | htop | Lightweight system monitor, vim keys (`btm`) |
| btop | htop | Beautiful system dashboard, vim keys (`btop`) |
| dust | du | Intuitive disk usage viewer with tree |
| eza | ls | `ll`, `lt` aliases |
| fd | find | Used by fzf |
| fzf | — | Fuzzy finder (`Ctrl+T`, `Ctrl+F`) |
| just | make | Task runner (`just` in dotfiles, see `justfile`) |
| ouch | tar/zip/gzip | Universal compress/decompress (`ouch c`, `ouch d`) |
| procs | ps | Modern process viewer with color and tree |
| ripgrep | grep | `rg`, `rgf`, `rgv`, `rgt`, `rgc` functions |
| sd | sed | Intuitive find & replace (`sd 'from' 'to' file`) |
| tokei | cloc | Fast code line counter by language |
| zoxide | cd | `z` for smart directory jumping |
| yazi | — | Terminal file manager, vi keys (`y`) |
| delta | — | Git diff viewer (side-by-side, Dracula theme) |
| difftastic | — | Structural diff (AST-aware) on demand (`git dft`) |
| gitui | lazygit | Standalone git TUI (Rust, `gu`) |
| glab | — | GitLab CLI (MR, CI, issues) |
| lazydocker | — | TUI Docker client (`lzd`) |
| starship | — | Prompt with vi-mode indicator |
| mise | fnm/direnv/asdf | Runtime versions + env vars + tasks (auto-install) |
| zellij | tmux | Terminal multiplexer for servers (`Ctrl+a` prefix) |
| tldr (tlrc) | man | Community-maintained command cheatsheets |
| hyperfine | time | Statistical command-line benchmarking |
| fx | jq | Interactive JSON viewer (TUI, JS expressions) |
| posting | Postman | TUI HTTP client (trial — see [posting.md](cheatsheets/posting.md)) |
| slk (slkcli) | — | Slack CLI for macOS (`slk read`, agents) — [slkcli.md](cheatsheets/slkcli.md) |
| slk-tui | Slack | Slack TUI (gammons/slk) — [slk-tui.md](cheatsheets/slk-tui.md) |
| arttime | — | ASCII art clock / pomodoro (cosmetic) |

### Documentation

Each CLI tool has a personal cheatsheet in `cheatsheets/` documenting
aliases, keybindings, and how tools are wired together. Three ways to access:

| Context | Command | What it does |
|---------|---------|-------------|
| Neovim | `Space H` | fzf-lua picker with markdown preview |
| Terminal | `cheat` | fzf + bat preview, opens in pager |
| Obsidian | symlink folder | native search and backlinks |

For generic reference, `tldr <tool>` shows community-maintained summaries,
`man <tool>` or `<tool> --help` for full documentation.

## Keybinding cheatsheet

### Splits (unified across all apps)

| Action | WezTerm | Neovim | Cursor |
|--------|---------|--------|--------|
| Navigate splits | `Ctrl+arrows` | `Ctrl+arrows` | `Ctrl+arrows` |
| Resize splits | `Ctrl+Alt+arrows` | `Ctrl+Alt+arrows` | `Ctrl+Alt+arrows` |
| Create horizontal | `Cmd+d` | `Space -` | `Cmd+d` |
| Create vertical | `Cmd+Shift+d` | `Space \|` | `Cmd+Shift+d` |
| Close split | `Cmd+w` | `Space x` | `Cmd+w` |
| Zoom split / window | `Cmd+Shift+z` (pane) · `HYPR+z` (window) | `Space z` | — |

### Tabs / Buffers

| Action | WezTerm | Neovim | Cursor |
|--------|---------|--------|--------|
| Prev tab/buffer | `Cmd+Shift+Left` | `Shift+H` | `Cmd+Shift+Left` |
| Next tab/buffer | `Cmd+Shift+Right` | `Shift+L` | `Cmd+Shift+Right` |
| New tab | `Cmd+t` | — | `Cmd+t` |
| Close tab/buffer | `Cmd+w` | `Space q` | `Cmd+w` |

### Neovim leader layer (Space + key)

| Key | Action | Plugin |
|-----|--------|--------|
| `Ctrl+P` | Quick open files (same as `pp`) | fzf-lua |
| `pp` | Find files (default) | fzf-lua |
| `pH` / `pI` / `pd` / `pf` / `pg` | Find variants (hidden, no ignore, dirs, files only, glob) | fzf-lua |
| `ff` | Live grep (project) | fzf-lua |
| `fi` / `fw` / `fh` / `fn` / `fF` / `fg` / `fr` | Grep variants (see `ripgrep.md`) | fzf-lua |
| `f/` / `/` | Search in buffer | fzf-lua |
| `gg` | Neogit status (full magit-style) | neogit |
| `gs` / `gc` / `gb` / `gf` | Git status / commits / branches / tracked files | fzf-lua |
| `b` | Buffers | fzf-lua |
| `r` | Recent files (MRU); with LSP buffer: rename symbol | fzf-lua / LSP |
| `s` | Document symbols | fzf-lua |
| `e` | Toggle file tree (sidebar, orientation) | neo-tree |
| `E` | Reveal current file in tree | neo-tree |
| `-` | Open parent dir as buffer (bulk edits) | oil.nvim |
| `o` | File explorer (floating, manipulation) | oil.nvim |
| `d` | Diagnostics (workspace) | trouble |
| `D` | Diagnostics (buffer) | trouble |
| `la` | Code action | LSP |
| `lf` | Format buffer | conform |
| `t` | Floating terminal | — |
| `lg` | Toggle LTeX grammar | ltex |
| `c` | Clear search highlight (`:noh`) | — |
| `w` | Save | — |
| `q` | Close buffer | — |
| `z` | Zoom toggle | — |
| `?` | Keymaps cheatsheet | fzf-lua |
| `H` | CLI cheatsheets | fzf-lua |

### Neovim navigation (no leader)

| Key | Action |
|-----|--------|
| `gd` | Go to definition |
| `gr` | Go to references |
| `gi` | Go to implementation |
| `gh` | Hover info |
| `gs` | Signature help |
| `[d` / `]d` | Prev / next diagnostic |
| `[h` / `]h` | Prev / next git hunk |
| `Space h p/s/r/b` | Hunk: preview / stage / reset / blame |

### Cursor zone navigation

| Key | Action |
|-----|--------|
| `Ctrl+Left` | File tree → editor |
| `Ctrl+Right` | Sidebar → editor |
| `Ctrl+Up` | Terminal/panel → editor |
| `Ctrl+Left` | AI chat → editor |
| `Escape` | Any zone → editor (when not typing) |
| `Space v` | Open Git panel (vscode-neovim) |
| `Space c` | Open AI chat (vscode-neovim) |

### WezTerm extras

| Key | Action |
|-----|--------|
| `Cmd+Alt+Space` | Copy mode (vim-like selection) |
| `Cmd+Shift+f` | Quick select (URLs, paths, hashes) |
| `Cmd+Shift+p` | Command palette |
| `Cmd+Shift+s` | Save session (resurrect) |
| `Cmd+Shift+o` | Restore session (resurrect, fuzzy) |
| `Cmd+Shift+l` | Switch workspace (fuzzy launcher) |
| `Cmd+Shift+n` | New/switch workspace by name |
| `Cmd+Shift+,` | Rename current tab |
| `Cmd+1-9` | Switch to tab N |

## Repo structure

```
├── justfile                 # Task runner (just -l to list recipes)
├── bootstrap                # Full setup: packages + dotfiles
├── install                  # Re-link dotfiles (detects OS)
├── install-server           # Minimal server dotfiles (vim, zsh, zellij)
├── install-homeserver       # Home server dotfiles (+ neovim, yazi, btop…)
├── Brewfile                 # macOS packages
├── packages-linux.sh        # Linux packages (accepts: minimal|homeserver|desktop)
├── install.conf.yaml        # Shared symlinks
├── install-mac.conf.yaml    # macOS (AeroSpace, Cursor, Neovim.app, duti helpers, WezTerm scripts)
├── install-linux.conf.yaml  # Linux symlinks (Cursor, Albert, COSMIC)
├── cheatsheets/             # Per-tool markdown docs (Space H / cheat)
├── server/
│   ├── install.conf.yaml    # Minimal server symlinks
│   ├── install-full.conf.yaml # Home server additions (neovim, btop, atuin…)
│   └── first-install.sh     # Legacy bootstrap (prezto, zsh, fzf)
└── conf/
    ├── aerospace/         # Tiling WM (macOS)
    ├── cursor/            # Keybindings + settings
    ├── git/               # gitconfig + gitignore + gitconfig-perso
    ├── ssh/               # SSH config (NO keys — keys are secrets)
    ├── nvim/              # Neovim (lazy.nvim, shared with Cursor)
    ├── obsidian/          # Obsidian vim bindings
    ├── keyd/              # README only (keyd removed)
    ├── archive/pop-shell/ # Pop Shell (legacy, pre-COSMIC)
    ├── archive/hammerspoon/ # Replaced by AeroSpace on-focus-changed
    ├── starship/          # Prompt config
    ├── vim/               # Minimal vimrc (server / git)
    ├── wezterm/           # Terminal config
    ├── yazi/              # File manager (Dracula theme)
    ├── zellij/            # Multiplexer config (server, Dracula theme)
    └── zsh/               # zshrc + Prezto
```

## Security

**Never commit secrets to this repo.** Files that must stay out:

- `~/.ssh/*` private keys (`github_perso`, `gitlab_pro`, etc.)
- `~/.ssh/*.pub` public keys (fingerprint exposure)
- `~/.gnupg/` (GPG private keys, trust DB)
- `~/dev/work/.gitconfig-work` (work identity, employer info)
- `.env`, credentials, tokens, API keys

Only configuration (paths, hostnames, key IDs) goes in the repo — never the actual key material.
