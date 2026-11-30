return {

    {
        "milanglacier/minuet-ai.nvim",
        event = "VeryLazy",
        config = function()
            require("minuet").setup({
                virtualtext = {
                    auto_trigger_ft = {},
                    keymap = {
                        accept = "<A-a>",
                        accept_line = "<A-A>",
                        accept_n_lines = "<A-z>",
                        prev = "<A-[>",
                        next = "<A-]>",
                        dismiss = "<A-e>",
                    },
                },
                provider = "openai_fim_compatible",
                provider_options = {
                    openai_fim_compatible = {
                        api_key = "NVIM_MINUET_DEEPSEEK_API_KEY",
                        name = "deepseek",
                        optional = {
                            max_tokens = 256,
                            top_p = 0.9,
                        },
                    },
                },
            })
        end,
        keys = {
            {
                "<leader>mt",
                function()
                    require("minuet.virtualtext").action.toggle_auto_trigger()
                end,
                desc = "Toggle Minuet Auto Trigger",
            },
            {
                "<leader>me",
                function()
                    require("minuet.virtualtext").action.enable_auto_trigger()
                end,
                desc = "Enable Minuet Auto Trigger",
            },
            {
                "<leader>md",
                function()
                    require("minuet.virtualtext").action.disable_auto_trigger()
                end,
                desc = "Disable Minuet Auto Trigger",
            },
        },
    },
    { "nvim-lua/plenary.nvim" },
}
