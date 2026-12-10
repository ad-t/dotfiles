local mason = {
  "mason-org/mason-lspconfig.nvim",
  config = function()
    -- we'd like to disable lsp logging, however
    -- still provide the ability to enable debug
    -- logging if required
    vim.lsp.log.set_level("off")
    -- vim.lsp.set_log_level("debug")
    -- enforce a specific loading order
    require("mason").setup()
    require("mason-lspconfig").setup({
      ensure_installed = {
        "ansiblels",
        "bashls",
        -- "biome",
        "buf_ls",
        "clangd",
        "cssls",
        "dockerls",
        "gopls",
        "html",
        "jsonls",
        "lua_ls",
        "markdown_oxide",
        "pyright",
        "taplo",
        "terraformls",
        "tflint",
        "tsc",
        "lemminx",
        "yamlls",
      },
      automatic_installation = true,
    })
    vim.lsp.enable('tsc')
    vim.lsp.enable('jdtls')

    vim.lsp.enable('oxfmt')
    vim.api.nvim_create_autocmd("BufWritePre", {
      callback = function(args)
        vim.lsp.buf.format({
          bufnr = args.buf,
          filter = function(client)
            return client.name == "oxfmt"
          end,
        })
      end,
    })
  end
}

return {
  mason,
}
