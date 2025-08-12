return {
	{
		-- This is the CORE Copilot plugin. We configure it here.
		"zbirenbaum/copilot.lua",
		cmd = "Copilot",
		event = "InsertEnter",
		opts = {
			suggestion = {
				-- This is the key setting. `enabled = false` turns off auto-suggestions.
				-- You can still trigger them manually.
				auto_trigger = false,
				enabled = true, -- Keep the suggestion engine enabled
				keymap = {
					-- accept = "<C-l>", -- Example: accept suggestion with Ctrl+L
					-- next = "<C-j>", -- Example: see next suggestion with Ctrl+J
					-- prev = "<C-k>", -- Example: see previous suggestion with Ctrl+K
					-- dismiss = "<C-h>", -- Example: dismiss suggestion with Ctrl+H
				},
			},
			panel = {
				enabled = false, -- We don't need the Copilot panel, we have CopilotChat
			},
			filetypes = {
				["*"] = true, -- Enable for all filetypes
			},
		},
	},
	{
		"CopilotC-Nvim/CopilotChat.nvim",
		dependencies = {
			{ "zbirenbaum/copilot.lua" },
			{ "nvim-lua/plenary.nvim", branch = "master" }, -- for curl, log and async functions
		},
		build = "make tiktoken", -- Only on MacOS or Linux
		opts = {
			-- See Configuration section for options
			chat_autocomplete = false, -- Disable chat autocomplete
		},
		-- See Commands section for default commands if you want to lazy load on them
		config = function()
			local chat = require("CopilotChat")
			chat.setup({
				show_help = false,
				chat_autocomplete = false, -- Disable chat autocomplete
			})
			-- Enhanced keymaps with more functionality
			vim.keymap.set({ "n", "v" }, "<leader>cc", chat.toggle, { desc = "Toggle Copilot Chat" })
			vim.keymap.set("n", "<leader>cs", chat.stop, { desc = "Stop Copilot Chat" })
			vim.keymap.set("n", "<leader>cr", chat.reset, { desc = "Reset Copilot Chat" })
			-- Visual mode selections
			vim.keymap.set("v", "<leader>ce", function()
				chat.ask("Explain this code")
			end, { desc = "Explain Code" })
			vim.keymap.set("v", "<leader>cf", function()
				chat.ask("Fix this code")
			end, { desc = "Fix Code" })
			vim.keymap.set("v", "<leader>co", function()
				chat.ask("Optimize this code")
			end, { desc = "Optimize Code" })
			vim.keymap.set("v", "<leader>ct", function()
				chat.ask("Write tests for this code")
			end, { desc = "Generate Tests" })
			vim.keymap.set("v", "<leader>cd", function()
				chat.ask("Add documentation for this code")
			end, { desc = "Add Documentation" })
		end,
	},
}
