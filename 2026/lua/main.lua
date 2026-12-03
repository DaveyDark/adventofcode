-- Constants
local DAYS_LIMIT = { MIN = 1, MAX = 1 }
local SOLUTION_FORMAT = "days/day%d"
local INPUT_FORMAT = "inputs/day%d_%s.txt"

-- Read CLI args
local day = tonumber(arg[1])
local part = tonumber(arg[2])
local variant = arg[3] or "input"

-- Validate day
if day == nil or day < DAYS_LIMIT.MIN or day > DAYS_LIMIT.MAX then
    print("Invalid day input")
    return
end

-- Validate part
if part == nil or part < 1 or part > 2 then
    print("Invalid part input")
    return
end

-- Validate input path
local input_file = io.open(string.format(INPUT_FORMAT, day, variant), "r")
if input_file == nil then
    print("Input file not present!")
    return
end

-- Validate input file
local input = input_file:read("a")
input_file:close()

if input == "" then
    print("Input is empty!")
end

-- Load solution
local solution = require(string.format(SOLUTION_FORMAT, day))
local solve = solution[part]

-- Validate solution
if type(solve) ~= "function" then
    print("Incomplete solution!")
    return
end

-- Time and run solution
local start = os.clock()
local result = solve(input)
local elapsed = os.clock() - start

print("Result:", result)
print(string.format("Execution time: %.3f ms", elapsed * 1000))
