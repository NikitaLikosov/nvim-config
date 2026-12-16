return {
  -- 1. Mason: менеджер серверов
  {
    "williamboman/mason.nvim",
    config = function()
      require("mason").setup()
    end,
  },
  -- 2. Mason-lspconfig: связка с Neovim
  {
    "williamboman/mason-lspconfig.nvim",
    opts = {
      -- Список серверов, которые Mason поставит сам при запуске
      ensure_installed = { "vtsls", "lua_ls" },
      -- Автоматически вызывает vim.lsp.enable() для установленных серверов
      automatic_enable = true,
    },
    config = function(_, opts)
      require("mason").setup()
      require("mason-lspconfig").setup(opts)
      -- В Neovim 0.11+ mason-lspconfig автоматически включит установленные серверы,
      -- если они есть в nvim-lspconfig.
    end,
  },
  -- 3. nvim-lspconfig: настройки самого LSP
  {
    "neovim/nvim-lspconfig",
    lazy = false, -- КРИТИЧНО: конфиги должны быть доступны сразу для vim.lsp.enable
    config = function()
      -- Прокидываем completion-capabilities от blink.cmp во все серверы.
      -- Если blink ещё не загружен (грузится по InsertEnter) — pcall тихо пропустит;
      -- Neovim всё равно домёржит client capabilities при подключении сервера.
      local ok, blink = pcall(require, "blink.cmp")
      if ok then
        vim.lsp.config("*", { capabilities = blink.get_lsp_capabilities() })
      end

      -- vtsls: поднимаем лимит памяти tsserver.
      -- Дефолт vtsls = 3072 МБ (--max-old-space-size), что мало для больших
      -- проектов и приводит к падению по OOM. Настройка доставляется серверу
      -- через vim.lsp.config, а НЕ через opts mason-lspconfig (там её никто не читает).
      vim.lsp.config("vtsls", {
        settings = {
          typescript = {
            tsserver = {
              maxTsServerMemory = 8192,
            },
          },
        },
      })
      vim.lsp.enable("vtsls")

      -- Для других серверов (например, lua_ls) можно сделать аналогично
      vim.lsp.config("lua_ls", {
        cmd = { "lua-language-server" },
        root_markers = { ".lua-language-server.json", ".git" },
      })
      vim.lsp.enable("lua_ls")
    end,
  }
}
