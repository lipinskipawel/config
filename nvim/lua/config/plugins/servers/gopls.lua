return {
    settings = {
        gopls = {
            staticcheck = true,
            semanticTokens = true, -- based on that nvim picks colors
        },
    },
    -- settings = {
    --     gopls = {
    --         gofumpt = true,
    --         usePlaceholders = true,
    --         analyses = {
    --             unusedparams = true,
    --             shadow = true,
    --         },
    --         hints = {
    --             assignVariableTypes = true,
    --             compositeLiteralFields = true,
    --             constantValues = true,
    --             parameterNames = true,
    --             rangeVariableTypes = true,
    --         },
    --     },
    -- },
}
