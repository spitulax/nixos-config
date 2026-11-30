---@type vim.lsp.Config
return {
    settings = {
        pylsp = {
            plugins = {
                mccabe = {
                    enabled = false,
                },
                pycodestyle = {
                    maxLineLength = 100,
                    ignore = { "E203" },
                },
            },
        },
    },
}
