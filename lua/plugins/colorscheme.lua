return {
  {
    "folke/tokyonight.nvim",
    opts = {
      style = "night",
      transparent = true,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
      on_highlights = function(hl, c)
        hl["@markup.raw.markdown_inline"] = { bg = "#1e1e2e", fg = "#d4a959", bold = true }
        hl["RenderMarkdownCode"] = { bg = "#141420" }
        hl["RenderMarkdownCodeInline"] = { bg = "#1e1e2e", fg = "#d4a959", bold = true }
      end,
      on_colors = function(c)
        c.bg = "#0a0a0a"
        c.bg_dark = "#050505"
        c.bg_sidebar = "#0a0a0a"
        c.bg_float = "#0f0f0f"
        c.bg_popup = "#0f0f0f"
        c.green = "#6a9955"
        c.green1 = "#7bb368"
        c.red = "#c05050"
        c.red1 = "#d46a6a"
        c.blue = "#5079a5"
        c.blue1 = "#6a96c0"
        c.cyan = "#5e8d87"
        c.magenta = "#8a5a9a"
        c.yellow = "#d4a959"
        c.fg = "#b2b2b2"
        c.fg_dark = "#888888"
        c.comment = "#555555"
        c.dark3 = "#3a3a3a"
        c.dark5 = "#555555"
      end,
    },
  },
}
