-- core/options.lua: editor behaviour and look.
-- Each line is independent; change a value and restart Nvim to see the effect.

-- Leader keys: prefix for most custom mappings (<leader>x). If you change
-- these, every <leader>… shortcut changes. Only read before plugins load.
vim.g.mapleader = " "
vim.g.maplocalleader = " "

---------------------------------------------------------------------------
-- Text / spelling
---------------------------------------------------------------------------
vim.opt.textwidth = 97 -- soft line width used by formatting; raise/lower to taste
vim.opt.spell = false -- enable = spellchecker underlines; needs a spelllang
vim.opt.spelllang = { "en_us" } -- which dictionary to check against
vim.opt.spelloptions = "camel" -- treat camelCase as separate words for spelling

---------------------------------------------------------------------------
-- Appearance
---------------------------------------------------------------------------
vim.opt.termguicolors = true -- enable 24-bit color (needed by catppuccin)
vim.opt.background = "dark" -- colorscheme background variant

vim.g.have_nerd_font = false -- set to true for icon glyphs (needs a Nerd Font installed)

vim.opt.number = true -- show the current line number
vim.opt.relativenumber = true -- show other line numbers relative to cursor
vim.opt.cursorline = true -- highlight the line under the cursor

vim.opt.wrap = false -- false = long lines scroll sideways instead of wrapping
vim.opt.colorcolumn = "100" -- vertical guide at this column ('' to remove)
vim.opt.signcolumn = "yes" -- always reserve space for git/diagnostic signs
vim.opt.showmatch = true -- briefly jump to matching bracket
vim.opt.cmdheight = 1 -- default command-line height (raise if it gets cramped)
vim.opt.showmode = false -- false = rely on the statusline to show the mode
vim.opt.fillchars = { eob = " " } -- replace the '~' on empty lines with a space

-- Popup (completion/docs) look
vim.opt.completeopt = "menuone,noinsert,noselect" -- completion menu behaviour
vim.opt.pumheight = 10 -- max completion menu items; 0 = unlimited
vim.opt.pumblend = 10 -- completion menu transparency (0-100)
vim.opt.winblend = 0 -- floating window transparency (0-100)

-- Cursor: shape/behaviour per mode + blink timing. Remove the entry for any
-- mode to use that mode's default cursor.
vim.opt.guicursor =
	"n-v-c:block,i-ci-ve:block,r-cr:hor20,o:hor50,a:blinkwait700-blinkoff400-blinkon250-Cursor/lCursor,sm:block-blinkwait175-blinkoff150-blinkon175"

-- Folding (see also foldmethod below)
vim.opt.foldenable = true -- whether code folds are collapsed on open
vim.opt.foldcolumn = "0" -- width of the fold gutter on the left

---------------------------------------------------------------------------
-- Indentation
---------------------------------------------------------------------------
vim.opt.tabstop = 2 -- width a <Tab> is displayed as
vim.opt.shiftwidth = 2 -- width used by auto/`>`/`<` indentation
vim.opt.softtabstop = 2 -- width <Tab>/<BS> act on while typing
vim.opt.expandtab = true -- true = indent with spaces, false = real tabs
vim.opt.smartindent = true -- auto-indent new lines (language-aware)
vim.opt.autoindent = true -- new lines copy the previous line's indent

---------------------------------------------------------------------------
-- Search
---------------------------------------------------------------------------
vim.opt.ignorecase = true -- make search case-insensitive...
vim.opt.smartcase = true -- ...unless the search contains an uppercase letter
vim.opt.hlsearch = true -- keep search matches highlighted after <CR>
vim.opt.incsearch = true -- preview the first match as you type

---------------------------------------------------------------------------
-- Persistence (undo/backup)
---------------------------------------------------------------------------
local undodir = vim.fn.expand("~/.vim/undodir") -- where undo history is stored
vim.fn.mkdir(undodir, "p") -- create it on first run

vim.opt.backup = false -- no foo~ backup files
vim.opt.writebackup = false -- no temp backup while writing
vim.opt.swapfile = false -- no .swp swap files
vim.opt.undofile = true -- persist undo history across sessions
vim.opt.undodir = undodir

---------------------------------------------------------------------------
-- Timing
---------------------------------------------------------------------------
vim.opt.updatetime = 400 -- how often (ms) cursor-hold events fire; lower = faster autocommands, higher = less CPU
vim.opt.timeoutlen = 1000 -- ms a <leader> sequence waits for its second key
vim.opt.ttimeoutlen = 50 -- ms between a modifier and keypress (e.g. <C-s>)

---------------------------------------------------------------------------
-- Buffers / files
---------------------------------------------------------------------------
vim.opt.hidden = true -- true = switching buffers keeps unsaved changes
vim.opt.errorbells = false -- no error beep/flash
vim.opt.autoread = true -- reload file on disk changes (when not modified here)
vim.opt.autowrite = false -- false = never auto-save; true = save on navigation
vim.opt.autochdir = false -- false = cwd never follows the open file
vim.opt.modifiable = true -- allow editing buffers (false = read-only)

---------------------------------------------------------------------------
-- Editing behaviour
---------------------------------------------------------------------------
vim.opt.backspace = "indent,eol,start" -- let Backspace delete indent/EOL/start-of-line
vim.opt.iskeyword:append("-") -- treat '-' as part of a word (affects `w`/`*`)
vim.opt.path:append("**") -- allow :find/`gf` to search recursively
vim.opt.selection = "inclusive" -- 'v' includes the last char (exclusive otherwise)
vim.opt.mouse = "a" -- mouse works in all modes ('' = disable)
vim.opt.clipboard:append("unnamedplus") -- = use system clipboard for yank/paste. Remove to keep unnamed register instead.

---------------------------------------------------------------------------
-- Folding implementation
---------------------------------------------------------------------------
vim.opt.foldmethod = "expr" -- use expression (tree-sitter) folding...
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()" -- ...instead of manual folds
vim.opt.foldlevel = 99 -- start with every fold open

---------------------------------------------------------------------------
-- Splits (window division direction)
---------------------------------------------------------------------------
vim.opt.splitbelow = true -- :split opens the new window below
vim.opt.splitright = true -- :vsplit opens the new window to the right

---------------------------------------------------------------------------
-- Command-line
---------------------------------------------------------------------------
vim.opt.wildmenu = true -- completion menu below the command line
vim.opt.wildmode = "longest:full,full" -- Tab completes longest match, then cycles

---------------------------------------------------------------------------
-- Misc / performance
---------------------------------------------------------------------------
vim.opt.scrolloff = 10 -- keep N lines visible above/below the cursor
vim.opt.sidescrolloff = 10 -- keep N columns visible left/right while scrolling
vim.opt.synmaxcol = 300 -- stop syntax highlighting past this column (perf)
vim.opt.conceallevel = 2 -- collapse markup (needed by obsidian/markdown tools)
vim.opt.concealcursor = "" -- don't hide text under the cursor in mkdown
vim.opt.isfname:append("@-@") -- treat '@' as part of filename chars
vim.g.editorconfig = true -- apply repo .editorconfig files
vim.opt.diffopt:append("linematch:60") -- better diff alignment preview
vim.opt.redrawtime = 10000 -- slow down redraw instead of aborting on huge files
vim.opt.maxmempattern = 20000 -- allow bigger pattern searches (rare)