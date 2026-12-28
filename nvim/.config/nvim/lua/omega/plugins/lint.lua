-- nvim-lint: async linting with external linters (separate from LSP diagnostics).
-- linters_by_ft maps a filetype to the program(s) that must be installed on
-- your system (eslint, ktlint, tflint, pylint, …). Both listed linters run for
-- a filetype, so to use only one, delete the other from the list.
--   <leader>lr - clear diagnostics and restart LSP
--   <leader>la - lint the current file
--   <leader>ls - lint with cspell (spelling) for the current file

vim.pack.add({ "https://github.com/mfussenegger/nvim-lint" })

local lint = require("lint")
lint.linters_by_ft = {
	javascript = { "eslint", "biomejs" },
	typescript = { "eslint", "biomejs" },
	javascriptreact = { "eslint" },
	typescriptreact = { "eslint" },
	svelte = { "eslint" },
	kotlin = { "ktlint" },
	terraform = { "tflint" },
	python = { "pylint" },
}

vim.keymap.set("n", "<leader>lr", function()
	vim.diagnostic.reset()
	vim.cmd("lsp restart")
end, { desc = "clear lint" })

vim.keymap.set("n", "<leader>la", function()
	lint.try_lint()
end, { desc = "Trigger linting for current file" })

vim.keymap.set("n", "<leader>ls", function()
	lint.try_lint("cspell")
end, { desc = "Trigger cspell for current file" })