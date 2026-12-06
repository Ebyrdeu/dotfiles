vim.pack.add({
  { src = github("mbbill/undotree") },
})

vim.keymap.set("n", "<leader>u", vim.cmd.UndotreeToggle, { desc = "Toggle Undotree" })
