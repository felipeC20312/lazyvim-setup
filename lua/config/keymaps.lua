vim.keymap.set("n", "<leader>ctw", function()
  vim.wo.wrap = not vim.wo.wrap
end, { desc = "Toggle wrap" })

-- SortJSON jq
vim.api.nvim_create_autocmd("FileType", {
  pattern = "json",
  callback = function(ev)
    vim.keymap.set("n", "<leader>cj", function()
      if vim.fn.executable("jq") == 1 then
        vim.cmd("silent %!jq --sort-keys .")
      elseif vim.fn.executable("python3") == 1 then
        vim.cmd("silent %!python3 -m json.tool --sort-keys")
      else
        vim.notify("Install jq or python3 for JSON sorting", vim.log.levels.WARN)
      end
    end, {
      buffer = ev.buf,
      desc = "󰘦 Sort JSON",
    })
  end,
})

-- Remove o atalho padrão <leader>ft para evitar conflito de prefixo
vim.keymap.del("n", "<leader>ft")

-- Mapeia o terminal horizontal (padrão) para <leader>fth
vim.keymap.set("n", "<leader>fth", function()
  Snacks.terminal(nil, {
    cwd = LazyVim.root(),
    win = {
      position = "bottom",
      height = 0.28,
    },
  })
end, { desc = "Terminal (Horizontal)" })

-- Mapeia o novo terminal vertical para <leader>ftv
vim.keymap.set("n", "<leader>ftv", function()
  Snacks.terminal(nil, {
    cwd = LazyVim.root(),
    win = {
      position = "right",
      width = 0.28,
    },
  })
end, { desc = "Terminal (Vertical)" })
