vim.keymap.set({ "n", "v" }, "<Space>", "<Nop>", { silent = true })

vim.keymap.set("n", "n", "nzz")
vim.keymap.set("n", "N", "Nzz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "G", "Gzz")

vim.keymap.set("v", "<", "<gv", { desc = "Indent left and reselect" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent right and reselect" })

vim.keymap.set("n", "<leader>vpu", vim.pack.update, { desc = "[V]im [P]ack [U]pdate" })

vim.keymap.set("n", "<leader>ff", "<cmd>FzfLua files<CR>", { desc = "[F]ind [F]iles" })
vim.keymap.set("n", "<leader>fg", "<cmd>FzfLua live_grep<CR>", { desc = "[F]ind [G]rep" })

vim.keymap.set("n", "<space>e", vim.diagnostic.open_float, { desc = "Show line diagnostics" })

vim.keymap.set("n", "<leader>w", function()
    vim.wo.wrap = not vim.wo.wrap
end, { desc = "Toggle text [W]rapping" })

vim.keymap.set("n", "<leader>gb", function()
    require("gitsigns").blame_line()
end, { desc = "[G]it [B]lame" })

vim.keymap.set("n", "<leader>ih", function()
    local bufnr = vim.api.nvim_get_current_buf()
    local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr })
    vim.lsp.inlay_hint.enable(not enabled, { bufnr = bufnr })
end, { desc = "Toggle [I]nlay [H]ints" })


vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "Hover documentation" })
vim.keymap.set("i", "<C-s>", vim.lsp.buf.signature_help, { desc = "Signature help" })

vim.keymap.set("n", "<leader>cf", function()
    vim.lsp.buf.format({async = true})
end, { desc = "[F]ormat buffer" })

vim.keymap.set("n", "<leader>cr", vim.lsp.buf.rename, { desc = "[R]ename symbol" })
vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "[C]ode [A]ction" })

vim.keymap.set("n", "gd", "<cmd>FzfLua lsp_definitions<CR>", { desc = "[G]o to [D]efinition" })
vim.keymap.set("n", "gD", "<cmd>FzfLua lsp_declarations<CR>", { desc = "[G]o to [D]eclaration" })
vim.keymap.set("n", "gi", "<cmd>FzfLua lsp_implementations<CR>", { desc = "[G]o to [I]mplementation" })
vim.keymap.set("n", "gr", "<cmd>FzfLua lsp_references<CR>", { desc = "[G]o to [R]eferences" })
vim.keymap.set("n", "gt", "<cmd>FzfLua lsp_typedefs<CR>", { desc = "[G]o to [T]ype definition" })

vim.keymap.set("n", "<leader>sd", "<cmd>FzfLua lsp_document_symbols<CR>", { desc = "[S]ymbols [D]ocument" })
vim.keymap.set("n", "<leader>sw", "<cmd>FzfLua lsp_live_workspace_symbols<CR>", { desc = "[S]ymbols [W]orkspace" })

vim.keymap.set("n", "<leader>dd", "<cmd>FzfLua diagnostics_document<CR>", { desc = "[D]iagnostics [D]ocument" })
vim.keymap.set("n", "<leader>dw", "<cmd>FzfLua diagnostics_workspace<CR>", { desc = "[D]iagnostics [W]orkspace" })
