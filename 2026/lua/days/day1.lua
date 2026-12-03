local Table = require("utils.tables")
local List = require("utils.lists")

local M = {}

---Return a list of pairs of {id, freq}
---@param input string
---@return List<{ id: number, freq: integer }>
local function get_freq_pairs(input)
    ---@type Table<number, integer>
    local ids = Table.new {}

    -- Each line from input is an ID
    -- We store a map of each ID and it's frequency
    for line in string.gmatch(input, "%S+") do
        local num = tonumber(line)
        if num ~= nil then
            ids[num] = (ids[num] or 0) + 1
        end
    end

    -- Convert the map to a list so we can sort it
    ---@type List<{ id: number, freq: integer }>
    local entries = List.new {}
    for k, v in pairs(ids) do
        table.insert(entries, { id = k, freq = v })
    end

    return entries
end

---Day 1 Part 1
---@param input string
---@return integer
M[1] = function(input)
    -- Read the input as a list of id-freq pairs
    local entries = get_freq_pairs(input)

    -- Sort in descending order based on frequency
    table.sort(entries, function(a, b)
        return a.freq > b.freq
    end)

    -- Return the product of the 3 most frequent IDs
    return entries[1].id * entries[2].id * entries[3].id
end

---Day 1 Part 2
---@param input string
---@return integer
M[2] = function(input)
    -- Read the input as a list of id-freq pairs
    local entries = get_freq_pairs(input)

    -- Sort in ascending order based on frequency
    table.sort(entries, function(a, b)
        return a.freq < b.freq
    end)

    -- Return the product of the 3 least frequent IDs
    return entries[1].id * entries[2].id * entries[3].id
end

return M
