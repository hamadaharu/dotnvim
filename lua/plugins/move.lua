return {
  "fedepujol/move.nvim",
  keys = {
    -- Normal
    { "<A-j>", mode = "n", "<cmd>MoveLine(1)<CR>",  desc = "Move line down" },
    { "<A-k>", mode = "n", "<cmd>MoveLine(-1)<CR>", desc = "Move line up" },
    -- Insert
    { "<A-j>", mode = "i", "<Esc><cmd>MoveLine(1)<CR>",  desc = "Move line down" },
    { "<A-k>", mode = "i", "<Esc><cmd>MoveLine(-1)<CR>", desc = "Move line up" },
    -- Visual
    { "<A-j>", mode = "v", "<cmd>MoveBlock(1)<CR>",  desc = "Move block down" },
    { "<A-k>", mode = "v", "<cmd>MoveBlock(-1)<CR>", desc = "Move block up" },
  },
  config = function()
    require("move").setup({})
  end,
}
