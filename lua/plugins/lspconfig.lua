return {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
        -- Define common behavior when LSP attaches
        local on_attach = function(client, bufnr)
            local bufmap = function(mode, lhs, rhs, desc)
                vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
            end

            bufmap("n", "gd", vim.lsp.buf.definition)
            bufmap("n", "K", vim.lsp.buf.hover)

            bufmap("n", "<leader>f", function()
                vim.lsp.buf.format({ async = true })
            end, "Format file")

            if client.supports_method("textDocument/formatting") then
                vim.api.nvim_create_autocmd("BufWritePre", {
                    buffer = bufnr,
                    callback = function()
                        vim.lsp.buf.format({ async = false })
                    end,
                })
            end

            if client.supports_method('textDocument/publishDiagnostics') then
                local opts = { buffer = bufnr, silent = true, desc = "" }
                vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)
                vim.keymap.set("n", "]d", vim.diagnostic.goto_next, opts)
                -- vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, opts)
                -- vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, opts)

                -- Optional: auto-popup on cursor hold (small delay)
                vim.api.nvim_create_autocmd("CursorHold", {
                    buffer = bufnr,
                    callback = function()
                        vim.diagnostic.open_float(nil, { focusable = false })
                    end,
                })
            end
        end

        -- Add autocomplete
        local capabilities = require('cmp_nvim_lsp').default_capabilities()

        -- Configure language servers
        vim.lsp.config("lua_ls", {
            capabilities = capabilities,
            on_attach = on_attach,
            settings = {
                Lua = {
                    runtime = { version = "LuaJIT" },
                    diagnostics = { globals = { "vim" } },
                    workspace = {
                        library = vim.api.nvim_get_runtime_file("", true),
                        checkThirdParty = false,
                    },
                    telemetry = { enable = false },
                },
            },
        })

        vim.lsp.config('clangd', {
            capabilities = capabilities,
            on_attach = on_attach,
        })

        vim.lsp.enable('lua_ls')
        vim.lsp.enable('clangd')
    end,
}
