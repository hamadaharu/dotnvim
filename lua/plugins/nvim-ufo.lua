return {
    "kevinhwang91/nvim-ufo",
    dependencies = { "kevinhwang91/promise-async" },
    event = "BufReadPost",
    config = function()
        vim.o.foldcolumn = '1'
        vim.o.foldlevel = 99
        vim.o.foldlevelstart = 99
        vim.o.foldenable = true

        vim.api.nvim_set_hl(0, "Folded", { bg = "NONE" })
        vim.api.nvim_set_hl(0, "UfoFoldedBg", { bg = "NONE" })
        vim.api.nvim_set_hl(0, "UfoFoldedEllipsis", { bg = "NONE" })
        vim.o.fillchars = 'eob: ,fold: ,foldopen:·,foldsep: ,foldinner: ,foldclose:›'

        vim.keymap.set('n', 'zR', require('ufo').openAllFolds)
        vim.keymap.set('n', 'zM', require('ufo').closeAllFolds)

        require('ufo').setup({
            provider_selector = function(bufnr, filetype, buftype)
                if filetype == 'org' then
                    return ''
                end
                return {'treesitter', 'indent'}
            end
        })
    end
}
