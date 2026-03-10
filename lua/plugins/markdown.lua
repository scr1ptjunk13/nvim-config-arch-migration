return {
  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = {
      linters_by_ft = {
        markdown = {},
      },
    },
  },
  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = {
      code = {
        sign = false,
        style = "full",
        border = "thin",
        above = "▄",
        below = "▀",
      },
      heading = {
        sign = false,
        icons = { "# ", "## ", "### ", "#### ", "##### ", "###### " },
      },
    },
    config = function(_, opts)
      require("render-markdown").setup(opts)
      vim.api.nvim_set_hl(0, "RenderMarkdownCodeInline", { bg = "#1e1e2e", fg = "#d4a959", bold = true })
      vim.api.nvim_set_hl(0, "@markup.raw.markdown_inline", { bg = "#1e1e2e", fg = "#d4a959", bold = true })
    end,
  },
}
