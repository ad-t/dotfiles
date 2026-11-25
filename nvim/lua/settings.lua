vim.cmd.signcolumn = yes
-- block cursor
vim.opt.guicursor = ""
-- make sure undos don't leak between sessions
vim.o.undofile = false
-- change colorscheme
vim.cmd.colorscheme "gruvbox"
-- show the cursorline where your cursor is
vim.o.cursorline = true
-- enable mouse input
vim.o.mouse = "a"
-- interval for writing wraps to disk (used also by gitsigns)
vim.o.updatetime = 500
-- indenting
vim.o.expandtab = true
vim.o.shiftwidth = 2
vim.o.smartindent = false
vim.o.autoindent = true
vim.o.indentexpr=""
vim.o.tabstop = 2
vim.o.softtabstop = 2
vim.o.number = true
vim.o.numberwidth = 5 -- prevent other overrides
vim.g.editorconfig = false

-- configuring values on specific lsps (TODO: move somewhere else)
vim.lsp.config['vtsls'] = {
  settings = {
    typescript = {
      tsserver = {
        maxTsServerMemory = 8196,
      }
    }
  }
}

vim.diagnostic.config({
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = '',
      [vim.diagnostic.severity.WARN] = '',
      [vim.diagnostic.severity.INFO] = '󰋇',
      [vim.diagnostic.severity.HINT] = '󰌵',
    },
  },
})

-- on-save actions (lsp-based)
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("BiomeFormatOnSave", { clear = true }),
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if not client or client.name ~= "biome" then
      return
    end

    vim.api.nvim_create_autocmd("BufWritePre", {
      buffer = args.buf,
      callback = function()
        -- -- Optional: Run Biome code actions (organize imports, lint fixes) before formatting
        -- vim.lsp.buf.code_action({
        --   context = { only = { "source.fixAll.biome", "source.organizeImports.biome" } },
        --   apply = true,
        -- })

        -- Format the buffer specifically using the Biome LSP client
        vim.lsp.buf.format({
          bufnr = args.buf,
          id = client.id,
          async = false,
        })
      end,
    })
  end,
})
