local utils = {}

function utils.load_file(path)
    local f = assert(io.open(path, "r"))
    local lines = {}
    for line in f:lines() do lines[#lines + 1] = line end
    f:close()
    return lines
end

function utils.key_sort(t)
    local keys = {}
    for k in pairs(t) do table.insert(keys, k) end

    table.sort(keys, function(a, b) return t[a] > t[b] end)

    return keys
end

return utils
