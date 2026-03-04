-- lsp
return {
  {
    'neovim/nvim-lspconfig',
    dependencies = {
      'mason-org/mason.nvim',
      'mason-org/mason-lspconfig.nvim',
      'WhoIsSethDaniel/mason-tool-installer.nvim',
      { 'j-hui/fidget.nvim', opts = {} },
      'saghen/blink.cmp',
    },
    config = function()
      local servers = {
        pyright = {},
        stylua = {},
        lua_ls = {},
      }

    require("mason-tool-installer").setup {
      ensure_installed = { "pyright", "stylua", "lua-language-server" }
    }

      for name, server in pairs(servers) do
        vim.lsp.config(name, server)
        vim.lsp.enable(name)
      end

      -- Minimal keymaps for LSP actions
      vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('lsp_keymaps', { clear = true }),
        callback = function(event)
          local buf = event.buf
          local map = function(lhs, fn, desc) vim.keymap.set('n', lhs, fn, { buffer = buf, desc = desc }) end
          map('grn', vim.lsp.buf.rename, 'LSP: Rename')
          map('gra', vim.lsp.buf.code_action, 'LSP: Code Action')
          map('grd', vim.lsp.buf.definition, 'LSP: Goto Definition')
          map('grr', vim.lsp.buf.references, 'LSP: References')
        end,
      })
    end,
  },
}

-- vim: ts=2 sts=2 sw=2 et
