return {
	"mrjones2014/smart-splits.nvim",
    event = "VeryLazy",
    lazy = true,
    keys = {
        -- Resize
        {"<A-Left>", function() require("smart-splits").resize_left(2) end, mode = { "n" }},
		{"<A-Down>", function() require("smart-splits").resize_down(2) end, mode = { "n" }},
		{"<A-Up>", function() require("smart-splits").resize_up(2) end, mode = { "n" }},
		{"<A-Right>", function() require("smart-splits").resize_right(2) end, mode = { "n" }},
        -- Move Cursor
        { "<C-h>", function() require("smart-splits").move_cursor_left()  end, mode = "n", desc = "Move to left split" },
        { "<C-j>", function() require("smart-splits").move_cursor_down()  end, mode = "n", desc = "Move to down split" },
        { "<C-k>", function() require("smart-splits").move_cursor_up()    end, mode = "n", desc = "Move to up split" },
        { "<C-l>", function() require("smart-splits").move_cursor_right() end, mode = "n", desc = "Move to right split" },
    }
}
