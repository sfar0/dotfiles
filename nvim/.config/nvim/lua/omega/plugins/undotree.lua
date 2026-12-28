-- undotree: visual undo history (fork/branch of changes). Toggle with <leader>u.
-- Requires undofile (see core/options.lua) so history survives restarts.

vim.pack.add({ "https://github.com/mbbill/undotree" })

vim.keymap.set("n", "<leader>u", vim.cmd.UndotreeToggle, { desc = "Toggle undo tree" })