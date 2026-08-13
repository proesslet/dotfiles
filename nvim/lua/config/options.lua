-- ~/.config/nvim/lua/config/options.lua

local opt = vim.opt

-- Line Numbers
opt.number = true          -- Show line numbers
opt.relativenumber = true  -- Relative numbers make vertical motions (e.g. 15j) effortless

-- Tabs & Indentation
opt.tabstop = 4            -- Number of visual spaces per TAB
opt.shiftwidth = 4         -- Number of spaces for auto-indenting
opt.expandtab = true       -- Convert tabs to spaces
opt.smartindent = true     -- Auto-indent new lines intelligently

-- Search Settings
opt.ignorecase = true      -- Case-insensitive searching...
opt.smartcase = true       -- ...unless you type a capital letter
opt.hlsearch = true        -- Highlight search matches

-- UI & Color Performance
opt.termguicolors = true   -- Enable 24-bit RGB true colors in terminal
opt.signcolumn = "yes"     -- Keep sign column visible so git/LSP icons don't shift text
opt.cursorline = true      -- Highlight the current line
opt.scrolloff = 8          -- Keep at least 8 lines above/below cursor when scrolling

-- System Integration
opt.clipboard = "unnamedplus" -- Sync with system clipboard (Ctrl+C / Ctrl+V)
opt.updatetime = 250          -- Decrease swapfile save frequency & speed up plugin triggers
