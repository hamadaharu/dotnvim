local o = vim.opt

-- =============================================================
-- Search
-- =============================================================
o.showmatch = true          -- highlight matching brackets
o.ignorecase = true         -- case-insensitive search
o.hlsearch = true           -- highlight search results
o.incsearch = true          -- incremental search
o.wildmode = "full"         -- command-line autocomplete mode

-- =============================================================
-- Mouse & clipboard
-- =============================================================
o.mouse = "a"               -- enable mouse in all modes
o.clipboard = "unnamedplus" -- use the system clipboard

-- =============================================================
-- Indentation
-- =============================================================
o.tabstop = 4               -- width of a tab
o.softtabstop = 4           -- tab counts as 4 spaces on <BS>
o.expandtab = true          -- tabs become spaces
o.shiftwidth = 4            -- autoindent width
o.autoindent = true         -- new lines copy the previous indent
o.smartindent = true        -- syntax-aware indentation

-- =============================================================
-- Appearance
-- =============================================================
o.number = true             -- absolute line numbers
o.relativenumber = true     -- relative line numbers
o.cursorline = true         -- highlight the cursor line
o.signcolumn = "yes"        -- always show sign column (avoids shifting)
o.laststatus = 3            -- single global statusline
o.linebreak = true          -- wrap at word boundaries
o.breakindent = true        -- wrapped lines keep indentation

-- =============================================================
-- Scrolling & splits
-- =============================================================
o.ttyfast = true            -- faster scrolling
o.sidescroll = 1            -- horizontal scroll by 1 column
o.so = 999                  -- keep cursor centered
o.splitbelow = true         -- horizontal splits below
o.splitright = true         -- vertical splits to the right

-- =============================================================
-- Folding
-- =============================================================
o.foldlevel = 20
-- o.foldmethod = "expr"
-- o.foldexpr = "nvim_treesitter#foldexpr()"

-- =============================================================
-- Files & undo
-- =============================================================
o.exrc = true               -- source local .nvimrc / .exrc
o.autowriteall = true       -- auto save

-- Persistent undo: history is written to disk, so `:earlier`
-- still works after a crash or file conflict.
local undodir = vim.fn.stdpath("state") .. "/undo"
vim.fn.mkdir(undodir, "p")
o.undodir = undodir
o.undofile = true

-- Backups disabled (some servers have issues with backup files, #649).
-- Trade-off: the previous file is not copied automatically on overwrite.
o.backup = false
o.writebackup = false

-- Optional: put swap in tmpfs so it vanishes on reboot.
-- vim.opt.directory = "/tmp"

-- =============================================================
-- Performance & diagnostics
-- =============================================================
o.updatetime = 300          -- default 4000ms is too slow for LSP
vim.loader.enable()         -- bytecode loader (must run early)

-- =============================================================
-- Session
-- =============================================================
o.sessionoptions = "buffers,curdir,folds,globals,tabpages,winsize,winpos"

-- =============================================================
-- Disable netrw (usually replaced by oil.nvim / neo-tree)
-- =============================================================
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- =============================================================
-- Filetype
-- =============================================================
vim.cmd([[filetype plugin indent on]])

local ft_group = vim.api.nvim_create_augroup("UserFileType", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
  group = ft_group,
  pattern = "php",
  command = "setlocal autoindent",
})
vim.api.nvim_create_autocmd("FileType", {
  group = ft_group,
  pattern = "javascriptreact",
  command = "setlocal tabstop=2 softtabstop=2 shiftwidth=2 expandtab",
})
