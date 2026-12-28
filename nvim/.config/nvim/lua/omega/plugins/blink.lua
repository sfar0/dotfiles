-- Autocompletion (blink.cmp) + snippet engine (LuaSnip/friendly-snippets).
-- The snippet plugins must be registered before blink.cmp is configured below.
-- (lazydev, an extra completion source, is registered in lspconfig.lua.)
-- - keymap preset 'default': <C-y> accept, <C-space> docs, <Tab> snippet nav.
-- - 'fuzzy.implementation = "lua"': pure-Lua matcher, no binary needed. Switch
--   to 'prefer_rust_with_warning' for the faster Rust matcher.

vim.pack.add({
	-- version pins replicate the previous lazy.nvim ranges (blink "1.*", LuaSnip "2.*").
	-- vim.version.range picks the latest matching tagged release instead of main,
	-- e.g. main for blink.cmp tracks the incompatible v2 rewrite.
	{ src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.x") },
	{ src = "https://github.com/L3MON4D3/LuaSnip", version = vim.version.range("2.x") },
	"https://github.com/rafamadriz/friendly-snippets",
})

-- Make the built-in snippet collections available.
require("luasnip.loaders.from_vscode").lazy_load()

require("blink.cmp").setup({
	keymap = { preset = "default" }, -- see :help blink-cmp-config-keymap

	appearance = {
		nerd_font_variant = "normal", -- text labels instead of nerd-font icons
		use_nvim_cmp_as_default = true,
		kind_icons = {
			Text = "Text", Method = "Method", Function = "Function", Constructor = "Constructor",
			Field = "Field", Variable = "Variable", Class = "Class", Interface = "Interface",
			Module = "Module", Property = "Property", Unit = "Unit", Value = "Value",
			Enum = "Enum", Keyword = "Keyword", Snippet = "Snippet", Color = "Color",
			File = "File", Reference = "Reference", Folder = "Folder", EnumMember = "EnumMember",
			Constant = "Constant", Struct = "Struct", Event = "Event", Operator = "Operator",
			TypeParameter = "TypeParameter",
		},
	},

	completion = {
		ghost_text = { enabled = false }, -- turn on to preview completion inline
		documentation = { auto_show = true, auto_show_delay_ms = 500 },
		menu = {
			draw = { columns = { { "label", "label_description", gap = 1 }, { "kind_icon" } } },
		},
	},

	sources = {
		default = { "lsp", "path", "snippets", "lazydev", "buffer" },
		providers = {
			lazydev = { module = "lazydev.integrations.blink", score_offset = 100 }, -- prefer Neovim-API suggestions
		},
	},

	snippets = { preset = "luasnip" },
	fuzzy = { implementation = "lua" }, -- 'prefer_rust_with_warning' for speed
	signature = { enabled = false }, -- disable the signature-help popup
})