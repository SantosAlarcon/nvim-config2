return {
	'fancyline.nvim',
	dir = os.getenv('HOME') .. '/.config/nvim/lua/fancyline.nvim',
	lazy = false,
	config = function()
		require("fancyline").setup({
			preset = "pill",
			theme = {
				name = "material",
				variant = "deep_ocean"
			}
		})
	end
}
