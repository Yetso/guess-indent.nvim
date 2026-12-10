local gi = require("guess-indent")

-- Write an .editorconfig and a file indented with 2 spaces to a new directory
local function make_project(editorconfig)
  local dir = vim.fn.tempname()
  vim.fn.mkdir(dir, "p")
  vim.fn.writefile(editorconfig, dir .. "/.editorconfig")
  vim.fn.writefile({ "function f()", "  if x then", "    y()", "  end", "end" }, dir .. "/spaces.txt")
  return dir .. "/spaces.txt"
end

describe("editorconfig", function()
  -- Like a user config setting up the plugin before the runtime plugins are
  -- sourced: Nvim's editorconfig autocommand runs after ours
  gi.setup {}
  vim.cmd("runtime plugin/editorconfig.lua")

  after_each(function()
    vim.cmd("silent! %bwipeout!")
  end)

  it("indentation is respected on first open", function()
    vim.cmd("edit " .. make_project { "root = true", "[*]", "indent_style = tab" })

    assert.are.same({ indent_style = "tab" }, vim.b.editorconfig)
    assert.is_false(vim.bo.expandtab)
    -- Not changed by guess-indent
    assert.are.equal(8, vim.bo.tabstop)
  end)

  it("without indentation settings does not prevent guessing", function()
    vim.cmd("edit " .. make_project { "root = true", "[*]", "max_line_length = 80" })

    assert.are.equal(80, vim.bo.textwidth)
    assert.is_true(vim.bo.expandtab)
    assert.are.equal(2, vim.bo.shiftwidth)
  end)
end)
