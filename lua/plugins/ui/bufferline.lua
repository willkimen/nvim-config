require("bufferline").setup({
  options = {
    name_formatter = function(buf)
      local path = buf.path
      local filename = vim.fn.fnamemodify(path, ":t")

      if filename == "mod.rs" then
        local directory = vim.fn.fnamemodify(path, ":h:t")
        return directory .. "/mod.rs"
      end

      return filename
    end,

    buffer_name = function(buf)
      return buf.name
    end,
  },
})
