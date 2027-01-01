-- Jumplist: positions that <C-o> (older) and <C-i> (newer) walk through.
-- See :help jumplist and :help shada
--
-- How nvim works by default:
--   - each window has its own jumplist, kept in memory (max 100 entries)
--   - "big" moves add an entry: G, gg, /, n, <C-]>, opening another file...
--   - on exit nvim merges the jumplist into the shada file on disk:
--     ~/.local/state/nvim/shada/main.shada
--   - that file is shared by all nvim instances and is loaded on startup, so
--     <C-o>/<C-i> could jump to files from other sessions, even to an old git
--     commit message (COMMIT_EDITMSG)
--
-- What the autocmd below changes:
--   - VimEnter fires after shada is loaded, so the loaded jumps are dropped and
--     every nvim starts with an empty jumplist
--   - jumps made after startup work as usual
--   - other running nvim instances are not affected
--   - jumps are still written to shada on exit, they are just ignored on startup
--   - the rest of shada (registers, marks, history, :oldfiles) is still restored
vim.api.nvim_create_autocmd('VimEnter', {
    desc = "Start each session with an empty jumplist",
    group = vim.api.nvim_create_augroup('clear-jumps-group', { clear = true }),
    callback = function()
        -- :clearjumps works on a single window, there are more with `nvim -O a b`
        for _, win in ipairs(vim.api.nvim_list_wins()) do
            vim.api.nvim_win_call(win, function() vim.cmd.clearjumps() end)
        end
    end,
})
