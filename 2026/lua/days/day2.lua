local List = require "utils.lists"
local M = {}

---The count of how many unique pathnodes we have
local PATHNODE_COUNT = 6

---@alias PathNode
---| "o"   # Orange
---| "y"   # Yellow
---| "g"   # Green
---| "b"   # Blue
---| "v"   # Violet
---| "r"   # Red

local pathnode_to_num = {
    o = 1,
    y = 2,
    g = 3,
    b = 4,
    v = 5,
    r = 6,
}

---Get distance from one path node to another
---@param curr PathNode
---@param cmd PathNode
---@return integer
local function get_distance(curr, cmd)
    local from = pathnode_to_num[curr]
    local to = pathnode_to_num[cmd]

    -- Edge case, if we want to go to the same node then we need to move thorugh every other node
    if curr == cmd then
        return PATHNODE_COUNT
    end

    if to < from then
        to = to + PATHNODE_COUNT
    end

    return to - from
end

---Day 2 Part 1
---@param input string
---@return integer
M[1] = function(input)
    -- For today the input is a single line string where each character is a command
    ---@type integer
    local dist = 0
    ---@type PathNode
    local curr = 'r'

    for cmd in string.gmatch(input, ".") do
        -- Skip whitespace
        if string.match(cmd, "%s") then goto continue end

        ---@cast cmd PathNode
        dist = dist + get_distance(curr, cmd)
        curr = cmd

        ::continue::
    end

    return dist
end

---Day 2 Part 2
---@param input string
---@return integer
M[2] = function(input)
    -- Now we create a list of the commands first
    ---@type List<PathNode>
    local cmds = List.new {}

    for cmd in string.gmatch(input, ".") do
        -- Skip whitespace
        if string.match(cmd, "%s") then goto continue end

        ---@cast cmd PathNode
        table.insert(cmds, cmd)

        ::continue::
    end

    -- Now we sort the list using our map
    -- We are allowed to re-arrange the path now
    -- Desceding order maximizes distance as same nodes will be in a sequence
    -- And when we switch to a new node it will be a previous node forcing a full wrap
    table.sort(cmds, function(a, b)
        return pathnode_to_num[a] > pathnode_to_num[b]
    end)

    -- Then we just need to calculate the distance again
    ---@type integer
    local dist = 0
    ---@type PathNode
    local curr = 'r'

    for _, cmd in ipairs(cmds) do
        dist = dist + get_distance(curr, cmd)
        curr = cmd
    end

    return dist
end

return M
