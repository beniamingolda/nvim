local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.g.have_nerd_font = true

vim.cmd("set expandtab")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")

vim.o.mouse = "a"
vim.o.number = true
vim.o.showmode = false
vim.o.relativenumber = true

vim.schedule(function()
	vim.o.clipboard = "unnamedplus"
end)
vim.o.breakindent = true

-- Save undo history
vim.o.undofile = true

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.signcolumn = "yes"

-- Decrease update time
vim.o.updatetime = 250

-- Decrease mapped sequence wait time
vim.o.timeoutlen = 300

vim.o.splitright = true
vim.o.splitbelow = true
vim.o.cursorline = true
vim.o.scrolloff = 10
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "move focus to left" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "move focus to right" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "move focus to lower" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "move focus to upper" })
-- terminal toggle
vim.keymap.set("n", "<leader>th", function()
	local term_buf_var = "bottom_term_buf"
	local term_win_var = "bottom_term_win"
	local term_buf = vim.g[term_buf_var]
	local term_win = vim.g[term_win_var]

	if term_win and vim.api.nvim_win_is_valid(term_win) then
		vim.api.nvim_win_close(term_win, true)
		vim.g[term_win_var] = nil
	else
		if term_buf and vim.api.nvim_buf_is_valid(term_buf) then
			vim.cmd("botright split")
			term_win = vim.api.nvim_get_current_win()
			vim.api.nvim_win_set_buf(term_win, term_buf)
		else
			vim.cmd("botright split | terminal")
			term_win = vim.api.nvim_get_current_win()
			term_buf = vim.api.nvim_get_current_buf()
			vim.g[term_buf_var] = term_buf
		end
		vim.api.nvim_win_set_height(term_win, 20)
		vim.g[term_win_var] = term_win
	end
end, { desc = "toggle terminal horizontal at bottom" })
vim.keymap.set("n", "<leader>tv", ":vert terminal<CR>", { desc = "open terminal vertical" })

-- highlight on yank
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
	callback = function()
		vim.hl.on_yank()
	end,
})
-- Setup lazy.nvim
require("lazy").setup({
	spec = {
		-- import your plugins
		{ import = "plugins" },
	},
	-- Configure any other settings here. See the documentation for more details.
	-- colorscheme that will be used when installing plugins.
	install = { colorscheme = { "habamax" } },
	-- automatically check for plugin updates
	checker = { enabled = true },
})
