return {
  'windwp/nvim-autopairs',
  cond = not vim.g.vscode, -- VS Code provides this
  event = 'InsertEnter',
  opts = {},
}
