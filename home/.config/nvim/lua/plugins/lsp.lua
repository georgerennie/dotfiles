return {
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      { "mason-org/mason.nvim", opts = {} },
      "neovim/nvim-lspconfig",
      { "ms-jpq/coq_nvim", branch = "coq" },
    },
    event = { "BufReadPre", "BufNewFile" },
    init = function()
      vim.g.coq_settings = {
        display = {
          preview = { enabled = false },
          icons = { mode = "none" },
          pum = { source_context = {"", ""} },
        }
      }
    end,

    config = function()
      local lsps = {
        "bashls", "clangd", "cssls", "fish_lsp", "hdl_checker", "html", "lua_ls",
        "pyright", "rust_analyzer", "slang_server",
      }

      -- Check if LSPs are already installed, then install using mason otherwise
      local uninstalled_lsps = {}
      for _, lsp in pairs(lsps) do
        local cmd = vim.lsp.config[lsp]["cmd"]
        vim.lsp.enable(lsp)
        if type(cmd) ~= "table" or vim.fn.executable(cmd[1]) == 0 then
          table.insert(uninstalled_lsps, lsp)
        end
      end

      require("mason-lspconfig").setup { ensure_installed = uninstalled_lsps }
    end
  },
  {
    "Julian/lean.nvim",
    event = { 'BufReadPre *.lean', 'BufNewFile *.lean' },
    init = function()
      vim.g.lean_config = {
        mappings = true,
        infoview = {
          width = 40,
          height = 20
        }
      }
    end
  },
  {
    "NvimTeX/vimtex",
    event = { 'BufReadPre *.tex', 'BufNewFile *.tex' },
    init = function()
      vim.g.vimtex_view_general_viewer = "okular"
      vim.g.vimtex_compiler_latexmk = { aux_dir = "build", out_dir = "build" }
    end
  }
}
