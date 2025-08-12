return {
	{
		"folke/todo-comments.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = {
			-- your configuration comes here
			-- or leave it empty to use the default settings
			-- refer to the configuration section below
		},
		config = function()
			require("todo-comments").setup()
			-- Keymap to open the quickfix list with all todos
			vim.keymap.set("n", "<leader>tq", "<cmd>TodoQuickFix<CR>", { desc = "Todo [Q]uickfix List" })

			-- A keymap for the more powerful Telescope integration (recommended)
			-- This requires you to have telescope.nvim installed
			vim.keymap.set("n", "<leader>tt", "<cmd>TodoTelescope<CR>", { desc = "[S]earch [T]odos" })
		end,
	},
}
