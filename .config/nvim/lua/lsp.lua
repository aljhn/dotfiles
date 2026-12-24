vim.lsp.config("*", {
    capabilities = require("blink.cmp").get_lsp_capabilities(),
})

vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            runtime = {
                version = "LuaJIT",
            },
            workspace = {
                library = vim.api.nvim_get_runtime_file("", true),
                checkThirdParty = false,
            },
            diagnostics = {
                globals = { "vim" },
            },
            telemetry = {
                enable = false
            },
        },
    },
})

vim.lsp.enable({
    "lua_ls",
    "ruff",
    "ty",
    "html",
    "cssls",
    "ts_ls",
    "svelte",
    "tailwindcss",
    "clangd",
})

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        -- if client and client:supports_method("textDocument/completion") then
        --     vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
        -- end
        if client and client:supports_method("textDocument/inlayHint") then
            vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
        end
    end,
})

vim.diagnostic.config({
    severity_sort = true,
    update_in_insert = false,
    underline = true,
    float = {
        border = "rounded",
        source = "if_many",
    },
    virtual_text = {
        spacing = 2,
        source = "if_many",
        prefix = "●",
    },
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "E",
            [vim.diagnostic.severity.WARN] = "W",
            [vim.diagnostic.severity.INFO] = "I",
            [vim.diagnostic.severity.HINT] = "H",
        },
    },
})
