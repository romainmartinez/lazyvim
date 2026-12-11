-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- save file
vim.keymap.set("n", "<leader>fs", "<cmd>w<cr><esc>", { desc = "Save File" })

-- center cursor when moving half-page up/down
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Center cursor after moving down half-page" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Center cursor after moving up half-page" })

-- copy file path with line number/range
vim.keymap.set({ "n", "v" }, "<leader>ay", function()
  local filepath = vim.fn.expand("%")
  local mode = vim.fn.mode()
  if mode:match("^[vV\22]") then
    local start_line = math.min(vim.fn.line("v"), vim.fn.line("."))
    local end_line = math.max(vim.fn.line("v"), vim.fn.line("."))
    local text = string.format("@%s:%d-%d", filepath, start_line, end_line)
    vim.fn.setreg("+", text)
    vim.notify("Copied: " .. text, vim.log.levels.INFO)
  else
    local text = string.format("@%s", filepath)
    vim.fn.setreg("+", text)
    vim.notify("Copied: " .. text, vim.log.levels.INFO)
  end
end, { desc = "Send path with line number" })

-- search visual selection literally
vim.keymap.set("x", "*", [[y/\V<C-R>=escape(@", '/\')<CR><CR>]], { desc = "Search selection forward" })
vim.keymap.set("x", "#", [[y?\V<C-R>=escape(@", '?\')<CR><CR>]], { desc = "Search selection backward" })

-- remap H/L to ^/$
vim.keymap.set({ "n", "v", "o" }, "H", "^", { desc = "Go to first non-blank char" })
vim.keymap.set({ "n", "v", "o" }, "L", "$", { desc = "Go to end of line" })

-- quit with ctrl-c
vim.keymap.set("n", "<C-c>", "<cmd>qa<cr>", { desc = "Quit all" })

-- LazyVim takes <C-l> for window navigation, so clear multicursors on <Esc> instead
vim.keymap.set("n", "<Esc>", function()
  vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace("nvim.multicursor"), 0, -1)
  vim.cmd("nohlsearch")
end, { desc = "Clear multicursors and hlsearch" })
