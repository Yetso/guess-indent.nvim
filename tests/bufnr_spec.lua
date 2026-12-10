local gi = require("guess-indent")

describe("guess_from_buffer", function()
  it("uses the filetype of the given buffer", function()
    -- The Google C++ access modifier special case depends on the filetype
    vim.cmd("edit tests/data/cpp/issue_15.cpp")
    local bufnr = vim.api.nvim_get_current_buf()
    vim.cmd("enew")

    assert.are.equal(2, gi.guess_from_buffer(bufnr))
  end)
end)
