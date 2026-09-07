# Top CLI tools — modern terminal toolbox

> **Help:** `cheat top-cli-tools` · chaque outil a sa propre cheatsheet (`cheat <nom>`)

> Une sélection des meilleurs outils modernes pour le terminal. Remplacements
> directs des classiques Unix, TUIs puissants, et pépites méconnues.
> Testé sur macOS (Homebrew) et Linux.

## 🔍 Recherche & navigation

### atuin — l'historique de shell augmenté

Remplace `Ctrl+R` classique. Stocke chaque commande avec son contexte :
dossier, code de retour, durée, timestamp.

```bash
# Installation
brew install atuin

# Usage quotidien
Ctrl+R                    # recherche interactive (remplace Ctrl+R natif)
atuin search "docker"     # depuis la ligne de commande
atuin search --exit 0 "make"   # seulement les commandes réussies
atuin search --cwd ~/projets   # dans un dossier spécifique
atuin search --after "2h ago"  # les 2 dernières heures

# Mode inspect (Ctrl+O) : voir l'historique complet d'une commande,
# ses stats (durée moyenne, taux de succès) et le contexte d'exécution
```

> **Pourquoi c'est top :** Tu ne te souviens plus de la commande exacte ?
> atuin la retrouve avec le dossier, le contexte, et même la durée d'exécution.
> Le mode inspect est incroyable pour répondre à "ça avait pris combien de temps la dernière fois ?"

---

### zoxide — cd intelligent

Remplace `cd`. Apprend tes habitudes de navigation et saute directement
dans les dossiers les plus fréquents.

```bash
# Installation
brew install zoxide

# Usage
z dotfiles                # → ~/dev/perso/dotfiles (le plus fréquent)
z perso dot               # match "perso" ET "dot" dans le chemin
zi                        # mode interactif avec fzf
z -                       # retour au dossier précédent
```

> **Pourquoi c'est top :** Tu arrêtes de taper des chemins. Littéralement.
> `z dot` et t'es dans dotfiles. `z down` et t'es dans Downloads.
> Ça apprend tout seul, tu fais juste `cd` normalement.

---

### fd — find en moderne

Remplace `find`. 10× plus rapide, respecte `.gitignore`, regex et glob.

```bash
# Installation
brew install fd

# Usage
fd pattern                # cherche fichiers par pattern
fd -e py                  # tous les .py
fd -t d src               # dossiers nommés "src"
fd -H .DS_Store -x rm     # supprime tous les .DS_Store
fd --changed-within 1d    # fichiers modifiés dans les dernières 24h
fd -e ts -X prettier --write  # formate tous les .ts
```

> **Pourquoi c'est top :** `find` c'est bien, `fd` c'est mieux. Sane defaults,
> couleurs, respect du .gitignore, et tu peux exécuter des commandes sur
> les résultats directement.

---

### ripgrep (rg) — grep moderne

Remplace `grep`. Ultra-rapide, respecte `.gitignore`, cherche dans le code.

```bash
# Installation
brew install ripgrep

# Usage
rg pattern                # cherche dans tous les fichiers
rg "TODO:" --type-add 'docs:*.md' -t docs  # dans les markdowns
rg -l "class Foo"         # juste les noms de fichiers
rg "import React" -g '*.tsx'  # avec glob pattern
rg --multiline "start.*end" -U  # multiline
```

> **Pourquoi c'est top :** `rg` vs `grep`, c'est le jour et la nuit.
> Il ignore node_modules automatiquement, cherche récursivement par défaut,
> et il est significativement plus rapide.

---

### fzf — fuzzy finder universel

Le couteau suisse de la recherche floue dans le terminal.

```bash
# Installation
brew install fzf

# Usage (intégré dans le shell)
Ctrl+T                    # cherche et insère un chemin de fichier
Ctrl+F                    # cherche et cd dans un dossier

# Usage autonome
nvim $(fzf)               # cherche un fichier et l'ouvre
kill -9 $(ps aux | fzf | awk '{print $2}')  # tuer un process
git checkout $(git branch | fzf)             # changer de branche

# Avec preview
fzf --preview 'bat --color=always {}'
```

