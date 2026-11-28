require('options')
if vim.g.neovide then
    require("neovide")
end

require('keymaps')
require('autocmd')
require('configs.lazy')

-- enable autosave
require('utils.autosave')
-- persist colorscheme
require("utils.colorscheme_persist")

function Inspect(table)
  print(vim.inspect(table))
end
