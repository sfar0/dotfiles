-- Colorscheme: catppuccin (mocha). Loaded first so everything else can use it.
-- To switch to another theme: change the URL + name here and in the colorscheme
-- call below, e.g. use https://github.com/folke/tokyonight.nvim + "tokyonight".
-- The commented flavour/flavour variable changes the catppuccin variant.

vim.pack.add({
	{ src = "https://github.com/catppuccin/nvim", name = "catppuccin" }, -- name fixes the install dir (repo basename would be "nvim")
})

require("catppuccin").setup({
	flavour = "mocha", -- other options: latte, frappe, macchiato
	-- transparent_background = true, -- uncomment for a transparent background
})
vim.cmd.colorscheme("catppuccin")