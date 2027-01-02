--[[
    Z-Azure Official Loader (Auto-Update)
    Usage:
      getgenv().Configs = {
          AutoLoad = true,
          SelectWeapon = "Melee",
          Team = "Pirates",
      }
      loadstring(game:HttpGet("https://raw.githubusercontent.com/tri290113-crypto/Z-Azure/main/loader.lua"))()
]]
local HttpService = game:GetService("HttpService")
local BASE = "https://raw.githubusercontent.com/tri290113-crypto/Z-Azure/"
local CACHE_DIR = "Z-Azure"
local CACHE_FILE = CACHE_DIR .. "/core_cache.lua"
local CACHE_VER_FILE = CACHE_DIR .. "/core_cache_ver.txt"
local stamp = tostring(os.time()) .. "_" .. tostring(math.random(1000, 9999))

local verInfo
local okVer, rawVer = pcall(function()
	return game:HttpGet(BASE .. "main/version.json?t=" .. stamp)
end)
if okVer and type(rawVer) == "string" and rawVer ~= "" then
	local okJson, parsed = pcall(function()
		return HttpService:JSONDecode(rawVer)
	end)
	if okJson and type(parsed) == "table" then
		verInfo = parsed
	end
end

local version = tostring((verInfo and verInfo.version) or "unknown")
local payloadUrl = (verInfo and type(verInfo.payload) == "string" and verInfo.payload ~= "" and verInfo.payload)
	or (BASE .. "dist/core.lua")
local safeVer = version:gsub("[^%w%.%-_]", "")

getgenv().ZAZURE_VERSION = version
getgenv().ZAZURE_SOURCE = BASE .. "main/loader.lua"

local rawCore, fromSource = nil, "network"
local okCore, body = pcall(function()
	return game:HttpGet(payloadUrl .. "?v=" .. safeVer .. "&t=" .. stamp)
end)
if okCore and type(body) == "string" and #body > 1000 and body:find("Z-Azure Runtime Payload", 1, true) then
	rawCore = body
	pcall(function()
		if isfolder and makefolder and writefile then
			if not isfolder(CACHE_DIR) then
				makefolder(CACHE_DIR)
			end
			writefile(CACHE_FILE, body)
			writefile(CACHE_VER_FILE, version)
		end
	end)
else
	fromSource = "cache"
	pcall(function()
		if isfile and readfile and isfile(CACHE_FILE) then
			rawCore = readfile(CACHE_FILE)
			if isfile(CACHE_VER_FILE) then
				version = tostring(readfile(CACHE_VER_FILE) or version)
			else
				version = "cached-old"
			end
		end
	end)
end

if type(rawCore) ~= "string" or rawCore == "" then
	error("[Z-Azure] Khong tai duoc script tu GitHub va khong co cache cuc bo.")
end

local fn, err = loadstring(rawCore)
if not fn then
	error("[Z-Azure] Loi bien dich payload v" .. version .. ": " .. tostring(err))
end
print("[Z-Azure] Loaded v" .. version .. " (" .. fromSource .. ")")
return fn()
