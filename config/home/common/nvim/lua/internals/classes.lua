---@meta

---@class Mappings
---@field desc? string
---@field lhs string
---@field rhs string|function
---@field opts? vim.keymap.set.Opts

---@class MappingSection
---@field a? Mappings[] n, v, x
---@field n? Mappings[] normal
---@field i? Mappings[] insert
---@field v? Mappings[] visual
---@field x? Mappings[] select
---@field t? Mappings[] term

---@alias MappingTable table<string, MappingSection>

---@class PluginConfig
---@field spec LazyPluginSpec -- `opts` or `config` must not be specified here
---@field opts? fun(): table
---@field config? fun(self: LazyPlugin, opts: table)
---@field mappings? fun(): MappingTable
---@field disable? boolean
---@field base46? string|string[] -- base46 cache name
--- `opts` and `mappings` must be functions if they call `require` to a plugin module, because the `PluginConfig` is first evaluated before loading the plugin

---@class LanguageConfig
---@field lsp_name? string|string[]    -- require("lspconfig").<lsp_name>.setup(<lsp_config>)
---@field lsp_config? table|table<string, table> -- if `lsp_name` is a list, `lsp_config` is a table whose keys corresponds to the LSP names
---@field formatter? string|string[]   -- formatter from conform.nvim. If "lsp", falls back to LSP formatter
---@field autocmd? fun()
---@field indent? number
---@field fts? string[]  -- filetypes to apply (file name not included)
