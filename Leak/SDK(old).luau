local sdk = {}
sdk.script_id = nil
sdk._b = "https://phoenixdevelopment.xyz"
local HttpService = game:GetService("HttpService")

local function http_request(options)
	local request =
		   (syn and syn.request)
		or (http and http.request)
		or rawget(_G, "http_request")
		or rawget(_G, "request")
	if type(request) == "function" then
		local ok, response = pcall(request, options)
		if ok and response then
			return{
				StatusCode = response.StatusCode or response.status_code or 0,
				Body = response.Body or response.body or "",
			}
		end
	end
	if options.Method == "GET" or options.Method == nil then
		local ok, body = pcall(function()
			return game:HttpGet(options.Url)
		end)
		if ok then
			return {StatusCode = 200, Body = body}
		end
	end
	return nil
end

local function get_hwid()
	local hwid = "unknown"
	pcall(function()
		if rawget(_G, "gethwid") then
			hwid = tostring(gethwid())
		elseif syn and syn.get_hwid_hash then
			hwid = tostring(syn.get_hwid_hash())
		else
			hwid = tostring(game:GetService("RbxAnalyticsService"):GetClientId())
		end
	end)
	return hwid
end

local function resolve_key(key)
	if type(key) == "string" and #key > 0 then
		return key
	end
	local found
	if getgenv then
		found = getgenv().script_key or getgenv().Key
	end
	if not found then
		found = rawget(_G, "script_key") or rawget(_G, "Key")
	end
	if type(found) == "string" then
		return found
	end
	return ""
end

function sdk.check_key(key)
	if type(sdk.script_id) ~= "string" or #sdk.script_id < 8 then
		return {code = "SCRIPT_ID_MISSING", message = "script_id missing."}
	end

	local body = HttpService:JSONEncode({
		script_id = sdk.script_id,
		key = resolve_key(key),
		hwid = get_hwid(),
	})

	local response = http_request({
		Url = sdk._b .. "/sdk/check", -- https://phoenixdevelopment.xyz/sdk/check
		Method = "POST",
		Headers = {["Content-Type"] = "application/json"},
		Body = body,
	})
	if not response or type(response.Body) ~= "string" or #response.Body < 2 then
		return {code = "NETWORK_ERROR", message = "network."}
	end
	local ok, decoded = pcall(function()
		return HttpService:JSONDecode(response.Body)
	end)
	if not ok or type(decoded) ~= "table" or type(decoded.code) ~= "string" then
		return {code = "BAD_RESPONSE", message = "bad response."}
	end
	return decoded
end

function sdk.load_script(key)
	if type(sdk.script_id) ~= "string" or #sdk.script_id < 8 then
		error("script_id", 2)
	end

	local resolved = resolve_key(key)
	if #resolved > 0 then
		pcall(function() _G.script_key = resolved end)
		if getgenv then
			pcall(function() getgenv().script_key = resolved end)
		end
	end

	local response = http_request({
		Url = sdk._b .. "/loader/" .. sdk.script_id, -- https://phoenixdevelopment.xyz/loader/id 
		Method = "GET",
	})

	local source = response and response.Body or nil
	if type(source) ~= "string" or #source < 50 then
		error("loader", 2)
	end

	local function find_loader()
		local function from(env)
			if type(env) ~= "table" then return nil end

			local ls = rawget(env, "loadstring") or env.loadstring
			if type(ls) == "function" then return ls end

			local ld = rawget(env, "load") or env.load
			if type(ld) == "function" then return ld end

			return nil
		end
		local loader
		pcall(function()
			if type(getfenv) == "function" then
				loader = from(getfenv(0)) or from(getfenv())
			end
		end)
		if type(loader) ~= "function" then
			pcall(function()
				if type(getgenv) == "function" then loader = from(getgenv()) end
			end)
		end
		if type(loader) ~= "function" then
			pcall(function()
				if type(getrenv) == "function" then loader = from(getrenv()) end
			end)
		end
		if type(loader) ~= "function" then
			loader = from(_G)
		end
		if type(loader) ~= "function" then
			pcall(function()
				if type(loadstring) == "function" then loader = loadstring end
			end)
		end
		if type(loader) ~= "function" then
			pcall(function()
				if type(load) == "function" then loader = load end
			end)
		end

		return loader
	end
	local loader = find_loader()
	if type(loader) ~= "function" then
		error("loadstring missing", 2)
	end
	local chunk, err = loader(source)
	if not chunk then
		error(tostring(err), 2)
	end

	return chunk()
end
return sdk
-- curl --user-agent "Roblox/WinInet" https://phoenixdevelopment.xyz/loader/1488228 fully bypass ((
