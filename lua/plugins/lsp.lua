-- lsp
return {
  'neovim/nvim-lspconfig',
  dependencies = {
    'mason-org/mason.nvim',
    'mason-org/mason-lspconfig.nvim',
    'WhoIsSethDaniel/mason-tool-installer.nvim',
    { 'j-hui/fidget.nvim', opts = {} },
  },
  config = function()
    -- Setup Mason
    require('mason').setup()
    require('mason-lspconfig').setup()

    require('mason-tool-installer').setup {
      ensure_installed = {
        'pyright',
        'lua-language-server',
        'stylua',
        'texlab',
        'clangd',
      },
    }

    -- Blink capabilities
    local blink = require 'blink.cmp'
    local capabilities = blink.get_lsp_capabilities()

    -- Configure servers (Neovim 0.11+ API)
    local servers = { 'pyright', 'lua_ls', 'texlab', 'clangd' }

    for _, name in ipairs(servers) do
      vim.lsp.config(name, {
        capabilities = capabilities,
        settings = {
          Lua = {
            runtime = {
              version = 'LuaJIT',
            },
            diagnostics = {
              globals = { 'vim' },
            },
            workspace = {
              library = vim.api.nvim_get_runtime_file('', true),
              checkThirdParty = false,
            },
            telemetry = {
              enable = false,
            },
          },
        },
      })
      vim.lsp.enable(name)
    end

    -- LSP keymaps
    vim.api.nvim_create_autocmd('LspAttach', {
      group = vim.api.nvim_create_augroup('lsp_keymaps', { clear = true }),
      callback = function(event)
        local buf = event.buf

        local map = function(lhs, fn, desc)
          vim.keymap.set('n', lhs, fn, {
            buffer = buf,
            desc = 'LSP: ' .. desc,
          })
        end

        map('grn', vim.lsp.buf.rename, 'Rename')
        map('gra', vim.lsp.buf.code_action, 'Code Action')
        map('grd', vim.lsp.buf.definition, 'Goto Definition')
        map('grr', vim.lsp.buf.references, 'References')
        map('gri', vim.lsp.buf.implementation, 'Implementation')
        map('K', vim.lsp.buf.hover, 'Hover Documentation')
      end,
    })
  end,
}
