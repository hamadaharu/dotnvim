local M = {}

local GROUP = "UserAutoSave"

local state = {
	enabled = true,
	events = { "FocusLost", "InsertLeave", "BufLeave" },
	save_on_exit = true,
	write_all_buffers = false,
	filetype_exclude = {},
	keymap = "<leader>s",
}

local function should_save(buf)
	if not vim.api.nvim_buf_is_loaded(buf) then return false end
	if not vim.bo[buf].modified then return false end
	if not vim.bo[buf].modifiable then return false end
	if vim.bo[buf].readonly then return false end
	if vim.bo[buf].buftype ~= "" then return false end
	if vim.api.nvim_buf_get_name(buf) == "" then return false end
	if vim.tbl_contains(state.filetype_exclude, vim.bo[buf].filetype) then return false end
	return true
end

local function write_buf(buf)
	local ok, err = pcall(function()
		vim.api.nvim_buf_call(buf, function()
			vim.cmd("silent update")
		end)
	end)
	if not ok then
		vim.notify(
			("autosave: gagal menyimpan %s — %s"):format(vim.api.nvim_buf_get_name(buf), err),
			vim.log.levels.WARN
		)
	end
end

local function save_all()
	for _, buf in ipairs(vim.api.nvim_list_bufs()) do
		if should_save(buf) then write_buf(buf) end
	end
end

local function on_trigger(args)
	if state.write_all_buffers then
		save_all()
		return
	end
	local buf = args.buf or vim.api.nvim_get_current_buf()
	if should_save(buf) then write_buf(buf) end
end

local function set_keymap()
	if not state.keymap or state.keymap == "" then return end
	vim.keymap.set("n", state.keymap, function()
		local on = M.toggle()
		vim.notify("autosave: " .. (on and "ON" or "OFF"), vim.log.levels.INFO)
	end, { desc = "Autosave: toggle", silent = true })
end

function M.apply()
	vim.api.nvim_create_augroup(GROUP, { clear = true })
	if not state.enabled then return end

	if #state.events > 0 then
		vim.api.nvim_create_autocmd(state.events, {
			group = GROUP,
			callback = on_trigger,
		})
	end

	if state.save_on_exit then
		vim.api.nvim_create_autocmd("VimLeavePre", {
			group = GROUP,
			callback = save_all,
		})
	end
end

function M.enable()  state.enabled = true;  M.apply() end
function M.disable() state.enabled = false; M.apply() end
function M.toggle()
	state.enabled = not state.enabled
	M.apply()
	return state.enabled
end

function M.is_enabled() return state.enabled end
function M.save_all()   save_all() end
function M.save_buffer(buf)
	buf = buf or vim.api.nvim_get_current_buf()
	if should_save(buf) then write_buf(buf) end
end

function M.setup(opts)
	opts = opts or {}
	for k, v in pairs(opts) do
		if state[k] ~= nil then state[k] = v end
	end
	M.apply()
	set_keymap()
	return M
end

M.apply()
set_keymap()

return M
