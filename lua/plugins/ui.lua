return {
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      dashboard = {
      preset = {
        header = [[
███╗   ███╗ ██╗   ██╗ ██████╗   █████╗  ██████╗   ██████╗  ████████╗
████╗ ████║ ██║   ██║ ██╔══██╗ ██╔══██╗ ██╔══██╗ ██╔═══██╗ ╚══██╔══╝
██╔████╔██║ ██║   ██║ ██║  ██║ ███████║ ██████╔╝ ██║   ██║    ██║   
██║╚██╔╝██║ ██║   ██║ ██║  ██║ ██╔══██║ ██╔══██╗ ██║   ██║    ██║   
██║ ╚═╝ ██║ ╚██████╔╝ ██████╔╝ ██║  ██║ ██████╔╝ ╚██████╔╝    ██║   
╚═╝     ╚═╝  ╚═════╝  ╚═════╝  ╚═╝  ╚═╝ ╚═════╝   ╚═════╝     ╚═╝   
]],
      }, enabled = true },
      indent = {
        enabled = true,
        animate = { enabled = false },
      },
      notifier = {
        enabled = true,
        timeout = 3000,
      },
      input = { enabled = true },
      statuscolumn = { enabled = true },
    },
  },

  {
    "folke/noice.nvim",
    event = "VeryLazy",
    dependencies = { "MunifTanjim/nui.nvim" },
    opts = {
      notify = { enabled = false },
      lsp = {
        override = {
          ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
          ["vim.lsp.util.stylize_markdown"] = true,
        },
      },
      presets = {
        bottom_search = true,
        command_palette = true,
        long_message_to_split = true,
        lsp_doc_border = true,
      },
    },
  },

  {
    "b0o/incline.nvim",
    event = "VeryLazy",
    opts = {
      window = { margin = { vertical = 0, horizontal = 1 } },
      hide = { cursorline = true },
    },
  },

  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown", "copilot-chat" },
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    opts = {
      file_types = { "markdown", "copilot-chat" },
    },
  },
}
