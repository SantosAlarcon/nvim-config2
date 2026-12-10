---@type LazyConfig
return {
	"nvim-treesitter/nvim-treesitter",
	-- Se utiliza la rama "main" del repositorio
	event = "VeryLazy",
	branch = "main",
	lazy = true,
	-- Tabla con opciones
	opts = {
		-- Resaltado de sintaxis
		highlight = { enable = true },
		-- Indentación
		indent = { enable = true }
	},
	-- Esto se ejecuta al cargar el plugin
	init = function()
		-- Listado de parsers
		local ensureInstalled = {
			"astro",
			"lua",
			"python",
			"typescript",
			"javascript",
			"html",
			"html_tags",
			"css",
			"markdown",
			"json",
			"jsx",
			"tsx"
		}
		-- Se comprueba los parsers que ya están instalados
		local alreadyInstalled = require("nvim-treesitter.config").get_installed()
		-- Se comprueba los parsers que todavía no están instalados
		local parsersToInstall =
			vim.iter(ensureInstalled):filter(
				function(parser)
					return not vim.tbl_contains(alreadyInstalled, parser)
				end
			):totable()
		-- Se procede con la instalación de los parsers
		require("nvim-treesitter").install(parsersToInstall)
		-- Se ejecuta un comando automático cuando se carga un archivo en el búfer
		-- para iniciar Treesitter.
		vim.api.nvim_create_autocmd(
			"FileType",
			{
				callback = function()
					-- Enable treesitter highlighting and disable regex syntax
					pcall(vim.treesitter.start)
					-- Enable treesitter-based indentation
					vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end
			}
		)
	end
}
