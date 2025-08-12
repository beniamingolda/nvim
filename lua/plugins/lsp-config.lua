return {
	{
		"folke/lazydev.nvim",
		ft = "lua",
		opts = {
			library = {
				-- Load luvit types when the `vim.uv` word is found
				{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
			},
		},
		config = function()
			require("lazydev").setup()
		end,
	},
	{
		"mason-org/mason-lspconfig.nvim",
		opts = {},
		dependencies = {
			{ "mason-org/mason.nvim", opts = {} },
			"neovim/nvim-lspconfig",
		},
		config = function()
			require("mason-lspconfig").setup({
				automatic_enable = {
					exclude = {
						"vtsls",
					},
				},
			})
		end,
	},
	{
		"neovim/nvim-lspconfig",
		lazy = false,
		config = function()
			vim.diagnostic.config({
				virtual_text = true,
				-- virtual_text = {
				--   spacing = 4, -- Odstęp od końca linii
				--   prefix = '●', -- Prefiks dla każdej diagnostyki
				-- },
				signs = true, -- Pokazuj ikonki w gutterze (obok numerów linii)
				underline = true,
				update_in_insert = false, -- Czy aktualizować podczas pisania
				severity_sort = true, -- Sortuj diagnostyki według ważności
			})
			local capabilities = require("cmp_nvim_lsp").default_capabilities()

			local lspconfig = require("lspconfig")
			lspconfig.ts_ls.setup({
				capabilities = capabilities,
			})
			lspconfig.html.setup({
				capabilities = capabilities,
			})
			lspconfig.lua_ls.setup({
				capabilities = capabilities,
			})
			-- local function smart_hover()
			-- 	-- Use the new, non-deprecated function to get clients for the current buffer
			-- 	local clients = vim.lsp.get_clients({ bufnr = 0 })
			--
			-- 	-- If there are no clients, do nothing
			-- 	if vim.tbl_isempty(clients) then
			-- 		return
			-- 	end
			--
			-- 	local signature_help_supported = false
			-- 	for _, client in ipairs(clients) do
			-- 		if client.supports_method("textDocument/signatureHelp") then
			-- 			signature_help_supported = true
			-- 			break
			-- 		end
			-- 	end
			--
			-- 	if signature_help_supported then
			-- 		vim.lsp.buf.signature_help()
			-- 	else
			-- 		vim.lsp.buf.hover()
			-- 	end
			-- end
			vim.keymap.set("n", "K", vim.lsp.buf.signature_help, {})
			vim.keymap.set("i", "<C-k>", vim.lsp.buf.signature_help, {})
			vim.keymap.set("n", "L", vim.lsp.buf.hover, {})
			vim.keymap.set("i", "<C-l>", vim.lsp.buf.hover, {})
			vim.keymap.set("n", "<leader>gd", require("telescope.builtin").lsp_definitions, {})
			vim.keymap.set("n", "<leader>gr", require("telescope.builtin").lsp_references, {})
			vim.keymap.set("n", "<leader>gi", require("telescope.builtin").lsp_implementations, {})
			vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {})
			vim.keymap.set("n", "<leader>co", function()
				vim.lsp.buf.code_action({
					context = { only = { "source.fixAll.eslint" }, diagnostics = {} },
					apply = true,
				})
			end, { desc = "Organize Imports (ESLint)" })
			vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, {})
			vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous Diagnostic" })
			vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Next Diagnostic" })
			vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, { desc = "Show Line Diagnostics" })
		end,
	},
}
