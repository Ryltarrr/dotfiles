-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- use `vim.keymap.set` instead
local map = LazyVim.safe_keymap_set

-- tabs
map("n", "<leader><tab>n", "<cmd>tabnext<cr>", { desc = "Next Tab" })
map("n", "<leader><tab>p", "<cmd>tabprevious<cr>", { desc = "Previous Tab" })

-- jjui à la place de lazygit
local function jjui(cwd)
  Snacks.terminal("jjui", { cwd = cwd, win = { style = "lazygit" } })
end
vim.keymap.set("n", "<leader>gg", function()
  jjui(vim.fs.root(0, ".jj") or LazyVim.root())
end, { desc = "jjui (Root Dir)" })
vim.keymap.set("n", "<leader>gG", function()
  jjui(vim.fn.getcwd())
end, { desc = "jjui (cwd)" })
