require("vim._core.ui2").enable({})

vim.pack.add({
    { src = "https://github.com/rebelot/kanagawa.nvim" },
    { src = "https://github.com/EdenEast/nightfox.nvim" },
    { src = "https://github.com/neovim/nvim-lspconfig" },
    { src = "https://github.com/folke/which-key.nvim" },
    { src = "https://github.com/nvim-treesitter/nvim-treesitter" },
    { src = "https://github.com/nvim-tree/nvim-web-devicons" },
    { src = "https://github.com/ibhagwan/fzf-lua" },
    { src = "https://github.com/lewis6991/gitsigns.nvim" },
    { src = "https://github.com/nvim-lualine/lualine.nvim" },
    { src = "https://github.com/saghen/blink.indent" },
    { src = "https://github.com/windwp/nvim-autopairs" },
    { src = "https://github.com/windwp/nvim-ts-autotag" },
    { src = "https://github.com/saghen/blink.lib" },
    { src = "https://github.com/Saghen/blink.cmp" },
})

-- require("kanagawa").setup({
--     transparent = true,
-- })
-- vim.cmd.colorscheme("kanagawa")
-- vim.api.nvim_set_hl(0, "Visual", {
--     bg = "#2d4f67",
-- })

require("nightfox").setup({
    options = {
        transparent = true
    }
})
vim.cmd.colorscheme("nordfox")

require("fzf-lua").setup({})

require("lualine").setup({
    options = {
        component_separators = "|",
        section_separators = "",
        theme = "auto",
    },
})

require("blink.indent").setup({
    static = {
        enabled = true,
        char = "┊",
        highlights = { "BlinkIndent" },
    },
    scope = {
        enabled = true,
        char = "┊",
        highlights = {
            "BlinkIndentOrange",
            "BlinkIndentViolet",
            "BlinkIndentBlue",
            "BlinkIndentRed",
            "BlinkIndentCyan",
            "BlinkIndentYellow",
            "BlinkIndentGreen",
        },
    },
    underline = {
        enabled = false,
    },
})

local ts_parsers = {
    "lua",
    "bash",
    "fish",
    "gitignore",
    "markdown",
    "toml",
    "yaml",
    "json",
    "xml",
    "dockerfile",
    "python",
    "c",
    "cpp",
    "cmake",
    "make",
    "html",
    "css",
    "javascript",
    "typescript",
    "svelte",
    "haskell",
    "rust",
    "sql",
}

require("nvim-treesitter").install(ts_parsers)

vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(ev)
        local name, kind = ev.data.spec.name, ev.data.kind
        if name == "nvim-treesitter" and kind == "update" then
            if not ev.data.active then
                vim.cmd.packadd("nvim-treesitter")
            end
            vim.cmd("TSUpdate")
        end
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    callback = function(args)
        local filetype = args.match
        local lang = vim.treesitter.language.get_lang(filetype)
        if lang and vim.treesitter.language.add(lang) then
            vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
            vim.treesitter.start()
        end
    end,
})

require("nvim-autopairs").setup({})
require("nvim-ts-autotag").setup({})

require("blink.cmp").build():pwait()
require("blink.cmp").setup({
    keymap = {
        preset = "enter",

        ["<CR>"] = {
            function(cmp)
                return cmp.accept({
                    callback = function()
                        vim.schedule(function()
                            require("blink.cmp").show_signature()
                        end)
                    end,
                })
            end,
            "fallback",
        },
    },
    completion = {
        list = {
            selection = {
                preselect = true,
                auto_insert = false,
            },
        },
        documentation = {
            auto_show = true,
        },
    },
    signature = {
        enabled = true,
    },
})
