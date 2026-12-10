return {
	capabilities = {
		basedpyright = {
			analysis = {
				diagnosticMode = "openFilesOnly",
			}
		}
	},
	cmd = { "basedpyright-langserver", "--stdio" },
	filetypes = { "python" }
}

-- vim.lsp.config("basedpyright")
