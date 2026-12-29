return {
    'echasnovski/mini.nvim',
    enabled = true,
    config = function()
        local pairs = require 'mini.pairs'
        pairs.setup()

        local diff = require 'mini.diff'
        diff.setup({
            view = { style = 'sign' },
            -- same direction as Ctrl+i (forward) and Ctrl+o (backward)
            mappings = {
                goto_next = ']i',
                goto_prev = ']o',
            },
        })
        vim.keymap.set('n', '<leader>go', function() diff.toggle_overlay(0) end, { desc = 'Toggle git diff overlay' })
    end
}
