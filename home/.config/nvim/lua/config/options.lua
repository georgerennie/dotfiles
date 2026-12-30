local opt = vim.opt

opt.number = true
opt.relativenumber = true

-- Always show gutter so it doesn't jump on screen for uses
opt.signcolumn = "yes"

-- Default to 4-tabs
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = false
opt.smartindent = true

-- Enable colorcolumn
vim.api.nvim_create_autocmd("BufEnter", {
  pattern = "*",
  command = "setlocal colorcolumn=100",
})

opt.splitbelow = true
opt.splitright = true
opt.termguicolors = true
opt.updatetime=250

opt.undofile = true
opt.undodir="~/.config/nvim/undodir"

-- Show tabs/trailing whitespace
opt.list = true
vim.opt.listchars = { trail = "·", tab = "»·" }

-- vim.opt.completeopt = { "menuone", "noselect", "popup", "noinsert", "fuzzy" }
