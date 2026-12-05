return {
    {
        "AvengeMedia/base46",
        config = function()
            require("base46").setup()
            vim.cmd.colorscheme("dms")
        end,
    },
}
