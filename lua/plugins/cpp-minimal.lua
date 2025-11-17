-- ~/.config/nvim/lua/plugins/cpp-minimal.lua
return {
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "neovim/nvim-lspconfig",   -- 只提供 clangd 的默认配置数据
    },
    config = function()
      -- 1. nvim-cmp 基础配置（只有 LSP 补全，保持极简）
      local cmp = require("cmp")
      cmp.setup({
        mapping = cmp.mapping.preset.insert({
          ["<CR>"] = cmp.mapping.confirm({ select = true }), -- 回车确认补全
          ["<C-n>"] = cmp.mapping.select_next_item(),        -- 下一个
          ["<C-p>"] = cmp.mapping.select_prev_item(),        -- 上一个
        }),
        sources = {
          { name = "nvim_lsp" },
        },
      })

      -- 2. 通知 LSP：我支持补全能力（让 clangd 和 nvim-cmp 协同工作）
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- 如果你安装的是 clangd-17，可以这样写：
      -- vim.lsp.config("clangd", {
      --   capabilities = capabilities,
      --   cmd = { "clangd-17" },
      -- })

      -- 默认使用 clangd（在 PATH 里能找到就行）
      vim.lsp.config("clangd", {
        capabilities = capabilities,
      })

      -- 3. 启用 clangd 配置（自动在 cpp 文件里生效）
      vim.lsp.enable("clangd")
    end,
  },
}

