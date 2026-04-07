vim.o.termguicolors = true
vim.opt.rtp:prepend("~/.local/share/nvim/lazy/lazy.nvim")

require("lazy").setup({
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "master",
    build = ":TSUpdate",
    lazy = false,
    config = function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = { "c", "cpp", "lua", "python", "javascript", "typescript", "bash", "rust" },
        highlight = { enable = true },
        auto_install = true,
      })
    end,
  },
})

vim.cmd.colorscheme("hail_mary")
