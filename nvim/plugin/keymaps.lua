local set = vim.keymap.set
-- local opts = { noremap = true, silent = true }


set("n", "<leader><leader>x", "<cmd>source %<CR>", { desc = "Execute/source the current file" })
set("n", "<leader>x", ":.lua<CR>", { desc = "Execute/source the current line" })
set("v", "<leader>x", ":lua<CR>", { desc = "Execute/source the current selected lines" })

-- set("n", "<leader><leader>", "<C-^>", { desc = "Go to previous buffer" })
set("n", "<leader>s", "<Cmd>e #<CR>", { desc = "Go to previous buffer" })
set("n", "<leader>T", "<Cmd>bot sf #<CR>", { desc = "Split between last two" })
set("n", "<leader>w", ":update<CR>")
set("n", "<leader>q", "<Cmd>:q!<CR>")
set("n", "<leader>aw", "<Cmd>:wa!<CR>", { desc = "Write for all buffers" })
set("n", "<leader>b", ":bdelete<CR>", { desc = "Closes current buffer" })

-- maybe
-- set({ 'n', 'v', 'x' }, ';', ':')
-- set({ 'n', 'v', 'x' }, ':', ';')

-- quickfix
set("n", "A-j", "<cmd>cnext<CR>zz", { desc = "Go to NEXT error on quickfix list" })
set("n", "A-k", "<cmd>cprev<CR>zz", { desc = "Go to PREV error on quickfix list" })
set("n", "<leader>co", ":copen<CR>", { desc = "Open quickfix" })
set("n", "<leader>cc", ":cclose<CR>", { desc = "Use leader+cc to close quickfix" })
set("n", "<Esc>", ":cclose<CR>", { desc = "Use ESC to close quickfix" })


-- replace every character in {text} with {replacement} on the current line
local function replace_chars_in_line(text, replacement)
    -- build a Lua‑pattern class, escaping any “magic” symbols in the list
    local pattern  = "[" .. text:gsub("([%^%$%(%)%%%.%[%]%*%+%-%?])", "%%%1") .. "]"

    -- unpack just unpacks elements from the table into local's
    local row, col = unpack(vim.api.nvim_win_get_cursor(0)) -- save cursor
    local line     = vim.api.nvim_get_current_line()        -- grab current line
    local newline  = line:gsub(pattern, replacement)        -- do the swap
    vim.api.nvim_set_current_line(newline)                  -- write it back
    vim.api.nvim_win_set_cursor(0, { row, col })            -- restore cursor
end

set("n", "<leader>~", function()
    -- can also be done
    -- set("n", "<leader>~", ":s/ą\\|á\\|à\\|ã\\|â\\|ä/a/g<CR>"
    --     .. "|:s/ç/c/g<CR>"
    --     , { desc = "Replace accents" })
    replace_chars_in_line("ąáàãâä", "a")
    replace_chars_in_line("ç", "c")
    replace_chars_in_line("ęéèêë", "e")
    replace_chars_in_line("íìîï", "i")
    replace_chars_in_line("ł", "l")
    replace_chars_in_line("óòõôö", "o")
    replace_chars_in_line("úùûü", "u")
    replace_chars_in_line("ź", "z")
    replace_chars_in_line("ż", "z")

    replace_chars_in_line("ÁÀÃÄ", "A")
    replace_chars_in_line("Ç", "C")
    replace_chars_in_line("ÉÈÊË", "E")
    replace_chars_in_line("ÍÌÎÏ", "I")
    replace_chars_in_line("Ł", "L")
    replace_chars_in_line("ÓÒÕÖÔ", "O")
    replace_chars_in_line("ÚÙÛÜ", "U")
    replace_chars_in_line("Ź", "Z")
    replace_chars_in_line("Ż", "Z")
end, { desc = "Replace accents" })

-- LSP default mappings (:help lsp-defaults)
set('n', '<C-]>', '<C-]>zz', { desc = "Jump to definition and center" })
set('n', 'grn', vim.lsp.buf.rename, { desc = "Rename symbol under the cursor" })
set('n', 'grr', vim.lsp.buf.references, { desc = "List all references" })
set('n', 'gri', vim.lsp.buf.implementation, { desc = "List all implementations" })
set('n', 'grt', vim.lsp.buf.type_definition, { desc = "Jump to type definition" })
set('n', 'gO', vim.lsp.buf.document_symbol, { desc = "List symbols in the current file" })
set('n', 'grx', vim.lsp.codelens.run, { desc = "Run code lens on the current line" })
set({ 'n', 'x' }, 'gra', vim.lsp.buf.code_action, { desc = "Open code actions" })
set({ 'i', 's' }, '<C-s>', vim.lsp.buf.signature_help, { desc = "Display signature help" })
-- K (hover) is also a default, but nvim maps it per buffer when LSP attaches.
-- Mapping it globally would break K in buffers without LSP (help, man pages).

