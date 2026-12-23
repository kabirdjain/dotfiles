require("nvim-treesitter").install({
  "python", "cpp", "lua", "vim", "json", "toml", "markdown", "latex",
})

vim.api.nvim_create_autocmd("FileType", {
  callback = function()
    pcall(vim.treesitter.start)
  end,
})
