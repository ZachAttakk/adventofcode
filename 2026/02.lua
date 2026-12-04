local utils = require("utils")

local Num_counts

print("Loading file...")
-- REMEMBER FILENAME IS HARDCODED HERE, CHANGE IT FOR EACH DAY
local lines = utils.load_file("inputs/02.txt")
print("File loaded.")

local sequence = {"r", "o", "y", "g", "b", "v"}

-- generate lookup table for each color
Lookup = {}
for i, color in ipairs(sequence) do
    for j = 1, #sequence do
        local next_color = sequence[j]
        local dist = j - i
        if dist <= 0 then dist = dist + #sequence end
        Lookup[color .. next_color] = dist
    end
end

-- #region Part 1
local part1_result = 0
local cur_pos = "r"
for inst in lines[1]:gmatch("%S") do
    local dist = Lookup[cur_pos .. inst]
    -- print("Moving " .. cur_pos .. " to " .. inst .. " distance " .. dist)
    part1_result = part1_result + dist
    cur_pos = inst
end
print("Part 1 result: " .. part1_result)
-- #endregion

-- #region Part 2
local part2_result = 0
cur_pos = "r"

-- 1: Count number of each instruction
Num_counts = {}

for inst in lines[1]:gmatch("%S") do
    Num_counts[inst] = (Num_counts[inst] or 0) + 1
end

-- 2: Sort by biggest gap.

-- get keys from num_counts
local num_count_keys = {}
for k in pairs(Num_counts) do table.insert(num_count_keys, k) end

-- start with r
local ordered_counts = {}
while #num_count_keys > 0 do
    local last_color = ordered_counts[#ordered_counts] or "r"
    local max_gap = -1
    local next_color = nil
    for i, k in ipairs(num_count_keys) do
        local gap = Lookup[last_color .. k]
        if gap > max_gap then
            max_gap = gap
            next_color = k
        end
    end
    table.insert(ordered_counts, next_color)
    for i, k in ipairs(num_count_keys) do
        if k == next_color then
            table.remove(num_count_keys, i)
            break
        end
    end
end

-- 3: calc new instructions
local new_instructions = {}
for _, k in ipairs(ordered_counts) do
    for r = 1, Num_counts[k] do table.insert(new_instructions, k) end
end

-- print("New instructions: " .. table.concat(new_instructions, ""))

for _, inst in ipairs(new_instructions) do
    local dist = Lookup[cur_pos .. inst]
    -- print("Moving " .. cur_pos .. " to " .. inst .. " distance " .. dist)
    part2_result = part2_result + dist
    cur_pos = inst
end

print("Part 2 result: " .. part2_result)
-- #endregion
