-- render-markdown: visual markdown rendering (headings, checkboxes, links…).
-- Requires tree-sitter parsers (from treesitter.lua) for the preview to work.
-- `opts = {}` means "defaults"; see :help render-markdown for options like
-- `enabled` or `heading` to customize the look. It auto-enables in markdown buffers.

vim.pack.add({
	"https://github.com/MeanderingProgrammer/render-markdown.nvim",
	"https://github.com/nvim-treesitter/nvim-treesitter",
	"https://github.com/echasnovski/mini.nvim",
})

require("render-markdown").setup({})