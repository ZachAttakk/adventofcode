local utils = require("utils")

print("Loading file...")
-- REMEMBER FILENAME IS HARDCODED HERE, CHANGE IT FOR EACH DAY
local lines = utils.load_file("inputs/03.txt")
print("File loaded.")

-- break into grid
local grid = {}
for y, line in ipairs(lines) do
    grid[y] = {}
    for x = 1, #line do grid[y][x] = line:sub(x, x) end
end

local list_of_squares = {}
-- #region Part 1

-- big loop
for big_y = 1, #grid - 1 do
    for big_x = 1, #grid[1] - 1 do
        -- if top left is a #, check for bottom right matches
        if grid[big_x][big_y] == "#" then
            for inner_loop = 1, #grid - math.max(big_x, big_y) do
                local inner_y = big_y + inner_loop
                local inner_x = big_x + inner_loop
                if grid[big_x][inner_y] == "#" and grid[inner_x][big_y] == "#" and
                    grid[inner_x][inner_y] == "#" then
                    local square = {
                        x1 = big_x,
                        y1 = big_y,
                        x2 = inner_x,
                        y2 = inner_y
                    }
                    table.insert(list_of_squares, square)
                end
            end
        end
    end
end

local part1_result = #list_of_squares

print("Part 1 result: " .. part1_result)
-- #endregion

-- #region Part 2

local list_of_rotated_squares = {}
-- #region Part 1

-- big loop
for big_y = 1, #grid - 1 do
    for big_x = 1, #grid[1] - 1 do
        -- print("big_x: " .. big_x .. " big_y: " .. big_y)
        -- also run an offset to the end
        for inner_loop = 1, #grid - math.max(big_x, big_y) do
            for offset = 0, inner_loop - 1 do
                local top_left_x = big_x + offset
                local top_left_y = big_y
                local top_left = grid[top_left_y][top_left_x]
                if top_left == "#" then

                    local top_right_x = big_x + inner_loop
                    local top_right_y = big_y + offset
                    local top_right = grid[top_right_y][top_right_x]

                    local bottom_left_x = big_x
                    local bottom_left_y = big_y + inner_loop - offset
                    local bottom_left = grid[bottom_left_y][bottom_left_x]

                    local bottom_right_x = big_x + inner_loop - offset
                    local bottom_right_y = big_y + inner_loop
                    local bottom_right = grid[bottom_right_y][bottom_right_x]

                    if top_right == "#" and bottom_left == "#" and bottom_right ==
                        "#" then
                        -- if top left is a #, check for bottom right matches

                        local square = {
                            top_left = top_left,
                            top_right = top_right,
                            bottom_left = bottom_left,
                            bottom_right = bottom_right
                        }
                        table.insert(list_of_rotated_squares, square)
                    end
                end
            end
        end
    end
end

local part2_result = #list_of_rotated_squares
print("Part 2 result: " .. part2_result)
-- #endregion
