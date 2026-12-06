vim.pack.add({
  { src = github("neovim/nvim-lspconfig.git") },
  { src = github("williamboman/mason.nvim.git") },
  { src = github("williamboman/mason-lspconfig.nvim.git") },
  { src = github("hrsh7th/nvim-cmp.git") },
  { src = github("hrsh7th/cmp-nvim-lsp.git") },
  { src = github("L3MON4D3/LuaSnip.git") },
  { src = github("saadparwaiz1/cmp_luasnip.git") },
})

require("mason").setup()

require("mason-lspconfig").setup({
  ensure_installed = {
    "lua_ls",
    "clangd",
    "gopls",
    "dockerls",
    "yamlls",
    "bashls",
  },
  handlers = {
    function(server_name)
      local capabilities = require("cmp_nvim_lsp").default_capabilities()
      require("lspconfig")[server_name].setup({
        capabilities = capabilities,
      })
    end,
  },
})

local cmp = require("cmp")

cmp.setup({
  snippet = {
    expand = function(args)
      require("luasnip").lsp_expand(args.body)
    end,
  },
  mapping = cmp.mapping.preset.insert({
    ["<C-p>"] = cmp.mapping.select_prev_item({ behavior = cmp.SelectBehavior.Select }),
    ["<C-n>"] = cmp.mapping.select_next_item({ behavior = cmp.SelectBehavior.Select }),
    ["<Enter>"] = cmp.mapping.confirm({ select = true }),
    ["<C-Space>"] = cmp.mapping.complete(),
  }),
  sources = cmp.config.sources({
    { name = "nvim_lsp" },
  }),
})
