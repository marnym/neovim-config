--- @type vim.lsp.Config
return {
    settings = {
        ['nil'] = {
            nix = {
                maxMemoryMB = 2560,
                flake = {
                    autoArchive = true,
                    autoEvalInputs = true,
                    nixpkgsInputName = 'nixpkgs',
                },
            },
        },
    },
}
