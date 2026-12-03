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
            require("neodarcula").setup(opts)
            vim.cmd.colorscheme("neodarcula")
            vim.api.nvim_set_hl(0, "@type", { fg = "#6FAFBD" })                  -- class names
            vim.api.nvim_set_hl(0, "@function.method.call", { fg = "#56A8F5" })  -- method calls
            vim.api.nvim_set_hl(0, "@function.call", { fg = "#56A8F5" })
            vim.api.nvim_set_hl(0, "@variable.member", { fg = "#C77DBB" })       -- fields

            -- jdtls semantic tokens override treesitter, so color them too
            vim.api.nvim_set_hl(0, "@lsp.type.class", { link = "@type" })
            vim.api.nvim_set_hl(0, "@lsp.typemod.class.public", { link = "@type" })
            vim.api.nvim_set_hl(0, "@lsp.typemod.class.typeArgument", { link = "@type" })
            vim.api.nvim_set_hl(0, "@lsp.type.interface", { link = "@type" })
            vim.api.nvim_set_hl(0, "@lsp.type.enum", { link = "@type" })
            vim.api.nvim_set_hl(0, "@lsp.type.method", { link = "@function.method.call" })
            vim.api.nvim_set_hl(0, "@lsp.type.property", { link = "@variable.member" })
        end,
    },
}
