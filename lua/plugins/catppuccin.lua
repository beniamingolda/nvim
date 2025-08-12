return {
	{
		"catppuccin/nvim",
		lazy = false,
		name = "catppuccin",
		priority = 1000,
		config = function()
			require("catppuccin").setup({
				custom_highlights = function(colors)
					return {
						-- Normal = { fg = "#d4d4d4", bg = "#1e1e1e" },
						-- Comment = { fg = "#6a9955", italic = true },
						-- Keyword = { fg = "#569cd6" },
						-- String = { fg = "#ce9178" },
						CmpBorder = { fg = colors.surface2 },
						WinSeparator = { fg = colors.surface1, bold = true },
						NeoTreeWinSeparator = { fg = colors.surface1, bold = true },
					}
				end,
				color_overrides = {
					mocha = {
						base = "#000000",
						mantle = "#000000",
						crust = "#000000",
					},
					-- mocha = {
					-- 	base = "#1e1e1e", -- VSCode dark background
					-- 	mantle = "#1e1e1e",
					-- 	crust = "#1e1e1e",
					-- 	text = "#d4d4d4", -- VSCode foreground
					-- },
				},
			})
			vim.cmd.colorscheme("catppuccin-mocha")
		end,
	},
}
