return {
  {
    "olimorris/codecompanion.nvim",
    -- Uncomment if `nvim --version` is below 0.12:
    -- version = "^19.0.0",
    cmd = { "CodeCompanion", "CodeCompanionChat", "CodeCompanionActions" },
    keys = {
      { "<leader>cc", "<cmd>CodeCompanionChat Toggle<CR>", mode = { "n", "v" }, desc = "Toggle Gemini Chat" },
      { "<leader>ca", "<cmd>CodeCompanionActions<CR>", mode = { "n", "v" }, desc = "Gemini Actions" },
      { "<leader>ci", "<cmd>CodeCompanion<CR>", mode = { "n", "v" }, desc = "Gemini Inline Prompt" },
    },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
      "viespejo/cc-adapter-gemini-code-assist.nvim",
    },
    opts = {
      adapters = {
        http = {
          gemini_code_assist = function()
            return require("codecompanion.adapters").extend("gemini-code-assist", {})
          end,
        },
      },
      interactions = {
        chat = { adapter = "gemini_code_assist" },
        inline = { adapter = "gemini_code_assist" },
      },
      display = {
        chat = {
          window = {
            border = "rounded",
          },
        },
      },
    },
  },
}
