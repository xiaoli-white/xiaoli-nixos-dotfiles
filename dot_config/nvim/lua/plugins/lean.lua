return {
    {
        "Julian/lean.nvim",
        event = { "BufReadPre *.lean", "BufNewFile *.lean" },
        dependencies = {
            "nvim-lua/plenary.nvim",
            "neovim/nvim-lspconfig",
        },
        config = function()
            vim.g.lean_config = {
                mappings = true,
                lsp = {
                    init_options = {
                        hasWidgets = true,
                    },
                },
            }
        end,
    },
}
