# Brewfile — macOS packages
# Usage: brew bundle --file=Brewfile

# ── Taps ──────────────────────────────────────────────────────────
tap "nikitabobko/tap"
tap "felixkratz/formulae"
tap "anomalyco/tap"
tap "osx-cross/arm"

# ── CLI tools ─────────────────────────────────────────────────────
brew "arttime"
brew "atuin"
brew "bat"
brew "bottom"
brew "btop"
brew "difftastic"
brew "duti"
brew "dust"
brew "eza"
brew "fd"
brew "ffmpegthumbnailer"
brew "fx"
brew "fzf"
brew "git-delta"
brew "gitui"
brew "glab"
brew "go"
brew "hyperfine"
brew "imagemagick"
brew "just"
brew "borders"
brew "lazydocker"
brew "mas"
brew "mise"
brew "oxlint"
brew "ast-grep"
brew "dekit" # formerly mprocs (still ships the `mprocs` binary)
brew "bitwarden-cli"
brew "cargo-update"
# neovim is managed by bob (version manager)
brew "bob"
brew "ouch"
brew "poppler"
brew "posting"
brew "procs"
brew "ripgrep"
brew "sd"
brew "shellcheck"
brew "yamllint"
brew "starship"
brew "tlrc"
brew "tokei"
brew "unar"
brew "yazi"
brew "zellij"
brew "zoxide"

# Referenced by conf/zsh, conf/nvim, justfile or daily workflow
brew "direnv"
brew "fnm"
brew "gh"
brew "lazygit"
brew "pandoc"
brew "pipx"
brew "tmux"
# nvim-treesitter main branch compiles parsers with the tree-sitter CLI
brew "tree-sitter-cli"

# ── GPG (perso commits are signed: conf/git/gitconfig-perso) ─────
brew "gnupg"
brew "pinentry-mac"

# ── Sync (Research vault ↔ uruk) ─────────────────────────────────
# After install: brew services start syncthing
brew "syncthing"

# ── AI agents (CLI) ──────────────────────────────────────────────
brew "anomalyco/tap/opencode-v2"
brew "mistral-vibe"

# ── Markdown ─────────────────────────────────────────────────────
brew "glow"

# ── Media CLI ────────────────────────────────────────────────────
brew "mpv"
brew "yt-dlp"

# ── Misc ─────────────────────────────────────────────────────────
brew "htop"
brew "w3m"
brew "watch"
brew "wget"

# ── Formatters (also used by conf/nvim) ──────────────────────────
brew "prettierd"
brew "stylua"

# ── Node global CLIs ─────────────────────────────────────────────
npm "@nestjs/cli"
npm "pnpm"

# ── GUI apps ──────────────────────────────────────────────────────
cask "nikitabobko/tap/aerospace"
cask "choosy"
cask "claude"
cask "claude-code"
cask "cold-turkey-blocker"
cask "deepl"
cask "docker-desktop"
cask "firefox"
cask "firefox@developer-edition"
cask "google-chrome"
cask "iina"
# Menu bar: Ice hides clutter behind notch; @beta for macOS 26 Tahoe (conflicts with jordanbaird-ice stable)
cask "jordanbaird-ice@beta"
cask "languagetool-desktop"
cask "mouseless"
cask "nextcloud"
cask "obsidian"
cask "postman"
cask "protonvpn"
cask "raycast"
cask "stats"
cask "signal"
cask "slack"
cask "steermouse"
cask "tailscale-app"
cask "todoist-app"
cask "wezterm@nightly"
cask "ghostty"
cask "zed"
cask "zoom"

# ── Media / gaming / home ─────────────────────────────────────────
cask "jellyfin-media-player"
cask "philips-hue-sync"
cask "steam"

# ── Keyboard ─────────────────────────────────────────────────────
cask "qmk-toolbox"
brew "picotool"
# ARM compiler for QMK (Kyria = RP2040). QMK CLI: pipx in bootstrap; firmware: just qmk-setup
brew "osx-cross/arm/arm-gcc-bin@14"
brew "make" # QMK needs GNU make 4 (used as `gmake`)
# Layout analysis: rustup is keg-only (PATH set in conf/zsh/zshenv and bootstrap)
brew "rustup"
cargo "oxeylyzer", source: "https://github.com/O-X-E-Y/oxeylyzer"
cargo "oxeylyzer-repl", source: "https://github.com/O-X-E-Y/oxeylyzer"

# ── Mac App Store (requires `mas`) ───────────────────────────────
mas "Amphetamine", id: 937984704

# ── Fonts ─────────────────────────────────────────────────────────
cask "font-fira-code-nerd-font"
