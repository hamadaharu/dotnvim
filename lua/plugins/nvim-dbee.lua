return {
    "kndndrj/nvim-dbee",
    cmd = { "Dbee", "DbeeOpen", "DbeeToggle" },  -- lazy via command
    dependencies = {
        "MunifTanjim/nui.nvim",
    },
    build = function()
        require("dbee").install()
    end,
    config = function()
        require("dbee").setup(--[[optional config]])
    end,
}
