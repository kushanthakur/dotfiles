-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set

-- Better window navigation
map("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })

-- Quick save
map("n", "<leader>w", "<cmd>w<cr>", { desc = "Save file" })

-- Clear search highlight
map("n", "<Esc>", "<cmd>nohlsearch<cr>")

-- Better paste (doesn't overwrite register)
map("x", "<leader>p", '"_dP', { desc = "Paste without yanking" })

-- Keep things minimal: prefer mini.files and mini.pick
-- (mini.files is on '-', mini.pick is on <leader>pf/<leader>pg)
local del = vim.keymap.del
local function safe_del(mode, lhs)
	pcall(del, mode, lhs)
end

-- File explorer (Neo-tree)
safe_del("n", "<leader>e")
safe_del("n", "<leader>E")

-- Pickers (Telescope)
safe_del("n", "<leader>ff")
safe_del("n", "<leader>fg")
