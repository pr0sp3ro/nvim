return {
  "NeogitOrg/neogit",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "sindrets/diffview.nvim",
  },
  cmd = "Neogit",
  keys = {
    {
      "<space>n",
      "<cmd>Neogit<cr>",
      desc = "Open Neogit",
    },
  },
  opts = {},
}
