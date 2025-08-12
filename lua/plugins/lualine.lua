return {
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			require("lualine").setup({
				sections = {
					lualine_c = {
						{
							"filename",
							path = 1, -- 1 = relative to current working directory (project root)
							file_status = true,
							newfile_status = true,
							symbols = { modified = " ●", readonly = " ", unnamed = "[No Name]", newfile = "[New]" },
						},
					},
				},
			})
		end,
	},
}
