return {
	-- 1. MDX syntax highlighting (Markdown + JSX/TSX injection)
	{
		"davidmh/mdx.nvim",
		dependencies = { "nvim-treesitter/nvim-treesitter" },
	},

	-- 2. Ensure Tree-sitter parsers required for MDX are installed
	{
		"nvim-treesitter/nvim-treesitter",
		opts = {
			ensure_installed = { "markdown", "markdown_inline", "tsx", "typescript" },
		},
	},

	-- 3. Enable mdx_analyzer LSP (completion, go-to-definition, diagnostics)
	{
		"neovim/nvim-lspconfig",
		opts = {
			servers = {
				mdx_analyzer = {
					-- Support both LazyVim default (markdown.mdx) and mdx.nvim (mdx)
					filetypes = { "mdx", "markdown.mdx" },
					init_options = {
						typescript = { enabled = true },
					},
				},
			},
		},
	},

	-- 4. Enable render-markdown.nvim for .mdx files
	{
		"MeanderingProgrammer/render-markdown.nvim",
		ft = { "mdx", "markdown.mdx" },
		opts = {
			file_types = { "markdown", "mdx", "markdown.mdx" },
		},
	},

	-- 5. Ensure conform.nvim formats mdx files when filetype is set to mdx
	{
		"stevearc/conform.nvim",
		optional = true,
		opts = {
			formatters_by_ft = {
				mdx = { "prettier", "markdownlint-cli2", "markdown-toc" },
			},
		},
	},
}
