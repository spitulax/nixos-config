local function eval_parser(self, ctx)
    local ft = vim.bo[ctx.buf].filetype
    local ext = vim.fn.fnamemodify(ctx.filename, ":e")
    local options = self.options
    local parser = options
        and (
            (options.ft_parsers and options.ft_parsers[ft])
            or (options.ext_parsers and options.ext_parsers[ext])
        )
    if parser then
        return { "--parser", parser }
    end
end

local function get_args(self, ctx)
    local args = eval_parser(self, ctx) or { "--stdin-filepath", "$FILENAME" }
    return vim.list_extend(args, { "--tab-width=4", "--prose-wrap", "always" })
end

return function()
    return {
        command = "prettier",
        args = function(self, ctx)
            return get_args(self, ctx)
        end,
        cwd = require("conform.formatters.prettierd").cwd,
    }
end
