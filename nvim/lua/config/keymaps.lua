-- ~/.config/nvim/lua/config/keymaps.lua

-- 1. Set Space as Leader key (must happen before plugins load)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local map = vim.keymap.set

-- 2. Clear search highlights with <Esc>
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

-- 3. Sensible Window Navigation (Ctrl + h/j/k/l)
map("n", "<C-h>", "<C-w>h", { desc = "Go to Left Window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to Lower Window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to Upper Window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to Right Window" })

-- 4. Window Splitting Shortcuts
map("n", "<leader>sv", "<cmd>vsplit<CR>", { desc = "Split Window Vertically" })
map("n", "<leader>sh", "<cmd>split<CR>", { desc = "Split Window Horizontally" })
map("n", "<leader>se", "<C-w>=", { desc = "Make Splits Equal Size" })
map("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close Current Split" })

-- 5. Stay in Visual Mode when shifting indentation
map("v", "<", "<gv", { desc = "Indent Left and reselect" })
map("v", ">", ">gv", { desc = "Indent Right and reselect" })

-- 6. Move selected lines up/down in Visual mode
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move block down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move block up" })

-- 7. Keep cursor centered while scrolling half-pages
map("n", "<C-d>", "<C-d>zz", { desc = "Scroll down and center" })
map("n", "<C-u>", "<C-u>zz", { desc = "Scroll up and center" })
