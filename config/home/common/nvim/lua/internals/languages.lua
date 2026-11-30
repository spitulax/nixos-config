local M = {}

local utils = require("utils")

---@param config_path string
---@return table
local function make_configs(config_path)
    local configs = {}
    for name, _ in vim.fs.dir(config_path) do
        local ft = name:gsub(".lua", "", 1)
        local config = require(vim.fs.basename(config_path) .. "." .. ft)
        if vim.is_callable(config) then
            config = config()
        end
        if config.disable == nil || !config.disable then
            config.disable = nil
            configs[ft] = config
        end
    end
    return configs
end

---@param config LanguageConfig
---@param filename string
---@param callback fun(ft: string)
local function each_ft(config, filename, callback)
    for _, ft in ipairs(config.fts or { filename }) do
        callback(ft)
    end
end

---@param cond fun(config: LanguageConfig): boolean
---@param callback fun(config: LanguageConfig, ft: string)
local function each_config(cond, callback)
    ---@type table<string, LanguageConfig>
    local lang_configs = make_configs(utils.language_config_path)
    for f, config in pairs(lang_configs) do
        if cond(config) then
            each_ft(config, f, function(ft)
                callback(config, ft)
            end)
        end
    end
end

---@return table<string, vim.lsp.Config>
M.lsp_servers = function()
    return make_configs(utils.lsp_config_path)
end

---@return table<string, table>
M.formatters = function()
    return make_configs(utils.formatter_config_path)
end

---@return table<string, string[]>
M.formatters_by_ft = function()
    local formatters = {}
    each_config(function(config)
        return config.formatter ~= nil and config.formatter ~= "lsp"
    end, function(config, ft)
        if type(config.formatter) == "table" then
            formatters[ft] = config.formatter
        else
            formatters[ft] = { config.formatter }
        end
    end)
    return formatters
end

---@return string[]
M.fts_format_with_lsp = function()
    local fts = {}
    each_config(function(config)
        return config.formatter == "lsp"
    end, function(_, ft)
        table.insert(fts, ft)
    end)
    return fts
end

M.autocmds = function()
    each_config(function(config)
        return config.autocmd ~= nil or config.indent ~= nil
    end, function(config, ft)
        vim.api.nvim_create_autocmd("FileType", {
            pattern = ft,
            callback = function()
                if config.autocmd ~= nil then
                    config.autocmd()
                end

                if config.indent ~= nil then
                    if config.indent == "tab" then
                        utils.indent_tab()
                    else
                        local indent = config.indent
                        ---@cast indent number
                        utils.indent(indent)
                    end
                end
            end,
        })
    end)
end

return M
