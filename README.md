# nvim

Neovim 0.12+ configuration managed with lazy.nvim.
Includes LSP, completion, snippets, Telescope, Git tools and debugging.
Supports PHP/Laravel, Blade, Vue, JavaScript/TypeScript, Go and more.

![Neovim with the custom colorscheme](docs/screenshot.png)

## Setup

- Place this configuration in ~/.config/nvim and start Neovim.
- Git is required to bootstrap lazy.nvim.
- Plugins and configured Mason tools are installed automatically.
- telescope-fzf-native is built with make, so a C compiler is needed.
- Telescope uses ripgrep for grep and fd for the all-files picker.
- Install Biome or Prettier in your project's node_modules to format web files.

## Usage

- Leader key: Space.
- :Lazy manages plugins. :Mason manages development tools.
- :Format or Space + F formats the current buffer manually.
- Automatic formatting on save is disabled.
- Blade formatting uses two-space indentation.
- Completion works in insert mode and the command line.

## Plugins

### Interface

- [colorbuddy.nvim](https://github.com/tjdevries/colorbuddy.nvim) - gruvbuddy colorscheme with a custom cool palette and a transparent background.
- [bufferline.nvim](https://github.com/akinsho/bufferline.nvim) - buffer tabs. H and L switch buffers, Alt + h and Alt + l move them.
- [scope.nvim](https://github.com/tiagovla/scope.nvim) - each tab page keeps its own buffer list.
- [zen-mode.nvim](https://github.com/folke/zen-mode.nvim) - distraction-free editing with Space + z.

### Navigation

- [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) with fzf-native and ui-select - fuzzy pickers.
  - Ctrl + p finds files, hidden ones included, and respects .gitignore. Ctrl + a also finds ignored files, except node_modules and vendor.
  - Space + gg greps the project, Space + gs greps the word under the cursor, Space + G greps for typed text.
  - Space + gb switches to a git branch and pulls it. Space + H searches help.
- [oil.nvim](https://github.com/stevearc/oil.nvim) - edit directories like buffers. Space + e opens the current file's directory, Space + E the working directory.
- [harpoon](https://github.com/ThePrimeagen/harpoon) - Space + a marks a file, m opens the list, Space + 1-5 jumps to a mark.
- [buffer_manager.nvim](https://github.com/j-morano/buffer_manager.nvim) - M opens the buffer list, Space + b opens it with search.
- [bufjump.nvim](https://github.com/kwkarlwang/bufjump.nvim) - Alt + o and Alt + i jump to the previous and next buffer in the jump list.
- [close-buffers.nvim](https://github.com/kazhala/close-buffers.nvim) - Space + dd closes the buffer, Space + df closes it even with unsaved changes, Space + do closes the others, Space + da closes all.
- [smart-splits.nvim](https://github.com/mrjones2014/smart-splits.nvim) - Ctrl + h/j/k/l moves between splits, Ctrl + arrows resize them, Ctrl + w h/j/k/l swaps buffers.
- [outline.nvim](https://github.com/hedyhli/outline.nvim) - symbol tree with :Outline.

### Code

- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) with [mason.nvim](https://github.com/williamboman/mason.nvim), mason-lspconfig and mason-tool-installer - language servers and tools, installed automatically.
  - Servers: intelephense, vue_ls, vtsls, biome, tailwindcss, gopls, lua_ls, pyright, clangd, bashls, jsonls, yamlls, taplo and sqlls.
  - [SchemaStore.nvim](https://github.com/b0o/SchemaStore.nvim) provides JSON schemas.
  - gd goes to the definition, gr lists references, K shows hover, gl shows diagnostics, [d and ]d jump between them, Space + c runs a code action.
- [nvim-cmp](https://github.com/hrsh7th/nvim-cmp) - completion from LSP, snippets, paths, buffers and the command line, with lspkind icons and Tailwind colors.
- [LuaSnip](https://github.com/L3MON4D3/LuaSnip) - snippets in snipmate format from lua/custom/snippets/.
- [lsp_signature.nvim](https://github.com/ray-x/lsp_signature.nvim) - function signatures while typing arguments.
- [conform.nvim](https://github.com/stevearc/conform.nvim) - manual formatting with Biome or Prettier, stylua, blade-formatter and taplo.
- [nvim-lint](https://github.com/mfussenegger/nvim-lint) - hadolint for Dockerfiles.
- [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) - highlighting and folding, with extra queries for Blade and PHP.
- [Comment.nvim](https://github.com/numToStr/Comment.nvim) with nvim-ts-context-commentstring - comments that follow the embedded language, for example in Vue files.
- [nvim-surround](https://github.com/kylechui/nvim-surround) - add, change and delete surrounding pairs.
- [nvim-spectre](https://github.com/nvim-pack/nvim-spectre) - search and replace. Space + S opens it, Space + sw searches the word or selection, Space + sf searches in the current file.
- [nvim-dap](https://github.com/mfussenegger/nvim-dap) - Go debugging with delve through the :Dap commands.

### Git

- [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) - change markers in the sign column. ]h and [h jump between hunks, Space + i previews a hunk.
- [neogit](https://github.com/NeogitOrg/neogit) with [diffview.nvim](https://github.com/sindrets/diffview.nvim) - Git interface with :Neogit.
- [codediff.nvim](https://github.com/esmuellert/codediff.nvim) - side-by-side diff with Space + C.

### Databases

- [vim-dadbod](https://github.com/tpope/vim-dadbod) with vim-dadbod-ui and vim-dadbod-completion - database client and SQL completion. Space + D opens it in a new tab, Space + \ toggles the sidebar.

Disabled in the configuration: gruvbox.nvim, neoscroll.nvim and render-markdown.nvim.

## Configuration

- plugin/: editor options and key mappings.
- lua/custom/plugins/: plugin and language server settings.
- lua/custom/autoformat.lua: manual formatter settings.
- after/ftplugin/: filetype-specific settings.
- lazy-lock.json: pinned plugin versions.
