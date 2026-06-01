local args = { ... };

-- Source - https://stackoverflow.com/a/27028488
-- Posted by hookenz, modified by community. See post 'Timeline' for change history
-- Retrieved 2026-06-01, License - CC BY-SA 4.0

local function dump(o)
   if type(o) == 'table' then
      local s = '{\n'
      for k,v in pairs(o) do
         --if type(k) ~= 'number' then k = '"'..k..'"' end
         s = s .. '['..k..'] = ' .. dump(v) .. ',\n'
      end
      return s .. '} '
   else
      return tostring(o)
   end
end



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

local hexcasting = {
    vanilla = {}
};


function hexcasting.vanilla.minds_reflection()
    return {pattern("NE", "qaq")};
end

function hexcasting.vanilla.compass_purification_I(input)
    table.insert(
        input,
        pattern("E", "aa")
    );
    return input;
end

function hexcasting.new(stack)
    local api = {
        stack = stack or {},
        vanilla = {}
    };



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

    function api.vanilla:thoths_gambit()
        table.insert(
            api.stack,
            pattern("NE", "dadad")
        );
    end

    return api;
end

local a = hexcasting.vanilla.compass_purification_I(hexcasting.vanilla.minds_reflection());

--print(dump(a));

print_stack(a);