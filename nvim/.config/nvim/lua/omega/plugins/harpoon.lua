-- harpoon: quickly mark up to 4 files and jump between them from anywhere.
--   <leader>a  - add current file to the list
--   <leader>e  - open the list picker
--   <C-h/t/n/b> - jump to mark 1/2/3/4
-- NOTE: <C-h> here overrides the split-navigation <C-h> from core/keymaps.lua.
-- Remove its line below to keep window navigation on <C-h>.

vim.pack.add({
	"https://github.com/ThePrimeagen/harpoon",
	"https://github.com/nvim-lua/plenary.nvim", -- harpoon runtime dependency
})

vim.keymap.set("n", "<leader>a", require("harpoon.mark").add_file)
vim.keymap.set("n", "<leader>e", require("harpoon.ui").toggle_quick_menu)
vim.keymap.set("n", "<C-h>", function() require("harpoon.ui").nav_file(1) end)
vim.keymap.set("n", "<C-t>", function() require("harpoon.ui").nav_file(2) end)
vim.keymap.set("n", "<C-n>", function() require("harpoon.ui").nav_file(3) end)
vim.keymap.set("n", "<C-b>", function() require("harpoon.ui").nav_file(4) end)