return {
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {},
  },
  {
    "hasansujon786/super-kanban.nvim",
    enabled = false,
    dependencies = {
      "folke/snacks.nvim",
    },
    cmd = { "SuperKanban" },
    keys = {
      { "<leader>kb", "<cmd>SuperKanban open<cr>", desc = "Open Kanban Board" },
    },
    config = function()
      require("super-kanban").setup({
        note_popup = {
          win_options = {
            wrap = true,
          },
        },
        markdown = {
          notes_dir = "./tasks/",
          list_heading = "h2",
          default_template = {
            "## Backlog\n",
            "## Todo\n",
            "## Work in progress\n",
            "## Completed\n",
          },
        },
        mappings = {
          ["H"] = "move_left",
          ["J"] = "move_down",
          ["K"] = "move_up",
          ["L"] = "move_right",
        },
        card = {
          width = 0, -- ikut lebar list / auto
          height = 2, -- ramping; naikkan ke 3 jika terasa terlalu sempit
          border = "none",
          win_options = {
            wrap = true,
            linebreak = true,
            scrolloff = 0,
          },
        },
        list = {
          width = 34,
          height = 0.94,
          border = { "", "", "", "", "", "─", "", "" }, -- pemisah tipis di bawah saja
          win_options = {},
        },
        board = {
          width = 0,
          height = vim.o.lines - 1,
          border = "none",
          padding = { top = 0, left = 1 },
          win_options = {},
        }
      })
    end,
  }
}
