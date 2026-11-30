return {
    {
        "Mythos-404/xmake.nvim",
        event = "BufReadPost",
        cmd = { "Xmake" },
        opts = {
            on_save = {
                reload_project_info = true,
                lsp_compile_commands = { enable = true, output_dir = "build" },
            },
            lsp = { enable = true, language = "en-us" },
            runner = { type = "snacks" },
            execute = { type = "quickfix" },
            debuger = {
                rulus = { "debug", "releasedbg" },
                dap = { name = "Xmake Debug", type = "codelldb", request = "launch" },
            },
        },
    },
}
