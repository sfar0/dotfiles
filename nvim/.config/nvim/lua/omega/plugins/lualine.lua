-- Statusline (lualine). Shows mode, file info, git branch, LSP status, etc.
-- - nvim-web-devicons gets loaded so the file icons render.
-- - `options.theme` picks the style; try "catppuccin" to match the colorscheme,
--   or "auto" to read it from the active colorscheme.

vim.pack.add({
	"https://github.com/nvim-lualine/lualine.nvim",
	"https://github.com/nvim-tree/nvim-web-devicons",
})

require("lualine").setup({
	options = { theme = "dracula" },
})