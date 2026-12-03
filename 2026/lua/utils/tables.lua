---Pseudo map/dictionary wrapper over a table with some utility functions
---@class Table<K, V>: { [K]: V }
local M = {}
M.__index = M

---Wrap an existing table without copying it.
---@generic K, V
---@param vals table<K, V>?
---@return Table<K, V>
function M.new(vals)
    local data = vals or {}
    return setmetatable(data, M)
end

---Print the table pairs to stdout
function M:pretty_print()
    for key, val in pairs(self) do
        print(string.format("%s: %s", key, val))
    end
end

return M
