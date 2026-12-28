-- tree-sitter: real syntax tree -> accurate highlighting, folding, textobjects.
-- `ensure_installed` = parsers compiled up front (add your languages here).
-- `auto_install` = parse any other filetype on the fly when you open it.
-- Parsers are (re)built automatically on install/update via the PackChanged
-- hook defined in lua/omega/init.lua. Add more languages to the list below if
-- you want their syntax highlighting on first open.

vim.pack.add({ "https://github.com/nvim-treesitter/nvim-treesitter" })

require("nvim-treesitter").setup({
	ensure_installed = {
		"bash",
		"c",
		"diff",
		"html",
		"lua",
		"luadoc",
		"markdown",
		"markdown_inline",
		"query",
		"vim",
		"vimdoc",
	},
	auto_install = true,
})