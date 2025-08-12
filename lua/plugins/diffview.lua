return {
	{
		"sindrets/diffview.nvim",
		config = function()
			require("diffview").setup({})
			local diffview_open = false
			function toggleDiffview()
				if diffview_open then
					vim.cmd("DiffviewClose")
					diffview_open = false
				else
					vim.cmd("DiffviewOpen")
					diffview_open = true
				end
			end
			vim.keymap.set("n", "<leader>do", toggleDiffview, { desc = "Toggle Diffview" })

			local diffview_file_history_open = false
			function toggleDiffviewFileHistory()
				local file = vim.fn.expand("%")
				if diffview_file_history_open then
					vim.cmd("DiffviewClose")
					diffview_file_history_open = false
				else
					vim.cmd("DiffviewFileHistory " .. file)
					diffview_file_history_open = true
				end
			end
			vim.keymap.set("n", "<leader>df", toggleDiffviewFileHistory, { desc = "Toggle Diffview File History" })
		end,
	},
}
