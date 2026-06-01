local args = { ... };

local hexcasting = {};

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

function hexcasting.new(stack)
    local api = {
        stack = stack or {},
        vanilla = {}
    };

    function api.vanilla:minds_reflection()
        table.insert(
            api.stack,
            pattern("NE", "qaq")
        );
    end

    function api.vanilla:compass_purification_I()
        table.insert(
            api.stack,
            pattern("E", "aa")
        );
    end

    function api.vanilla:compass_purification_II()
        table.insert(
            api.stack,
            pattern("NE", "dd")
        );
    end

    function api.vanilla:alidades_purification()
        table.insert(
            api.stack,
            pattern("E", "wa")
        );
    end

    function api.vanilla:archers_distillation()
        table.insert(
            api.stack,
            pattern("E", "wqaawdd")
        );
    end

    function api.vanilla:architects_distillation()
        table.insert(
            api.stack,
            pattern("E", "weddwaa")
        );
    end

    function api.vanilla:scouts_distillation()
        table.insert(
            api.stack,
            pattern("E", "weaqa")
        );
    end

    function api.vanilla:reveal()
        table.insert(
            api.stack,
            pattern("NE", "de")
        );
    end

    function api.vanilla:stadiometers_purification()
        table.insert(
            api.stack,
            pattern("NE", "awq")
        );
    end

    function api.vanilla:pace_purification()
        table.insert(
            api.stack,
            pattern("E", "wq")
        );
    end

    return api;
end


local a = hexcasting.new();
a.vanilla:minds_reflection();
a.vanilla:compass_purification_I();
a.vanilla:minds_reflection();
a.vanilla:alidades_purification();
a.vanilla:archers_distillation();

print_stack(a.stack)