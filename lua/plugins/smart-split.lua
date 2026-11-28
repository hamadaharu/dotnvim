return {
	"mrjones2014/smart-splits.nvim",
    lazy = false,
    keys = {
        {"<A-Left>", function() require("smart-splits").resize_left(2) end, mode = { "n" }},
		{"<A-Down>", function() require("smart-splits").resize_down(2) end, mode = { "n" }},
		{"<A-Up>", function() require("smart-splits").resize_up(2) end, mode = { "n" }},
		{"<A-Right>", function() require("smart-splits").resize_right(2) end, mode = { "n" }},
    },
	config = function()
        vim.keymap.set('n', '<C-h>', require('smart-splits').move_cursor_left)
        vim.keymap.set('n', '<C-j>', require('smart-splits').move_cursor_down)
        vim.keymap.set('n', '<C-k>', require('smart-splits').move_cursor_up)
        vim.keymap.set('n', '<C-l>', require('smart-splits').move_cursor_right)
	end,
}
