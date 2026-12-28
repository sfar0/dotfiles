-- mini.nvim: small, independent editing utilities (one suite, many modules).
-- Each `require("mini.<mod>").setup()` enables one feature. Remove a module's
-- setup call (and nothing else) to disable just that feature.
--   ai       - better text objects: va)  yinq  ci'
--   surround - add/delete/replace surroundings: saiw)  sd'  sr)'
--   pairs    - auto-close brackets/quotes while typing
--   comment  - toggle comments (gc in normal, gcc per line)
--   cursorword - underline the word under the cursor after 100ms
--   trailspace - highlight trailing whitespace

vim.pack.add({ "https://github.com/echasnovski/mini.nvim" })

require("mini.ai").setup({ n_lines = 500 }) -- search inside a 500-line window
require("mini.surround").setup()
require("mini.pairs").setup()
require("mini.comment").setup({})
require("mini.cursorword").setup({ delay = 100 })
require("mini.trailspace").setup({ only_in_normal_buffers = true })