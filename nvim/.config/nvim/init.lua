-- Entry point for the whole config. Everything lives under lua/omega/.
vim.loader.enable() -- Faster module loading (cache compiled Lua). Safe to remove; only startup speed is affected.

require("omega")