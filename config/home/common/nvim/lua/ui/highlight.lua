-- https://github.com/NvChad/base46/blob/v2.5/lua/base46/themes/rosepine.lua
local M = {}

---@type Base46HLGroupsList
M.override = {
    CursorLineNr = { bold = true },
    Visual = { reverse = true },
    Cursor = { link = "Visual" }, -- Does not work and I gave up
    NvimTreeRootFolder = { fg = "green" },
    NvimTreeCursorLine = { link = "CursorLine" },
    Comment = { fg = "teal", italic = true },
    ["@comment"] = { link = "Comment" },
    Conditional = { bold = true },
    Keyword = { bold = true },
    Type = { bold = true },
    Typedef = { bold = true },
    TbTabOn = { fg = "blue" },
    St_cwd = { fg = "blue" },
    St_lspHints = { link = "StText" },
    St_lspError = { link = "StText" },
    St_lspWarning = { link = "StText" },
    St_lspInfo = { link = "StText" },
    TbFill = { fg = "NONE", bg = "NONE" },
    NonText = { fg = "line" },
    String = { fg = "blue" },
    ["@string"] = { link = "String" },
    SpecialChar = { link = "Special" },
    Delimiter = { fg = "light_grey" },
    ["@punctuation.bracket"] = { link = "Delimiter" },
    ["@punctuation.delimiter"] = { link = "Delimiter" },
}

---@type HLTable
M.add = {
    NvimTreeModifiedFile = { fg = "orange" },
    CurSearch = { fg = "black", bg = "red" },
    IncSearch = { fg = "black", bg = "red" },
    Search = { fg = "black", bg = "blue" },
    CursorLine = { bg = "none" },
    GitSignsCurrentLineBlame = { link = "Comment" },
    TbBufname = { link = "StText" },
    TabLineFill = { link = "TbFill" },
    SpecialChar = { link = "Special" },
    Tabs = { bg = "one_bg2" },
    TabsOn = { bg = "one_bg2", fg = "blue" },

    NeogitDiffContext = { bg = "black2" },
    NeogitDiffContextCursor = { bg = "black2" },
    NeogitDiffContextHighlight = { bg = "black2" },
    NeogitDiffAdditions = { fg = "green" },
    NeogitDiffAdd = { fg = "green", bg = "one_bg" },
    NeogitDiffAddCursor = { fg = "green", bg = "one_bg" },
    NeogitDiffAddHighlight = { fg = "green", bg = "one_bg" },
    NeogitDiffDeletions = { fg = "red" },
    NeogitDiffDelete = { fg = "red", bg = "one_bg" },
    NeogitDiffDeleteCursor = { fg = "red", bg = "one_bg" },
    NeogitDiffDeleteHighlight = { fg = "red", bg = "one_bg" },
}

return M
