return {
  url = 'https://codeberg.org/andyg/leap.nvim', -- GitHub repo is emptied, moved to Codeberg
  dependencies = { 'tpope/vim-repeat' },
  keys = {
    { '<leader>s', '<Plug>(leap)', mode = { 'n', 'x', 'o' }, desc = 'Leap to where [x] marks the spot' },
    { '<leader>sg', '<Plug>(leap-from-window)', mode = { 'n', 'x', 'o' }, desc = 'Leap to other pane where [g][x] marks the spot' },
  },
  config = function()
    require('leap').opts.vim_opts['ignorecase'] = false
    require('leap').opts.vim_opts['smartcase'] = true
  end,
}
