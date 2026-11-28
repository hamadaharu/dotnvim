return {
  'nvim-orgmode/orgmode',
  ft = "org",
  config = function()
    require('orgmode').setup({
      org_agenda_files = '~/org/**/*',
      org_default_notes_file = '~/org/refile.org',
      org_todo_keywords = { "TODO", "DOING", "|", "DONE" },
      org_startup_folded = 'overview',
      org_blank_before_new_entry = { heading = false, plain_list_item = false },
      org_cycle_separator_lines = 1
    })
    -- Experimental LSP support
    vim.lsp.enable('org')
    -- Use 2 tab
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "org",
      callback = function()
        vim.opt_local.shiftwidth = 2
        vim.opt_local.tabstop = 2
        vim.opt_local.softtabstop = 2
        vim.opt_local.expandtab = true
        vim.opt_local.foldlevel = 0
      end,
    })
  end,
}
