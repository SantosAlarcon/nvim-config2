return {
	cmd = { "bash-language-server", "start" },
	root_markers = { "package.json", "tsconfig.json", ".git" },
	filetypes = { "bash", "sh" },
	settings = {
		{
			bashIde = {
				globPattern = "*@(.sh|.inc|.bash|.command)"
			}
		}
	}
}
