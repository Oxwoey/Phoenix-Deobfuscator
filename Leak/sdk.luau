local script_id
local type, pcall, tostring, rawget, math_floor, function_type, table_type, string_type, MOD = nil, type, pcall, tostring, rawget, math.floor, "function", "table", "string", 2^32

local PhoenixSDK = _G["Phoenix SDK · docs: https://phoenixdevelopment.xyz/docs/api/key-check"]

local bit32_lib = bit32

local function mod32(d)
    return d % MOD
end

local function xor(f, g)
    if bit32_lib then
        return bit32_lib.bxor(f, g)
    end
    local h, i = 0, 1
    while f > 0 or g > 0 do
        if f % 2 ~= g % 2 then
            h = h + i
        end
        f, g, i = math_floor(f / 2), math_floor(g / 2), i * 2
    end
    return h
end

local function lshift(d, m)
    if bit32_lib then
        return bit32_lib.lshift(d, m)
    end
    return (d % (MOD / 2^m)) * 2^m
end

local function rshift(d, m)
    if bit32_lib then
        return bit32_lib.rshift(d, m)
    end
    return math_floor(mod32(d) / 2^m)
end

local function hash(o)
    local p = {0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a}
    local q = {0x04f1, 0xb319, 0x7c2d, 0x91e7}
    for s = 1, #o, 4 do
        local t = 0
        for u = 0, 3 do
            local v = o:byte(s + u)
            if v then
                t = t + v * 2^(8 * u)
            end
        end
        t = mod32(t)
        for x = 1, 4 do
            local y = xor(xor(p[x], t), p[x % 4 + 1])
            y = xor(mod32(lshift(y, 5) + rshift(y, 2) + q[x]), rshift(t, (x - 1) * 5 % 32))
            p[x] = mod32(y + p[(x + 1) % 4 + 1])
        end
    end
    for x = 1, 4 do
        local y = xor(mod32(p[x] + p[x % 4 + 1]), p[(x + 1) % 4 + 1])
        local A = x * 7 % 32
        p[x] = mod32(lshift(y, A) + rshift(y, 32 - A))
    end
    return string.format(("%08X"):rep(4), p[1], p[2], p[3], p[4])
end

local http_service = nil
local BASE_URL = "https://phoenixdevelopment.xyz"
local HttpService = game:GetService("HttpService")

local function getgenv_safe()
    return getgenv and getgenv()
end

local function has_script_id()
    return type(PhoenixSDK) == string_type and #PhoenixSDK > 7
end

local function json_decode(s)
    if type(s) == string_type and #s > 1 then
        local ok, data = pcall(HttpService.JSONDecode, HttpService, s)
        if ok and type(data) == table_type then
            return data
        end
    end
end

local function http_request(o)
    if type(o) == string_type then
        o = {Method = "GET", Url = o}
    end
    local env = getgenv_safe()
    local req_func = syn and syn.request
        or http and http.request
        or http_request
        or request
        or rawget(_G, "http_request")
        or rawget(_G, "request")
        or env and (env.request or env.http_request)

    if type(req_func) == function_type then
        local ok, result = pcall(req_func, o)
        if ok and type(result) == table_type then
            return result.Body or result.body
        end
    end

    if not o.Body then
        local ok, result = pcall(game.HttpGet, game, o.Url)
        if ok and type(result) == string_type then
            return result
        end
    end
end

