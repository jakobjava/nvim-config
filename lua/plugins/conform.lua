-- conform
return {
  'stevearc/conform.nvim',
  event = 'BufWritePre',
  opts = {
    format_on_save = true,
    formatters_by_ft = {
      lua = { 'stylua' },
      python = { 'black' },
      tex = { 'latexindent' },
    },
  },
}
