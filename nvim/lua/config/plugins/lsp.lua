return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    "hrsh7th/nvim-cmp",
    "hrsh7th/cmp-nvim-lsp",
    "hrsh7th/cmp-buffer",
    "hrsh7th/cmp-path",
  },
  config = function()
    require("mason").setup()

    -- 1. Full Core Stack Language Server Registry
    local servers = {
      "lua_ls",     -- Lua (Neovim configs & scripts)
      "pyright",    -- Python
      "ts_ls",      -- TypeScript & JavaScript
      "jdtls",      -- Java
      "clangd",     -- C / C++
      "bashls",     -- Bash / Shell Scripting
      "html",       -- HTML
      "cssls",      -- CSS / SCSS
      "jsonls",     -- JSON
    }

    require("mason-lspconfig").setup({
      ensure_installed = servers,
    })

    -- Autocompletion Engine Setup
    local cmp = require("cmp")
    cmp.setup({
      mapping = cmp.mapping.preset.insert({
        ["<C-Space>"] = cmp.mapping.complete(),
        ["<CR>"] = cmp.mapping.confirm({ select = true }),
        ["<Tab>"] = cmp.mapping.select_next_item(),
        ["<S-Tab>"] = cmp.mapping.select_prev_item(),
      }),
      sources = cmp.config.sources({
        { name = "nvim_lsp" },
        { name = "buffer" },
        { name = "path" },
      }),
    })

    local capabilities = require("cmp_nvim_lsp").default_capabilities()

    -- 2. Register each server with Neovim 0.11 native API
    for _, server in ipairs(servers) do
      local opts = {
        capabilities = capabilities,
      }

      -- Custom configuration overrides
      if server == "lua_ls" then
        opts.settings = {
          Lua = {
            diagnostics = { globals = { "vim" } },
          },
        }
      elseif server == "clangd" then
        opts.cmd = {
          "clangd",
          "--background-index",
          "--clang-tidy",
          "--header-insertion=iwyu",
        }
      end

      -- Modern Neovim Native LSP registration
      vim.lsp.config[server] = opts
      vim.lsp.enable(server)
    end
  end,
}
