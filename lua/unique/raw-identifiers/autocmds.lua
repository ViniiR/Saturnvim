local autocmd = vim.api.nvim_create_autocmd
local lib = require("unique.raw-identifiers.lib")

local group = vim.api.nvim_create_augroup("RawIdentExtmarks", { clear = true })

autocmd({ "BufEnter", "TextChanged", "TextChangedI" }, {
    group = group,
    pattern = "*.rs",
    callback = function(args)
        lib.update_raw_ident_hl(
            args.buf,
            "rust",
            [[
                ((identifier) @raw_ident
                    (#lua-match? @raw_ident "^r#"))
            ]],
            function(bufnr, node, ns)
                local start_row, start_col = node:range()
                vim.api.nvim_buf_set_extmark(bufnr, ns, start_row, start_col, {
                    end_row = start_row,
                    end_col = start_col + 2,
                    hl_group = "RawIdent",
                    priority = 150,
                })
            end
        )
    end,
})

autocmd({ "BufEnter", "TextChanged", "TextChangedI" }, {
    group = group,
    pattern = "*.zig",
    callback = function(args)
        lib.update_raw_ident_hl(
            args.buf,
            "zig",
            [[
                ((identifier) @raw_ident
                    (#lua-match? @raw_ident "^@\".-\""))
            ]],
            function(bufnr, node, ns)
                local start_row, start_col, end_row, end_col = node:range()
                vim.api.nvim_buf_set_extmark(bufnr, ns, start_row, start_col, {
                    end_row = start_row,
                    end_col = start_col + 2,
                    hl_group = "RawIdent",
                    priority = 150,
                })
                vim.api.nvim_buf_set_extmark(bufnr, ns, end_row, end_col-1, {
                    end_row = end_row,
                    end_col = end_col,
                    hl_group = "RawIdent",
                    priority = 150,
                })
            end
        )
    end,
})
