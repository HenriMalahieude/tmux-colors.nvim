local M = {}

local hl = vim.api.nvim_set_hl

function M.generic_highlights()
    -- Types
    hl(0, "@type",                      { link = "Type" })
    hl(0, "@type.builtin",              { link = "Type" })
    hl(0, "@type.definition",           { link = "Type" })

    --Functions
    hl(0, "@function",                  { link = "Identifier" })
    hl(0, "@function.call",             { link = "Identifier" })

    --Delimiters
    hl(0, "@punctuation.bracket",       { link = "Delimiter" })
end

function M.c_lang()
    -- Preprocessor and Other Macros
    hl(0, "@keyword.directive.c",         { link = "PreProc" })
    hl(0, "@keyword.directive.define.c",  { link = "PreProc" })  -- or PreProc, if Define isn't styled
    hl(0, "@keyword.import.c",            { link = "PreProc" })  -- or PreProc
    hl(0, "@constant.macro.c",            { link = "Constant" }) --
    hl(0, "@function.macro.c",            { link = "Macro" })    -- macro other
end

function M.setup()
    M.generic_highlights()
    M.c_lang()
end

return M
