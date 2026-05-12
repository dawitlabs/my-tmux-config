return {
  "christoomey/vim-tmux-navigator",
  lazy = false,
  cmd = {
    "TmuxNavigateLeft", "TmuxNavigateDown",
    "TmuxNavigateUp",   "TmuxNavigateRight",
  },
  keys = {
    { "<C-h>", "<cmd>TmuxNavigateLeft<cr>",  desc = "Nav left  (tmux/nvim)" },
    { "<C-j>", "<cmd>TmuxNavigateDown<cr>",  desc = "Nav down  (tmux/nvim)" },
    { "<C-k>", "<cmd>TmuxNavigateUp<cr>",    desc = "Nav up    (tmux/nvim)" },
    { "<C-l>", "<cmd>TmuxNavigateRight<cr>", desc = "Nav right (tmux/nvim)" },
  },
}
