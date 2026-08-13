return {
  "nvim-telescope/telescope.nvim",
  branch = "0.1.x",
  dependencies = { "nvim-lua/plenary.nvim" },
  config = function()
    local builtin = require("telescope.builtin")

    -- Keymaps
    vim.keymap.set("n", "ff", builtin.find_files, { desc = "Find Files" })
    vim.keymap.set("n", "fg", builtin.live_grep, { desc = "Find Text (Live Grep)" })
    vim.keymap.set("n", "fb", builtin.buffers, { desc = "Find Open Buffers" })
    vim.keymap.set("n", "fh", builtin.help_tags, { desc = "Find Help Tags" })
  end,
}