> **Pourquoi c'est top :** `Ctrl+T` pour trouver un fichier, `Ctrl+R` pour
> une commande, `Ctrl+F` pour un dossier. Combiné avec `fd` et `bat` en
> preview, c'est une interface universelle de recherche.

---

## 📄 Visualisation

### bat — cat avec syntax highlighting

```bash
# Installation
brew install bat

# Usage
bat fichier.py            # affiche avec couleurs
bat --language=json data.json
bat -A fichier            # montre les caractères spéciaux
bat --theme=Dracula
# Pipe dans un pager pour les fichiers longs :
bat fichier.md | less -R
```

> **Pourquoi c'est top :** `cat` c'est fade. `bat` c'est `cat` avec des ailes.
> Syntax highlighting, numéros de ligne, git gutter, et ça s'intègre partout
> (fzf preview, less, etc.).

---

### eza — ls moderne

```bash
# Installation
brew install eza

# Usage (aliasés en ll, lt, la)
ll                        # liste détaillée avec couleurs, icônes, git status
lt                        # vue arborescente (tree)
la                        # tout, y compris les cachés
eza --tree --level=3      # arbre sur 3 niveaux
eza --git --long           # avec infos git (branch, status)
```

> **Pourquoi c'est top :** `ls` c'est le passé. `eza` te montre les permissions
> en couleurs, le statut git, les icônes de type de fichier, et fait tree intégré.

---

### delta — git diff magnifique

```bash
# Installation
brew install git-delta

# Usage (intégré automatiquement dans git)
git diff                  # diff coloré avec syntax highlighting
git log --oneline -p      # log + diff, super lisible

# Configuration minimale dans ~/.gitconfig :
[core]
    pager = delta

[interactive]
    diffFilter = delta --color-only

[delta]
    navigate = true
    side-by-side = true   # mode côte à côte
```

> **Pourquoi c'est top :** Les diffs deviennent *lisibles*. Syntax highlighting,
> ligne de séparation, nombres de ligne, et le mode side-by-side change la vie.

---

### difftastic — diff structurel (AST)

```bash
# Installation
brew install difftastic

# Usage
git dft                   # diff AST-aware (alias configuré)
difft file1.py file2.py   # diff de deux fichiers
git dft HEAD~1            # diff avec le commit précédent
```

> **Pourquoi c'est top :** Là où `delta` montre les lignes, `difftastic`
> comprend la structure du code (AST). Il ignore les changements de
> formatage et montre les vrais changements logiques.

---

## 📊 Monitoring & inspection

### btop — tableau de bord système

```bash
# Installation
brew install btop

# Usage
btop                      # lance le dashboard complet
# Processus, CPU, mémoire, disque, réseau, GPU — tout en un TUI
# Navigation : souris, onglets, ou vi-keys
```

> **Pourquoi c'est top :** Le plus beau TUI système. Tout est là :
> CPU par core, RAM, disques, réseau, processus avec arbre. Et c'est
> compatible GPU (nvidia).

---

### procs — ps moderne

```bash
# Installation
brew install procs

# Usage
procs                     # tous les processus, colorés, lisibles
procs nginx               # filtré par keyword
procs --tree              # vue arborescente
procs --watch             # auto-refresh
```

> **Pourquoi c'est top :** `ps aux | grep ...` ? Non. `procs nginx`.
> Arbre, couleurs, tris, threads, ports réseau affichés clairement.

---

### dust — disque usage

```bash
# Installation
brew install dust

# Usage
dust                      # tout le dossier courant, trié par taille
dust ~                    # arborescence du home
dust -d 3                 # profondeur max 3
dust -x /                 # tout le système (1 filesystem)
```

> **Pourquoi c'est top :** Fini `du -sh * | sort -hr`. `dust` affiche
> un arbre visuel avec des barres proportionnelles. Tu vois d'un coup
> d'œil ce qui mange ton disque.

