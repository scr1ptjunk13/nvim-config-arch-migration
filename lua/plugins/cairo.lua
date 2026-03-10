return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = { "cairo" },
    },
  },

  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        cairo_ls = {},
      },
    },
  },
}
