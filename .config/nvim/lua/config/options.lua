local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.wrap = false
opt.termguicolors = true

opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true

opt.ignorecase = true
opt.smartcase = true

opt.splitright = true
opt.splitbelow = true

opt.clipboard:append("unnamedplus")
opt.iskeyword:append("-")

vim.g.netrw_banner = 0
