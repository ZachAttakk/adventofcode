local utils = require("utils")

print("Loading file...")
local lines = utils.load_file("inputs/01.txt")
print("File loaded.")

-- Part 1

local num_counts = {}

for i, line in ipairs(lines) do
    local num = tonumber(line)
    if num then

        num_counts[num] = (num_counts[num] or 0) + 1
    else
        print("Line " .. i .. ": Not a number")
    end
end

local sorted_keys = utils.key_sort(num_counts)

local part1_result = 1
for i = 1, 3 do part1_result = part1_result * sorted_keys[i] end

print("Part 1 result: " .. part1_result)

-- Part 2

local part2_result = 1
for i = #sorted_keys - 2, #sorted_keys do
    part2_result = part2_result * sorted_keys[i]
end
print("Part 2 result: " .. part2_result)
