return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        local ts = require("nvim-treesitter")
        vim.api.nvim_create_autocmd("FileType", {
            callback = function(args)
                if pcall(vim.treesitter.start, args.buf) then return end
                local lang = vim.treesitter.language.get_lang(args.match)
                if vim.list_contains(ts.get_available(), lang) then
                    ts.install(lang):await(vim.schedule_wrap(function()
                        pcall(vim.treesitter.start, args.buf)
                    end))
                end
            end,
        })
    end,
}
