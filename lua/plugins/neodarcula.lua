-- PyCharm / IntelliJ "Dark" style: most code is plain text, only a few things get color.
local c = {
    fg         = "#BCBEC4", -- default text (variables, params, types, calls, operators, punctuation)
    keyword    = "#CF8E6D", -- keywords, True/False/None, null, primitive types in Java
    string     = "#6AAB73",
    docstring  = "#5F826B",
    number     = "#2AACB8",
    comment    = "#7A7E85",
    func_decl  = "#56A8F5", -- function / method declarations only
    field      = "#C77DBB", -- Java fields, JSON keys
    annotation = "#B3AE60", -- @decorators / @Annotations
    self       = "#94558D", -- python self / cls
    builtin    = "#8888C6", -- python builtins (print, len, str, ...)
    tag        = "#D5B778", -- html tags
}

local function apply()
    local set = vim.api.nvim_set_hl

    -- 1. Wipe every treesitter / LSP semantic group so nothing keeps a stray color
    local keep = { "^@markup", "^@diff", "^@comment%.", "^@text" }
    for name, _ in pairs(vim.api.nvim_get_hl(0, {})) do
        if name:sub(1, 1) == "@" then
            local skip = false
            for _, p in ipairs(keep) do
                if name:match(p) then skip = true break end
            end
            if not skip then set(0, name, {}) end
        end
    end

    -- 2. Groups that would otherwise fall back to a colored parent (e.g. @function.call -> @function)
    for _, g in ipairs({
        "@function.call", "@function.method.call", "@constructor", "@type", "@type.definition",
        "@variable", "@variable.parameter", "@variable.member", "@property", "@module",
        "@constant", "@operator", "@punctuation",
    }) do
        set(0, g, {})
    end

    -- 3. The few colored things
    set(0, "@keyword", { fg = c.keyword })
    set(0, "@keyword.operator", { fg = c.keyword }) -- and / or / not / in
    set(0, "@boolean", { fg = c.keyword })
    set(0, "@constant.builtin", { fg = c.keyword }) -- None, null
    set(0, "@type.builtin", { fg = c.keyword })     -- int, void, boolean (Java)
    set(0, "@variable.builtin", { fg = c.keyword }) -- this (Java)

    set(0, "@string", { fg = c.string })
    set(0, "@character", { fg = c.string })
    set(0, "@string.escape", { fg = c.keyword })
    set(0, "@string.documentation", { fg = c.docstring, italic = true })
    set(0, "@number", { fg = c.number })
    set(0, "@comment", { fg = c.comment, italic = true })

    set(0, "@function", { fg = c.func_decl })
    set(0, "@function.method", { fg = c.func_decl })
    set(0, "@attribute", { fg = c.annotation })
    set(0, "@attribute.builtin", { fg = c.annotation })

    -- Python specifics
    set(0, "@variable.builtin.python", { fg = c.self })
    set(0, "@function.builtin.python", { fg = c.builtin })
    set(0, "@type.builtin.python", { fg = c.builtin })

    -- Java specifics: fields are purple, static final constants italic purple
    set(0, "@variable.member.java", { fg = c.field })
    set(0, "@constant.java", { fg = c.field, italic = true })
    set(0, "@lsp.type.property.java", { fg = c.field })
    set(0, "@lsp.typemod.property.static.java", { fg = c.field, italic = true })

    -- Other filetypes
    set(0, "@property.json", { fg = c.field })
    set(0, "@tag", { fg = c.tag })
    set(0, "@tag.attribute", { fg = c.fg })
    set(0, "@tag.delimiter", { fg = c.tag })

    -- Vim's default links color these yellow; make them plain
    set(0, "Delimiter", {})
    set(0, "Type", {})
end

return {
    {
        "pmouraguedes/neodarcula.nvim",
        lazy = false,
        priority = 1000,
        opts = {
            transparent = true, -- Enable transparent background
            dim = true,         -- Dim inactive windows with a black background
        },
        config = function(_, opts)
            local neodarcula = require("neodarcula")
            neodarcula.colors.fg = c.fg -- PyCharm's default text color (softer than #DDDDDD)
            neodarcula.setup(opts)

            vim.api.nvim_create_autocmd("ColorScheme", {
                pattern = "neodarcula",
                callback = apply,
            })
            vim.cmd.colorscheme("neodarcula")
        end,
    },
}
