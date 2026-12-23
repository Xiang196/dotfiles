return {
	{
		"saghen/blink.cmp",
		opts = function(_, opts)
			-- 将默认来源设置为只包含 lsp 和 path，从而排除 snippets 和 buffer
			opts.sources.default = { "lsp", "path" }
		end,
	},
}
