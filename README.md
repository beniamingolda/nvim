# Neovim Configuration - Shortcuts & Keymaps

This README contains all the custom keymaps and shortcuts configured in this Neovim setup.

## Leader Key
- **Leader Key**: `<space>` (default)

---

## 🔍 Telescope (File Search & Navigation)

| Shortcut | Mode | Description |
|----------|------|-------------|
| `<leader>ff` | Normal | Find files |
| `<leader>fg` | Normal | Live grep (search in files) |
| `<leader>fb` | Normal | Find buffers |
| `<leader>fh` | Normal | Find help tags |
| `<leader>gs` | Normal | Git status |
| `<leader>fp` | Normal | Resume previous search |
| `<leader>fd` | Normal | Find files in current directory |
| `<leader>fi` | Normal | Live grep in current directory |

---

## 🌲 Neo-Tree (File Explorer)

| Shortcut | Mode | Description |
|----------|------|-------------|
| `<leader>e` | Normal | Toggle Neo-tree |
| `<leader>o` | Normal | Reveal current file in Neo-tree |

### Neo-Tree Window Mappings
When in Neo-tree window:
| Shortcut | Description |
|----------|-------------|
| `<leader>fd` | Find files in selected directory |
| `<leader>fi` | Live grep in selected directory |

---

## 🧠 LSP (Language Server Protocol)

| Shortcut | Mode | Description |
|----------|------|-------------|
| `K` | Normal | Show signature help |
| `<C-k>` | Insert | Show signature help |
| `L` | Normal | Show hover information |
| `<C-l>` | Insert | Show hover information |
| `<leader>gd` | Normal | Go to definition |
| `<leader>gr` | Normal | Go to references |
| `<leader>gi` | Normal | Go to implementation |
| `<leader>ca` | Normal | Code actions |
| `<leader>co` | Normal | Organize imports (ESLint) |
| `<leader>rn` | Normal | Rename symbol |
| `[d` | Normal | Previous diagnostic |
| `]d` | Normal | Next diagnostic |
| `<leader>d` | Normal | Show line diagnostics |

---

## 📋 Completion (nvim-cmp)

| Shortcut | Mode | Description |
|----------|------|-------------|
| `<C-b>` | Insert | Scroll docs up |
| `<C-f>` | Insert | Scroll docs down |
| `<C-Space>` | Insert | Trigger completion |
| `<C-e>` | Insert | Abort completion |
| `<CR>` | Insert | Confirm selection |
| `<Tab>` | Insert | Confirm selection |

---

## 🔧 Trouble (Diagnostics & Lists)

| Shortcut | Mode | Description |
|----------|------|-------------|
| `<leader>xx` | Normal | Toggle diagnostics |
| `<leader>xX` | Normal | Toggle buffer diagnostics |
| `<leader>cs` | Normal | Toggle symbols |
| `<leader>cl` | Normal | Toggle LSP definitions/references |
| `<leader>xL` | Normal | Toggle location list |
| `<leader>xQ` | Normal | Toggle quickfix list |

---

## 📝 TODO Comments

| Shortcut | Mode | Description |
|----------|------|-------------|
| `<leader>tq` | Normal | Todo quickfix list |
| `<leader>tt` | Normal | Search todos with Telescope |

---

## 🔀 Git Integration

### Gitsigns
| Shortcut | Mode | Description |
|----------|------|-------------|
| `]c` | Normal | Next git hunk |
| `[c` | Normal | Previous git hunk |
| `<leader>gp` | Normal | Preview hunk |
| `<leader>gb` | Normal | Git blame |
| `<leader>gf` | Normal | Git diff this |
| `<leader>re` | Normal | Reset hunk |

### Diffview
| Shortcut | Mode | Description |
|----------|------|-------------|
| `<leader>do` | Normal | Toggle Diffview |
| `<leader>df` | Normal | Toggle Diffview file history |

---

## 🤖 GitHub Copilot

| Shortcut | Mode | Description |
|----------|------|-------------|
| `<leader>cc` | Normal/Visual | Toggle Copilot Chat |
| `<leader>cs` | Normal | Stop Copilot Chat |
| `<leader>cr` | Normal | Reset Copilot Chat |
| `<leader>ce` | Visual | Explain selected code |
| `<leader>cf` | Visual | Fix selected code |
| `<leader>co` | Visual | Optimize selected code |
| `<leader>ct` | Visual | Generate tests for selected code |
| `<leader>cd` | Visual | Add documentation for selected code |

---

## 📚 Additional Plugins

### Auto-formatting (Conform)
- Automatically formats on save
- Supports Lua (stylua), JavaScript/TypeScript (prettier, eslint)

### Smooth Scrolling (Neoscroll)
- Enhanced smooth scrolling with duration multiplier: 0.8

### Auto-pairs
- Automatic bracket, quote, and parentheses pairing

### Satellite
- Enhanced scrollbar with marks and diagnostics

---

## 🎨 Theme
- **Catppuccin** - Modern and elegant colorscheme

---

## 📋 Quick Reference Card

### Most Used Shortcuts
```
File Operations:
  <leader>ff - Find files
  <leader>fg - Search in files
  <leader>e  - Toggle file explorer

LSP:
  K  - Signature help
  L  - Hover info
  <leader>gd - Go to definition
  <leader>ca - Code actions

Git:
  <leader>gs - Git status
  <leader>gp - Preview hunk
  ]c/[c - Next/prev hunk

Copilot:
  <leader>cc - Toggle chat
  <leader>ce - Explain code (visual)
```

---

## 💡 Tips

1. **Leader key** is `<space>` - press space and then the key combination
2. Most shortcuts work in **Normal mode** unless specified otherwise
3. **Visual mode** shortcuts work when you have text selected
4. Use `<leader>fh` to search through Neovim's help documentation
5. The configuration uses lazy loading for better startup performance

---

*This configuration uses [lazy.nvim](https://github.com/folke/lazy.nvim) as the plugin manager.*
