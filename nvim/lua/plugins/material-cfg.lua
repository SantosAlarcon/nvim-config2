return {
	"marko-cerovac/material.nvim",
	config = function()
		require("material").setup({
			styles = {
				comments = { italic = true },
				functions = { bold = true },
				keywords = { bold = true },
				types = { bold = true }
			}
		})
		vim.cmd("colorscheme material-deep-ocean")
	end
}
