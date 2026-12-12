require('vim._core.ui2').enable({})
require("config.lazy")
require('config.lsp')
require('config.set')
require('config.remap')

vim.api.nvim_set_hl(0, 'BlinkCmpSignatureHelpActiveParameter', { fg = '#ff9e64', bold = true })
