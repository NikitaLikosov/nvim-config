return {
  {
    "saghen/blink.cmp",
    dependencies = { "milanglacier/minuet-ai.nvim" },
    version = "*", -- последний релиз с prebuilt fuzzy-матчером
    event = "InsertEnter",
    -- opts как функция: require("minuet") вызывается при загрузке blink,
    -- когда зависимость minuet уже доступна (а не на этапе чтения спека).
    opts = function()
      return {
        keymap = {
          preset = "default", -- <C-n>/<C-p>/<C-y>
          ["<A-y>"] = require("minuet").make_blink_map(), -- ручной вызов AI
        },
        appearance = { nerd_font_variant = "mono" },
        completion = {
          documentation = { auto_show = true },
          -- не дёргаем модель на каждый insert
          trigger = { prefetch_on_insert = false },
        },
        sources = {
          default = { "lsp", "path", "snippets", "buffer", "minuet" },
          providers = {
            minuet = {
              name = "minuet",
              module = "minuet.blink",
              async = true,
              timeout_ms = 3000, -- = minuet request_timeout * 1000
              score_offset = 50,
            },
          },
        },
      }
    end,
  },
}