local function get_hwid_and_device()
    local device_id = ""
    local env = getgenv_safe()

    pcall(function()
        local settings = UserSettings():GetService("UserGameSettings")
        local key = "nil  nil  "
        local chars = "qwertyuiopasdfghjklzxcvbnm098765"
        local state = 0

        local get_tutorial = settings.GetTutorialState
        local set_tutorial = settings.SetTutorialState

        local s = get_tutorial(settings, key)
        if not s then
            set_tutorial(settings, key, true)
        end

        for _ = 1, 16 do
            local n, m = 1, 1
            for _ = 1, 5 do
                local v = s and get_tutorial(settings, key .. chars)
                if not s then
                    v = math.random() > 0.5
                    set_tutorial(settings, key .. chars, v)
                end
                if v then
                    n = n + m
                end
                m = m * 2
                chars = chars + 1
            end
            device_id = device_id .. chars:sub(n, n)
        end
    end)

    local ok, hwid = pcall(function()
        local get_hwid_func = gethwid or rawget(_G, "gethwid") or env and env.gethwid
        local syn_hwid = syn and syn.get_hwid_hash
        if get_hwid_func and type(hwid) == string_type and #hwid > 7 then
            return hwid
        elseif syn_hwid then
            return syn_hwid()
        else
            return game:GetService("RbxAnalyticsService"):GetClientId()
        end
    end)

    return ok and type(hwid) == string_type and #hwid > 7 and hwid or #device_id == 16 and device_id or "?"
end

local function get_key(x)
    local env = getgenv_safe()
    local k = type(x) == string_type and #x > 0 and x
        or env and (env.script_key or env.Key)
        or rawget(_G, "script_key")
        or rawget(_G, "Key")
    return type(k) == string_type and k or ""
end

local function check_key(m)
    if not has_script_id() then
        return {code = "SCRIPT_ID_MISSING", message = "no script_id"}
    end

    local key = get_key(m)
    local sync_data = json_decode(http_request(BASE_URL .. "/sdk/sync"))
    local timestamp = tostring(math_floor(sync_data and type(sync_data.st) == "number" and sync_data.st or os.time()))
    local hwid, device = get_hwid_and_device()

    local response = json_decode(http_request({
        Method = "POST",
        Url = BASE_URL .. "/sdk/check",
        Headers = {
            ["Content-Type"] = "application/json",
            ["X-Phoenix-Time"] = timestamp,
            ["X-Phoenix-Sig"] = hash(key .. "_phx1_" .. PhoenixSDK .. "_t_" .. timestamp)
        },
        Body = HttpService:JSONEncode({
            script_id = PhoenixSDK,
            key = key,
            hwid = hwid,
            device = device
        })
    }))

    return response and type(response.code) == string_type and response or {code = "NETWORK_ERROR", message = "net"}
end

local function key_link()
    if has_script_id() then
        local data = json_decode(http_request(BASE_URL .. "/sdk/key-link?script_id=" .. PhoenixSDK))
        if data and data.ok and type(data.url) == string_type then
            return data.url
        end
    end
    return nil
end

local function delete_cache()
    if has_script_id() and PhoenixSDK:match("^[%w%-_]+$") and type(delfile) == function_type then
        pcall(delfile, PhoenixSDK .. "-cache.lua")
    end
end

local function load_script(m)
    if not has_script_id() then
        error("script_id", 2)
    end

    local key = get_key(m)
    local env = getgenv_safe()

    if #key > 0 then
        _G.script_key = key
        if env then
            env.script_key = key
        end
    end

    local source = http_request(BASE_URL .. "/loader/" .. PhoenixSDK)
    if type(source) ~= string_type or #source < 50 then
        error("loader", 2)
    end

    local loaders = {
        loadstring,
        load,
        env and env.loadstring,
        getrenv and getrenv().loadstring
    }

    for i = 1, 4 do
        local func = loaders[i]
        if type(func) == function_type then
            local ok, test = pcall(func, "return 1")
            if ok and type(test) == function_type then
                return assert(func(source))()
            end
        end
    end

    error("loadstring", 2)
end

local methods = {
    ["B36F6C252A1743241EE567C2E0E857AF"] = check_key,
    ["574A42A4A24975FF052B44A86EC7798E"] = delete_cache,
    ["30CDE14F3F815C793DF0AD9F251FAEED"] = load_script,
    ["EEB1A3BD149773786088E6DE912A5F8B"] = key_link
}

return setmetatable({}, {
    __index = function(_, name)
        local h = hash(tostring(name))
        if h == "E5F1CCF8C86BA94AC0A25DF011137D10A" then
            return PhoenixSDK
        end
        return methods[h]
    end,
    __newindex = function(_, k, v)
        if k == "script_id" then
            PhoenixSDK = v
        end
    end
})
