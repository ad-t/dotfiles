return {
  "ibhagwan/fzf-lua",
  lazy = true,
  keys = {
    { "<leader>ff", "<cmd>lua require('fzf-lua').files()<cr>", { silent = true } },
  },
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = {
    -- fzf_args = vim.env.FZF_DEFAULT_OPTS,
    -- fzf_bin = "sk",
    files = {
      multiprocess = true,
    },
    winopts = {
      border = false,
      preview = {
        hidden = "hidden"
      }
    },
    fzf_colors = {
      -- true,   -- inherit fzf colors that aren't specified below from
      --         -- the auto-generated theme similar to `fzf_colors=true`
      ["fg"]          = { "fg", "CursorLine" },
      ["bg"]          = { "bg", "Normal" },
      ["hl"]          = { "fg", "Comment" },
      ["fg+"]         = { "fg", "Normal" },
      ["bg+"]         = { "bg", "CursorLine" },
      ["hl+"]         = { "fg", "Statement" },
      ["info"]        = { "fg", "PreProc" },
      ["prompt"]      = { "fg", "Conditional" },
      ["pointer"]     = { "fg", "Conceal" },
      ["marker"]      = { "fg", "Keyword" },
      ["spinner"]     = { "fg", "Label" },
      ["header"]      = { "fg", "Comment" },
      ["gutter"]      = { "bg", "Normal"},
    },
  },
}
