-- conform
return {
  {
    'stevearc/conform.nvim',
    event = 'BufWritePre',
    opts = {
      format_on_save = true,
      formatters_by_ft = {
        lua = { 'stylua' },
        python = { 'black' },
      },
    },
  },
}

-- vim: ts=2 sts=2 sw=2 et