-- PR in neovim https://github.com/neovim/neovim/pull/28650/files
-- :help lsp-quickstart
-- default mappings https://neovim.io/doc/user/vim_diff.html#default-mappings
-- existing
-- set('n', '[d', vim.diagnostic.goto_prev, { desc = "Go to previous error" })
-- set('n', ']d', vim.diagnostic.goto_next, { desc = "Go to next error" })


-- see also config of lsp-zero
-- https://lsp-zero.netlify.app/blog/lsp-config-overview.html
-- To Open floating window with errors/warnings use <C-w><C-d>, this is the default mapping
-- that will use <cmd>lua vim.diagnostic.open_float()<CR>
set('n', '<C-w>o', function() vim.lsp.buf.workspace_symbol() end, { desc = "Query workspace symbols" })

-- investigate
-- set("v", "p", '"_dP')
-- set("v", "<leader>p", '"_dP')
-- set({ "n", "v" }, "<leader>d", '"_d') -- deleting void register

set('t', '<esc><esc>', "<C-\\><C-n>", { desc = "Use double-ESC to switch to normal mode in terminal" })
-- does not work
-- set('n', 'L', "<Nop>", { desc = "Go to left" })
-- set('n', 'L', "$", { desc = "Go to left" })

set("n", "<leader><leader>", "<C-^>", { desc = "Go to previous buffer" })
set("n", "<leader>w", ":w!<CR>")
set("n", "<leader>q", ":q!<CR>")
set("n", "<leader>aw", ":wa!<CR>", { desc = "Write for all buffers" })
set("n", "<leader>b", ":bdelete<CR>", { desc = "Closes current buffer" })


set("n", "J", "mzJ`z")
set("n", "<C-d>", "<C-d>zz", { desc = "Keep screen in the middle while moving" })
set("n", "<C-u>", "<C-u>zz", { desc = "Keep screen in the middle while moving" })
set("n", "n", "nzzzv", { desc = "Keep screen in the middle while going to next item" })
set("n", "N", "Nzzzv", { desc = "Keep screen in the middle while going to next item" })

--- Do I need them? ---
-- set("v", "p", '"_dP')
-- set("v", "<leader>p", '"_dP')
-- set({ "n", "v" }, "<leader>d", '"_d', { desc = "Delete void register" })

-- move text up and down
set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selected text down" })
set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selected text down" })
set("x", "J", ":move '>+1<CR>gv-gv", { desc = "Move selected text down" })
set("x", "K", ":move '<-2<CR>gv-gv", { desc = "Move selected text up" })

-- Modes
--   "n" -- normal_mode
--   "i" -- insert_mode
--   "v" -- visual_mode
--   "x" -- visual_block_mode, used for snippets
--   "t" -- term_mode
--   "c" -- command_mode

-- Keys
--   "C" -- is Ctrl
--   "M" -- is Meta key (which is usually Alt)
--   "A" -- is Atl

-- replace word that the cursor is on
vim.keymap.set(
    "n",
    "<leader>rs",
    [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]]
)
vim.keymap.set("n", "<leader>x", "<cmd>!chmod +x %<CR>", { desc = "Make file executabe", silent = true })
vim.keymap.set("n", "so", function()
    vim.cmd("so")
end)
vim.keymap.set("n", "<leader>,", ":set invlist<CR>", { desc = "Show/hide hidden characters" })

-- delete files that holds register data
vim.keymap.set("n", "<leader>dcp", function()
    -- Neovim rewrites shada on exit from in-memory state, so stop this session from writing it back
    vim.o.shadafile = "NONE"
    local files = vim.fn.glob(vim.fn.stdpath("state") .. "/shada/*", false, true)
    for _, file in ipairs(files) do
        vim.fn.delete(file)
    end
    vim.notify("Deleted " .. #files .. " shada file(s); this session will not write a new one")
end, { desc = "Delete shada file (registers, marks, history)" })

vim.keymap.set("n", "<Up>", "<Nop>", { desc = "No arrows" })
vim.keymap.set("n", "<Down>", "<Nop>", { desc = "No arrows" })
vim.keymap.set("n", "<Left>", "<Nop>", { desc = "No arrows" })
vim.keymap.set("n", "<Right>", "<Nop>", { desc = "No arrows" })
