return {
  {
    "haishanh/night-owl.vim",
    priority = 1000,
    config = function()
      vim.cmd.colorscheme("night-owl")
      vim.api.nvim_set_hl(0, "Comment", { fg = "#efabb1" })
      vim.api.nvim_set_hl(0, "Normal", { bg = "#282a36" })
      vim.api.nvim_set_hl(0, "LineNr", { bg = "NONE", fg = "#6e7491" })
      vim.api.nvim_set_hl(0, "CursorLineNr", { bg = "NONE", fg = "#fafbff" })
      vim.api.nvim_set_hl(0, "SignColumn", { bg = "NONE" })
      vim.api.nvim_set_hl(0, "EndOfBuffer", { bg = "NONE", fg="#6e7491" })
    end
  },
  {
    "itchyny/lightline.vim",
    dependencies = { "haishanh/night-owl.vim" },
    config = function()
      vim.g.lightline = { colorscheme = "nightowl" }
    end
  },
  {
    "max397574/better-escape.nvim",
    opts = {
      default_mappings = false,
      mappings = { i = { j = { k = "<Esc>" }}},
    }
  },
  { "hiphish/rainbow-delimiters.nvim" },
  {
    "tpope/vim-sleuth",
    config = function()
      vim.g.sleuth_lean_heuristics = false
    end
  },
  {
    "ibhagwan/fzf-lua",
    keys = {
      { ";", function() require("fzf-lua").files({ previewer = false }) end },
    },
  },
  { "airblade/vim-gitgutter" },
  {
    "numToStr/Comment.nvim",
    opts = {
      toggler = { line = "<leader>c<space>" },
      opleader = { line = "<leader>c<space>" }
    }
  },
}
