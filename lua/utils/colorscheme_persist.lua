-- Persist user's chosen colorscheme without plugins.
-- Strategy:
--   1. load()  -> apply saved scheme (or fallback) on startup
--   2. setup() -> register autocmd so that every subsequent :colorscheme is saved
-- This order is important: load first, then setup, so that
-- the scheme from the default config doesn't overwrite the saved scheme.

local M = {}

local cache_file = vim.fn.stdpath("cache") .. "/colorscheme"
local fallback = "catppuccin"

local function read_saved()
  local f = io.open(cache_file, "r")
  if not f then return nil end
  local name = f:read("*a"):gsub("%s+", "")
  f:close()
  return name ~= "" and name or nil
end

local function save()
  if not vim.g.colors_name or vim.g.colors_name == "" then return end
  local f = io.open(cache_file, "w")
  if f then
    f:write(vim.g.colors_name)
    f:close()
  end
end

local function exists(name)
  for _, s in ipairs(vim.fn.getcompletion("", "color")) do
    if s == name then return true end
  end
  return false
end

function M.load()
  local name = read_saved()
  if not name or not exists(name) then
    name = fallback
  end
  pcall(vim.cmd.colorscheme, name)
end

function M.setup()
  vim.api.nvim_create_autocmd("ColorScheme", {
    group = vim.api.nvim_create_augroup("ColorschemePersist", { clear = true }),
    callback = save,
  })
end

M.load()
M.setup()

return M
