---@param v number
math.round = function(v)
    return v < 0 and math.ceil(v - 0.5) or math.floor(v + 0.5)
end