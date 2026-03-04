-- vimtex
return {
  {
    "lervag/vimtex",
    ft = "tex",
    config = function()
      vim.g.vimtex_view_method = "zathura"
      vim.g.vimtex_compiler_method = "latexmk"
      vim.g.vimtex_compiler_latexmk = {
        build_dir = "",
        callback = 1,
        continuous = 1,
        executable = "latexmk",
        options = { "-pdf", "-interaction=nonstopmode", "-synctex=1", "-verbose" },
      }
      vim.api.nvim_set_keymap("n", "<leader>lc", "<cmd>VimtexCompile<CR>", { noremap = true, silent = true })
    end,
  },
}

-- vim: ts=2 sts=2 sw=2 et
