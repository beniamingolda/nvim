return {
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-tree/nvim-web-devicons", -- not strictly required, but recommended
			"MunifTanjim/nui.nvim",
			-- {"3rd/image.nvim", opts = {}}, -- Optional image support in preview window: See `# Preview Mode` for more information
		},
		lazy = false, -- neo-tree will lazily load itself
		---@module "neo-tree"
		---@type neotree.Config?
		opts = {
			window = {
				position = "left",
				width = 30,
			},
			-- fill any relevant options here
		},
		config = function(_, opts)
			opts.commands = opts.commands or {}
			opts.commands.telescope_find_in_current_dir = function(state)
				local node = state.tree:get_node()
				local path = node.path
				-- If the node is a file, get its parent directory
				if node.type == "file" then
					path = vim.fn.fnamemodify(path, ":h")
				end
				-- Now, open Telescope in the determined path
				require("telescope.builtin").find_files({
					cwd = path,
					-- Attach a mapping to go up a directory
					attach_mappings = function(prompt_bufnr, map)
						map("i", "..", function()
							local new_path = vim.fn.fnamemodify(path, ":h")
							-- Prevent going up from the root directory
							if new_path ~= path then
								require("telescope.actions").close(prompt_bufnr)
								require("telescope.builtin").find_files({ cwd = new_path })
							end
						end)
						return true
					end,
				})
			end

			opts.commands.telescope_live_grep_in_current_dir = function(state)
				local node = state.tree:get_node()
				local path = node.path
				if node.type == "file" then
					path = vim.fn.fnamemodify(path, ":h")
				end
				require("telescope.builtin").live_grep({
					cwd = path,
				})
			end
			-- Add the keymap to the neo-tree window
			opts.window = opts.window or {}
			opts.window.mappings = opts.window.mappings or {}
			opts.window.mappings["<leader>fd"] = "telescope_find_in_current_dir"
			opts.window.mappings["<leader>fi"] = "telescope_live_grep_in_current_dir"

			-- Set up neo-tree with the modified opts
			require("neo-tree").setup(opts)
			vim.keymap.set("n", "<leader>e", ":Neotree toggle<CR>", {})
			vim.keymap.set("n", "<leader>o", ":Neotree reveal<CR>", {})
		end,
	},
}