---

## 🛠 Édition & transformation

### sd — sed moderne

```bash
# Installation
brew install sd

# Usage
sd 'old' 'new' fichier    # find & replace dans un fichier
sd 'foo' 'bar' *.txt      # dans plusieurs fichiers
sd -p 'old' 'new' fichier # preview (dry-run) avant d'appliquer
fd -e md -x sd 'pattern' 'replacement'  # dans tous les .md
```

> **Pourquoi c'est top :** `sed` c'est puissant mais la syntaxe est
> cryptique. `sd` fait la même chose avec une syntaxe simple, du
> preview avant application, et c'est plus rapide.

---

### jq — JSON swiss army knife

```bash
# Installation
brew install jq

# Usage
cat file.json | jq '.'             # pretty-print
jq '.users[].name' file.json       # extraire des champs
jq '. | {name, email}' file.json   # projection
curl api.example.com | jq '.data'  # API → JSON filtré
jq -r '.name' file.json            # raw output (sans quotes)
```

> **Pourquoi c'est top :** Le JSON est partout (APIs, configs, logs).
> `jq` est le standard absolu pour le manipuler en CLI.

---

### sd + fd combo — find & replace de masse

```bash
# Renommer un symbole dans tout un projet
fd -e ts -x sd 'oldFunction' 'newFunction'

# Renommer des fichiers avec regex
fd -e js | while read f; do mv "$f" "${f%.js}.ts"; done
```

---

## 📦 TUIs (applications terminal)

### yazi — explorateur de fichiers TUI

```bash
# Installation
brew install yazi

# Usage
yazi                      # ouvre le navigateur de fichiers
# Navigation clavier, preview de fichiers (images, texte, archive),
# copier/coller, tabs, recherche intégrée
```

> **Pourquoi c'est top :** Le meilleur file manager TUI moderne.
> Preview d'images (avec kitty/wezterm/ghostty), syntax highlighting,
> tabs, et intégration avec fd/fzf/zoxide.

---

### zellij — multiplexeur de terminal

```bash
# Installation
brew install zellij

# Usage
zellij                    # lance une session
zellij attach -c work     # attache ou crée la session "work"
zellij attach --index 0   # attache la première session

# Raccourcis (layout Wezterm-like)
Cmd+D                     # split vertical
Cmd+Shift+D               # split horizontal
Ctrl+arrows               # navigation entre les panneaux
```

> **Pourquoi c'est top :** tmux en plus accessible, avec des layouts,
> des plugins, et un mode "locked" pour éviter les touches fantômes.
> Idéal pour du dev sur serveur ou en lab Ghostty+Zellij.

---

### gitui — client git TUI

```bash
# Installation
brew install gitui

# Usage
gitui                     # lance l'interface git TUI
# Stages, commits, branches, diffs, stash — tout au clavier.
# Plus rapide et plus intuitif que magit si t'es pas dans nvim.
```

> **Pourquoi c'est top :** Un git TUI standalone. Parfait quand t'es
> dans Cursor/VS Code ou que tu veux pas lancer nvim juste pour un commit.

---

### lazydocker — Docker TUI

```bash
# Installation
brew install lazydocker

# Usage
lazydocker                # ouvre le dashboard Docker
# Logs, stats, exec, restart, rebuild — tout au clavier.
```

> **Pourquoi c'est top :** Fini les `docker ps`, `docker logs -f`,
> `docker stats` dans 3 terminaux différents. Tout dans une seule
> interface clavier.

---

### hyperfine — benchmarking

```bash
# Installation
brew install hyperfine

# Usage
hyperfine 'npm run build'           # benchmark un build
hyperfine 'command-a' 'command-b' --warmup 3  # comparer deux commandes
hyperfine 'cmd' --export-markdown result.md    # exporter en markdown
```

> **Pourquoi c'est top :** Tu veux savoir si `npm run build` a vraiment
> 2× plus lent depuis la dernière version ? `hyperfine` te donne la
> réponse avec stats et intervalles de confiance.

