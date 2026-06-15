# Keenan's Neovim Setup

## Overview & Ethos

This is a personal, from-scratch Neovim configuration built on [lazy.nvim](https://github.com/folke/lazy.nvim). The
goals are:

- **Minimal but complete** — enough LSP, completion, formatting, git, and fuzzy-finding to be a full daily-driver IDE
  for C/C++, Java, Lua, and JavaScript, without dragging in a giant distro (LazyVim, NvChad, etc.).
- **Keyboard-first** — almost everything is reachable from the home row via `<leader>` (Space). `which-key` is used
  to keep the leader namespace discoverable instead of memorized.
- **AI-assisted, not AI-dependent** — CodeCompanion (Claude Code + local Ollama models) and Minuet (local
  Ollama completion) are wired in as accelerants, but every plugin here is useful with them turned off.
- **Self-documenting** — this README is the source of truth for *why* something is configured a certain way. When
  you change a keybind or swap a plugin, update the relevant component section below (especially its **Notes**)
  so the next pass through this config has context instead of archaeology.

Each plugin lives in its own file under `lua/keenan/plugins/<name>.lua` and is loaded automatically by
`lua/keenan/lazy.lua` via `{ import = "keenan.plugins" }`. Core (non-plugin) settings live in:

- `lua/keenan/remap.lua` — leader key + global keymaps
- `lua/keenan/config.lua` — core editor options (indentation, spelling, etc.)
- `lua/keenan/lazy.lua` — lazy.nvim bootstrap + plugin spec loader

---

## Setup Instructions

### 1. Prerequisites

Install these on the host machine before opening Neovim:

| Tool | Why |
| --- | --- |
| **Neovim >= 0.10** (0.11+ recommended) | Native `vim.lsp.config`/`vim.lsp.enable` API used in `lsp.lua` |
| **git** | Plugin installs, fugitive, gitsigns, telescope `git_files` |
| **A C compiler (gcc/clang) + make** | Building `nvim-treesitter` parsers and some plugin deps |
| **ripgrep** (`rg`) and **fd** | Telescope live/grep and file finding |
| **A Nerd Font** | Icons in lualine / nvim-web-devicons / telescope |
| **clangd** (or let Mason install it) | C/C++ LSP |
| **JDK 17** (or let `nvim-java` auto-install it) | Java development |
| **Node.js** | Required by `prettier` and several Mason-installed tools |

### 2. Clone the config

```sh
git clone <this-repo-url> ~/.config/nvim
```

### 3. First launch

```sh
nvim
```

On first launch:

- `lazy.nvim` bootstraps itself and installs every plugin from `lazy-lock.json` (pinned versions — keeps your
  new machine identical to the one this was pushed from).
- `nvim-treesitter` runs `:TSUpdate` and installs the configured parsers (c, lua, vim, vimdoc, query, java,
  javascript, markdown, markdown_inline).
- `mason.nvim` installs `clangd`, `ast-grep`, `stylua`, `clang-format`, and `prettier` automatically
  (see `lsp.lua`).
- `nvim-java` will install its own JDK 17, jdtls, Lombok, java-test, java-debug-adapter, and spring-boot-tools
  the first time you open a `.java` file (see `java.lua`).

### 4. Environment variables / external services

- **CodeCompanion (Claude Code adapter)** — export `CLAUDE_CODE_OAUTH_TOKEN` in your shell profile. Without it,
  `<leader>cc` / `<leader>ca` chat will fail to authenticate.
- **Ollama (local models)** — install [Ollama](https://ollama.com) and pull the model used by Minuet and
  CodeCompanion's background/inline adapters:

  ```sh
  ollama pull qwen2.5-coder:7b
  ```

  Make sure the Ollama server is running (`ollama serve` or the desktop app) before relying on
  `<leader>mt` ghost-text completion or CodeCompanion's `ollama`-backed interactions.

### 5. Sanity check

Run `:checkhealth` and `:Lazy` to confirm everything installed cleanly, then `:Mason` to confirm
clangd/ast-grep/stylua/clang-format/prettier show as installed.

---

## Keybind Reference

`<leader>` is **Space**. Ordered roughly by how often you'll reach for each group.

### Normal Mode

| Keybind | Action | Component |
| --- | --- | --- |
| `<leader>j` | Harpoon: add file | Harpoon |
| `<leader>f` | Harpoon: toggle quick menu | Harpoon |
| `<leader>1`..`<leader>5` | Harpoon: jump to file 1-5 | Harpoon |
| `<leader>cc` | Toggle CodeCompanion chat | CodeCompanion |
| `<leader>ca` | CodeCompanion actions menu | CodeCompanion |
| `<leader>cn` | Open a new CodeCompanion chat | CodeCompanion |
| `<leader>ci` | CodeCompanion inline prompt | CodeCompanion |
| `<leader>tf` | Telescope: find files | Telescope |
| `<leader>gf` | Telescope: find git-tracked files | Telescope |
| `<leader>df` | Telescope: grep for a string (prompted) | Telescope |
| `gd` | Go to definition | LSP |
| `gD` | Go to declaration | LSP |
| `gi` | Go to implementation | LSP |
| `go` | Go to type definition | LSP |
| `gr` | Go to references | LSP |
| `gs` | Signature help | LSP |
| `K` | Hover docs | LSP |
| `<leader>e` | Show line diagnostics (float) | LSP |
| `<F2>` | Rename symbol | LSP |
| `<F3>` | Format buffer (LSP) | LSP |
| `<F4>` | Code action | LSP |
| `<leader>cf` | Format buffer (conform) | Conform |
| `<leader>y` | Yank to system clipboard | Core (remap) |
| `<leader>p` | Paste from system clipboard | Core (remap) |
| `<leader>G` | Git status (Fugitive) | Fugitive |
| `]h` / `[h` | Next / previous git hunk | Gitsigns |
| `<leader>hs` | Stage hunk | Gitsigns |
| `<leader>hr` | Reset hunk | Gitsigns |
| `<leader>hp` | Preview hunk | Gitsigns |
| `<leader>hb` | Blame line | Gitsigns |
| `<leader>hd` | Diff this | Gitsigns |
| `<leader>u` | Toggle Undotree | Undotree |
| `<leader>mt` | Toggle Minuet ghost-text autocomplete | Minuet |
| `<leader>o` | Open netrw file explorer | Core (remap) |
| `<C-j>` | Page down | Core (remap) |
| `<C-k>` | Page up | Core (remap) |
| `<C-\>` | Toggle floating terminal | Toggleterm |

### Insert Mode

| Keybind | Action | Component |
| --- | --- | --- |
| `jk` / `kj` | Escape to Normal mode | Core (remap) |
| `<C-j>` | Confirm completion selection | LSP (cmp) |
| `<C-h>` / `<C-l>` | Next / previous completion item | LSP (cmp) |
| `<Tab>` / `<S-Tab>` | Next / previous item (or fallback) | LSP (cmp) |
| `<C-k>` | Accept full Minuet suggestion | Minuet |
| `<C-g>` | Accept one line of Minuet suggestion | Minuet |
| `<C-]>` | Dismiss Minuet suggestion | Minuet |
| `<C-\>` | Toggle floating terminal | Toggleterm |

### Visual Mode

| Keybind | Action | Component |
| --- | --- | --- |
| `<leader>y` | Yank selection to system clipboard | Core (remap) |
| `<leader>p` | Replace selection with system clipboard contents | Core (remap) |
| `<leader>cc` | Toggle CodeCompanion chat | CodeCompanion |
| `<leader>ca` | CodeCompanion actions menu | CodeCompanion |
| `<leader>ci` | CodeCompanion inline prompt | CodeCompanion |
| `<leader>cx` | Add selection to CodeCompanion chat context | CodeCompanion |
| `<leader>cf` | Format selection (conform) | Conform |
| `<F3>` | Format selection (LSP) | LSP |

### Terminal Mode

| Keybind | Action | Component |
| --- | --- | --- |
| `<C-\>` | Toggle floating terminal | Toggleterm |

---

## Components

### lazy.nvim
**File:** `lua/keenan/lazy.lua`

Plugin manager. Bootstraps itself by cloning from GitHub if not present, then loads every spec under
`lua/keenan/plugins/`. Plugin versions are pinned in `lazy-lock.json` — commit that file whenever you
intentionally update plugins (`:Lazy update`) so other machines stay in sync.

**Keybinds:** none directly (see `:Lazy` for the UI).

**Notes:**
-

### CodeCompanion
**File:** `lua/keenan/plugins/codecompanion.lua`

AI chat/inline-assist plugin. Chat uses the `claude_code` ACP adapter (Claude Code CLI, authenticated via
`CLAUDE_CODE_OAUTH_TOKEN`); background and inline interactions use a local Ollama model
(`qwen2.5-coder:7b`). The chat window opens as a vertical split at 30% width.

**Keybinds:**
- `<leader>ca` (n, v) — open actions menu
- `<leader>cc` (n, v) — toggle chat
- `<leader>cn` (n, v) — new chat
- `<leader>cx` (v) — add visual selection to chat context
- `<leader>ci` (n, v) — inline prompt

**Notes:**
-

### Colorscheme (nightfox)
**File:** `lua/keenan/plugins/colorscheme.lua`

Sets up [nightfox.nvim](https://github.com/EdenEast/nightfox.nvim) with a transparent background and applies
the `nightfox` colorscheme on startup. Also the theme lualine uses.

**Keybinds:** none.

**Notes:**
-

### Conform
**File:** `lua/keenan/plugins/conform.lua`

Formatter runner. Formats on save (falling back to LSP formatting if no formatter is configured for the
filetype) with a 500ms timeout. Current formatters: `stylua` (Lua), `prettier` (JavaScript),
`clang-format` (C).

**Keybinds:**
- `<leader>cf` (n, v) — format buffer/selection

**Notes:**
-

### Fugitive
**File:** `lua/keenan/plugins/fugitive.lua`

Git porcelain inside Neovim (`:G`, `:Gdiff`, `:Gblame`, etc.).

**Keybinds:**
- `<leader>G` (n) — open `:Git` status window

**Notes:**
-

### Gitsigns
**File:** `lua/keenan/plugins/gitsigns.lua`

Gutter signs for added/changed/removed lines, plus hunk-level staging, resetting, previewing, blame, and
diff — all buffer-local, set on attach.

**Keybinds:**
- `]h` / `[h` (n) — next / previous hunk
- `<leader>hs` (n) — stage hunk
- `<leader>hr` (n) — reset hunk
- `<leader>hp` (n) — preview hunk
- `<leader>hb` (n) — blame line
- `<leader>hd` (n) — diff this

**Notes:**
-

### Harpoon
**File:** `lua/keenan/plugins/harpoon.lua`

Fast file bookmarking/switching (ThePrimeagen's harpoon, v1 API). `<leader>j` and `<leader>f` were chosen
deliberately: on a standard QWERTY layout `f` and `j` sit under your index fingers on the home row, so the
two most-used harpoon actions (add file, open menu) are a single reach with no modifier-finger gymnastics.
Both are also now collision-free — no other `<leader>j*` or `<leader>f*` mapping exists, so neither waits on
`timeoutlen` before firing.

**Keybinds:**
- `<leader>j` (n) — add current file to harpoon list
- `<leader>f` (n) — toggle harpoon quick menu
- `<leader>1` .. `<leader>5` (n) — jump to harpoon file 1-5

**Notes:**
-

### Java (nvim-java)
**File:** `lua/keenan/plugins/java.lua`

Full Java toolchain: jdtls (v1.43.0), Lombok, java-test, java-debug-adapter, and spring-boot-tools, with
JDK 17 auto-installed. Logs to `nvim-java.log` in Neovim's state directory.

**Keybinds:** none beyond the shared LSP keybinds (jdtls is enabled via `lsp.lua`).

**Notes:**
-

### LSP (nvim-lspconfig + Mason + nvim-cmp)
**File:** `lua/keenan/plugins/lsp.lua`

Core language server + completion stack:

- Enables `clangd`, `ast-grep`, and `jdtls` via the native `vim.lsp.config`/`vim.lsp.enable` API.
- `mason-lspconfig` ensures `clangd` is installed; `mason-registry` bootstraps `ast-grep`, `stylua`,
  `clang-format`, and `prettier` on first launch. (jdtls/JDK are managed separately by `nvim-java`.)
- `nvim-cmp` provides completion from the LSP, wired into `nvim-autopairs`.
- `signcolumn` is always reserved (`yes`) to avoid layout shift from diagnostics/gitsigns.

**Keybinds (set on `LspAttach`, buffer-local):**
- `K` — hover docs
- `gd` / `gD` / `gi` / `go` / `gr` / `gs` — definition / declaration / implementation / type definition /
  references / signature help
- `<F2>` — rename
- `<F3>` (n, x) — format buffer (async, LSP)
- `<F4>` — code action
- `<leader>e` — show diagnostics for the current line in a floating window

**Completion (insert/select mode):**
- `<C-j>` — confirm
- `<C-h>` / `<C-l>` — next / previous item
- `<Tab>` / `<S-Tab>` — next / previous item, or fallback if menu closed

**Notes:**
-

### Lualine
**File:** `lua/keenan/plugins/lualine.lua`

Statusline, themed to match `nightfox`. Requires `nvim-web-devicons` (and a Nerd Font) for icons.

**Keybinds:** none.

**Notes:**
-

### Minuet
**File:** `lua/keenan/plugins/minuet.lua`

Local AI ghost-text completion via Ollama (`qwen2.5-coder:7b`, OpenAI-FIM-compatible endpoint at
`localhost:11434`). Auto-triggers in all filetypes except Telescope/CodeCompanion buffers.

**Keybinds:**
- `<leader>mt` (n) — toggle ghost-text autocomplete on/off
- `<C-k>` (i) — accept full suggestion
- `<C-g>` (i) — accept one line
- `<C-]>` (i) — dismiss suggestion

**Notes:**
-

### Render Markdown
**File:** `lua/keenan/plugins/render-markdown.lua`

Renders markdown (headings, lists, code blocks, etc.) inline for both regular `markdown` buffers and
CodeCompanion chat buffers.

**Keybinds:** none.

**Notes:**
-

### Telescope
**File:** `lua/keenan/plugins/telescope.lua`

Fuzzy finder for files, git files, and grep search. Requires `ripgrep`/`fd` on `$PATH`.

**Keybinds:**
- `<leader>tf` (n) — [T]elescope [F]ind files
- `<leader>gf` (n) — find git-tracked files
- `<leader>df` (n) — grep for a prompted string

**Notes:**
- `<leader>gf` and `<leader>df` weren't moved under the new `<leader>t*` group — only `find_files` was
  renamed per request. Consider `<leader>tg` / `<leader>td` for consistency in a future pass if desired.

### Toggleterm
**File:** `lua/keenan/plugins/toggleterm.lua`

Floating terminal toggle.

**Keybinds:**
- `<C-\>` (n, i, t) — toggle floating terminal

**Notes:**
-

### Treesitter
**File:** `lua/keenan/plugins/treesitter.lua`

Syntax highlighting + indentation via Treesitter. Installs parsers for c, lua, vim, vimdoc, query, java,
javascript, markdown, and markdown_inline, and enables highlighting/indent on any filetype with an
available parser.

**Keybinds:** none.

**Notes:**
-

### Undotree
**File:** `lua/keenan/plugins/undotree.lua`

Visual undo history browser.

**Keybinds:**
- `<leader>u` (n) — toggle Undotree window

**Notes:**
-

### Which-key
**File:** `lua/keenan/plugins/which-key.lua`

Shows available `<leader>` keybinds in a popup. Defines group labels for `<leader>c` (CodeCompanion),
`<leader>h` (Git Hunk), `<leader>m` (Minuet), and `<leader>t` (Telescope).

**Keybinds:** none directly — triggers automatically on `<leader>` (after `VeryLazy`).

**Notes:**
-

---

## Core Settings

### Remap (`lua/keenan/remap.lua`)
- Sets `<leader>` to Space.
- `jk` / `kj` → Escape (insert mode).
- `<C-j>` / `<C-k>` → Page down / up (normal mode).
- `<leader>o` → open netrw (`:Ex`). Moved off `<leader>jm` so it no longer shares a prefix with
  `<leader>j` (harpoon add file).
- `<leader>y` / `<leader>p` (n, v) → yank to / paste from the **system clipboard** (`"+` register).

#### Clipboard: how it works here

`vim.opt.clipboard = "unnamedplus"` was deliberately **not** set. That option would make the unnamed
register (`""`) and the system clipboard (`"+`) the *same* register — every plain `y`/`d`/`p` would then
read/write your OS clipboard, overwriting it on every delete.

Instead, `<leader>y` / `<leader>p` are thin wrappers around `"+y` / `"+p`, so:

- `y`, `d`, `c`, `p`, etc. continue to use vim's internal unnamed register, exactly as before — unaffected.
- `<leader>y` / `<leader>p` are a faster alias for what you were already typing manually (`"+y`, `"+p`).
- Your insert-mode `Ctrl-V` paste is handled entirely by your terminal emulator (it sends the clipboard
  contents as literal keystrokes) — it doesn't go through a Neovim register or the `clipboard` option at
  all, so it keeps working exactly as it does today, regardless of these settings.

In short: the two "clipboards" stay separate, as requested — this just shortens the manual `"+y`/`"+p`
you were already doing.

### Config (`lua/keenan/config.lua`)
- 4-space indentation (`expandtab`, `shiftwidth=4`, `softtabstop=4`, `tabstop=4`), `autoindent` +
  `smartindent`.
- `number` + `relativenumber` — hybrid line numbers (absolute on the current line, relative elsewhere).
- Spellcheck enabled globally (`set spell`).

**Notes:**
-

### Formatting (`.stylua.toml`)

A basic [stylua](https://github.com/JohnnyMorganz/StyLua) config at the repo root, used by `conform.nvim`
when formatting Lua files (`<leader>cf` / format-on-save):

- `column_width = 120`
- `indent_type = "Spaces"`, `indent_width = 4` (matches `config.lua`'s editor settings)
- `quote_style = "AutoPreferDouble"` (matches the existing double-quote style in this config)

Intentionally minimal — expand as preferences solidify.
