---Pseudo array/list wrapper over a table with some utility functions
---@class List<T>: { [integer]: T }
local M = {}
M.__index = M

---Wrap an existing sequence without copying it.
---@generic T
---@param vals T[]?
---@return List<T>
function M.new(vals)
    local data = vals or {}
    return setmetatable(data, M)
end

---Print the List elements to stdout
function M:pretty_print()
    io.write("[ ")
    for _, val in ipairs(self) do
        io.write(string.format("%s ", val))
    end
    io.write("]\n")
end

return M
