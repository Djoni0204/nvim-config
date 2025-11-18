-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.keymap.set("n", "<leader>a", function()
  vim.cmd("vsplit | wincmd l")

  -- Open terminal and run opencode
  local term_buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_win_set_buf(0, term_buf)

  local job_id = vim.fn.termopen("opencode", {
    on_exit = function()
      vim.schedule(function()
        -- Close the window if it is still open
        if vim.api.nvim_buf_is_loaded(term_buf) then
          pcall(vim.api.nvim_win_close, 0, true)
        end
      end)
    end,
  })

  vim.cmd("startinsert") -- enter insert mode
end, { desc = "Run Opencode in right split and auto-close" })
