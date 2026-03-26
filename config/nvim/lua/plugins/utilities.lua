return {
  -- MCP integration (creates socket for AI tools to connect)
  {
    "ravitemer/mcphub.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    build = "npm install -g mcp-hub@latest",
    config = function()
      require("mcphub").setup()
    end,
    lazy = true,
  },
  -- REST client
  {
    "mistweaverco/kulala.nvim",
    ft = "http",
    opts = {},
  },
}
