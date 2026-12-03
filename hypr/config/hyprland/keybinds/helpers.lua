local M = {}

M.MAINMOD = "SUPER"
M.ipc = "noctalia msg "

function M.keys(...)
  return table.concat({ ... }, " + ")
end

return M
