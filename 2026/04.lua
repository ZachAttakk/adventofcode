local utils = require("utils")

local validate = function(barcode, answer)
    local len = #answer
    for start = 1, #barcode, len do
        local barcode_part = string.sub(barcode, start, start + len - 1)
        for i = 1, len do
            if i > #barcode_part then break end
            local char1 = string.sub(barcode_part, i, i)
            local char2 = string.sub(answer, i, i)
            if char1 ~= "?" and char2 ~= "?" and char1 ~= char2 then
                return false
            end
        end
    end
    return true
end

local calculate = function(barcode, with_output)
    local best_length = #barcode
    local best_match = ""
    -- start with longest possible
    for len = #barcode, 1, -1 do
        -- print("Trying length " .. len)

        -- check all characters of that length, repeating if possible
        local answer = string.rep("?", len)
        for start = 1, #barcode, len do
            local barcode_part = string.sub(barcode, start, start + len - 1)

            for i = 1, len do
                if i > #barcode_part then break end
                local char1 = string.sub(barcode_part, i, i)
                local char2 = string.sub(answer, i, i)
                if char1 ~= "?" and char2 == "?" then
                    answer = string.sub(answer, 1, i - 1) .. char1 ..
                                 string.sub(answer, i + 1)
                elseif char1 ~= "?" and char2 ~= "?" and char1 ~= char2 then
                    break
                end
            end
        end
        if validate(barcode, answer) then
            if with_output then
                print("Found valid answer: " .. answer .. " with length " .. len)
            end
            best_length = len
            best_match = answer
        end
    end
    print("Best match for barcode " .. barcode .. ": " .. best_match ..
              " with length " .. best_length)
    return best_length
end

print("Loading file...")
-- REMEMBER FILENAME IS HARDCODED HERE, CHANGE IT FOR EACH DAY
local lines = utils.load_file("inputs/04.txt")
print("File loaded.")

-- ordered list
local sequence = {"r", "o", "y", "g", "b", "v"}

-- #region Part 1
local part1_result = 0

for i, line in ipairs(lines) do
    -- print("Line " .. i .. ": " .. line)
    local best_count = calculate(line, false)
    part1_result = part1_result + best_count
end

print("Part 1 result: " .. part1_result)
-- #endregion

-- #region Part 2
local part2_result = 0

-- concatonate all lines into one long barcode
local long_barcode = table.concat(lines, "")

part2_result = calculate(long_barcode, true)
print("Part 2 result: " .. part2_result)
-- #endregion
