
vim.pack.add({
  "https://github.com/nvim-treesitter/nvim-treesitter",
  "https://github.com/nvim-treesitter/nvim-treesitter-textobjects",
  "https://github.com/windwp/nvim-ts-autotag",
})

-- Update parsers whenever the plugin is updated (Neovim 0.12+)
vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    if ev.data.spec.name == "nvim-treesitter" and ev.data.kind == "update" then
      if not ev.data.active then
        vim.cmd.packadd("nvim-treesitter")
      end
      vim.cmd("TSUpdate")
    end
  end,
})

local ensure_installed = {
  "diff",
  "html",
  "javascript",
  "json",
  "lua",
  "luadoc",
  "luap",
  "printf",
  "python",
  "query",
  "vim",
  "vimdoc",
  "xml",
  "yaml",
  "go",
  "odin",
  "erlang",
}

require("nvim-treesitter").install(ensure_installed):wait(60000)

-- The rewritten nvim-treesitter no longer turns on highlighting via setup().
-- Start it (and treesitter-based indentation) for any filetype with a parser.
vim.api.nvim_create_autocmd("FileType", {
  callback = function(ev)
    if pcall(vim.treesitter.start, ev.buf) then
      vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})

require("nvim-treesitter-textobjects").setup({
  move = {
    set_jumps = true,
  },
})

local move = require("nvim-treesitter-textobjects.move")

local function map_move(mode, lhs, fn, capture)
  vim.keymap.set(mode, lhs, function()
    fn(capture, "textobjects")
  end)
end

for _, mode in ipairs({ "n", "x", "o" }) do
  map_move(mode, "]f", move.goto_next_start, "@function.outer")
  map_move(mode, "]c", move.goto_next_start, "@class.outer")
  map_move(mode, "]a", move.goto_next_start, "@parameter.inner")

  map_move(mode, "]F", move.goto_next_end, "@function.outer")
  map_move(mode, "]C", move.goto_next_end, "@class.outer")
  map_move(mode, "]A", move.goto_next_end, "@parameter.inner")

  map_move(mode, "[f", move.goto_previous_start, "@function.outer")
  map_move(mode, "[c", move.goto_previous_start, "@class.outer")
  map_move(mode, "[a", move.goto_previous_start, "@parameter.inner")

  map_move(mode, "[F", move.goto_previous_end, "@function.outer")
  map_move(mode, "[C", move.goto_previous_end, "@class.outer")
  map_move(mode, "[A", move.goto_previous_end, "@parameter.inner")
end

require("nvim-ts-autotag").setup()
