-- core/keymaps.lua: global keybindings.
-- vim.keymap.set(mode, key, action, {desc = "…"}). The <leader> key is Space
-- (see core/options.lua). To unbind a key, set its action to "<nop>".

-- Open a file explorer (netrw) in the current directory.
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)

---------------------------------------------------------------------------
-- Moving lines / text
---------------------------------------------------------------------------
-- Visual mode: move the selected lines down (J) / up (K) and re-indent them.
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

-- Normal mode: J joins the next line onto this one, keeping the cursor put.
vim.keymap.set("n", "J", "mzJ`z")

-- Center the screen after scrolling half pages (keeps cursor in mid-screen).
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")

-- Center on next/previous search match (n/N) instead of edge of screen.
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- Re-indent a paragraph (=ap) and return to the starting line.
vim.keymap.set("n", "=ap", "ma=ap'a")

-- Restart the LSP client for the current file (useful after config edits).
vim.keymap.set("n", "<leader>zig", "<cmd>LspRestart<cr>")

---------------------------------------------------------------------------
-- Clipboard helpers
---------------------------------------------------------------------------
-- Visual mode: paste without overwriting the register ("_ deletes to the void).
vim.keymap.set("x", "<leader>p", [["_dP]])

-- Yank to the system clipboard (so other apps can paste it).
vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]])
vim.keymap.set("n", "<leader>Y", [["+Y]])

-- Delete without clobbering the " register (keeps the last yanked text).
vim.keymap.set({ "n", "v" }, "<leader>d", '"_d')

-- <C-c> in insert mode acts like <Esc> (exits insert mode).
vim.keymap.set("i", "<C-c>", "<Esc>")

-- Disable Q (the "ex mode" prompt that locks up the editor).
vim.keymap.set("n", "Q", "<nop>")

-- Open a fresh tmux window running tmux-sessionizer.
vim.keymap.set("n", "<C-f>", "<cmd>silent !tmux neww tmux-sessionizer<CR>")

---------------------------------------------------------------------------
-- Quickfix / location lists
---------------------------------------------------------------------------
vim.keymap.set("n", "<C-k>", "<cmd>cnext<CR>zz") -- next quickfix entry
vim.keymap.set("n", "<C-j>", "<cmd>cprev<CR>zz") -- previous quickfix entry
vim.keymap.set("n", "<leader>k", "<cmd>lnext<CR>zz") -- next location-list entry
vim.keymap.set("n", "<leader>j", "<cmd>lprev<CR>zz") -- previous location-list entry

---------------------------------------------------------------------------
-- Misc in-place helpers
---------------------------------------------------------------------------
-- Rename every occurrence of the word under the cursor in this file (opens the
-- substitute command pre-filled; edit and press <CR>).
vim.keymap.set("n", "<leader>vs", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])

-- Make the current file executable (chmod +x) without leaving Nvim.
vim.keymap.set("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true })

-- Open the diagnostic message for the line under the cursor in a float.
vim.keymap.set("n", "<leader>vd", vim.diagnostic.open_float, { desc = "Show diagnostic [E]rror messages" })

---------------------------------------------------------------------------
-- Split navigation (works the same as tmux)
---------------------------------------------------------------------------
vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })