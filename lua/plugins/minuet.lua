return {
  {
    "milanglacier/minuet-ai.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      provider = "openai_fim_compatible",
      n_completions = 1,    -- для локальных моделей
      context_window = 512, -- поднять при мощном железе
      provider_options = {
        openai_fim_compatible = {
          api_key = "TERM", -- имя любой непустой env-переменной (Ollama ключ не проверяет)
          name = "Ollama",
          end_point = "http://localhost:11434/v1/completions",
          model = "qwen2.5-coder:3b",
          optional = {
            max_tokens = 256,
            top_p = 0.9,
          },
        },
      },
    },
  },
}
