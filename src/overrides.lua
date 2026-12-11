require "src.overrides.mathOverrides"
require "src.overrides.stringOverrides"
require "src.overrides.tableOverrides"

require "src.overrides.love"

_G.switch = function(v, t)
    local f = nil
    for k, _ in pairs(t) do
        if type(k) == "table" then
            if k[table.indexOf(k, v)] ~= nil then
                f = t[k]
                break
            end
        end
    end
    f = f or (t[v] or t.default or function() end)

    f()
end