return {
  'tpope/vim-fugitive',
  cond = not vim.g.vscode, -- VS Code provides this
  cmd = 'Git',
  keys = {
    { '<leader>g', '<cmd>Git<CR>', desc = 'Git status (Fugitive)' },
  },
}
