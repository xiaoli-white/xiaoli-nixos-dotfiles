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

vim.lsp.enable("sourcekit")
vim.lsp.enable("nixd")
