-- Configuración inicial
vim.g.autoformat = true
local opt = vim.opt

opt.number = true
opt.encoding = "UTF-8"
opt.conceallevel = 3
opt.autoindent = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.smartindent = true
opt.hlsearch = true
opt.swapfile = false
opt.backup = false
-- opt.langmenu = "es_ES"
opt.laststatus = 3
opt.foldmethod = "indent"
opt.foldlevel = 99
opt.termguicolors = true
opt.cursorline = true
opt.syntax = "enable"
opt.guicursor = "n-v-i-c:blinkon100-blinkoff100,i-r:ver20"
opt.spelllang = "es"
opt.smoothscroll = true
opt.completeopt = "menuone,noselect,popup"
opt.shortmess:append "c"
opt.winborder = "rounded"

vim.cmd('filetype plugin indent on')
if vim.fn.exists('syntax_on') ~= 1 then vim.cmd('syntax enable') end

-- Configuración de colores
vim.cmd("highlight Keyword gui=bold")
vim.cmd("highlight Function gui=bold")
vim.cmd("highlight Comment gui=italic")
vim.cmd("highlight SpecialKey gui=bold")
vim.cmd("highlight NonText gui=bold")
vim.cmd("highlight EndOfBuffer gui=bold")
vim.cmd("highlight Whitespace gui=bold")
vim.cmd("highlight Normal guibg=NONE")

-- Diagnosticos en pantalla
---@type vim.diagnostic.Opts
vim.diagnostic.config({
	virtual_text = true,
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = ' ',
			[vim.diagnostic.severity.WARN] = ' ',
			[vim.diagnostic.severity.INFO] = ' ',
			[vim.diagnostic.severity.HINT] = ' ',
		},
		linehl = {
			[vim.diagnostic.severity.ERROR] = 'ErrorMsg',
		},
		numhl = {
			[vim.diagnostic.severity.WARN] = 'WarningMsg',
		},
	}
})

-- Soporte experimental de UI2
require("vim._core.ui2").enable({
	enable = true, -- Whether to enable or disable the UI.
	msg = {     -- Options related to the message module.
		---@type 'cmd'|'msg' Default message target, either in the
		---cmdline or in a separate ephemeral message window.
		---@type string|table<string, 'cmd'|'msg'|'pager'> Default message target
		---or table mapping |ui-messages| kinds and triggers to a target.
		targets = 'cmd',
		dialog = { -- Options related to dialog window.
			height = 0.5, -- Maximum height.
		},
		messagesopt = {    -- Options related to msg window.
			maxheight = 0.5, -- Maximum height.
			timeout = 4000, -- Time a message is visible in the message window.
		},
		pager = {  -- Options related to message window.
			height = 1, -- Maximum height.
		},
	},
})

-- Configuración externa
require("keys")
require("lsp-cfg")
require("lazy-cfg")
