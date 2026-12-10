local gi = require("guess-indent")

describe("default options", function()
  gi.setup {}

  after_each(function()
    vim.cmd("silent! %bwipeout!")
  end)

  it("indent with one tab per level in tab-indented buffers", function()
    vim.cmd("enew")
    vim.api.nvim_buf_set_lines(0, 0, -1, false, { "f() {", "\tif (x) {", "\t\ty();", "\t}", "}" })
    -- Like a ftplugin setting space indentation
    vim.bo.expandtab = true
    vim.bo.shiftwidth = 2
    vim.bo.softtabstop = 2

    gi.set_from_buffer(0, false, true)

    assert.is_false(vim.bo.expandtab)
    assert.are.equal(0, vim.bo.shiftwidth)
    assert.are.equal(0, vim.bo.softtabstop)
  end)
end)
