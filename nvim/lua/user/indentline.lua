local status_ok, ibl = pcall(require, "ibl")
if not status_ok then
  return
end

local hooks = require "ibl.hooks"
hooks.register(hooks.type.WHITESPACE, hooks.builtin.hide_first_space_indent_level)
hooks.register(hooks.type.WHITESPACE, hooks.builtin.hide_first_tab_indent_level)

ibl.setup({
  indent = { char = "▏" },
  whitespace = { remove_blankline_trail = true },
  scope = { enabled = false },
  exclude = {
    buftypes = { "terminal", "nofile" },
    filetypes = {
      "help",
      "startify",
      "dashboard",
      "packer",
      "neogitstatus",
      "NvimTree",
      "Trouble",
    },
  },
})
