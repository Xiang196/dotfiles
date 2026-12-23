return {
	{
		"rachartier/tiny-inline-diagnostic.nvim",
		event = "VeryLazy",
		priority = 1000,
		opts = {
			-- preset， "modern", "powerline", "classic", "minimal", "ghost" etc..
			preset = "ghost",
			-- transparent background
			transparent_bg = false,
			transparent_cursorline = true,
			options = {
				-- show diagnostic sources (e.g. clangd / clang-tidy）
				show_source = { enabled = true },
				-- Unfold multiline diagnostic
				multilines = { enabled = true },
			},
		},
	},

	{
		"neovim/nvim-lspconfig",
		opts = {
			diagnostics = {
				virtual_text = false,
			},
		},
	},
}
