local js = { "biome", "prettier", stop_after_first = true }

return {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd = "ConformInfo",
    opts = {
        formatters_by_ft = {
            javascript = js,
            typescript = js,
            javascriptreact = js,
            typescriptreact = js,
            json = js,
            css = { "prettier" },
            html = { "prettier" },
            markdown = { "prettier" },
            yaml = { "prettier" },
        },
        format_on_save = { timeout_ms = 500, lsp_format = "fallback" },
    },
}
