local treesitter_context = {
  "nvim-treesitter/nvim-treesitter-context",
  lazy = false,
  config = function()
    require("treesitter-context").setup {
      enable = true,
      mode = "topline",
      max_lines = 10,
      multiline_threshold = 1,
    }
  end
}

local treesitter = {
  'nvim-treesitter/nvim-treesitter',
  build = ":TSUpdate",
  branch = 'main',
  lazy = false,
  config = function()
    local ensureInstalled = {
      'lua',
      'typescript',
      'typescriptreact',
      'tsx',
    }

    vim.api.nvim_create_autocmd('FileType', {
      callback = function()
        -- Enable treesitter highlighting and disable regex syntax
        pcall(vim.treesitter.start) 
        -- Enable treesitter-based indentation
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end
    })

    local alreadyInstalled = require('nvim-treesitter.config').get_installed()
    local parsersToInstall = vim.iter(ensureInstalled)
    :filter(function(parser)
      return not vim.tbl_contains(alreadyInstalled, parser)
    end)
    :totable()
    require('nvim-treesitter').install(parsersToInstall)
  end,
}

return {
  treesitter,
  treesitter_context,
}
