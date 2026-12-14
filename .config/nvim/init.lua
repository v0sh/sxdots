vim.loader.enable()

local options = {
	tabstop = 2,
	shiftwidth = 2,
  softtabstop = 2,
	showtabline = 2,
	signcolumn = "yes",
	wrap = false, -- don't wrap lines
	cursorcolumn = false,
	smarttab = true,
	cindent = true,
	autoindent = false,
	ignorecase = true,
  smartcase = true,
	smartindent = true, -- smart auto-indenting
	expandtab = true, -- use spaces instead of tabs
	termguicolors = false,
	number = true, -- line numbers
	relativenumber = true, -- relative line numbers
	mouse = "a", --enable mouse
	clipboard = "unnamedplus", --system clipboard integration
	history = 100, --command line history
	swapfile = false, --swap just gets in the way, usually
	backup = false,
	undofile = true, --undos are saved to file
	cursorline = true, --highlight line
	ttyfast = true, --faster scrolling
	smoothscroll = true, -- smooth scrolling
	title = true, --automatic window titlebar
	scrolloff = 10, -- keep 10 lines above/below the cursor
	sidescrolloff = 8, -- keep 8 columns left/right of cursor
}

for k, v in pairs(options) do
	vim.opt[k] = v
end

vim.pack.add({
	{ src = "https://github.com/sainnhe/everforest" },
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
	{ src = "https://github.com/neovim/nvim-lspconfig" },
	{ src = "https://github.com/mason-org/mason.nvim" },
	{ src = "https://github.com/L3MON4D3/LuaSnip" },
})

local default_color = "everforest"
vim.o.background = "dark"
vim.g.everforest_background = "medium"
vim.g.everforest_transparent_background = 2
vim.g.everforest_better_performance = 1
vim.g.everforest_enable_italic = 1

vim.g.mapleader = " "

vim.keymap.set("n", "<leader>sv", ":vsplit<CR>", { desc = "Split window vertically" })
vim.keymap.set("n", "<leader>sh", ":split<CR>", { desc = "Split window horizontally" })
-- Move lines up/down
vim.keymap.set("n", "<A-j>", ":m .+1<CR>==", { desc = "Move line down" })
vim.keymap.set("n", "<A-k>", ":m .-2<CR>==", { desc = "Move line up" })
vim.keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Better indenting in visual mode
vim.keymap.set("v", "<", "<gv", { desc = "Indent left and reselect" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent right and reselect" })

-- Quick file navigation
vim.keymap.set("n", "<leader>e", ":Explore<CR>", { desc = "Open file explorer" })
vim.keymap.set("n", "<leader>ff", ":find ", { desc = "Find file" })

vim.cmd.colorscheme(default_color)

require "mason".setup()
require("luasnip").setup({ enable_autosnippets = true })
