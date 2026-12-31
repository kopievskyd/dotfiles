---@diagnostic disable: undefined-global

local g, opt = vim.g, vim.opt

-- Leader key
g.mapleader = ","

-- Netrw
g.netrw_banner = 0
g.netrw_fastbrowse = 0

-- Disable unused language providers
g.loaded_python3_provider = 0
g.loaded_ruby_provider = 0
g.loaded_perl_provider = 0
g.loaded_node_provider = 0

-- Line numbers and sign column
opt.number = true
opt.signcolumn = "yes:1"

-- Indentation
opt.tabstop = 4
opt.shiftwidth = 4
opt.shiftround = true
opt.smartindent = true

-- Completion and search
opt.autocomplete = true
opt.complete = "o,."
opt.completeopt:append("menuone,noinsert")
opt.wildignore:append({ "*/.git/*" })
opt.hlsearch = false
opt.ignorecase = true
opt.smartcase = true
opt.path:append("**")

-- Splits and scrolling
opt.splitbelow = true
opt.splitright = true
opt.splitkeep = "screen"
opt.scrolloff = 10
opt.sidescrolloff = 10
opt.linebreak = true

-- Formatting
opt.formatoptions:append("roln")
opt.iskeyword:append("-")

-- Appearance
opt.termguicolors = true
opt.winborder = "single"
opt.fillchars = "eob: "
opt.shortmess:append("WIcC")
opt.rulerformat = "%P"
opt.laststatus = 3
opt.cmdheight = 0

-- Title
opt.title = true
opt.titlestring = "%t %h%m%r"

-- Undo and swap files
opt.undofile = true
opt.undolevels = 100000
opt.swapfile = false

-- System clipboard
opt.clipboard = "unnamedplus"

-- Confirm before closing modified buffers
opt.confirm = true

local user = vim.api.nvim_create_augroup("UserConfig", { clear = true })

-- Highlight yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
	group = user,
	callback = function()
		vim.hl.hl_op()
	end,
})

-- Use spaces for indentation in shell scripts
vim.api.nvim_create_autocmd("FileType", {
	group = user,
	pattern = { "sh", "zsh" },
	callback = function()
		vim.opt_local.expandtab = true
	end,
})

-- Toggle netrw file explorer
local function toggle_netrw()
	if vim.bo.filetype ~= "netrw" then
		vim.cmd.Explore()
	else
		vim.cmd.Rexplore()
	end
end

vim.keymap.set("n", "<leader>e", toggle_netrw, { desc = "Toggle file explorer" })

-- Load built-in plugins
vim.cmd.packadd("nvim.undotree")
vim.cmd.packadd("nvim.difftool")

-- Add plugins
vim.pack.add({
	"https://github.com/webhooked/kanso.nvim",
	"https://github.com/nvim-mini/mini.pairs",
	"https://github.com/kylechui/nvim-surround",
	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/lewis6991/gitsigns.nvim",
})

-- Setup plugins
require("nvim-surround").setup()
require("mini.pairs").setup()
require("kanso").setup({
	transparent = true,
	minimal = true,
	overrides = function(colors)
		local theme = colors.theme
		return {
			Pmenu = { fg = theme.ui.pmenu.fg, bg = theme.ui.pmenu.bg },
			PmenuSbar = { bg = theme.ui.pmenu.bg_sbar },
			Operator = { fg = theme.syn.operator },
		}
	end,
})

-- Set colorscheme
vim.cmd.colorscheme("kanso")

-- Set diagnostic display options
vim.diagnostic.config({
	severity_sort = true,
	update_in_insert = true,
	virtual_text = true,
})

-- Disable semantic tokens
vim.lsp.config("*", {
	on_init = function(client, _)
		client.server_capabilities.semanticTokensProvider = nil
	end,
})

-- Enable LSP
vim.lsp.enable({ "lua_ls" })
