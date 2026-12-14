return {
  'NMAC427/guess-indent.nvim',
  cond = not vim.g.vscode, -- VS Code provides this
  event = { 'BufReadPre', 'BufNewFile' },
  opts = {},
}
