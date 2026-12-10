return {
	"Saghen/blink.cmp",
	dependencies = { "rafamadriz/friendly-snippets", "saghen/blink.lib" },
	version = "2.*",
	build = function()
		require("blink.cmp").build():pwait()
	end,
	event = "VeryLazy",
	---@module "blink.cmp"
	---@type blink.cmp.Config
	opts = {
		-- fuzzy = { implementation = "rust" },
		completion = {
			menu = {
				max_height = 30,
				draw = {
					treesitter = { "lsp" },
					columns = {
						{ "label",     "label_description", gap = 5 },
						{ "kind_icon", "kind" }
					},
				}

			},
			documentation = { auto_show = true, auto_show_delay_ms = 50 },
		},
		signature = { enabled = true },
		sources = { default = { "lsp", "path", "snippets" } },
		keymap = {
			["<CR>"] = { "select_and_accept", "fallback" }
		}
	}
}
