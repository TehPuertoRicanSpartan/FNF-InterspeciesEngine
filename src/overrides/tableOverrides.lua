table.unpack = unpack

---@param t table
---@param x any
---@param from any
table.indexOf = function(t, x, from)
    for i = from or 1, #t do
        if t[i] == x then
            return i
        end
    end

    return 0
end