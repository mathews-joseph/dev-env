-- vim: sts=2 sw=2 et foldmethod=marker foldlevel=0

-- Note: In normal mode, use `za` to toggle (open/close) folds.
-- Check `:h :fold` for more information.

-- [ Plugins ] {{{

local plugins = {
  { src = "https://github.com/rose-pine/neovim.git", name = "rose-pine" },
  { src = "https://github.com/neovim/nvim-lspconfig.git" },
}

vim.pack.add(plugins)

-- }}}

-- [ Basic settings ] {{{

-- [[ Leader key ]]
vim.g.mapleader = vim.keycode("<Space>")
vim.g.maplocalleader = vim.keycode("<Space>")

-- [[ Colorscheme ]]
require("rose-pine").setup({ styles = { transparency = true } })
vim.cmd.colorscheme("rose-pine-moon")

-- [[ Basics ]]
-- Set color column
vim.opt.colorcolumn = { 72, 80, 120 }
-- Set completion options
vim.opt.completeopt = { "fuzzy", "menuone", "noselect", "popup" }
-- Enable mouse
vim.opt.mouse = "a"
-- Enable line numbers
vim.opt.number = true
-- Minimum number of lines to keep above and below the cursor
vim.opt.scrolloff = 5
-- Display signs in the line numbers column
vim.opt.signcolumn = "yes"
-- Change default splits behaviour
vim.opt.splitbelow = true
vim.opt.splitright = true
-- Disable swap file
vim.opt.swapfile = false
-- Enable truecolor
vim.opt.termguicolors = true
-- Enable undo file. Saves by default to `:echo stdpath("state")`
vim.opt.undofile = true
-- Ignore case when completing file and directory names
vim.opt.wildignorecase = true
-- Enable soft wrap
vim.opt.wrap = true

-- [[ Hidden characters ]]
-- Show hidden characters
vim.opt.list = true
-- Set custom listchars
vim.opt.listchars = { tab = "|_", trail = "·", eol = "↲", nbsp = "␣", extends = ">", precedes = "<" }
-- Indicate soft wrapped line
vim.opt.showbreak = "↪"

-- [[ Search ]]
vim.opt.hlsearch = false
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- [[ Cmdline ]]
vim.keymap.set("c", "<C-a>", "<Home>", {})
vim.keymap.set("c", "<C-e>", "<End>", {})
vim.keymap.set("c", "<M-b>", "<C-Left>", {})
vim.keymap.set("c", "<M-f>", "<C-Right>", {})
vim.keymap.set("c", "<C-b>", "<Left>", {})
vim.keymap.set("c", "<C-f>", "<Right>", {})

-- [[ netrw ]]
vim.g.netrw_winsize = 15
vim.g.netrw_liststyle = 3
vim.g.netrw_sort_sequence = ""
vim.g.netrw_banner = 0

-- [[ Diagnostics ]]
vim.diagnostic.config({ virtual_lines = { current_line = true } })

-- [[ Cursorline ]]
-- Enable cursorline in active window
vim.api.nvim_create_autocmd({"WinEnter", "FocusGained"}, {
  callback = function() vim.wo.cursorline = true end,
})
-- Disable cursorline in inactive window
vim.api.nvim_create_autocmd({"WinLeave", "FocusLost"}, {
  callback = function() vim.wo.cursorline = false end,
})

-- }}}

-- [ LSP ] {{{

-- [[ Configure language servers ]]
local servers = { "clangd", "gopls", "neocmake", "pylsp", "rust_analyzer", }
for _, server in ipairs(servers) do
  vim.lsp.enable(server)
end

-- [[ LSP key bindings ]]
-- Set LSP keybindings on `LspAttach` autocommand event.
-- Check `:h lsp-config` for more details and some of the defaults.
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)

    -- Enable auto-completion if supported
    if client:supports_method("textDocument/completion") then
      -- Trigger auto-completion on every key press
      local chars = {}
      for i = 32, 126 do table.insert(chars, string.char(i)) end
      client.server_capabilities.completionProvider.triggerCharacters = chars

      -- Enable auto-completion
      vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
    end

    -- Options for the key bindings
    local opts = { buffer = args.buf }
    -- Jump to the declaration
    -- Mimics the default `gd` to goto local declaration
    vim.keymap.set("n", "gd", vim.lsp.buf.declaration, opts)
    -- Remap omni completion
    vim.keymap.set("i", "<C-n>", "<C-x><C-o>", { silent = true })
  end,
})

-- }}}
