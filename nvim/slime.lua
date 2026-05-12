return {
  "jpalardy/vim-slime",
  ft = { "python", "javascript", "typescript", "ruby", "lua", "sh", "elixir", "r", "julia" },
  init = function()
    vim.g.slime_target = "tmux"
    -- Default to the pane to the right; prompt on first use if not set
    vim.g.slime_default_config = { socket_name = "default", target_pane = "{right-of}" }
    vim.g.slime_dont_ask_default = 0
    -- Send cell-style blocks (separated by # %% or # ---) like Jupyter
    vim.g.slime_cell_delimiter = "# %%"
  end,
  keys = {
    { "<leader>rs", "<Plug>SlimeSendCell",      desc = "slime: send cell (# %%)" },
    { "<leader>rl", "<Plug>SlimeLineSend",       desc = "slime: send line" },
    { "<leader>rp", "<Plug>SlimeParagraphSend",  desc = "slime: send paragraph" },
    { "<leader>rc", "<Plug>SlimeConfig",         desc = "slime: reconfigure target pane" },
    { "<leader>rs", "<Plug>SlimeRegionSend",     mode = "v", desc = "slime: send selection" },
  },
}
