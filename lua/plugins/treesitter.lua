-- treesitter
return {
  {
    'nvim-treesitter/nvim-treesitter',
    build = ':TSUpdate',
    event = 'BufReadPost',
    opts = {
      ensure_installed = { 'lua', 'python', 'latex' },
      highlight = { enable = true },
    },
  },
}

-- vim: ts=2 sts=2 sw=2 et
