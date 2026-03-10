return {
  "saecki/crates.nvim",
  event = { "BufRead Cargo.toml" },
  dependencies = { "nvim-lua/plenary.nvim" },
  config = function()
    require("crates").setup({
      null_ls = {
        enabled = true,
        name = "crates.nvim",
      },
    })

    local crates = require("crates")

    -- Keymaps for actions (optional)
    local map = vim.keymap.set
    map("n", "<leader>cv", crates.show_versions_popup, { desc = "Show crate versions" })
    map("n", "<leader>cf", crates.show_features_popup, { desc = "Show crate features" })
    map("n", "<leader>cu", crates.update_crate, { desc = "Update crate" })
    map("n", "<leader>ca", crates.update_all_crates, { desc = "Update all crates" })
  end,
}
