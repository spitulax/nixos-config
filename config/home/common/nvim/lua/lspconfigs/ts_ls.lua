local plugins = {}

if vim.env.VUE_LS_PATH ~= nil then
    table.insert(plugins, {
        name = "@vue/typescript-plugin",
        location = vim.env.VUE_LS_PATH .. "/lib/language-tools/packages/language-server",
        languages = { "vue" },
    })
end

---@type LspConfig
return {
    filetypes = {
        "javascript",
        "typescript",
        "typescriptreact",
        "javascriptreact",
        "vue",
    },
    -- ts_ls aborts when `deno.json` is on the root dir, took me too long to debug it
    root_dir = function(bufnr, on_dir)
        local root_markers = {
            "package-lock.json",
            "yarn.lock",
            "pnpm-lock.yaml",
            "bun.lockb",
            "bun.lock",
            "deno.lock",
        }
        local project_root = vim.fs.root(bufnr, root_markers)
        on_dir(project_root or vim.fn.getcwd())
    end,
    init_options = {
        plugins = plugins,
    },
}
