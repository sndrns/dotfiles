local treesitter = require("nvim-treesitter")

treesitter.setup()

vim.api.nvim_create_autocmd("FileType", {
  callback = function(event)
    local filetype = vim.bo[event.buf].filetype
    local lang = vim.treesitter.language.get_lang(filetype)
    if not lang or #vim.api.nvim_get_runtime_file("parser/" .. lang .. ".*", false) == 0 then
      return
    end

    vim.treesitter.start(event.buf, lang)

    if filetype ~= "python" then
      vim.bo[event.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})
