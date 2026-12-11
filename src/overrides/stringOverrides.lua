-- https://stackoverflow.com/a/7615129
---@param inputstr string
---@param sep string
---@return string[]?
string.split = function(inputstr, sep)
    sep = sep or '%s'
    local t = {}
    for field, s in string.gmatch(inputstr, "([^"..sep.."]*)("..sep.."?)") do
        table.insert(t, field)
        if s == "" then
            return t
        end
    end
end