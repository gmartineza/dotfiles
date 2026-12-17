return {
  "benomahony/oil-git.nvim",
  cond = not vim.g.vscode, -- VS Code provides this
  lazy = false,
  dependencies = {
    'stevearc/oil.nvim',
    keys = {
      { '<leader>o', '<cmd>Oil<CR>', desc = 'Open Oil' },
    },
    opts = {
      default_file_explorer = true,
      keymaps = {
        ['<leader>sof'] = {
          desc = '[S]earch [O]il dir [F]iles',
          callback = function() require('telescope.builtin').find_files { hidden = true, no_ignore = true, cwd = require('oil').get_current_dir() } end,
        },
        ['<leader>sog'] = {
          desc = '[S]earch [O]il dir [G]rep',
          callback = function() require('telescope').extensions.live_grep_args.live_grep_args { cwd = require('oil').get_current_dir() } end,
        },
      },
      view_options = {
        show_hidden = true,
      },
    },
  },
}
