return {
  "mistweaverco/kulala.nvim",
  ft = "http",
  opts = {},
  keys = {
    { "<leader>rs", "<cmd>lua require('kulala').run()<cr>", desc = "Send request", ft = "http" },
    { "<leader>ra", "<cmd>lua require('kulala').run_all()<cr>", desc = "Send all requests", ft = "http" },
    { "<leader>rn", "<cmd>lua require('kulala').jump_next()<cr>", desc = "Next request", ft = "http" },
    { "<leader>rp", "<cmd>lua require('kulala').jump_prev()<cr>", desc = "Prev request", ft = "http" },
  },
}
