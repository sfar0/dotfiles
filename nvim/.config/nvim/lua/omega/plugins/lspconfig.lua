-- LSP: language servers installed via Mason and enabled via nvim-lspconfig.
-- Any name added to the `servers` table below is auto-installed by Mason and
-- enabled automatically. Uncomment extras (gopls, pyright, …) to adopt a
-- language. Run :Mason to manage the installed server binaries.

vim.pack.add({
	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/mason-org/mason-lspconfig.nvim",
	"https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
	"https://github.com/folke/lazydev.nvim", -- LSP completion for Neovim's own API
	"https://github.com/mfussenegger/nvim-jdtls", -- Java LSP (started by autocmds.lua)
})

require("mason").setup({})

-- Better completion/annotation types when editing this Neovim config (vim.uv…).
require("lazydev").setup({
	library = {
		{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
	},
})

-- Servers we want running. `{}` means "use lspconfig's defaults".
local servers = {
	qmlls = { -- Qt/QML
		cmd = { "qmlls6" },
		filetypes = { "qml" },
		cmd_env = { QML_IMPORT_PATH = "/usr/lib/qt6/qml" },
	},
	ts_ls = {}, -- TypeScript / JavaScript

	typos_lsp = {
		cmd = { "typos-lsp" },
		-- Logging level of the language server. Logs appear in :LspLog. Defaults to error.
		cmd_env = { RUST_LOG = "typos_lsp=error" },
	},

	lua_ls = { -- Lua
		settings = {
			Lua = {
				completion = { callSnippet = "Replace" },
			},
		},
	},
}

local capabilities = require("blink.cmp").get_lsp_capabilities() -- let the server send completion data blink understands

---------------------------------------------------------------------------
-- Keymaps that exist only while an LSP is attached to the buffer
---------------------------------------------------------------------------
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("omega-lsp-attach", { clear = true }),
	callback = function(event)
		local map = function(keys, func, desc, mode)
			vim.keymap.set(mode or "n", keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
		end

		local bufnr = event.buf
		map("<leader>vcr", vim.lsp.buf.rename, "[R]e[n]ame symbol")
		map("<leader>vca", vim.lsp.buf.code_action, "[G]oto Code [A]ction", { "n", "x" })
		map("<leader>vgr", require("telescope.builtin").lsp_references, "[G]oto [R]eferences")
		map("<leader>vgi", require("telescope.builtin").lsp_implementations, "[G]oto [I]mplementation")
		map("<leader>gd", require("telescope.builtin").lsp_definitions, "[G]oto [D]efinition")
		map("<leader>vgd", vim.lsp.buf.declaration, "[G]oto [D]eclaration")
		map("<leader>vds", require("telescope.builtin").lsp_document_symbols, "Open Document Symbols")
		map("<leader>vws", require("telescope.builtin").lsp_dynamic_workspace_symbols, "Open Workspace Symbols")
		map("<leader>vgt", require("telescope.builtin").lsp_type_definitions, "[G]oto [T]ype Definition")

		-- helper: some servers report the methods they support
		local function client_supports_method(client, method)
			if vim.fn.has("nvim-0.11") == 1 then
				return client:supports_method(method)
			end
			return client.supports_method(method, { bufnr = bufnr })
		end

		local client = vim.lsp.get_client_by_id(event.data.client_id)
		if client and client_supports_method(client, vim.lsp.protocol.Methods.textDocument_documentHighlight) then
			-- highlight references to the word under the cursor while idle
			local hl = vim.api.nvim_create_augroup("omega-lsp-highlight", { clear = false })
			vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
				buffer = bufnr,
				group = hl,
				callback = vim.lsp.buf.document_highlight,
			})
			vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
				buffer = bufnr,
				group = hl,
				callback = vim.lsp.buf.clear_references,
			})
		end

		if client and client_supports_method(client, vim.lsp.protocol.Methods.textDocument_inlayHint) then
			-- toggle inlay hints (e.g. inferred types shown inline)
			map("<leader>th", function()
				vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr }))
			end, "[T]oggle Inlay [H]ints")
		end
	end,
})

---------------------------------------------------------------------------
-- How diagnostics are shown
---------------------------------------------------------------------------
vim.diagnostic.config({
	severity_sort = true,
	float = { border = "rounded", source = "if_many" },
	underline = { severity = vim.diagnostic.severity.ERROR },
	signs = vim.g.have_nerd_font and {
		text = {
			[vim.diagnostic.severity.ERROR] = "󰅚 ",
			[vim.diagnostic.severity.WARN] = "󰀪 ",
			[vim.diagnostic.severity.INFO] = "󰋽 ",
			[vim.diagnostic.severity.HINT] = "󰌶 ",
		},
	} or {},
	virtual_text = {
		source = "if_many",
		spacing = 2,
		format = function(d)
			return d.message
		end, -- in-editor diagnostic line
	},
})

---------------------------------------------------------------------------
-- Install and enable the servers above
---------------------------------------------------------------------------
local ensure_installed = vim.tbl_keys(servers)
vim.list_extend(ensure_installed, { "stylua" }) -- Lua formatter used by format.lua
require("mason-tool-installer").setup({ ensure_installed = ensure_installed })

require("mason-lspconfig").setup({
	ensure_installed = {}, -- we install everything via mason-tool-installer above
	automatic_installation = false,
	handlers = {
		function(server_name)
			if server_name == "jdtls" or server_name == "dartls" then
				return -- set up separately (jdtls) or unsupported by this config
			end
			local server = vim.tbl_deep_extend("force", { capabilities = capabilities }, servers[server_name] or {})
			require("lspconfig")[server_name].setup(server)
		end,
	},
})
