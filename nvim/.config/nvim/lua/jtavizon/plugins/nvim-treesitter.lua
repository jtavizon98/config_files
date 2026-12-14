return {
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false,
		branch = "main",
		build = ":TSUpdate",
		dependencies = {
			{ "nvim-treesitter/nvim-treesitter-textobjects", branch = "main" },
			"windwp/nvim-ts-autotag",
		},
		config = function()
			require("nvim-treesitter").setup()
			-- Already-installed parsers are skipped; missing ones are built with tree-sitter-cli.
			require("nvim-treesitter").install({
				"bash", "bibtex", "c", "cpp", "dockerfile", "gitignore", "html", "json",
				"latex", "lua", "markdown", "markdown_inline", "python", "vim", "yaml",
			})

			vim.api.nvim_create_autocmd("FileType", {
				pattern = "*",
				callback = function()
					pcall(vim.treesitter.start)
				end,
			})

			require("nvim-ts-autotag").setup()
		end,
	},
}