---

## ⚙️ Gestion de dev environment

### mise — version manager universel

```bash
# Installation
brew install mise

# Usage
mise use node@22          # installe et active Node 22 dans le projet
mise use --global python@3.12  # en global
mise ls                   # voir les versions installées
mise install              # installer les versions depuis .mise.toml
mise exec node -- node -v # exécuter avec une version spécifique
```

> **Pourquoi c'est top :** Un seul outil pour Node, Python, Ruby, Go,
> Java, Rust, Terraform, etc. Plus besoin de nvm/pyenv/rbenv/gvm...
> Et ça gère aussi les variables d'environnement par projet.

---

### just — task runner

```bash
# Installation
brew install just

# Usage
just                      # liste les recettes disponibles
just build                # exécute la recette "build"
just test api             # exécute "test" avec l'argument "api"

# Exemple de Justfile :
build:
    npm run build

test filter="":
    npx jest --filter {{filter}}
```

> **Pourquoi c'est top :** Make sans la complexité. Un Justfile
> lisible, des commandes documentées, des arguments typés. Le
> remplacement moderne de `make` pour les tâches de projet.

---

### starship — prompt personnalisable

```bash
# Installation
brew install starship

# Usage (ajouter dans .zshrc)
eval "$(starship init zsh)"

# Configuration dans ~/.config/starship.toml
# Montre : branche git, version node/python/rust, durée de la dernière commande
```

> **Pourquoi c'est top :** Un prompt riche et rapide. Il te montre
> la version de Node/Python/Rust que tu utilises, le statut git,
> la durée de la dernière commande, et il est compatible avec tous
> les shells.

---

## 🧰 Pépites additionnelles

| Outil | Installation | Pourquoi c'est top |
|-------|-------------|-------------------|
| **ouch** | `brew install ouch` | `ouch d archive.tar.gz` → décompresse *tout* (zip, tar, rar, 7z, …). Fini de chercher la bonne commande. |
| **tokei** | `brew install tokei` | Compte les lignes de code. `tokei` → langage par langage, rapide, respecte .gitignore. |
| **glow** | `brew install glow` | Affiche du markdown dans le terminal. `glow README.md` → rendu magnifique. |
| **fx** | `brew install fx` | Explorateur JSON interactif. `cat data.json \| fx` → browse, search, edit en TUI. |
| **mprocs** | `brew install mprocs` | Lance plusieurs commandes dans un TUI avec des onglets. `mprocs "npm run dev" "npm run test -- --watch"` |
| **ast-grep** | `brew install ast-grep` | Cherche du code par structure AST (pattern CSS-like). `sg-pick 'console.log($$$)'` |

---

## Résumé — les 10 que j'installe en premier

| # | Outil | Remplace | En une phrase |
|---|-------|----------|--------------|
| 1 | **atuin** | `Ctrl+R` | L'historique avec contexte — tu ne chercheras plus jamais une commande |
| 2 | **zoxide** | `cd` | Saute dans le bon dossier sans y penser |
| 3 | **fd** | `find` | Cherche des fichiers, vite et bien |
| 4 | **ripgrep** | `grep` | Cherche dans le code à la vitesse de l'éclair |
| 5 | **bat** | `cat` | `cat` en couleur et en mieux |
| 6 | **eza** | `ls` | `ls` avec git status, icônes, arbre |
| 7 | **delta** | `diff` | Les diffs deviennent beaux et lisibles |
| 8 | **fzf** | — | Le swiss army knife de la recherche floue |
| 9 | **mise** | nvm/pyenv/rbenv/… | Un seul outil pour tous les langages |
| 10 | **starship** | — | Le prompt le plus informatif et joli |

---

## Liens

- Tous les outils documentés en détail : `cheat <nom>` ou [index.md](index.md)
- Installation : `brew install <nom>` (macOS) · `apt/apt-get` ou binaire (Linux)
- Ces cheatsheets : https://github.com/laublet/dotfiles/tree/master/cheatsheets
