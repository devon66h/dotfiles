return {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
        { "mason-org/mason.nvim", opts = {} },
        "neovim/nvim-lspconfig",
        "hrsh7th/cmp-nvim-lsp",
    },
    opts = {
        ensure_installed = { "lua_ls", "ts_ls", "html", "cssls", "jsonls", "eslint", "gopls" },
    },
    config = function(_, opts)
        vim.diagnostic.config({
            virtual_text = true,
            severity_sort = true,
            float = { border = "rounded", source = true },
            jump = { float = true },
        })
        vim.lsp.config("*", { capabilities = require("cmp_nvim_lsp").default_capabilities() })
        require("mason-lspconfig").setup(opts)
    end,
}
