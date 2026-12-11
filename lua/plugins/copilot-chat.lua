return {
  "CopilotC-Nvim/CopilotChat.nvim",
  dependencies = {
    { "nvim-lua/plenary.nvim" },
  },
  cmd = { "CopilotChat", "CopilotChatToggle" },
  keys = {
    { "<leader>cc", "<cmd>CopilotChatToggle<CR>", mode = { "n", "v" }, desc = "Toggle Copilot Chat" },
  },
  opts = {
      window = {
        layout = "vertical",
        width = 0.25,
      },
      model = "auto",},
}
