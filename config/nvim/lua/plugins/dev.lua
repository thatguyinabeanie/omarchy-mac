return {
  -- Treesitter (ensure key parsers are installed)
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "bash", "css", "dockerfile", "go", "html", "javascript",
        "json", "lua", "markdown", "markdown_inline", "python",
        "rust", "toml", "tsx", "typescript", "vim", "vimdoc", "yaml", "zig",
      },
    },
  },
}
