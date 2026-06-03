local M = {}

local config = {
  prefix = "@",
  separator = "#",
  register = "+",
}

local function in_visual()
  local mode = vim.fn.mode()
  return mode == "v" or mode == "V" or mode == "\22"
end

function M.setup(opts)
  config = vim.tbl_extend("force", config, opts or {})
end

function M.get(opts)
  opts = vim.tbl_extend("force", config, opts or {})

  local path = vim.api.nvim_buf_get_name(0)
  if path == "" or vim.bo.buftype ~= "" then
    return nil
  end

  path = vim.fn.fnamemodify(path, ":.")
  local line = vim.api.nvim_win_get_cursor(0)[1]
  if in_visual() then
    local vline = vim.fn.line("v")
    local s, e = math.min(vline, line), math.max(vline, line)
    if s == e then
      return string.format("%s%s%sL%d", opts.prefix, path, opts.separator, s)
    end
    return string.format("%s%s%sL%d-L%d", opts.prefix, path, opts.separator, s, e)
  end

  return string.format("%s%s%sL%d", opts.prefix, path, opts.separator, line)
end

function M.yank(opts)
  opts = vim.tbl_extend("force", config, opts or {})

  local ref = M.get(opts)
  if not ref then
    vim.notify("You shall not yank! Art thou not in a file?", vim.log.levels.WARN)
    return
  end
  vim.fn.setreg(opts.register, ref)

  if in_visual() then
    vim.cmd("normal! \27")
  end
end

return M
