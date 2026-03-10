-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua

local map = vim.keymap.set

-- Speed
map("n", "<leader>w", "<cmd>w<cr>", { desc = "Save" })
map("n", "<leader>q", "<cmd>q<cr>", { desc = "Quit" })
map("n", "<leader>Q", "<cmd>qa!<cr>", { desc = "Force quit all" })

-- Move lines in visual mode
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move line down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move line up" })

-- Keep cursor centered
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- Paste without losing register
map("x", "<leader>p", '"_dP', { desc = "Paste without yank" })

-- System clipboard
map({ "n", "v" }, "<leader>y", '"+y', { desc = "Yank to clipboard" })
map("n", "<leader>Y", '"+Y', { desc = "Yank line to clipboard" })

-- Quick replace word under cursor
map("n", "<leader>s", ":%s/\\<<C-r><C-w>\\>/<C-r><C-w>/gI<Left><Left><Left>", { desc = "Replace word" })

-- Terminal
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- Lazygit from nvim
map("n", "<leader>gg", function()
  require("toggleterm.terminal").Terminal:new({ cmd = "lazygit", direction = "float" }):toggle()
end, { desc = "Lazygit" })

-- Run current file
map("n", "<leader>rr", function()
  local ft = vim.bo.filetype
  local cmds = {
    python = "python3 %",
    javascript = "node %",
    typescript = "npx tsx %",
    rust = "cargo run",
    go = "go run %",
    lua = "lua %",
  }
  if cmds[ft] then
    vim.cmd("ToggleTerm")
    vim.defer_fn(function()
      vim.api.nvim_feedkeys(cmds[ft] .. "\n", "t", false)
    end, 200)
  end
end, { desc = "Run file" })
