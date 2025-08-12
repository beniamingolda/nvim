return {
	"nvim-telescope/telescope.nvim",
	tag = "0.1.8",
	dependencies = {
		"nvim-lua/plenary.nvim",
		{
			"nvim-telescope/telescope-fzf-native.nvim",
			build = "make",
			cond = function()
				return vim.fn.executable("make") == 1
			end,
		},
		{ "nvim-telescope/telescope-ui-select.nvim" },

		{ "nvim-tree/nvim-web-devicons", enabled = vim.g.have_nerd_font },
	},
	config = function()
		pcall(require("telescope").load_extension, "fzf")
		pcall(require("telescope").load_extension, "ui-select")
		local builtin = require("telescope.builtin")
		vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Telescope find files" })
		vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Telescope live grep" })
		vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Telescope buffers" })
		vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Telescope help tags" })
		vim.keymap.set("n", "<leader>gs", builtin.git_status, { desc = "Telescope git status" })
		vim.keymap.set("n", "<leader>fp", builtin.resume, { desc = "Telescope previous search" })
		vim.keymap.set("n", "<leader>fd", function()
			local current_file_path = vim.fn.expand("%:p")
			local search_dir

			-- Check if the current buffer has a file path and if that path is a directory
			if current_file_path ~= "" and vim.fn.isdirectory(vim.fn.fnamemodify(current_file_path, ":h")) == 1 then
				-- If yes, search in the file's parent directory
				search_dir = vim.fn.fnamemodify(current_file_path, ":h")
			else
				-- Otherwise, fall back to the current working directory
				search_dir = vim.fn.getcwd()
			end

			require("telescope.builtin").find_files({
				cwd = search_dir,
			})
		end, { desc = "Telescope Find in Dir" })
		vim.keymap.set("n", "<leader>fi", function()
			local current_file_path = vim.fn.expand("%:p")
			local search_dir

			-- Check if the current buffer has a file path and if that path is a directory
			if current_file_path ~= "" and vim.fn.isdirectory(vim.fn.fnamemodify(current_file_path, ":h")) == 1 then
				-- If yes, search in the file's parent directory
				search_dir = vim.fn.fnamemodify(current_file_path, ":h")
			else
				-- Otherwise, fall back to the current working directory
				search_dir = vim.fn.getcwd()
			end

			require("telescope.builtin").live_grep({
				cwd = search_dir,
			})
		end, { desc = "Telescope Live Grep in Dir" })
	end,
}
