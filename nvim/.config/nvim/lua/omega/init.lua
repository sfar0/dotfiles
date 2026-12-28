-- omega/init.lua: turns the config on.
-- Order matters: core/ first (base behaviour), then hooks (must exist before
-- the first vim.pack.add), then each plugin in the order they need to load.

require("omega.core.options")
require("omega.core.keymaps")
require("omega.core.autocmds")

-- ---------------------------------------------------------------------------
-- vim.pack install/update hooks
-- vim.pack (Neovim built-in plugin manager) installs plugins on demand with
-- vim.pack.add(). Some plugins need a build step after being installed or
-- updated. These hooks must be registered BEFORE the first vim.pack.add() so
-- they also fire the very first time plugins are installed on a new machine.
-- To disable a hook, remove its line from the table below.
--   type "vim"    -> command executed inside Neovim (e.g. :TSUpdate)
--   type "shell"  -> shell command run inside the plugin's directory (builds)
-- ---------------------------------------------------------------------------
local build_after_change = {
	["nvim-treesitter"] = { cmd = "TSUpdate", type = "vim" }, -- compile tree-sitter parsers
	["telescope-fzf-native.nvim"] = { cmd = "make", type = "shell" }, -- native fzf sorter
	["LuaSnip"] = { cmd = "make install_jsregexp", type = "shell" }, -- regex support in snippets
}

local function plug_dir(name)
	return vim.fs.joinpath(vim.fn.stdpath("data"), "site", "pack", "core", "opt", name)
end

vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		local build = build_after_change[name]
		if not build or (kind ~= "install" and kind ~= "update") then
			return
		end
		if not ev.data.active then
			vim.cmd.packadd(name) -- make the plugin loadable
		end
		if build.type == "shell" then
			vim.system(build.cmd, { cwd = plug_dir(name), text = true }):wait()
		else
			vim.cmd(build.cmd)
		end
	end,
})

-- ---------------------------------------------------------------------------
-- Plugins
-- Each file in plugins/ declares which external plugins it needs (vim.pack.add)
-- and configures them. Load order here must respect real dependencies, e.g.
-- blink.cmp must load before lspconfig.lua (it reads blink's LSP capabilities).
-- To disable a plugin: comment out its require line below, then run
-- `:lua vim.pack.del({ 'plugin-name' })` once to delete it from disk.
-- ---------------------------------------------------------------------------
require("omega.plugins.theme") -- colorscheme (load first)
require("omega.plugins.treesitter") -- syntax tree & better highlighting
require("omega.plugins.blink") -- autocompletion + snippets
require("omega.plugins.lualine") -- statusline (needs theme + devicons)
require("omega.plugins.mini") -- small editing utilities
require("omega.plugins.gitsigns") -- git signs in the gutter
require("omega.plugins.harpoon") -- quick file marks
require("omega.plugins.telescope") -- fuzzy finder (provides <leader>s*)
require("omega.plugins.lspconfig") -- LSP + mason (needs blink + telescope)
require("omega.plugins.format") -- code formatting
require("omega.plugins.lint") -- external linters
require("omega.plugins.markdown") -- markdown rendering
require("omega.plugins.undotree") -- visual undo history
-- require("omega.plugins.compilemode") -- compile mode
