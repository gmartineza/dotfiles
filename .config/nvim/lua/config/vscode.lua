-- Loaded only under vscode-neovim (see init.lua). Neovim does modal editing; VS Code does everything else.
-- Each map below has a native VS Code shortcut (on the right), so they stay off by default.
-- Uncomment one only if the native key is not enough. API: require('vscode').action(command, opts)

local vscode = require("vscode")
local function action(cmd) return function() vscode.action(cmd) end end

vim.keymap.set("n", "<leader>c", action("copyRelativeFilePath"), { desc = "Copy file path" })                       -- Ctrl+K Ctrl+Shift+Alt+C

-- vim.keymap.set("n", "<leader>sf", action("workbench.action.quickOpen"), { desc = "Search files" })                  -- Ctrl+P
-- vim.keymap.set("n", "<leader>sg", action("workbench.action.findInFiles"), { desc = "Search in project" })           -- Ctrl+Shift+F
-- vim.keymap.set({ "n", "x" }, "<leader>sw", function()                                                              -- Ctrl+Shift+F (with selection)
--   vscode.action("workbench.action.findInFiles", { args = { query = vim.fn.expand("<cword>") } })
-- end, { desc = "Search current word in project" })
-- vim.keymap.set("n", "<leader>ss", action("workbench.action.showAllSymbols"), { desc = "Search workspace symbols" }) -- Ctrl+P then `#`
-- vim.keymap.set("n", "<leader>sd", action("workbench.actions.view.problems"), { desc = "Problems panel" })          -- Ctrl+Shift+M
vim.keymap.set("n", "]d", action("editor.action.marker.next"), { desc = "Next diagnostic" })                       -- F8 (all files)
vim.keymap.set("n", "[d", action("editor.action.marker.prev"), { desc = "Previous diagnostic" })                   -- Shift+F8 (all files)
