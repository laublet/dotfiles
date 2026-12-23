# Resetting the Mac

Checklist written after the December 2026 reset. Keep the backup out of this repo: it holds private keys.

## Before wiping

**Push everything first.** For each repo in `~/dev/perso`, check `git status`, unpushed branches and stashes.
Local-only work so far: `qmk_userspace`, `mcp-research-vault`, `vaults/Main`.

Then copy to the backup:

| What | Where |
|------|-------|
| Personal repos, `.git` included | `~/dev/perso`, `~/dev/utils/jalo` |
| SSH keys and `known_hosts` | `~/.ssh` |
| GPG personal key | `gpg --export-secret-keys --armor <key-id>`, plus `~/.gnupg/openpgp-revocs.d` |
| Tokens | `~/.secrets`, `~/.config/mistral/api_key`, `~/.config/research-vault-mcp.env`, `~/.config/opencode/service.json` |
| Atuin key | path shown by `atuin info` (`key path`) |
| Syncthing identity | `~/Library/Application Support/Syncthing/{config.xml,*.pem}` |
| Claude Code sessions and memory | `~/.claude/projects` (forgotten in 2026: history lost) |
| Package inventory | `brew bundle dump --file=Brewfile.mac-snapshot`, `pipx list --short`, `ls /Applications` |
| Raycast | command "Export Settings & Data" (forgotten in 2026), keep the export password in Bitwarden |
| App settings without sync | Cold Turkey block lists, licence keys |

Check that the passwords you need are in Bitwarden **and work** (Atuin's did not).

## Restoring

1. Create the macOS account with the short name `laublet`, so absolute paths stay valid.
2. Sign in to the App Store (needed by `mas`).
3. Restore `~/.ssh`: folder `700`, private keys `600`.
4. Clone this repo to `~/dev/perso/dotfiles`, then copy the other personal repos next to it.
   Skip `dotfiles` and `.gitconfig-perso`: dotbot creates that link.
5. Run `./bootstrap` in a terminal. It asks for the admin password.
   An app already installed by hand makes its cask fail: move the app to the Trash and run it again.
6. Run `just link-agents` once `vaults/Research` is in place.
7. Import GPG, then copy the tokens back (`chmod 600`).
8. Run `just qmk-setup` to be able to compile the keyboard firmware.
9. Restore Atuin, Syncthing and Jellyfin as described below.
10. Log in: Tailscale, Bitwarden, `gh auth login`, Firefox, Raycast, Signal, Todoist, Obsidian.
11. Log out of macOS and back in, for the input source shortcut.

### Atuin

Recent versions use `~/.atuin/data`, not `~/.local/share/atuin`. Run `atuin info`, and put the key at the
`key path` it prints **before** `atuin login`. Then `atuin sync`.

Never run `atuin login --reset-store` to fix a key mismatch: it deletes the history on the server.

### Syncthing

Fix the folder path in `config.xml` **before** the first start if the user name changed.
Then `brew services start syncthing`. Same identity files means no new pairing with uruk.

### Jellyfin

Open Jellyfin Media Player and enter `https://jellyfin.loicaublet.fr`.

### Raycast

Import the `.rayconfig` with "Import Settings & Data". Without one: `just raycast-quicklinks`, then add
`conf/raycast/scripts` as a Script Directory and follow `conf/raycast/extensions.md`.

### Bitwarden on iPhone

To paste passwords on the Mac: Settings > Other > Allow Universal Clipboard.

## Known traps

| Symptom | Cause |
|---------|-------|
| `ssh uruk`: No route to host, only from WezTerm | System Settings > Privacy & Security > Local Network: enable WezTerm |
| WezTerm cannot find FiraCode | Font not registered: `swift scripts/mac-register-fonts.swift` |
| `command not found` right after bootstrap | Terminal opened before the install: open a new one |
| `Refusing to load formula … from untrusted tap` | `brew trust --formula <user>/<tap>/<formula>` |
| jalo: Operation not permitted at startup | Empty history file: delete `~/.jalo_history` |
