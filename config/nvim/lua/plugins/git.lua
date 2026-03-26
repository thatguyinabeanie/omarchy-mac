return {
  -- Git commands in neovim
  { "tpope/vim-fugitive", cmd = { "Git", "G", "Gwrite", "Gread", "Gdiffsplit" } },
  -- Git blame virtual text
  { "f-person/git-blame.nvim", event = "VeryLazy" },
  -- Diff viewer
  { "sindrets/diffview.nvim", cmd = { "DiffviewOpen", "DiffviewFileHistory" } },
}
