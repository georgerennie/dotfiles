return {
  "nvim-treesitter/nvim-treesitter",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    local languages = {
      "bash", "bibtex", "c", "cpp", "css", "csv",
      "diff", "firrtl", "fish", "haskell", "html",
      "javascript", "json",
      "latex", "lean", "llvm", "lua", "make",
      "markdown", "mlir", "ocaml", "python",
      "rust", "supercollider", "systemverilog",
      "tablegen", "typescript"
    };

    local ts = require("nvim-treesitter")
    ts.setup({})

    ts.install(languages)

    vim.api.nvim_create_autocmd("FileType", {
      pattern = languages,
      callback = function()
        -- Highlighting
        vim.treesitter.start()

        -- Indent
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end,
    })
  end
}
