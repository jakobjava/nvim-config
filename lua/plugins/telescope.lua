-- telescope
return {
  {
    'nvim-telescope/telescope.nvim',
    event = 'VimEnter',
    dependencies = {
      'nvim-lua/plenary.nvim',
      { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make', cond = function() return vim.fn.executable 'make' == 1 end },
      'nvim-telescope/telescope-ui-select.nvim',
    },
    config = function()
      local telescope = require 'telescope'
      telescope.setup {
        extensions = {
          ['ui-select'] = require('telescope.themes').get_dropdown(),
        },
      }

      -- Load extensions if installed
      pcall(telescope.load_extension, 'fzf')
      pcall(telescope.load_extension, 'ui-select')

      local builtin = require 'telescope.builtin'
      local map = vim.keymap.set

      -- General search keymaps
      map('n', '<leader>sf', builtin.find_files, { desc = 'Search Files' })
      map('n', '<leader>sg', builtin.live_grep, { desc = 'Live Grep' })
      map('n', '<leader>ss', builtin.builtin, { desc = 'Telescope Pickers' })
      map('n', '<leader>sh', builtin.help_tags, { desc = 'Search Help' })
      map('n', '<leader>sd', builtin.diagnostics, { desc = 'Search Diagnostics' })
      map('n', '<leader><leader>', builtin.buffers, { desc = 'List Buffers' })
    end,
  },
}

-- vim: ts=2 sts=2 sw=2 et
