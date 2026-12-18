return {
  "nickjvandyke/opencode.nvim",
  dependencies = {
    -- Recommended for `ask()` and `select()`.
    -- Required for `snacks` provider.
    ---@module 'snacks' <- Loads `snacks.nvim` types for configuration intellisense.
    { "folke/snacks.nvim", opts = { input = {}, picker = {}, terminal = {} } },
  },
  config = function()
    local opencode_cmd = "opencode"
    ---@type snacks.terminal.Opts
    local snacks_terminal_opts = {
      win = {
        style = "float", -- плавающее окно вместо соседнего сплита
        enter = true,
      },
    }

    ---@type opencode.Opts
    vim.g.opencode_opts = {
      server = {
        start = function()
          require("snacks.terminal").toggle(opencode_cmd, snacks_terminal_opts)
        end,
      },
    }

    -- OpenCode keymaps (<leader>a prefix)
    -- Ask: input prompt with @this context
    vim.keymap.set({ "n", "x" }, "<leader>aa", function() require("opencode").ask("@this: ") end,
      { desc = "Ask OpenCode…" })
    -- Select: picker of prompts (review, fix, explain...) + commands
    vim.keymap.set({ "n", "x" }, "<leader>as", function() require("opencode").select() end,
      { desc = "Select OpenCode…" })
    -- Toggle floating TUI (normal mode)
    vim.keymap.set("n", "<leader>ao", function()
      require("snacks.terminal").toggle(opencode_cmd, snacks_terminal_opts)
    end, { desc = "Toggle OpenCode TUI" })
    -- Toggle floating TUI (terminal mode — single key so space isn't eaten)
    vim.keymap.set({ "n", "t" }, "<C-.>", function()
      require("snacks.terminal").toggle(opencode_cmd, snacks_terminal_opts)
    end, { desc = "Toggle OpenCode TUI" })
    -- Operator: send range to opencode (e.g. goip = inner paragraph)
    vim.keymap.set({ "n", "x" }, "go", function() return require("opencode").operator("@this ") end,
      { expr = true, desc = "Send range to OpenCode" })
    -- Send current line to opencode
    vim.keymap.set("n", "goo", function() return require("opencode").operator("@this ") .. "_" end,
      { expr = true, desc = "Send line to OpenCode" })
  end,
}
