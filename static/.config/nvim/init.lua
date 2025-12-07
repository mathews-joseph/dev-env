-- vim: sts=2 sw=2 et foldmethod=marker foldlevel=0

-- Note: In normal mode, use `za` to toggle (open/close) folds.
-- Check `:h :fold` for more information.

-- [ Plugins ] {{{

local plugins = {
  { src = "https://github.com/rose-pine/neovim", name = "rose-pine" },
  { src = "https://github.com/neovim/nvim-lspconfig" },
  { src = "https://github.com/ibhagwan/fzf-lua" },
  { src = "https://github.com/lewis6991/gitsigns.nvim" },
  { src = "https://github.com/nvim-tree/nvim-tree.lua" },
}

vim.pack.add(plugins)

-- }}}

-- [ Basics ] {{{

-- [[ Leader key ]]
vim.g.mapleader = vim.keycode("<Space>")
vim.g.maplocalleader = vim.keycode("<Space>")

-- [[ Colorscheme ]]
require("rose-pine").setup({ styles = { transparency = true } })
vim.cmd.colorscheme("rose-pine-moon")

-- [[ Miscellaneous ]]
-- Set color column
vim.opt.colorcolumn = { 50, 72, 80, 120 }
vim.opt.cursorline = true
vim.opt.exrc = true  -- Any `.nvim.lua` found in the cwd will be run
vim.opt.jumpoptions = "stack"
vim.opt.mouse = "a"
vim.opt.number = true
vim.opt.scrolloff = 5
vim.opt.signcolumn = "yes"
vim.opt.swapfile = false
vim.opt.termguicolors = true
vim.opt.undofile = true  -- Saves to `:echo stdpath("state")`
vim.opt.wildignorecase = true
vim.opt.winborder = "single"
vim.opt.wrap = true
vim.diagnostic.config({ virtual_lines = { current_line = true } })
vim.g.loaded_netrw = 1  -- Disable autoload portions of netrw
vim.g.loaded_netrwPlugin = 1  -- Disable netrw plugin
vim.g.markdown_folding = true
vim.keymap.set("n", "<Leader>,", ":e $MYVIMRC<CR>", {})
vim.keymap.set({ "n", "v", "x" }, "<Leader>y", '"*y', {})

-- [[ Autocomplete ]]
vim.opt.autocomplete = true
-- Workaround bug where "o" and "t" can't be used together
-- Ref: <http://github.com/neovim/neovim/issues/35470>
vim.opt.complete = { ".", "w", "b", "u", "o" }
vim.opt.completeopt = { "fuzzy", "menuone", "noselect", "popup" }

-- [[ Folds ]]
vim.opt.foldmethod = "indent"
vim.opt.foldlevel = 99

-- [[ Hidden characters ]]
vim.opt.list = true  -- Show hidden characters
vim.opt.listchars = {
  tab = "|_",
  lead = "·",
  multispace = "·",
  nbsp = "␣",
  extends = ">",
  precedes = "<",
  trail = "·",
  eol = "↲",
}
vim.opt.showbreak = "↪"  -- Indicate soft wrapped line

-- [[ Search ]]
vim.opt.hlsearch = false
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- [[ Splits ]]
vim.opt.splitbelow = true
vim.opt.splitright = true

-- [[ Cmdline ]]
vim.keymap.set("c", "<C-a>", "<Home>", {})
vim.keymap.set("c", "<C-e>", "<End>", {})
vim.keymap.set("c", "<M-b>", "<C-Left>", {})
vim.keymap.set("c", "<M-f>", "<C-Right>", {})
vim.keymap.set("c", "<C-b>", "<Left>", {})
vim.keymap.set("c", "<C-f>", "<Right>", {})

-- }}}

-- [ LSP ] {{{

-- [[ Configure language servers ]]
local servers = { "clangd", "gopls", "neocmake", "ruff", "rust_analyzer", "ty" }
for _, server in ipairs(servers) do
  vim.lsp.enable(server)
end

-- }}}

-- [ fzf ] {{{

-- [ Setup fzf ]]
local fzf = require("fzf-lua")
fzf.setup({ winopts = { row = 1, col = 0, width = 1, height = 0.5 } })

-- [ Key bindings ]
vim.keymap.set("n", "<Leader>f", fzf.files, {})
vim.keymap.set("n", "<Leader>b", fzf.buffers, {})
vim.keymap.set("n", "<Leader>g", fzf.live_grep_native, {})

-- }}}

-- [ gitsigns ] {{{

-- [[ Setup gitsigns ]]
local gitsigns = require("gitsigns")
gitsigns.setup({
  current_line_blame = true,
  on_attach = function(bufnr)
    local opts = { buffer = bufnr }
    -- Overrides the default ]c and [c mappings
    vim.keymap.set("n", "[c", gitsigns.prev_hunk, opts)
    vim.keymap.set("n", "]c", gitsigns.next_hunk, opts)
    -- Other key bindings
    vim.keymap.set("n", "<Leader>d", gitsigns.diffthis, opts)
  end,
})

-- }}}

-- [ nvim-tree ] {{{

-- [[ Setup nvim-tree ]]
require("nvim-tree").setup({
  view = { side = "right" },
  update_focused_file = { enable = true },
})
vim.keymap.set("n", "<Leader>e", ":NvimTreeFindFileToggle<CR>", { silent = true })

-- }}}
