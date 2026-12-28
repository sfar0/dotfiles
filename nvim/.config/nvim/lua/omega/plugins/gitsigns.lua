-- gitsigns: '+  ~  _' markers in the gutter for changed/added/deleted lines.
-- Change the `text` values below to different glyphs (e.g. '│') if you prefer.
-- Set signs to nil to keep only the "(changess)" info without custom text.

vim.pack.add({ "https://github.com/lewis6991/gitsigns.nvim" })

require("gitsigns").setup({
	signs = {
		add = { text = "+" },
		change = { text = "~" },
		delete = { text = "_" },
		topdelete = { text = "‾" },
		changedelete = { text = "~" },
	},
})