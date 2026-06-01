local args = { ... };

local inspect = require("inspect");

local function print_pattern(pat)
    print("<"..pat.startDir..", "..pat.angles..">");
end

local function print_stack(stack)
    for x, y in ipairs(stack) do
        print_pattern(y);
    end
end

local function pattern(start, angles)
    return {
        ["startDir"] = start,
        ["angles"] = angles
    };
end

Hexcasting = {};

Hexcasting.vanilla = {
    ---BASIC PATTERNS---
    ["Mind's Reflection"] = {pattern = pattern("NE", "qaq"), inputs = {}, outputs = {"Entity"}},
    ["Compass' Purification"] = {pattern = pattern("E", "aa"), inputs = {"Entity"}, outputs = {"Vector"}},
    ["Compass' Purification II"] = {pattern = pattern("NE", "dd"), inputs = {"Entity"}, outputs = {"Vector"}},
    ["Alidade's Purification"] = {pattern = pattern("E", "wa"), inputs = {"Entity"}, outputs = {"Vector"}},
    ["Archer's Distillation"] = {pattern = pattern("E", "wqaawdd"), inputs = {"Vector", "Vector"}, outputs = {"Vector"}},
    ["Architect's Distillation"] = {pattern = pattern("E", "weddwaa"), inputs = {"Vector", "Vector"}, outputs = {"Vector"}},
    ["Scout's Distillation"] = {pattern = pattern("E", "weaqa"), inputs = {"Vector", "Vector"}, outputs = {"Entity"}},
    ["Reveal"] = {pattern = pattern("NE", "de"), inputs = {"Any"}, outputs = {"Any"}},
    ["Stadiometer's Purification"] = {pattern = pattern("NE", "awq"), inputs = {"Entity"}, outputs = {"Number"}},
    ["Pace Purification"] = {pattern = pattern("E", "wq"), inputs = {"Entity"}, outputs = {"Vector"}},

}

function Hexcasting.check_errors(table)
    print("[WARNING] Example Warning! (Doesn't halt compilation)");
    return true;
end

function Hexcasting.patternize(t)
    Hexcasting.check_errors(t);
    local stack = {};
    for _,x in ipairs(t) do
        table.insert(stack, Hexcasting.vanilla[x].pattern);
    end
    return stack;
end

local pattern_stack = {"Mind's Reflection", "Compass' Purification", "Mind's Reflection", "Alidade's Purification", "Archer's Distillation"};

local iota = Hexcasting.patternize(pattern_stack);

print(inspect(iota));