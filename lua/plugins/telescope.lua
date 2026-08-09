vim.pack.add({
  "https://github.com/nvim-telescope/telescope.nvim",
  "https://github.com/nvim-lua/plenary.nvim",
})

local telescope = require("telescope.builtin")
local actions = require("telescope.actions")

vim.keymap.set("n", "<C-f>", telescope.find_files, {
  desc = "Find files",
})

require("telescope").setup({
  defaults = {
    mappings = {
      i = {
        ["<C-f>"] = actions.close,
      },
      n = {
        ["<C-f>"] = actions.close,
      },
    },
  },
})

vim.keymap.set("n", "<C-g>", function()
  local search_term = vim.fn.input("Grep > ")
  require("telescope.builtin").grep_string({
    search = search_term,
  })
end, {
  desc = "Grep string",
})
