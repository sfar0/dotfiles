-- conform: formatting via external tools.
-- Format the current file with: <leader>fd (or :ConformInfo to inspect).
-- formatters_by_ft maps a filetype to the program(s) that format it; the tools
-- are installed separately per language. Change the map below to add/adjust.
-- format_on_save is nil (= disabled); set it to { timeout_ms = 500,
-- lsp_format = 'fallback' } to auto-format every time you save.

vim.pack.add({ "https://github.com/stevearc/conform.nvim" })

require("conform").setup({
	notify_on_error = false,
	format_on_save = nil, -- disabled: format manually with <leader>fd (see core/keymaps.lua)
	formatters_by_ft = {
		lua = { "stylua" },
		typst = { "typstyle" },
	},
})

vim.keymap.set("n", "<leader>fd", function()
	require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "[F]ormat buffer" })