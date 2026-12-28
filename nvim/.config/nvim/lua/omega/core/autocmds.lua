-- core/autocmds.lua: automatic triggers for editor behaviour.
-- vim.api.nvim_create_autocmd(event, opts) runs the callback whenever the
-- event happens. To stop one, delete its block. The augroup name is just a
-- label used to group (and re-register) these commands.

local augroup = vim.api.nvim_create_augroup("omega", { clear = true })

-- TextYankPost: briefly highlight the text you just yanked (vi mode).
-- Disable by removing this whole block.
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = augroup,
	callback = function()
		vim.hl.on_yank()
	end,
})

-- FileType java: boot the Java language server (jdtls) when a .java file opens.
-- Requires mason's jdtls to be installed (`:MasonInstall jdtls`).
vim.api.nvim_create_autocmd("FileType", {
	pattern = "java",
	callback = function()
		require("omega.jdtls").setup()
	end,
})