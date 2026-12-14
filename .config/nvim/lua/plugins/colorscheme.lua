return {
  'gbprod/nord.nvim',
  cond = not vim.g.vscode, -- VS Code provides this
  lazy = false, -- main colorscheme, must be ready at startup
  priority = 1000,
  config = function() vim.cmd.colorscheme 'nord' end,
}
