vim.lsp.config("nixd", {
    cmd = { "nixd", "--semantic-tokens=true" },
    filetypes = { "nix" },
    root_markers = { "flake.nix", ".git" },
    settings = {
        nixd = {
            nixpkgs = {
                expr = '(builtins.getFlake ("git+file://" + toString ./.)).nixosConfigurations.xiaoli-nixos.pkgs',
            },
            options = {
                nixos = {
                    expr = '(builtins.getFlake ("git+file://" + toString ./.)).nixosConfigurations.xiaoli-nixos.options',
                },
                ["home-manager"] = {
                    expr = '(builtins.getFlake (toString ./.)).homeConfigurations."xiaoli@xiaoli-nixos".options',
                },
            },
            formatting = { command = { "nixfmt" } },
        },
    },
})
-- Mason's marksman is a self-contained .NET binary and needs this on NixOS (no libicu).
vim.lsp.config("marksman", {
    cmd_env = { DOTNET_SYSTEM_GLOBALIZATION_INVARIANT = "1" },
})
vim.lsp.config("clangd", {
    capabilities = {
        offsetEncoding = { "utf-16" },
    },
    root_markers = {
        "compile_commands.json",
        "compile_flags.txt",
        "configure.ac",
        "Makefile",
        "configure.in",
        "config.h.in",
        "meson.build",
        "meson_options.txt",
        "build.ninja",
        ".git",
    },
    cmd = {
        "clangd",
        "--background-index",
        "--clang-tidy",
        "--header-insertion=iwyu",
        "--completion-style=detailed",
        "--function-arg-placeholders",
        "--fallback-style=llvm",
    },
    init_options = {
        usePlaceholders = true,
        completeUnimported = true,
        clangdFileStatus = true,
    },
})
vim.lsp.config("gopls", {
    init_options = {
        semanticTokens = true,
    },
    settings = {
        gopls = {
            gofumpt = true,
            codelenses = {
                gc_details = false,
                generate = true,
                regenerate_cgo = true,
                run_govulncheck = true,
                test = true,
                tidy = true,
                upgrade_dependency = true,
                vendor = true,
            },
            hints = {
                assignVariableTypes = true,
                compositeLiteralFields = true,
                compositeLiteralTypes = true,
                constantValues = true,
                functionTypeParameters = true,
                parameterNames = true,
                rangeVariableTypes = true,
            },
            analyses = {
                nilness = true,
                unusedparams = true,
                unusedwrite = true,
                useany = true,
            },
            usePlaceholders = true,
            completeUnimported = true,
            staticcheck = true,
            directoryFilters = { "-.git", "-.vscode", "-.idea", "-.vscode-test", "-node_modules" },
        },
    },
})
vim.lsp.config("jsonls", {
    before_init = function(_, new_config)
        new_config.settings.json.schemas = new_config.settings.json.schemas or {}
        vim.list_extend(new_config.settings.json.schemas, require("schemastore").json.schemas())
    end,
    settings = {
        json = {
            format = {
                enable = true,
            },
            validate = { enable = true },
        },
    },
})
vim.lsp.config("ruff", {
    cmd_env = { RUFF_TRACE = "messages" },
    init_options = {
        settings = {
            logLevel = "error",
        },
    },
})
vim.lsp.config("vtsls", {
    filetypes = {
        "javascript",
        "javascriptreact",
        "javascript.jsx",
        "typescript",
        "typescriptreact",
        "typescript.tsx",
        "vue",
    },
    settings = {
        complete_function_calls = true,
        vtsls = {
            enableMoveToFileCodeAction = true,
            autoUseWorkspaceTsdk = true,
            experimental = {
                maxInlayHintLength = 30,
                completion = {
                    enableServerSideFuzzyMatch = true,
                },
            },
        },
        typescript = {
            updateImportsOnFileMove = { enabled = "always" },
            suggest = {
                completeFunctionCalls = true,
            },
            inlayHints = {
                enumMemberValues = { enabled = true },
                functionLikeReturnTypes = { enabled = true },
                parameterNames = { enabled = "literals" },
                parameterTypes = { enabled = true },
                propertyDeclarationTypes = { enabled = true },
                variableTypes = { enabled = false },
            },
        },
    },
})
local function vue_ts_plugin_location()
    local exe = vim.fn.exepath("vue-language-server")
    if exe == "" then
        return nil
    end
    local prefix = vim.fs.dirname(vim.fs.dirname(exe))
    local candidates = {
        prefix .. "/lib/language-tools/node_modules/@vue/language-server",
        prefix .. "/lib/language-tools/node_modules/@vue/typescript-plugin",
        prefix .. "/lib/language-tools/packages/language-server",
        prefix .. "/lib/language-tools/packages/typescript-plugin",
        prefix .. "/node_modules/@vue/language-server",
        prefix .. "/node_modules/@vue/typescript-plugin",
    }
    for _, path in ipairs(candidates) do
        if vim.fn.isdirectory(path) == 1 then
            return path
        end
    end
end
local vue_plugin = vue_ts_plugin_location()
if vue_plugin then
    vim.lsp.config("vtsls", {
        settings = {
            vtsls = {
                tsserver = {
                    globalPlugins = {
                        {
                            name = "@vue/typescript-plugin",
                            location = vue_plugin,
                            languages = { "vue" },
                            configNamespace = "typescript",
                            enableForWorkspaceTypeScriptVersions = true,
                        },
                    },
                },
            },
        },
    })
end
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if client and client.name == "ruff" then
            client.server_capabilities.hoverProvider = false
        end
    end,
})
vim.lsp.enable({
    "clangd",
    "neocmake",
    "dartls",
    "gopls",
    "jsonls",
    "kotlin_language_server",
    "pyright",
    "ruff",
    "taplo",
    "vtsls",
    "vue_ls",
    "sourcekit",
    "nixd",
})
require("lspconfig").asm_lsp.setup({})
