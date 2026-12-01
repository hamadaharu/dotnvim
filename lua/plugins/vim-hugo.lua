return {
    "phelipetls/vim-hugo",
    event = { "BufReadPre *.html", "BufNewFile *.html" },
    config = function ()
        -- vim.treesitter.language.register('html', 'htmlhugo')
    end
}
