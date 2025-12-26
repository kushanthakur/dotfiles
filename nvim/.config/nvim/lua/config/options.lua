-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

local opt = vim.opt

-- Better defaults
opt.relativenumber = true      -- Relative line numbers
opt.scrolloff = 8              -- Keep 8 lines visible when scrolling
opt.sidescrolloff = 8
opt.wrap = false               -- No line wrapping

-- Better search
opt.ignorecase = true
opt.smartcase = true           -- Case-sensitive if uppercase used

-- Performance
opt.updatetime = 200           -- Faster completion
opt.timeoutlen = 300           -- Faster which-key popup

-- Backup/undo
opt.swapfile = false
opt.undofile = true
opt.undolevels = 10000
