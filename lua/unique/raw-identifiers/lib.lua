local m = {}

local ns = vim.api.nvim_create_namespace("RawIdentifierHighlights")

vim.api.nvim_set_hl(0, "RawIdent", { fg = "#6e74e1" }) -- #0090d0

function m.update_raw_ident_hl(bufnr, filetype, query, set_extmark_callback)
    bufnr = bufnr or vim.api.nvim_get_current_buf()
    if vim.bo[bufnr].filetype ~= filetype then
        return
    end

    local ok, parser = pcall(vim.treesitter.get_parser, bufnr, filetype)
    if not ok or not parser then
        return
    end

    vim.api.nvim_buf_clear_namespace(bufnr, ns, 0, -1)

    local ts_query = vim.treesitter.query.parse(filetype, query)
    local tree = parser:parse()[1]
    if not tree then
        return
    end

    for _, node in ts_query:iter_captures(tree:root(), bufnr, 0, -1) do
        set_extmark_callback(bufnr, node, ns)
    end
end

return m
