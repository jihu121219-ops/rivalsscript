-- CRUX Requested Features Build: Aimbot / Silent Aim / Ragebot / Triggerbot / ESP / World / Cosmetics / Config

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CollectionService = game:GetService("CollectionService")
local TweenService = game:GetService("TweenService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()
local playerGui = LocalPlayer:WaitForChild("PlayerGui")
local Camera = Workspace.CurrentCamera
local env = (getgenv and getgenv()) or _G

if type(env.CRUX_Cleanup) == "function" then
	pcall(env.CRUX_Cleanup)
end
if type(env.AxonicRivalsCleanup) == "function" then
	pcall(env.AxonicRivalsCleanup)
end
if type(env.RivalsCosmeticsCleanup) == "function" then
	pcall(env.RivalsCosmeticsCleanup)
end

local old = playerGui:FindFirstChild("CRUX")
if old then
	old:Destroy()
end

local isMobile = UserInputService.TouchEnabled
local vpInit = Camera and Camera.ViewportSize or Vector2.new(1280, 720)
local defaultW = isMobile and math.clamp(math.floor(vpInit.X * 0.54), 260, 390) or 720
local defaultH = isMobile and math.clamp(math.floor(vpInit.Y * 0.58), 165, 260) or 600

local Config = {
	Aimbot = {
		Enabled = false,
		Type = "Sticky",
		Delay = 0,
		Distance = 1000,
		Targeting = "Closest",
		Part = "Head",
		Checks = { Katana = true, Shield = true, Visible = true, Immunity = true },
		Rules = "Not Reloading",
		Smoothness = 12,
	},
	SilentAim = {
		Enabled = false,
		Part = "Smart",
		FOV = 180,
		HitChance = 100,
		WallCheck = true,
		ImmunityCheck = true,
		StickyTarget = true,
		MaxHitDistance = 350,
		MaxAngle = 30,
		Prediction = 0.06,
		ShowFOV = true,
		ESP = false,
	},
	Triggerbot = { Enabled = false, Interval = 0.12 },
	ESP = { Enabled = false },
	World = { SkyboxEnabled = false, SkyboxId = "", WeatherEnabled = false, Weather = "Clear", LightingEnabled = false, ClockTime = 14, Brightness = 2, GraphicsEnabled = false },
	Ragebot = {
		Enabled = false,
		ImmunityCheck = true,
		ProjTP = true,
		FovCheck = false,
		Fov = 360,
		HeadOffsetY = 0.15,
		OriginDropY = 5,
		FireInterval = 0.04,
		TeamCheck = true,
		MaxDistance = 1000,
	},
	FOV = {
		Show = true,
		Outline = false,
		Fill = false,
		Radius = 150,
		Thickness = 1,
		Animation = false,
		Rotation = 0,
		Speed = 1,
	},
	Cosmetics = {
		UnlockAll = false,
	},
	UI = {
		Width = defaultW,
		Height = defaultH,
		MinWidth = 220,
		MinHeight = 140,
		ScalePercent = isMobile and 52 or 100,
		MobileButtonPos = "BottomRight", -- "BottomRight" | "BottomLeft" | "TopRight" | "TopLeft" | "Hidden"
	},
}

local Connections = {}
local function trackConn(conn)
	if conn then
		table.insert(Connections, conn)
	end
	return conn
end

local function safeRequire(instance)
	if not instance then
		return nil
	end
	local ok, result = pcall(require, instance)
	if ok then
		return result
	end
	return nil
end

local function deepCopy(val)
	if type(val) ~= "table" then
		return val
	end
	local out = {}
	for k, v in pairs(val) do
		out[deepCopy(k)] = deepCopy(v)
	end
	return out
end

local function mergeTable(target, source)
	if type(target) ~= "table" or type(source) ~= "table" then
		return
	end
	for k, v in pairs(source) do
		if type(v) == "table" and type(target[k]) == "table" then
			mergeTable(target[k], v)
		else
			target[k] = deepCopy(v)
		end
	end
end

-- ============================================================================
-- SHARED GAME HELPERS
-- ============================================================================
local FighterController = nil
local DuelController = nil
local Utility = nil
local GunModule = nil

pcall(function()
	local scripts = LocalPlayer:FindFirstChild("PlayerScripts")
	if scripts then
		local controllers = scripts:FindFirstChild("Controllers")
		if controllers then
			FighterController = safeRequire(controllers:FindFirstChild("FighterController"))
			DuelController = safeRequire(controllers:FindFirstChild("DuelController"))
		end
		local modules = scripts:FindFirstChild("Modules")
		if modules then
			local itemTypes = modules:FindFirstChild("ItemTypes")
			if itemTypes then
				GunModule = safeRequire(itemTypes:FindFirstChild("Gun"))
			end
		end
	end
	local repModules = ReplicatedStorage:FindFirstChild("Modules")
	if repModules then
		Utility = safeRequire(repModules:FindFirstChild("Utility"))
	end
end)

local function getHumanoid(character)
	return character and character:FindFirstChildOfClass("Humanoid") or nil
end

local function isAliveCharacter(character)
	local hum = getHumanoid(character)
	return hum ~= nil and hum.Health > 0 and character:FindFirstChild("HumanoidRootPart") ~= nil
end

local IMMUNE_KEYWORDS = {
	"immun", "invuln", "invinc", "protect", "spawn", "god", "forcefield", "barrier", "immortal", "safe"
}

local function matchesImmuneKeyword(str)
	if type(str) ~= "string" or str == "" then
		return false
	end
	local low = str:lower()
	for _, kw in ipairs(IMMUNE_KEYWORDS) do
		if low:find(kw, 1, true) then
			return true
		end
	end
	return false
end

local function isTruthyImmuneVal(val)
	if val == true then
		return true
	end
	if type(val) == "number" and val > 0 then
		return true
	end
	if type(val) == "string" and val ~= "" and val ~= "false" and val ~= "0" and val ~= "None" then
		return matchesImmuneKeyword(val)
	end
	return false
end

local function scanTableForImmune(tbl, depth)
	if type(tbl) ~= "table" or (depth or 0) > 2 then
		return false
	end
	local okPairs, pairsFn = pcall(pairs, tbl)
	if not okPairs or not pairsFn then
		return false
	end
	for k, v in pairsFn do
		local keyStr = tostring(k)
		if matchesImmuneKeyword(keyStr) and isTruthyImmuneVal(v) then
			return true
		end
		if type(v) == "table" and matchesImmuneKeyword(keyStr) then
			local count = 0
			for _ in pairs(v) do
				count += 1
				break
			end
			if count > 0 then
				return true
			end
		elseif type(v) == "table" and (depth or 0) < 2 then
			if scanTableForImmune(v, (depth or 0) + 1) then
				return true
			end
		end
	end
	return false
end

local function hasTruthyImmuneField(tbl)
	if type(tbl) ~= "table" then
		return false
	end
	local keys = {
		"Immune", "IsImmune", "Immunity", "Invulnerable", "IsInvulnerable",
		"SpawnProtection", "HasSpawnProtection", "Protected", "GodMode", "Invincible",
		"ForceField", "Effects", "ActiveEffects", "StatusEffects", "Modifiers",
	}
	for _, k in ipairs(keys) do
		local ok, val = pcall(function()
			if type(tbl.Get) == "function" then
				local gOk, gVal = pcall(tbl.Get, tbl, k)
				if gOk and gVal ~= nil then
					return gVal
				end
			end
			return rawget(tbl, k) or tbl[k]
		end)
		if ok then
			if isTruthyImmuneVal(val) then
				return true
			end
			if type(val) == "table" and scanTableForImmune(val, 1) then
				return true
			end
		end
	end
	return scanTableForImmune(tbl, 0)
end

local function isImmuneCharacter(character)
	if not character then
		return false
	end

	-- 1. 캐릭터 및 모든 하위 객체(Effects / Status / Folders / ForceField / Shield / Value) 검사
	if character:FindFirstChildOfClass("ForceField") then
		return true
	end

	for _, desc in ipairs(character:GetDescendants()) do
		if desc:IsA("ForceField") then
			return true
		end

		local dname = desc.Name
		if desc:IsA("BoolValue") and desc.Value == true then
			if matchesImmuneKeyword(dname) or (desc.Parent and matchesImmuneKeyword(desc.Parent.Name)) then
				return true
			end
		elseif (desc:IsA("NumberValue") or desc:IsA("IntValue")) and desc.Value > 0 then
			if matchesImmuneKeyword(dname) then
				return true
			end
		elseif desc:IsA("StringValue") and matchesImmuneKeyword(desc.Value) then
			return true
		elseif desc:IsA("Highlight") and desc.Enabled ~= false and desc.Name ~= "CRUX_ESP" then
			if matchesImmuneKeyword(dname) then
				return true
			end
		elseif (desc:IsA("BasePart") or desc:IsA("MeshPart")) and desc.Name ~= "Head" and desc.Name ~= "HumanoidRootPart" then
			if matchesImmuneKeyword(dname) and (desc.Transparency < 0.98) then
				return true
			end
		end

		-- 하위 객체에 붙은 Attribute 검사
		for attrKey, attrVal in pairs(desc:GetAttributes()) do
			if matchesImmuneKeyword(attrKey) and isTruthyImmuneVal(attrVal) then
				return true
			end
		end
	end

	-- 2. 캐릭터 및 플레이어 Attribute 검사
	for attrKey, attrVal in pairs(character:GetAttributes()) do
		if matchesImmuneKeyword(attrKey) and isTruthyImmuneVal(attrVal) then
			return true
		end
	end

	local plr = Players:GetPlayerFromCharacter(character)
	if plr then
		for attrKey, attrVal in pairs(plr:GetAttributes()) do
			if matchesImmuneKeyword(attrKey) and isTruthyImmuneVal(attrVal) then
				return true
			end
		end

		-- 3. Fighter / Dueler 상태 테이블 및 컨트롤러 검사
		if FighterController then
			if type(FighterController.GetFighter) == "function" then
				local ok, fighter = pcall(FighterController.GetFighter, FighterController, plr)
				if ok and fighter then
					if hasTruthyImmuneField(fighter)
						or hasTruthyImmuneField(fighter.Data)
						or hasTruthyImmuneField(fighter.State)
						or hasTruthyImmuneField(fighter.Effects) then
						return true
					end
				end
			end
			if type(FighterController.Fighters) == "table" then
				local f = FighterController.Fighters[plr] or FighterController.Fighters[plr.Name]
				if f and hasTruthyImmuneField(f) then
					return true
				end
			end
		end

		if DuelController and type(DuelController.GetDuel) == "function" then
			local dOk, duel = pcall(DuelController.GetDuel, DuelController, LocalPlayer)
			if dOk and duel and type(duel.GetDueler) == "function" then
				local pOk, dueler = pcall(duel.GetDueler, duel, plr)
				if pOk and dueler then
					if hasTruthyImmuneField(dueler)
						or hasTruthyImmuneField(dueler.Data)
						or hasTruthyImmuneField(dueler.State) then
						return true
					end
				end
			end
		end
	end

	return false
end

-- 콘솔(F9)에서 면역 상태인 대상의 속성/값을 빠르게 파악하기 위한 디버그 헬퍼
env.CRUX_InspectImmune = function(targetPlr)
	local p = targetPlr
	if not p then
		for _, other in ipairs(Players:GetPlayers()) do
			if other ~= LocalPlayer and other.Character then
				p = other
				break
			end
		end
	end
	if not p or not p.Character then
		warn("[CRUX Inspect] Target character not found.")
		return
	end
	print("=== [CRUX Inspect] Player:", p.Name, "Immune:", isImmuneCharacter(p.Character))
	for k, v in pairs(p.Character:GetAttributes()) do
		print("  CharAttr:", k, "=", tostring(v))
	end
	for k, v in pairs(p:GetAttributes()) do
		print("  PlrAttr:", k, "=", tostring(v))
	end
	for _, d in ipairs(p.Character:GetDescendants()) do
		if d:IsA("ValueBase") or d:IsA("ForceField") or d:IsA("Highlight") then
			local valStr = d:IsA("ValueBase") and tostring(d.Value) or tostring(d.ClassName)
			if matchesImmuneKeyword(d.Name) or matchesImmuneKeyword(valStr) or d:IsA("ForceField") then
				print("  Desc:", d:GetFullName(), "->", valStr)
			end
		end
	end
end

local function getLocalDuel()
	if not DuelController or not DuelController.GetDuel then
		return nil
	end
	local ok, duel = pcall(DuelController.GetDuel, DuelController, LocalPlayer)
	return ok and duel or nil
end

local function isEnemyPlayer(plr)
	if not plr or plr == LocalPlayer then
		return false
	end
	local char = plr.Character
	if char then
		local hrp = char:FindFirstChild("HumanoidRootPart")
		if hrp and hrp:FindFirstChild("TeammateLabel") then
			return false
		end
	end

	local duel = getLocalDuel()
	if duel and duel.GetDueler then
		local okMine, myDueler = pcall(duel.GetDueler, duel, LocalPlayer)
		local okTheirs, theirDueler = pcall(duel.GetDueler, duel, plr)
		if okMine and okTheirs and myDueler and theirDueler then
			local myTeam, theirTeam
			if myDueler.Get then
				pcall(function() myTeam = myDueler:Get("TeamID") end)
				pcall(function() theirTeam = theirDueler:Get("TeamID") end)
			end
			if myTeam ~= nil and theirTeam ~= nil then
				return myTeam ~= theirTeam
			end
			return true
		end
	end

	local myTeamAttr = LocalPlayer:GetAttribute("TeamID")
	local theirTeamAttr = plr:GetAttribute("TeamID")
	if myTeamAttr ~= nil and theirTeamAttr ~= nil and myTeamAttr == theirTeamAttr then
		return false
	end
	if LocalPlayer.Team and plr.Team and LocalPlayer.Team == plr.Team then
		return false
	end

	return true
end

local function getEquippedWeaponName(plr)
	if FighterController and FighterController.GetFighter then
		local ok, fighter = pcall(FighterController.GetFighter, FighterController, plr)
		if ok and fighter and fighter.EquippedItem then
			return tostring(fighter.EquippedItem.Name or "")
		end
	end
	local vms = Workspace:FindFirstChild("ViewModels")
	if vms and plr then
		for _, m in ipairs(vms:GetChildren()) do
			if m:IsA("Model") then
				local s = m.Name
				local sp = s:find(" - ", 1, true)
				if sp and s:sub(1, sp - 1) == plr.Name then
					return s:sub(sp + 3)
				end
			end
		end
	end
	return ""
end

local function isDangerousWeapon(plr)
	local w = getEquippedWeaponName(plr):lower()
	return w:find("katana", 1, true) ~= nil
		or w:find("riot", 1, true) ~= nil
		or w:find("shield", 1, true) ~= nil
end

local function isPartVisible(origin, targetPart, ignoreList)
	if not origin or not targetPart then
		return false
	end
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.IgnoreWater = true
	params.FilterDescendantsInstances = ignoreList or {}
	local hit = Workspace:Raycast(origin, targetPart.Position - origin, params)
	if not hit then
		return true
	end
	return hit.Instance:IsDescendantOf(targetPart.Parent)
end

-- ============================================================================
-- 1. AIMBOT MODULE (Toggleable ON/OFF)
-- ============================================================================
local AimbotState = {
	LockedPlayer = nil,
}

local function findAimbotTarget()
	Camera = Workspace.CurrentCamera
	if not Camera then
		return nil
	end

	local center = Camera.ViewportSize * 0.5
	local maxPixels = Config.FOV.Radius
	local maxStuds = Config.Aimbot.Distance
	local partName = Config.Aimbot.Part
	local bestPart = nil
	local bestPlayer = nil
	local bestMetric = math.huge

	if Config.Aimbot.Type == "Sticky" and AimbotState.LockedPlayer then
		local lpChar = AimbotState.LockedPlayer.Character
		if isEnemyPlayer(AimbotState.LockedPlayer)
			and isAliveCharacter(lpChar)
			and (not Config.Aimbot.Checks.Immunity or not isImmuneCharacter(lpChar)) then
			local part = lpChar:FindFirstChild(partName) or lpChar:FindFirstChild("HumanoidRootPart")
			if part and part:IsA("BasePart") then
				local dist = (part.Position - Camera.CFrame.Position).Magnitude
				local vp, onScreen = Camera:WorldToViewportPoint(part.Position)
				local pxDist = (Vector2.new(vp.X, vp.Y) - center).Magnitude
				local visOk = (not Config.Aimbot.Checks.Visible) or isPartVisible(Camera.CFrame.Position, part, { LocalPlayer.Character, lpChar })
				if onScreen and vp.Z > 0 and dist <= maxStuds and pxDist <= maxPixels * 1.25 and visOk then
					return part, AimbotState.LockedPlayer
				end
			end
		end
		AimbotState.LockedPlayer = nil
	end

	for _, plr in ipairs(Players:GetPlayers()) do
		if isEnemyPlayer(plr) then
			if Config.Aimbot.Checks.Katana or Config.Aimbot.Checks.Shield then
				if isDangerousWeapon(plr) then
					continue
				end
			end
			local char = plr.Character
			if isAliveCharacter(char) and (not Config.Aimbot.Checks.Immunity or not isImmuneCharacter(char)) then
				local hum = getHumanoid(char)
				local part = char:FindFirstChild(partName) or char:FindFirstChild("HumanoidRootPart")
				if hum and part and part:IsA("BasePart") then
					local dist = (part.Position - Camera.CFrame.Position).Magnitude
					local vp, onScreen = Camera:WorldToViewportPoint(part.Position)
					local pxDist = (Vector2.new(vp.X, vp.Y) - center).Magnitude
					if onScreen and vp.Z > 0 and dist <= maxStuds and pxDist <= maxPixels then
						local visOk = (not Config.Aimbot.Checks.Visible) or isPartVisible(Camera.CFrame.Position, part, { LocalPlayer.Character, char })
						if visOk then
							local metric = pxDist
							if Config.Aimbot.Targeting == "Lowest Health" then
								metric = hum.Health
							end
							if metric < bestMetric then
								bestMetric = metric
								bestPart = part
								bestPlayer = plr
							end
						end
					end
				end
			end
		end
	end

	if bestPlayer and Config.Aimbot.Type == "Sticky" then
		AimbotState.LockedPlayer = bestPlayer
	end
	return bestPart, bestPlayer
end

-- ============================================================================
-- 2. SILENT AIM MODULE (Toggleable ON/OFF)
-- ============================================================================
local SA_State = {
	Cached = {},
	LastCache = 0,
	LastTarget = nil,
	LastPart = nil,
	TickAcc = 0,
	EspAcc = 0,
}

local SA_SmartParts = {
	"Head",
	"UpperTorso",
	"LowerTorso",
	"HumanoidRootPart",
	"LeftUpperArm",
	"RightUpperArm",
	"LeftUpperLeg",
	"RightUpperLeg",
}

local SA_Char0, SA_Char1, SA_Char2, SA_Char3 = utf8.char(0), utf8.char(1), utf8.char(2), utf8.char(3)
local SA_Char4, SA_Char5 = utf8.char(4), utf8.char(5)

local SA_FOVCircle = nil
pcall(function()
	if Drawing and Drawing.new then
		SA_FOVCircle = Drawing.new("Circle")
		SA_FOVCircle.Filled = false
		SA_FOVCircle.Thickness = 1
		SA_FOVCircle.NumSides = 80
		SA_FOVCircle.Color = Color3.new(1, 1, 1)
		SA_FOVCircle.Transparency = 0.85
		SA_FOVCircle.Visible = false
	end
end)

local function SA_IsSameTeam(character)
	local plr = Players:GetPlayerFromCharacter(character)
	if plr then
		return not isEnemyPlayer(plr)
	end
	return false
end

local function SA_RefreshCache()
	if tick() - SA_State.LastCache < 1 then
		return
	end
	SA_State.LastCache = tick()
	table.clear(SA_State.Cached)

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Character and not SA_IsSameTeam(plr.Character) then
			table.insert(SA_State.Cached, plr.Character)
		end
	end

	for _, model in ipairs(CollectionService:GetTagged("Entity")) do
		if model:IsA("Model") and model ~= LocalPlayer.Character and not SA_IsSameTeam(model) then
			table.insert(SA_State.Cached, model)
		end
	end

	local range = Workspace:FindFirstChild("ShootingRangeEntities")
	if range then
		for _, model in ipairs(range:GetChildren()) do
			if model:IsA("Model") then
				table.insert(SA_State.Cached, model)
			end
		end
	end
end

local function SA_TargetParts(character)
	if Config.SilentAim.Part ~= "Smart" then
		local part = character and character:FindFirstChild(Config.SilentAim.Part)
		if part and part:IsA("BasePart") then
			return { part }
		end
		return {}
	end
	local parts = {}
	for _, name in ipairs(SA_SmartParts) do
		local part = character and character:FindFirstChild(name)
		if part and part:IsA("BasePart") then
			table.insert(parts, part)
		end
	end
	return parts
end

local function SA_GetPartMetrics(part)
	Camera = Workspace.CurrentCamera
	if not Camera or not part then
		return nil
	end
	local screen, onScreen = Camera:WorldToViewportPoint(part.Position)
	if not onScreen or screen.Z <= 0 then
		return nil
	end
	local viewport = Camera.ViewportSize
	local center = Vector2.new(viewport.X * 0.5, viewport.Y * 0.5)
	local screenDistance = (Vector2.new(screen.X, screen.Y) - center).Magnitude
	local worldDistance = (part.Position - Camera.CFrame.Position).Magnitude
	return screenDistance, worldDistance
end

local function SA_BestPartForCharacter(character)
	if not character then
		return nil
	end
	if Config.SilentAim.ImmunityCheck and isImmuneCharacter(character) then
		return nil
	end
	Camera = Workspace.CurrentCamera
	if not Camera then
		return nil
	end
	local origin = Camera.CFrame.Position
	local bestPart, bestPartScore, bestScreenDist, bestWorldDist = nil, math.huge, nil, nil

	for _, part in ipairs(SA_TargetParts(character)) do
		local screenDistance, worldDistance = SA_GetPartMetrics(part)
		if screenDistance
			and worldDistance <= Config.SilentAim.MaxHitDistance
			and screenDistance <= Config.SilentAim.FOV
			and (not Config.SilentAim.WallCheck or isPartVisible(origin, part, { LocalPlayer.Character, Camera }))
		then
			local priorityPenalty = 0
			if Config.SilentAim.Part == "Smart" then
				if part.Name == "Head" then
					priorityPenalty = 0
				elseif part.Name == "UpperTorso" then
					priorityPenalty = 1.5
				elseif part.Name == "LowerTorso" or part.Name == "HumanoidRootPart" then
					priorityPenalty = 3
				else
					priorityPenalty = 6
				end
			end
			local partScore = screenDistance + priorityPenalty
			if partScore < bestPartScore then
				bestPartScore = partScore
				bestPart = part
				bestScreenDist = screenDistance
				bestWorldDist = worldDistance
			end
		end
	end

	return bestPart, bestScreenDist, bestWorldDist
end

local function SA_FindBestTarget()
	SA_RefreshCache()
	local mouse = UserInputService:GetMouseLocation()
	local cx, cy = mouse.X, mouse.Y
	Camera = Workspace.CurrentCamera
	if not Camera then
		return nil, nil
	end
	local camPos = Camera.CFrame.Position
	local camLook = Camera.CFrame.LookVector

	local bestPos, bestPart, bestScore = nil, nil, math.huge

	for _, plr in ipairs(Players:GetPlayers()) do
		if isEnemyPlayer(plr) and isAliveCharacter(plr.Character) then
			local part, screenDistance, worldDistance = SA_BestPartForCharacter(plr.Character)
			if part then
				local score = screenDistance + worldDistance * 0.035
				if score < bestScore then
					bestScore = score
					bestPart = part
					local vel = part.AssemblyLinearVelocity
					bestPos = vel.Magnitude > 2 and (part.Position + vel * Config.SilentAim.Prediction) or part.Position
				end
			end
		end
	end

	for _, model in ipairs(SA_State.Cached) do
		if Config.SilentAim.ImmunityCheck and isImmuneCharacter(model) then
			continue
		end
		local hum = getHumanoid(model)
		if hum and hum.Health > 0 then
			for _, name in ipairs({ "Head", "UpperTorso", "HumanoidRootPart" }) do
				local part = model:FindFirstChild(name)
				if part and part:IsA("BasePart") then
					local vel = part.AssemblyLinearVelocity
					local aim = vel.Magnitude > 2 and (part.Position + vel * Config.SilentAim.Prediction) or part.Position
					local s, onScreen = Camera:WorldToViewportPoint(aim)
					if onScreen and s.Z > 0 then
						local d = (Vector2.new(s.X, s.Y) - Vector2.new(cx, cy)).Magnitude
						if d < Config.SilentAim.FOV and d < bestScore then
							local dir = (aim - camPos).Unit
							if camLook:Dot(dir) > math.cos(math.rad(Config.SilentAim.MaxAngle)) then
								if not Config.SilentAim.WallCheck or isPartVisible(camPos, part, { LocalPlayer.Character, Camera }) then
									bestScore = d
									bestPos = aim
									bestPart = part
								end
							end
						end
					end
					break
				end
			end
		end
	end

	return bestPos, bestPart
end

local function SA_AcquireTarget(forceFresh)
	if not Config.SilentAim.Enabled then
		env.__SA_Lock = false
		SA_State.LastTarget = nil
		SA_State.LastPart = nil
		return nil, nil
	end

	if not forceFresh and SA_State.LastPart and SA_State.LastPart.Parent and Config.SilentAim.StickyTarget then
		local char = SA_State.LastPart.Parent
		if not (Config.SilentAim.ImmunityCheck and isImmuneCharacter(char)) then
			local screenDistance, worldDistance = SA_GetPartMetrics(SA_State.LastPart)
			if screenDistance and worldDistance <= Config.SilentAim.MaxHitDistance and screenDistance <= Config.SilentAim.FOV * 1.2 then
				if SA_State.LastTarget then
					env.__SA_Shot = { Pos = SA_State.LastTarget, T = tick() }
					env.__SA_Lock = true
					return SA_State.LastTarget, SA_State.LastPart
				end
			end
		end
	end

	local pos, part = SA_FindBestTarget()
	SA_State.LastTarget = pos
	SA_State.LastPart = part
	if pos then
		env.__SA_Shot = { Pos = pos, T = tick() }
		env.__SA_Lock = true
	else
		env.__SA_Lock = false
	end
	return pos, part
end

local OriginalGunStartShooting = GunModule and GunModule.StartShooting
if GunModule and type(OriginalGunStartShooting) == "function" and Utility then
	local ShotOffset = Utility:EncodeCFrame(CFrame.new(0.43, 0.25, 0.42))
	local ShotKey0 = utf8.char(0)
	local ShotKey1 = utf8.char(1)
	local ShotKey2 = utf8.char(2)
	local ShotKey3 = utf8.char(3)

	local function buildShotPayload(origin, target, part)
		local aimCFrame = Utility:EncodeCFrame(CFrame.new(origin, target))
		return {
			[ShotKey0] = aimCFrame,
			[ShotKey1] = aimCFrame,
			[ShotKey2] = part,
			[ShotKey3] = ShotOffset,
		}
	end

	local function writeShotPayload(cameraData, payload)
		if type(cameraData) ~= "table" then
			return payload
		end
		cameraData[ShotKey0] = payload[ShotKey0]
		cameraData[ShotKey1] = payload[ShotKey1]
		cameraData[ShotKey2] = payload[ShotKey2]
		cameraData[ShotKey3] = payload[ShotKey3]
		return cameraData
	end

	GunModule.StartShooting = function(self, ...)
		local results = table.pack(OriginalGunStartShooting(self, ...))
		if not Config.SilentAim.Enabled then
			return table.unpack(results, 1, results.n)
		end
		if not self or not self.ClientFighter or not self.ClientFighter.IsLocalPlayer then
			return table.unpack(results, 1, results.n)
		end
		if results[1] ~= true or results[2] ~= "StartShooting" then
			return table.unpack(results, 1, results.n)
		end
		if math.random(1, 100) > Config.SilentAim.HitChance then
			return table.unpack(results, 1, results.n)
		end

		local pos, part = SA_AcquireTarget(true)
		if not pos or not part or not part.Parent then
			return table.unpack(results, 1, results.n)
		end
		local character = LocalPlayer.Character
		local root = character and character:FindFirstChild("HumanoidRootPart")
		if not root then
			return table.unpack(results, 1, results.n)
		end

		results[3] = writeShotPayload(results[3], buildShotPayload(root.Position, pos, part))
		return table.unpack(results, 1, results.n)
	end
end

local function SA_Encode(cf)
	local rx, ry, rz = cf:ToOrientation()
	return {
		[SA_Char0] = cf.X,
		[SA_Char1] = cf.Y,
		[SA_Char2] = cf.Z,
		[SA_Char3] = rx,
		[SA_Char4] = ry,
		[SA_Char5] = rz,
	}
end

local function SA_EncodeRot(target)
	Camera = Workspace.CurrentCamera
	local rx, ry = CFrame.new(Camera.CFrame.Position, target):ToOrientation()
	if Utility and Utility.EncodeCameraRotation then
		local ok, enc = pcall(function()
			return Utility:EncodeCameraRotation(Vector2.new(rx, ry))
		end)
		if ok and enc then
			return enc
		end
	end
	local function b(v)
		return utf8.char(math.clamp(math.floor(v % 6.2831853 / 6.2831853 * 256 + 0.5), 0, 255))
	end
	return b(rx) .. b(ry)
end

local function hookRemoteFn(remote, fn)
	if not remote or not hookfunction then
		return
	end
	pcall(function()
		if oth and oth.hook and oth.get_root_callback then
			oth.hook(remote.FireServer, function(self, ...)
				return fn(oth.get_root_callback(), self, ...)
			end)
		else
			local oldFire
			oldFire = hookfunction(remote.FireServer, newcclosure(function(self, ...)
				return fn(oldFire, self, ...)
			end))
		end
	end)
end

pcall(function()
	local FighterFolder = ReplicatedStorage:WaitForChild("Remotes", 5):WaitForChild("Replication", 5):WaitForChild("Fighter", 5)
	local UpdateState = FighterFolder:FindFirstChild("UpdateState")
	local UpdateCameraRotation = FighterFolder:FindFirstChild("UpdateCameraRotation")

	if UpdateState then
		hookRemoteFn(UpdateState, function(call, self, enumId, a1, a2, ...)
			if not Config.SilentAim.Enabled then
				return call(self, enumId, a1, a2, ...)
			end
			if type(a2) == "table" then
				local pos, part = SA_State.LastTarget, SA_State.LastPart
				if pos and part and part.Parent then
					local ok, pcf = pcall(function() return part.CFrame end)
					if ok then
						local noff = SA_Encode(pcf:Inverse() * CFrame.new(pos))
						local cloned = table.clone(a2)
						for k, e in pairs(cloned) do
							if type(e) == "table" and e[SA_Char2] ~= nil then
								local n = table.clone(e)
								n[SA_Char2] = part
								n[SA_Char3] = noff
								cloned[k] = n
							end
						end
						return call(self, enumId, a1, cloned, ...)
					end
				end
			end
			return call(self, enumId, a1, a2, ...)
		end)
	end

	if UpdateCameraRotation then
		hookRemoteFn(UpdateCameraRotation, function(call, self, rot, ...)
			if not Config.SilentAim.Enabled then
				return call(self, rot, ...)
			end
			local s = env.__SA_Shot
			if s and tick() - s.T < 0.5 and rot ~= nil then
				rot = SA_EncodeRot(s.Pos)
			end
			return call(self, rot, ...)
		end)
	end
end)

-- ============================================================================
-- 4. RAGEBOT + IMMUNITY CHECK MODULE
-- ============================================================================
local _rbUseItemRemote = nil
local _rbSsEnum = nil
local _rbFighterCtrl = FighterController

pcall(function()
	local rep = ReplicatedStorage:FindFirstChild("Remotes")
	local fighterRem = rep and rep:FindFirstChild("Replication") and rep.Replication:FindFirstChild("Fighter")
	if fighterRem then
		_rbUseItemRemote = fighterRem:FindFirstChild("UseItem")
	end
	local scripts = LocalPlayer:FindFirstChild("PlayerScripts")
	if scripts and not _rbFighterCtrl then
		_rbFighterCtrl = safeRequire(scripts:FindFirstChild("Controllers") and scripts.Controllers:FindFirstChild("FighterController"))
	end
	local repMods = ReplicatedStorage:FindFirstChild("Modules")
	local enumLib = safeRequire(repMods and repMods:FindFirstChild("EnumLibrary"))
	if enumLib and type(enumLib.ToEnum) == "function" then
		_rbSsEnum = enumLib:ToEnum("StartShooting")
	end
end)

local function _rbGetEquippedObjId()
	if _rbFighterCtrl then
		local lf = _rbFighterCtrl.LocalFighter
		local item = lf and lf.EquippedItem
		if item then
			local ok, id = pcall(function() return item:Get("ObjectID") end)
			if ok and id then return id end
			ok, id = pcall(function() return item.Data and item.Data.ObjectID end)
			if ok and id then return id end
		end
	end
	local char = LocalPlayer.Character
	if char then
		local tool = char:FindFirstChildOfClass("Tool")
		if tool then
			local attrId = tool:GetAttribute("ObjectID")
			if attrId then return attrId end
		end
	end
	return nil
end

local function _rbGetHeadAimPoint(headPart)
	if not headPart or not headPart:IsA("BasePart") then
		return nil
	end
	local offsetY = Config.Ragebot.HeadOffsetY or 0.15
	local vel = headPart.AssemblyLinearVelocity
	local lead = (vel.Magnitude > 1.5) and (vel * 0.045) or Vector3.zero
	return headPart.Position + Vector3.new(0, offsetY, 0) + lead
end

local function _rbBuildShotData(originPos, headPart, aimPoint)
	local targetPos = aimPoint or headPart.Position
	local lookCF = CFrame.lookAt(originPos, targetPos)
	local lX, lY, lZ = lookCF:ToOrientation()
	local originStruct = {
		[utf8.char(0)] = originPos.X, [utf8.char(1)] = originPos.Y, [utf8.char(2)] = originPos.Z,
		[utf8.char(3)] = lX, [utf8.char(4)] = lY, [utf8.char(5)] = lZ,
	}
	local relCF = headPart.CFrame:ToObjectSpace(CFrame.new(targetPos))
	local rX, rY, rZ = relCF:ToOrientation()
	return {
		[utf8.char(1)] = {
			[utf8.char(0)] = originStruct,
			[utf8.char(1)] = originStruct,
			[utf8.char(2)] = headPart,
			[utf8.char(3)] = {
				[utf8.char(0)] = relCF.X, [utf8.char(1)] = relCF.Y, [utf8.char(2)] = relCF.Z,
				[utf8.char(3)] = rX, [utf8.char(4)] = rY, [utf8.char(5)] = rZ,
			},
		},
	}
end

local function _rbIsValidEnemy(plr)
	if not plr or plr == LocalPlayer or not isAliveCharacter(plr.Character) then
		return false
	end
	if Config.Ragebot.TeamCheck and not isEnemyPlayer(plr) then
		return false
	end
	if Config.Ragebot.ImmunityCheck and isImmuneCharacter(plr.Character) then
		return false
	end
	return true
end

local function _rbIsWithinFov(worldPos)
	if not Config.Ragebot.FovCheck then
		return true
	end
	Camera = Workspace.CurrentCamera
	if not Camera then
		return true
	end
	local vp = Camera.ViewportSize
	local center = Vector2.new(vp.X * 0.5, vp.Y * 0.5)
	local sp, vis = Camera:WorldToViewportPoint(worldPos)
	if not vis or sp.Z <= 0 then
		return false
	end
	return (Vector2.new(sp.X, sp.Y) - center).Magnitude <= (Config.Ragebot.Fov or 360)
end

local function _rbPickClosestToMouse()
	Camera = Workspace.CurrentCamera
	if not Camera then return nil end
	local mpos = UserInputService:GetMouseLocation()
	local best, bestD = nil, math.huge
	for _, p in ipairs(Players:GetPlayers()) do
		if not _rbIsValidEnemy(p) then continue end
		local head = p.Character and (p.Character:FindFirstChild("Head") or p.Character:FindFirstChild("HumanoidRootPart"))
		if not head then continue end
		local sp, vis = Camera:WorldToViewportPoint(head.Position)
		if not vis then continue end
		local d = (mpos - Vector2.new(sp.X, sp.Y)).Magnitude
		if d < bestD then
			bestD = d
			best = p
		end
	end
	return best
end

-- Projectile TP (_startPTP -> Head Target, Skipping Immune Targets)
local _ptpActive = false
local _ptpHooks = {}
local _ptpAttached = setmetatable({}, { __mode = "k" })
local _PTP_FOLDERS = { Daggers = true, Bow = true, Slingshot = true }

local function _ptpGetTarget()
	local myHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
	if not myHRP then return nil end
	local best, bestD = nil, math.huge
	for _, p in ipairs(Players:GetPlayers()) do
		if not _rbIsValidEnemy(p) then continue end
		local head = p.Character and p.Character:FindFirstChild("Head")
		if head then
			local d = (myHRP.Position - head.Position).Magnitude
			if d < bestD then
				bestD = d
				best = head
			end
		end
	end
	return best
end

local function _ptpAttach(part)
	if not (part and part:IsA("BasePart")) then return end
	if _ptpAttached[part] then return end
	_ptpAttached[part] = true
	part.CanCollide = false
	part.Massless = true
	pcall(function() part:SetNetworkOwner(LocalPlayer) end)
	task.spawn(function()
		while _ptpActive and part and part.Parent do
			local head = _ptpGetTarget()
			if head and head.Parent then
				local aimPos = _rbGetHeadAimPoint(head) or head.Position
				part.AssemblyLinearVelocity = Vector3.zero
				part.AssemblyAngularVelocity = Vector3.zero
				part.CFrame = CFrame.new(aimPos)
			end
			RunService.Heartbeat:Wait()
		end
	end)
end

local function _ptpHandleInst(inst)
	if not (inst and inst.Parent) then return end
	if inst:IsA("BasePart") then
		_ptpAttach(inst)
	elseif inst:IsA("Model") or inst:IsA("Folder") then
		for _, d in ipairs(inst:GetDescendants()) do
			if d:IsA("BasePart") then _ptpAttach(d) end
		end
	end
end

local function _ptpHookFolder(folder)
	for _, d in ipairs(folder:GetDescendants()) do _ptpHandleInst(d) end
	local c = folder.DescendantAdded:Connect(function(desc) _ptpHandleInst(desc) end)
	_ptpHooks[#_ptpHooks + 1] = c
end

local function _startPTP(on)
	_ptpActive = false
	for _, c in ipairs(_ptpHooks) do pcall(function() c:Disconnect() end) end
	_ptpHooks = {}
	_ptpAttached = setmetatable({}, { __mode = "k" })
	if not on then return end
	_ptpActive = true
	for _, child in ipairs(Workspace:GetChildren()) do
		if _PTP_FOLDERS[child.Name] then _ptpHookFolder(child) end
	end
	local wc = Workspace.ChildAdded:Connect(function(child)
		if _ptpActive and _PTP_FOLDERS[child.Name] then _ptpHookFolder(child) end
	end)
	_ptpHooks[#_ptpHooks + 1] = wc
end

-- Ragebot Head-Hit Loop (With Deep Immunity Check)
local _rageConn = nil
local _rageFovCircle = nil
pcall(function()
	if Drawing and Drawing.new then
		_rageFovCircle = Drawing.new("Circle")
		_rageFovCircle.Visible = false
		_rageFovCircle.Color = Color3.new(1, 1, 1)
		_rageFovCircle.Thickness = 1.5
		_rageFovCircle.Transparency = 0.5
		_rageFovCircle.Filled = false
	end
end)

local function _collectHeadTargets(myPos)
	local maxDist = Config.Ragebot.MaxDistance or 1000
	local targets = {}
	for _, p in ipairs(Players:GetPlayers()) do
		if not _rbIsValidEnemy(p) then continue end
		local char = p.Character
		local targetHead = char and (char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart"))
		if not targetHead or not targetHead:IsA("BasePart") then continue end
		local dist = (targetHead.Position - myPos).Magnitude
		if dist > maxDist then continue end
		if not _rbIsWithinFov(targetHead.Position) then continue end
		table.insert(targets, { head = targetHead, dist = dist })
	end
	table.sort(targets, function(a, b)
		return a.dist < b.dist
	end)
	return targets
end

local function setRagebot(enabled)
	Config.Ragebot.Enabled = enabled == true
	if _rageConn then
		_rageConn:Disconnect()
		_rageConn = nil
	end
	if _rageFovCircle then
		_rageFovCircle.Visible = false
	end
	_startPTP(enabled and Config.Ragebot.ProjTP)

	if not enabled then
		return
	end

	Camera = Workspace.CurrentCamera
	local vp = Camera and Camera.ViewportSize or Vector2.new(1280, 720)
	if _rageFovCircle then
		_rageFovCircle.Position = Vector2.new(vp.X / 2, vp.Y / 2)
		_rageFovCircle.Radius = Config.Ragebot.Fov or 360
		_rageFovCircle.Visible = Config.Ragebot.FovCheck == true
	end

	local _cachedObjId = nil
	local _lastShotClock = 0
	_rageConn = RunService.Heartbeat:Connect(function()
		if not Config.Ragebot.Enabled then
			return
		end
		local now = os.clock()
		local interval = math.max(0.01, Config.Ragebot.FireInterval or 0.04)
		if now - _lastShotClock < interval then
			return
		end

		local myHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		if not myHRP then return end

		local objId = _rbGetEquippedObjId()
		if objId then
			_cachedObjId = objId
		else
			objId = _cachedObjId
		end
		if not objId or not _rbUseItemRemote or not _rbSsEnum then return end

		local headTargets = _collectHeadTargets(myHRP.Position)
		if #headTargets == 0 then return end

		_lastShotClock = now
		local dropY = Config.Ragebot.OriginDropY or 5
		for _, entry in ipairs(headTargets) do
			local targetHead = entry.head
			local aimPos = _rbGetHeadAimPoint(targetHead) or targetHead.Position
			local wbOrigin = aimPos - Vector3.new(0, dropY, 0)
			local shotData = _rbBuildShotData(wbOrigin, targetHead, aimPos)
			pcall(function()
				_rbUseItemRemote:FireServer(objId, _rbSsEnum, shotData, nil)
			end)
		end
	end)
end

-- ============================================================================
-- 5. COSMETICS UNLOCKER MODULE (Toggleable ON/OFF)
-- ============================================================================
local Cos_State = {
	Active = false,
	HookInstalled = false,
	Added = {},
	Saved = {},
	Swaps = {},
	Swapping = {},
	ModuleCache = {},
	ModelCache = {},
	Pdc = nil,
	Lib = nil,
	Replicated = nil,
	VmClass = nil,
	ViewModels = nil,
	Classes = nil,
	EquipRemote = nil,
	OldGet = nil,
	OldVmGet = nil,
	Folder = "Cryptic Hub",
	File = "Cryptic Hub/Rivals Cosmetics.json",
	Slots = { Skin = true, Wrap = true, Charm = true, Finisher = true },
	Scripted = { Wrap = true, Charm = true },
}

local function Cos_WaitFor(getter, timeoutSec)
	local deadline = os.clock() + (timeoutSec or 15)
	while os.clock() < deadline do
		local ok, value = pcall(getter)
		if ok and value then
			return value
		end
		task.wait(0.25)
	end
	return nil
end

local function Cos_GetData(key)
	if not Cos_State.Pdc or not Cos_State.Pdc.CurrentData or not Cos_State.Pdc.CurrentData.Get then
		return nil
	end
	local ok, v = pcall(Cos_State.Pdc.CurrentData.Get, Cos_State.Pdc.CurrentData, key)
	return ok and v or nil
end

local function Cos_Flush()
	if not writefile or not isfolder or not makefolder then
		return
	end
	pcall(function()
		if not isfolder(Cos_State.Folder) then
			makefolder(Cos_State.Folder)
		end
		writefile(Cos_State.File, HttpService:JSONEncode(Cos_State.Saved))
	end)
end

local function Cos_FindWeapon(weapon)
	local list = Cos_GetData("WeaponInventory")
	if not list then return nil end
	for _, w in pairs(list) do
		if w.Name == weapon then
			return w
		end
	end
	return nil
end

local function Cos_ForeignFighter(object)
	if type(object) ~= "table" then return false end
	local item = rawget(object, "ClientItem") or object
	local fighter = type(item) == "table" and rawget(item, "ClientFighter")
	if type(fighter) ~= "table" then return false end
	local owner = rawget(fighter, "Player")
	return owner ~= nil and owner ~= LocalPlayer
end

local function Cos_ForeignArgs(...)
	for i = 1, math.min(select("#", ...), 3) do
		if Cos_ForeignFighter((select(i, ...))) then
			return true
		end
	end
	return false
end

local function Cos_BaseOf(name)
	local cosmetic = Cos_State.Lib and Cos_State.Lib.Cosmetics and Cos_State.Lib.Cosmetics[name]
	if cosmetic and cosmetic.Type == "Skin" and cosmetic.ItemName then
		return cosmetic.ItemName
	end
	return name
end

local function Cos_ModuleOf(name)
	if not Cos_State.Classes then return nil end
	local cached = Cos_State.ModuleCache[name]
	if cached == nil then
		local found = Cos_State.Classes:FindFirstChild(name, true)
		cached = found and found:IsA("ModuleScript") and found or false
		Cos_State.ModuleCache[name] = cached
	end
	return cached or nil
end

local function Cos_HasModel(name)
	if not Cos_State.ViewModels then return false end
	local cached = Cos_State.ModelCache[name]
	if cached == nil then
		cached = Cos_State.ViewModels:FindFirstChild(name, true) ~= nil
		Cos_State.ModelCache[name] = cached
	end
	return cached
end

local function Cos_SkinClassFor(weapon, skin)
	local defaultModule = Cos_ModuleOf(weapon)
	local skinModule = skin and Cos_ModuleOf(skin.Name)
	if not (defaultModule and skinModule and Cos_HasModel(skin.Name)) then return nil end
	if skinModule.Parent ~= defaultModule.Parent and skinModule.Parent ~= defaultModule then return nil end
	local loaded, skinClass = pcall(require, skinModule)
	if loaded and type(skinClass) == "table" and type(skinClass.new) == "function" then
		return skinClass
	end
	return nil
end

local function Cos_WantedSkin(weapon)
	local picks = Cos_State.Saved[weapon]
	local skin = picks and picks.Skin
	if not skin then return false end
	if Cos_SkinClassFor(weapon, skin) or (not Cos_ModuleOf(skin.Name) and Cos_HasModel(skin.Name)) then
		return skin.Name
	end
	return false
end

local function Cos_InstallSwap(weapon)
	if Cos_State.Swaps[weapon] then return end
	local defaultModule = Cos_ModuleOf(weapon)
	if not defaultModule then return end
	local ok, class = pcall(require, defaultModule)
	if not ok or type(class) ~= "table" or type(class.new) ~= "function" then return end
	local origNew = class.new
	Cos_State.Swaps[weapon] = { class = class, origNew = origNew, own = rawget(class, "new") ~= nil }
	class.new = function(...)
		local thread = coroutine.running()
		local mine = Cos_State.Active and not Cos_State.Swapping[thread] and not Cos_ForeignArgs(...)
		local picks = mine and Cos_State.Saved[weapon]
		local skin = picks and picks.Skin
		local skinClass = skin and Cos_SkinClassFor(weapon, skin)
		if skinClass then
			Cos_State.Swapping[thread] = { weapon = weapon, skin = skin.Name }
			local built, object = pcall(skinClass.new, ...)
			Cos_State.Swapping[thread] = nil
			if built then
				if type(object) == "table" then
					rawset(object, "_rivalsSkin", skin.Name)
				end
				return object
			end
		end
		local object = origNew(...)
		if mine and type(object) == "table" then
			rawset(object, "_rivalsSkin", not skinClass and Cos_WantedSkin(weapon))
		end
		return object
	end
end

local function Cos_RebuildHeld(weapon)
	if not Cos_State.Active or not getgc then return end
	local wanted = Cos_WantedSkin(weapon)
	for _, obj in ipairs(getgc(true)) do
		if type(obj) == "table" and type(rawget(obj, "Data")) == "table" and rawget(obj, "Model") and not rawget(obj, "_destroyed") then
			local item = rawget(obj, "ClientItem")
			if type(item) == "table" and rawget(item, "ViewModel") == obj and Cos_BaseOf(obj.Data.Name) == weapon and not Cos_ForeignFighter(obj)
				and (rawget(obj, "_rivalsSkin") or false) ~= wanted then
				local swap = Cos_State.Swaps[weapon]
				local class = swap and swap.class or getmetatable(obj)
				local serial = rawget(obj, "_serial")
				if type(class) == "table" and type(class.new) == "function" and serial then
					pcall(function()
						if setthreadidentity then setthreadidentity(2) end
						local fresh = class.new(serial, item)
						if type(fresh) == "table" then
							if rawget(fresh, "_rivalsSkin") == nil then
								rawset(fresh, "_rivalsSkin", wanted)
							end
							item.ViewModel = fresh
							pcall(obj.Destroy, obj)
						end
					end)
				end
			end
		end
	end
end

local function Cos_RefreshHeld(weapon, slot)
	if (slot ~= "Wrap" and slot ~= "Charm") or not getgc then return end
	for _, obj in ipairs(getgc(true)) do
		if type(obj) == "table" and type(rawget(obj, "Data")) == "table" and rawget(obj, "ClientItem") and rawget(obj, "Model") and not rawget(obj, "_destroyed") and not Cos_ForeignFighter(obj) and Cos_BaseOf(obj.Data.Name) == weapon then
			local entry = Cos_State.Saved[weapon] and Cos_State.Saved[weapon][slot]
			obj.Data[slot] = entry
			local signal = obj._value_changed_events and obj._value_changed_events[slot]
			if signal then
				pcall(signal.Fire, signal, entry)
			end
			if slot == "Wrap" and obj._UpdateWrap then
				pcall(obj._UpdateWrap, obj)
			end
		end
	end
end

local function Cos_Equip(weapon, slot, name, extra)
	local w = Cos_FindWeapon(weapon)
	if not w then return false end
	local entry
	if name then
		entry = { Name = name, Inverted = slot == "Wrap" and extra and extra.IsInverted or nil }
	end
	w[slot] = entry
	Cos_State.Saved[weapon] = Cos_State.Saved[weapon] or {}
	Cos_State.Saved[weapon][slot] = entry
	if slot == "Skin" then
		Cos_InstallSwap(weapon)
		task.spawn(Cos_RebuildHeld, weapon)
	end
	Cos_Flush()
	Cos_RefreshHeld(weapon, slot)
	return true
end

local function Cos_InitModules()
	if Cos_State.Lib and Cos_State.Replicated and Cos_State.VmClass and Cos_State.Pdc then
		return true
	end
	local scripts = LocalPlayer:FindFirstChild("PlayerScripts")
	if not scripts then return false end

	Cos_State.Lib = Cos_State.Lib or Cos_WaitFor(function() return require(ReplicatedStorage.Modules.CosmeticLibrary) end, 10)
	Cos_State.Replicated = Cos_State.Replicated or Cos_WaitFor(function() return require(ReplicatedStorage.Modules.ReplicatedClass) end, 10)
	Cos_State.VmClass = Cos_State.VmClass or Cos_WaitFor(function() return require(scripts.Modules.ClientReplicatedClasses.ClientFighter.ClientItem.ClientViewModel) end, 10)
	Cos_State.Pdc = Cos_State.Pdc or Cos_WaitFor(function() return require(scripts.Controllers.PlayerDataController) end, 10)
	Cos_State.ViewModels = Cos_State.ViewModels or scripts:FindFirstChild("Assets") and scripts.Assets:FindFirstChild("ViewModels")
	Cos_State.Classes = Cos_State.Classes or scripts:FindFirstChild("Modules") and scripts.Modules:FindFirstChild("ViewModels")
	Cos_State.EquipRemote = Cos_State.EquipRemote or (ReplicatedStorage:FindFirstChild("Remotes") and ReplicatedStorage.Remotes:FindFirstChild("Data") and ReplicatedStorage.Remotes.Data:FindFirstChild("EquipCosmetic"))

	return (Cos_State.Lib and Cos_State.Replicated and Cos_State.VmClass and Cos_State.Pdc) ~= nil
end

local function Cos_InstallHooksOnce()
	if Cos_State.HookInstalled then return end
	if not Cos_State.Replicated or not Cos_State.VmClass then return end

	Cos_State.OldGet = Cos_State.Replicated.Get
	Cos_State.OldVmGet = rawget(Cos_State.VmClass, "Get")

	Cos_State.Replicated.Get = function(self, key)
		if Cos_State.Active and Cos_State.Slots[key] and not Cos_ForeignFighter(self) then
			local data = rawget(self, "Data")
			local picks = data and Cos_State.Saved[Cos_BaseOf(data.Name)]
			local entry = picks and picks[key]
			if entry ~= nil then
				return entry
			end
			if data and data.Name ~= nil and Cos_State.Scripted[key] then
				return nil
			end
		end
		return Cos_State.OldGet(self, key)
	end

	Cos_State.VmClass.Get = function(self, key)
		if Cos_State.Active and key == "Name" and not Cos_ForeignFighter(self) then
			local data = rawget(self, "Data")
			if data then
				local weapon = Cos_BaseOf(data.Name)
				local active = Cos_State.Swapping[coroutine.running()]
				if active and active.weapon == weapon then
					return active.skin
				end
				local picks = Cos_State.Saved[weapon]
				local skin = picks and picks.Skin
				if skin and not Cos_ModuleOf(skin.Name) and Cos_HasModel(skin.Name) and (data.Name == weapon or not Cos_ModuleOf(data.Name)) then
					return skin.Name
				end
			end
		end
		return (Cos_State.OldVmGet or Cos_State.Replicated.Get)(self, key)
	end

	env.RivalsEquipHandler = function(self, ...)
		if not Cos_State.Active or self ~= Cos_EquipRemote then return false end
		local weapon, slot, name, extra = ...
		return Cos_State.Slots[slot]
			and (name == nil or (Cos_State.Lib and Cos_State.Lib.Cosmetics and Cos_State.Lib.Cosmetics[name]))
			and Cos_Equip(weapon, slot, name, extra)
			or false
	end

	if hookmetamethod and newcclosure and checkcaller and getnamecallmethod and not env.RivalsNamecallOriginal then
		pcall(function()
			env.RivalsNamecallOriginal = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
				local handler = env.RivalsEquipHandler
				if handler and not checkcaller() and getnamecallmethod() == "FireServer" and handler(self, ...) then
					return
				end
				return env.RivalsNamecallOriginal(self, ...)
			end))
		end)
	end

	Cos_State.HookInstalled = true
end

local function setCosmeticsUnlock(enabled)
	Config.Cosmetics.UnlockAll = enabled
	if enabled then
		task.spawn(function()
			if not Cos_InitModules() then
				warn("[CRUX Cosmetics] Rivals modules not ready.")
				return
			end
			Cos_WaitFor(function() return Cos_GetData("CosmeticInventory") and Cos_GetData("WeaponInventory") end, 10)
			Cos_State.Active = true
			Cos_InstallHooksOnce()

			local inv = Cos_GetData("CosmeticInventory")
			if inv and Cos_State.Lib and type(Cos_State.Lib.Cosmetics) == "table" then
				for name in pairs(Cos_State.Lib.Cosmetics) do
					if inv[name] == nil then
						inv[name] = true
						Cos_State.Added[name] = true
					end
				end
			end

			if isfile and readfile then
				pcall(function()
					if isfile(Cos_State.File) then
						Cos_State.Saved = HttpService:JSONDecode(readfile(Cos_State.File)) or {}
					end
				end)
			end

			for weapon, picks in pairs(Cos_State.Saved) do
				local w = Cos_FindWeapon(weapon)
				if w then
					for slot, entry in pairs(picks) do
						if Cos_State.Slots[slot] and Cos_State.Lib and Cos_State.Lib.Cosmetics and Cos_State.Lib.Cosmetics[entry.Name] then
							w[slot] = entry
						end
					end
				end
				if picks.Skin then
					Cos_InstallSwap(weapon)
					Cos_RebuildHeld(weapon)
				end
				Cos_RefreshHeld(weapon, "Wrap")
				Cos_RefreshHeld(weapon, "Charm")
			end
		end)
	else
		Cos_State.Active = false
		env.RivalsEquipHandler = nil
		if Cos_State.Replicated and Cos_State.OldGet then
			Cos_State.Replicated.Get = Cos_State.OldGet
		end
		if Cos_State.VmClass and Cos_State.OldVmGet then
			Cos_State.VmClass.Get = Cos_State.OldVmGet
		end
		for _, swap in pairs(Cos_State.Swaps) do
			swap.class.new = swap.own and swap.origNew or nil
		end
		local cur = Cos_GetData("CosmeticInventory")
		if cur then
			for name in pairs(Cos_State.Added) do
				cur[name] = nil
			end
		end
		table.clear(Cos_State.Added)
	end
end

env.RivalsCosmeticsCleanup = function()
	setCosmeticsUnlock(false)
	env.RivalsCosmeticsCleanup = nil
end


-- ============================================================================
-- REQUESTED LOCAL VISUALS + TRIGGERBOT
-- ============================================================================
local TriggerbotLastShot = 0
local WorldOriginal, WeatherAtmosphere, WeatherCC, GraphicsOriginal, SkyOriginal
local function triggerbotStep()
	if not Config.Triggerbot.Enabled then return end
	local cam = Workspace.CurrentCamera
	if not cam then return end
	local vp = cam.ViewportSize
	local ray = cam:ViewportPointToRay(vp.X * 0.5, vp.Y * 0.5)
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = { LocalPlayer.Character }
	params.IgnoreWater = true
	local hit = Workspace:Raycast(ray.Origin, ray.Direction * 1200, params)
	if not hit then return end
	local model = hit.Instance:FindFirstAncestorOfClass("Model")
	local target = model and Players:GetPlayerFromCharacter(model)
	if not target or not isEnemyPlayer(target) or not isAliveCharacter(model) then return end
	local now = os.clock()
	if now - TriggerbotLastShot < (Config.Triggerbot.Interval or 0.12) then return end
	TriggerbotLastShot = now
	pcall(function()
		VirtualInputManager:SendMouseButtonEvent(vp.X * 0.5, vp.Y * 0.5, 0, true, game, 0)
		task.delay(0.035, function()
			pcall(function() VirtualInputManager:SendMouseButtonEvent(vp.X * 0.5, vp.Y * 0.5, 0, false, game, 0) end)
		end)
	end)
end

local function setWorldLighting(on)
	local lighting = game:GetService("Lighting")
	if on then
		if not WorldOriginal then
			WorldOriginal = {ClockTime=lighting.ClockTime, Brightness=lighting.Brightness, Ambient=lighting.Ambient, OutdoorAmbient=lighting.OutdoorAmbient}
		end
		lighting.ClockTime = Config.World.ClockTime or 14
		lighting.Brightness = Config.World.Brightness or 2
		lighting.Ambient = Color3.fromRGB(115,115,135)
		lighting.OutdoorAmbient = Color3.fromRGB(145,145,165)
	elseif WorldOriginal then
		for k,v in pairs(WorldOriginal) do pcall(function() lighting[k]=v end) end
		WorldOriginal = nil
	end
end

local function setWorldWeather(on)
	local lighting = game:GetService("Lighting")
	if on then
		if not WeatherAtmosphere then
			WeatherAtmosphere = Instance.new("Atmosphere")
			WeatherAtmosphere.Name = "CRUX_LocalWeather"
			WeatherAtmosphere.Parent = lighting
		end
		if not WeatherCC then
			WeatherCC = Instance.new("ColorCorrectionEffect")
			WeatherCC.Name = "CRUX_WeatherTone"
			WeatherCC.Parent = lighting
		end
		if Config.World.Weather == "Heavy Rain" then
			WeatherAtmosphere.Density, WeatherAtmosphere.Haze = 0.48, 2.5
			WeatherAtmosphere.Color = Color3.fromRGB(145,155,175)
			WeatherCC.Brightness, WeatherCC.Saturation = -0.08, -0.18
		elseif Config.World.Weather == "Fog" then
			WeatherAtmosphere.Density, WeatherAtmosphere.Haze = 0.65, 5
			WeatherAtmosphere.Color = Color3.fromRGB(185,190,200)
			WeatherCC.Brightness, WeatherCC.Saturation = -0.03, -0.1
		else
			WeatherAtmosphere.Density, WeatherAtmosphere.Haze = 0.18, 0
			WeatherAtmosphere.Color = Color3.fromRGB(199,199,199)
			WeatherCC.Brightness, WeatherCC.Saturation = 0, 0
		end
	elseif WeatherAtmosphere then
		WeatherAtmosphere:Destroy(); WeatherAtmosphere = nil
		if WeatherCC then WeatherCC:Destroy(); WeatherCC = nil end
	end
end

local function setWorldSkybox(on)
	local lighting = game:GetService("Lighting")
	local old = lighting:FindFirstChild("CRUX_LocalSky")
	if old then old:Destroy() end
	if not on then
		if SkyOriginal and not SkyOriginal.Parent then SkyOriginal.Parent = lighting end
		SkyOriginal = nil
		return
	end
	if not SkyOriginal then
		local existing = lighting:FindFirstChildOfClass("Sky")
		if existing and existing.Name ~= "CRUX_LocalSky" then
			SkyOriginal = existing:Clone()
			existing:Destroy()
		end
	end
	local asset = tostring(Config.World.SkyboxId or ""):match("%d+")
	if not asset then return end
	local sky = Instance.new("Sky")
	sky.Name = "CRUX_LocalSky"
	local uri = "rbxassetid://" .. asset
	sky.SkyboxBk, sky.SkyboxDn, sky.SkyboxFt = uri, uri, uri
	sky.SkyboxLf, sky.SkyboxRt, sky.SkyboxUp = uri, uri, uri
	sky.Parent = lighting
end

local function setGraphicsOptimization(on)
	local lighting = game:GetService("Lighting")
	local terrain = Workspace:FindFirstChildOfClass("Terrain")
	if on then
		if not GraphicsOriginal then
			GraphicsOriginal = {GlobalShadows=lighting.GlobalShadows, FogEnd=lighting.FogEnd, Decoration=terrain and terrain.Decoration}
			pcall(function() GraphicsOriginal.QualityLevel = settings().Rendering.QualityLevel end)
		end
		lighting.GlobalShadows = false
		lighting.FogEnd = 1000000
		if terrain then terrain.Decoration = false end
		pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
	elseif GraphicsOriginal then
		pcall(function() lighting.GlobalShadows=GraphicsOriginal.GlobalShadows; lighting.FogEnd=GraphicsOriginal.FogEnd end)
		if terrain and GraphicsOriginal.Decoration ~= nil then pcall(function() terrain.Decoration=GraphicsOriginal.Decoration end) end
		if GraphicsOriginal.QualityLevel ~= nil then pcall(function() settings().Rendering.QualityLevel=GraphicsOriginal.QualityLevel end) end
		GraphicsOriginal = nil
	end
end

-- ============================================================================
-- 6. ESP MODULE
-- ============================================================================
local ESPFolder = Instance.new("Folder")
ESPFolder.Name = "_CRUX_RivalsESP"
ESPFolder.Parent = Workspace
local ESPObjects = {}

local function removeESP(plr)
	local entry = ESPObjects[plr]
	if not entry then
		return
	end
	if entry.Highlight then entry.Highlight:Destroy() end
	if entry.Gui then entry.Gui:Destroy() end
	ESPObjects[plr] = nil
end

local function updateESP()
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer then
			local character = plr.Character
			local head = character and character:FindFirstChild("Head")
			if not Config.ESP.Enabled or not isEnemyPlayer(plr) or not isAliveCharacter(character) or not head then
				removeESP(plr)
			else
				local entry = ESPObjects[plr]
				if entry and entry.Character ~= character then
					removeESP(plr)
					entry = nil
				end
				if not entry then
					local highlight = Instance.new("Highlight")
					highlight.Name = "CRUX_ESP"
					highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
					highlight.FillTransparency = 0.72
					highlight.OutlineTransparency = 0
					highlight.Adornee = character
					highlight.Parent = ESPFolder

					local gui = Instance.new("BillboardGui")
					gui.Name = "CRUX_Name"
					gui.Size = UDim2.fromOffset(240, 52)
					gui.StudsOffset = Vector3.new(0, 2.8, 0)
					gui.AlwaysOnTop = true
					gui.Adornee = head
					gui.Parent = ESPFolder

					local text = Instance.new("TextLabel")
					text.Name = "Text"
					text.Size = UDim2.fromScale(1, 1)
					text.BackgroundTransparency = 1
					text.TextSize = 14
					text.Font = Enum.Font.GothamSemibold
					text.TextStrokeTransparency = 0.45
					text.TextColor3 = Color3.new(1, 1, 1)
					text.TextWrapped = true
					text.Parent = gui

					entry = { Character = character, Highlight = highlight, Gui = gui, Label = text }
					ESPObjects[plr] = entry
				end

				local lines = { plr.DisplayName }
				local root = character:FindFirstChild("HumanoidRootPart")
				local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
				if root and myRoot then
					lines[1] = lines[1] .. "  |  " .. math.floor((root.Position - myRoot.Position).Magnitude + 0.5) .. "m"
				end
				local humanoid = getHumanoid(character)
				local details = {}
				if humanoid then
					details[#details + 1] = "HP " .. math.floor(humanoid.Health + 0.5)
				end
				if isImmuneCharacter(character) then
					details[#details + 1] = "IMMUNE"
				end
				local weapon = getEquippedWeaponName(plr)
				if weapon ~= "" then
					details[#details + 1] = weapon
				end
				if #details > 0 then
					lines[#lines + 1] = table.concat(details, "  |  ")
				end
				entry.Label.Text = table.concat(lines, "\n")
			end
		end
	end
	for plr in pairs(ESPObjects) do
		if not plr.Parent then
			removeESP(plr)
		end
	end
end

trackConn(Players.PlayerRemoving:Connect(removeESP))

-- ============================================================================
-- 7. CONFIG MANAGER (Create / Save / Load / Delete + Disk & Memory Store)
-- ============================================================================
local CONFIG_DIR = "CRUX_Configs"
local MemoryConfigs = {}
local SelectedConfigName = "Default"

local function sanitizeConfigName(raw)
	local cleaned = tostring(raw or ""):gsub("^%s+", ""):gsub("%s+$", "")
	cleaned = cleaned:gsub('[<>:"/\\|%?%*]', "_")
	if cleaned == "" then
		return nil
	end
	return cleaned
end

local function configFilePath(name)
	return CONFIG_DIR .. "/" .. name .. ".json"
end

local function listSavedConfigs()
	local names = {}
	local seen = {}

	if isfolder and listfiles then
		pcall(function()
			if isfolder(CONFIG_DIR) then
				for _, path in ipairs(listfiles(CONFIG_DIR)) do
					local fname = tostring(path):match("([^/\\]+)$") or tostring(path)
					if fname:sub(-5):lower() == ".json" then
						local cname = fname:sub(1, -6)
						if cname ~= "" and not seen[cname] then
							seen[cname] = true
							table.insert(names, cname)
						end
					end
				end
			end
		end)
	end

	for cname in pairs(MemoryConfigs) do
		if not seen[cname] then
			seen[cname] = true
			table.insert(names, cname)
		end
	end

	table.sort(names)
	return names
end

local function saveConfigByName(rawName)
	local name = sanitizeConfigName(rawName)
	if not name then
		return false, "Enter a valid config name."
	end

	local snapshot = deepCopy(Config)
	MemoryConfigs[name] = snapshot

	if writefile then
		local ok, err = pcall(function()
			if isfolder and makefolder and not isfolder(CONFIG_DIR) then
				makefolder(CONFIG_DIR)
			end
			writefile(configFilePath(name), HttpService:JSONEncode(snapshot))
		end)
		if not ok then
			return true, "Saved in memory ('" .. name .. "'); file write failed: " .. tostring(err)
		end
	end

	SelectedConfigName = name
	return true, "Saved config '" .. name .. "'."
end

local function createConfigByName(rawName)
	local name = sanitizeConfigName(rawName)
	if not name then
		return false, "Type a config name first."
	end
	return saveConfigByName(name)
end

local function deleteConfigByName(rawName)
	local name = sanitizeConfigName(rawName)
	if not name then
		return false, "Select or enter a config name to delete."
	end

	MemoryConfigs[name] = nil
	if delfile and isfile then
		pcall(function()
			local fp = configFilePath(name)
			if isfile(fp) then
				delfile(fp)
			end
		end)
	end

	if SelectedConfigName == name then
		local remaining = listSavedConfigs()
		SelectedConfigName = remaining[1] or ""
	end
	return true, "Deleted config '" .. name .. "'."
end

local applyMobileTogglePosition -- forward declaration
local applyUISizeAndScale -- forward declaration
local rebuildCurrentPage -- forward declaration

local function loadConfigByName(rawName)
	local name = sanitizeConfigName(rawName)
	if not name then
		return false, "Select or enter a config name to load."
	end

	local loadedData = nil
	if isfile and readfile then
		pcall(function()
			local fp = configFilePath(name)
			if isfile(fp) then
				local decoded = HttpService:JSONDecode(readfile(fp))
				if type(decoded) == "table" then
					loadedData = decoded
				end
			end
		end)
	end

	if not loadedData and MemoryConfigs[name] then
		loadedData = deepCopy(MemoryConfigs[name])
	end

	if not loadedData then
		return false, "Config '" .. name .. "' not found."
	end

	mergeTable(Config, loadedData)
	SelectedConfigName = name

	setRagebot(Config.Ragebot.Enabled == true)
	setCosmeticsUnlock(Config.Cosmetics.UnlockAll == true)
	setWorldSkybox(Config.World.SkyboxEnabled == true)
	setWorldWeather(Config.World.WeatherEnabled == true)
	setWorldLighting(Config.World.LightingEnabled == true)
	setGraphicsOptimization(Config.World.GraphicsEnabled == true)

	if type(applyMobileTogglePosition) == "function" then
		applyMobileTogglePosition(Config.UI.MobileButtonPos)
	end
	if type(applyUISizeAndScale) == "function" then
		applyUISizeAndScale()
	end
	if type(rebuildCurrentPage) == "function" then
		rebuildCurrentPage()
	end

	return true, "Loaded & applied config '" .. name .. "'."
end

-- ============================================================================
-- 8. CRUX UI (Compact Mobile Scale + Resizable + Mobile Toggle + Unload + Config)
-- ============================================================================
local theme = {
	bg = Color3.fromRGB(0, 0, 0),
	panel = Color3.fromRGB(13, 13, 13),
	field = Color3.fromRGB(29, 29, 29),
	line = Color3.fromRGB(43, 43, 43),
	text = Color3.fromRGB(245, 245, 245),
	muted = Color3.fromRGB(155, 155, 155),
	accent = Color3.fromRGB(245, 245, 245),
}

local function make(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props or {}) do
		o[k] = v
	end
	o.Parent = parent
	return o
end

local gui = make("ScreenGui", {
	Name = "CRUX",
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, playerGui)

local main = make("Frame", {
	Name = "Main",
	Size = UDim2.fromOffset(Config.UI.Width, Config.UI.Height),
	Position = UDim2.new(0.5, -Config.UI.Width * 0.5, 0.5, -Config.UI.Height * 0.5),
	BackgroundColor3 = theme.bg,
	BorderSizePixel = 0,
}, gui)

make("UICorner", { CornerRadius = UDim.new(0, 12) }, main)
make("UIStroke", { Color = Color3.fromRGB(18, 18, 18), Thickness = 1 }, main)

local uiScale = make("UIScale", {
	Name = "CRUX_Scale",
	Scale = (Config.UI.ScalePercent or 52) / 100,
}, main)

applyUISizeAndScale = function()
	local scale = math.clamp((Config.UI.ScalePercent or 52) / 100, 0.35, 1.2)
	Config.UI.ScalePercent = math.floor(scale * 100 + 0.5)
	uiScale.Scale = scale

	local vp = Workspace.CurrentCamera and Workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
	local maxW = math.max(Config.UI.MinWidth, (vp.X - 16) / scale)
	local maxH = math.max(Config.UI.MinHeight, (vp.Y - 16) / scale)
	Config.UI.Width = math.clamp(Config.UI.Width, Config.UI.MinWidth, maxW)
	Config.UI.Height = math.clamp(Config.UI.Height, Config.UI.MinHeight, maxH)

	main.Size = UDim2.fromOffset(Config.UI.Width, Config.UI.Height)
	main.Position = UDim2.new(0.5, -Config.UI.Width * 0.5, 0.5, -Config.UI.Height * 0.5)
end

applyUISizeAndScale()

local sideW = isMobile and 76 or 100
local sidebar = make("Frame", {
	Size = UDim2.new(0, sideW, 1, 0),
	BackgroundColor3 = Color3.fromRGB(0, 0, 0),
	BorderSizePixel = 0,
}, main)
make("UIStroke", { Color = theme.line, Thickness = 1 }, sidebar)

make("TextLabel", {
	Size = UDim2.new(1, 0, 0, 48),
	BackgroundTransparency = 1,
	Text = "CRUX",
	TextColor3 = theme.text,
	Font = Enum.Font.GothamBlack,
	TextSize = isMobile and 19 or 27,
}, sidebar)

local header = make("Frame", {
	Position = UDim2.fromOffset(sideW, 0),
	Size = UDim2.new(1, -sideW, 0, 48),
	BackgroundTransparency = 1,
}, main)

local pageTitle = make("TextLabel", {
	Position = UDim2.fromOffset(12, 0),
	Size = UDim2.new(1, -20, 1, 0),
	BackgroundTransparency = 1,
	Text = "Combat",
	TextColor3 = theme.text,
	Font = Enum.Font.GothamSemibold,
	TextSize = 13,
	TextXAlignment = Enum.TextXAlignment.Left,
}, header)

make("Frame", {
	Position = UDim2.fromOffset(sideW, 47),
	Size = UDim2.new(1, -sideW, 0, 1),
	BackgroundColor3 = theme.line,
	BorderSizePixel = 0,
}, main)

local content = make("Frame", {
	Position = UDim2.fromOffset(sideW + 8, 55),
	Size = UDim2.new(1, -(sideW + 16), 1, -63),
	BackgroundTransparency = 1,
}, main)

local nav = make("ScrollingFrame", {
	Position = UDim2.fromOffset(0, 52),
	Size = UDim2.new(1, 0, 1, -56),
	BackgroundTransparency = 1,
	ScrollBarThickness = 3,
	ScrollBarImageColor3 = theme.line,
	CanvasSize = UDim2.new(0, 0, 0, 0),
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, sidebar)
make("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, nav)

-- Mobile Toggle Button + Position Switcher
local mobileToggle = make("TextButton", {
	Name = "MobileToggle",
	Size = UDim2.fromOffset(92, 30),
	BackgroundColor3 = Color3.fromRGB(12, 12, 12),
	Text = "CRUX • HIDE",
	TextColor3 = Color3.fromRGB(245, 245, 245),
	Font = Enum.Font.GothamBold,
	TextSize = 10,
	AutoButtonColor = true,
	Visible = isMobile,
	ZIndex = 100,
}, gui)
make("UICorner", { CornerRadius = UDim.new(0, 8) }, mobileToggle)
make("UIStroke", { Color = Color3.fromRGB(75, 75, 75), Thickness = 1 }, mobileToggle)

applyMobileTogglePosition = function(posMode)
	Config.UI.MobileButtonPos = posMode or "BottomRight"
	if not isMobile or Config.UI.MobileButtonPos == "Hidden" then
		mobileToggle.Visible = false
		return
	end
	mobileToggle.Visible = true
	if posMode == "BottomLeft" then
		mobileToggle.AnchorPoint = Vector2.new(0, 1)
		mobileToggle.Position = UDim2.new(0, 10, 1, -12)
	elseif posMode == "TopRight" then
		mobileToggle.AnchorPoint = Vector2.new(1, 0)
		mobileToggle.Position = UDim2.new(1, -10, 0, 12)
	elseif posMode == "TopLeft" then
		mobileToggle.AnchorPoint = Vector2.new(0, 0)
		mobileToggle.Position = UDim2.new(0, 10, 0, 12)
	else
		mobileToggle.AnchorPoint = Vector2.new(1, 1)
		mobileToggle.Position = UDim2.new(1, -10, 1, -12)
	end
end

applyMobileTogglePosition(Config.UI.MobileButtonPos)

mobileToggle.Activated:Connect(function()
	main.Visible = not main.Visible
	mobileToggle.Text = main.Visible and "CRUX • HIDE" or "CRUX • SHOW"
end)

-- Bottom-Right Resize Grip Handle (Touch-friendly)
local gripSize = isMobile and 30 or 22
local resizeGrip = make("TextButton", {
	Name = "ResizeGrip",
	AnchorPoint = Vector2.new(1, 1),
	Position = UDim2.new(1, -2, 1, -2),
	Size = UDim2.fromOffset(gripSize, gripSize),
	BackgroundColor3 = theme.field,
	Text = "◢",
	TextColor3 = theme.muted,
	Font = Enum.Font.GothamBold,
	TextSize = isMobile and 14 or 12,
	AutoButtonColor = false,
	ZIndex = 20,
}, main)
make("UICorner", { CornerRadius = UDim.new(0, 6) }, resizeGrip)

local resizing = false
local resizeStartPos = nil
local resizeStartSize = nil
local resizeInput = nil

local function beginResize(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
		resizing = true
		resizeInput = i
		resizeStartPos = i.Position
		resizeStartSize = Vector2.new(Config.UI.Width, Config.UI.Height)
	end
end

resizeGrip.InputBegan:Connect(beginResize)
trackConn(UserInputService.InputChanged:Connect(function(i)
	if not resizing then
		return
	end
	if i.UserInputType == Enum.UserInputType.MouseMovement or (i.UserInputType == Enum.UserInputType.Touch and i == resizeInput) then
		local scale = math.max(0.25, uiScale.Scale)
		local delta = (i.Position - resizeStartPos) / scale
		local vp = Workspace.CurrentCamera and Workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
		local maxW = math.max(Config.UI.MinWidth, (vp.X - 16) / scale)
		local maxH = math.max(Config.UI.MinHeight, (vp.Y - 16) / scale)
		local newW = math.clamp(resizeStartSize.X + delta.X, Config.UI.MinWidth, maxW)
		local newH = math.clamp(resizeStartSize.Y + delta.Y, Config.UI.MinHeight, maxH)
		Config.UI.Width = newW
		Config.UI.Height = newH
		main.Size = UDim2.fromOffset(newW, newH)
	end
end))
trackConn(UserInputService.InputEnded:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 or (i.UserInputType == Enum.UserInputType.Touch and i == resizeInput) then
		resizing = false
		resizeInput = nil
	end
end))

local activePage = "Combat"
local activeTab = "Aimbot"

local function label(parent, text, size, color)
	return make("TextLabel", {
		BackgroundTransparency = 1,
		Text = text,
		TextColor3 = color or theme.text,
		Font = Enum.Font.Gotham,
		TextSize = size or 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextWrapped = true,
	}, parent)
end

local function section(parent, title)
	local box = make("Frame", {
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
		BorderSizePixel = 0,
	}, parent)
	make("UICorner", { CornerRadius = UDim.new(0, 10) }, box)
	make("UIStroke", { Color = theme.line, Thickness = 1 }, box)

	local t = label(box, title, 13, theme.text)
	t.Position = UDim2.fromOffset(10, 8)
	t.Size = UDim2.new(1, -20, 0, 20)

	make("Frame", {
		Position = UDim2.fromOffset(10, 32),
		Size = UDim2.new(1, -20, 0, 1),
		BackgroundColor3 = theme.line,
		BorderSizePixel = 0,
	}, box)

	local body = make("Frame", {
		Position = UDim2.fromOffset(10, 40),
		Size = UDim2.new(1, -20, 1, -48),
		BackgroundTransparency = 1,
	}, box)
	local list = make("UIListLayout", {
		Padding = UDim.new(0, 6),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, body)
	return box, body, list
end

local function row(parent, height)
	return make("Frame", {
		Size = UDim2.new(1, 0, 0, height or 28),
		BackgroundTransparency = 1,
	}, parent)
end

local function toggle(parent, text, initial, callback)
	local r = row(parent, 24)
	local b = make("TextButton", {
		Size = UDim2.fromOffset(18, 18),
		Position = UDim2.fromOffset(0, 3),
		BackgroundColor3 = initial and theme.accent or theme.field,
		Text = initial and "✓" or "",
		TextColor3 = Color3.new(0, 0, 0),
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		AutoButtonColor = false,
	}, r)
	make("UICorner", { CornerRadius = UDim.new(0, 5) }, b)
	local l = label(r, text, 11)
	l.Position = UDim2.fromOffset(25, 0)
	l.Size = UDim2.new(1, -28, 1, 0)

	local value = initial
	b.Activated:Connect(function()
		value = not value
		b.BackgroundColor3 = value and theme.accent or theme.field
		b.Text = value and "✓" or ""
		if callback then
			callback(value)
		end
	end)
	return function()
		return value
	end
end

local function dropdown(parent, text, options, initial, callback)
	local wrap = row(parent, 48)
	local l = label(wrap, text, 11)
	l.Size = UDim2.new(1, 0, 0, 16)
	local idx = table.find(options, initial) or 1
	local b = make("TextButton", {
		Position = UDim2.fromOffset(0, 18),
		Size = UDim2.new(1, 0, 0, 28),
		BackgroundColor3 = theme.field,
		Text = (options[idx] or "") .. "     ﹀",
		TextColor3 = theme.text,
		Font = Enum.Font.Gotham,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left,
		AutoButtonColor = false,
	}, wrap)
	make("UICorner", { CornerRadius = UDim.new(0, 7) }, b)
	b.Activated:Connect(function()
		if #options == 0 then return end
		idx = idx % #options + 1
		b.Text = options[idx] .. "     ﹀"
		if callback then
			callback(options[idx])
		end
	end)
	return {
		Button = b,
		SetOptions = function(newOpts, newSelected)
			options = newOpts or {}
			if #options == 0 then
				idx = 1
				b.Text = "None     ﹀"
				return
			end
			idx = (newSelected and table.find(options, newSelected)) or 1
			b.Text = options[idx] .. "     ﹀"
		end,
		GetSelected = function()
			return options[idx]
		end,
	}
end

local function slider(parent, text, min, max, initial, suffix, callback)
	local wrap = row(parent, 48)
	local l = label(wrap, text, 11)
	l.Size = UDim2.new(0.68, 0, 0, 16)
	local val = label(wrap, tostring(initial) .. (suffix or ""), 11)
	val.Size = UDim2.new(0.32, 0, 0, 16)
	val.Position = UDim2.new(0.68, 0, 0, 0)
	val.TextXAlignment = Enum.TextXAlignment.Right

	local pct = math.clamp((initial - min) / math.max(1e-6, (max - min)), 0, 1)
	local bar = make("Frame", {
		Position = UDim2.fromOffset(0, 22),
		Size = UDim2.new(1, 0, 0, 16),
		BackgroundColor3 = theme.field,
		BorderSizePixel = 0,
		Active = true,
	}, wrap)
	make("UICorner", { CornerRadius = UDim.new(0, 6) }, bar)

	local fill = make("Frame", {
		Size = UDim2.new(pct, 0, 1, 0),
		BackgroundColor3 = theme.accent,
		BorderSizePixel = 0,
	}, bar)
	make("UICorner", { CornerRadius = UDim.new(0, 6) }, fill)

	local knob = make("TextButton", {
		Size = UDim2.fromOffset(16, 22),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(pct, 0, 0.5, 0),
		BackgroundColor3 = theme.text,
		Text = "",
		AutoButtonColor = false,
	}, bar)
	make("UICorner", { CornerRadius = UDim.new(0, 6) }, knob)

	local dragging = false
	local value = initial
	local activeTouch = nil

	local function set(x)
		if bar.AbsoluteSize.X <= 0 then
			return
		end
		local p = math.clamp((x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
		value = math.floor(min + p * (max - min) + 0.5)
		local norm = math.clamp((value - min) / math.max(1e-6, (max - min)), 0, 1)
		fill.Size = UDim2.new(norm, 0, 1, 0)
		knob.Position = UDim2.new(norm, 0, 0.5, 0)
		val.Text = tostring(value) .. (suffix or "")
		if callback then
			callback(value)
		end
	end

	local function beginDrag(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			activeTouch = (i.UserInputType == Enum.UserInputType.Touch) and i or nil
			set(i.Position.X)
		end
	end

	bar.InputBegan:Connect(beginDrag)
	knob.InputBegan:Connect(beginDrag)
	trackConn(UserInputService.InputChanged:Connect(function(i)
		if not dragging then
			return
		end
		if i.UserInputType == Enum.UserInputType.MouseMovement or (i.UserInputType == Enum.UserInputType.Touch and (activeTouch == nil or i == activeTouch)) then
			set(i.Position.X)
		end
	end))
	trackConn(UserInputService.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or (i.UserInputType == Enum.UserInputType.Touch and (activeTouch == nil or i == activeTouch)) then
			dragging = false
			activeTouch = nil
		end
	end))
end

local function clearContent()
	for _, c in ipairs(content:GetChildren()) do
		c:Destroy()
	end
end

local function buildCombat()
	clearContent()

	local tabScroll = make("ScrollingFrame", {
		Size = UDim2.new(1, 0, 0, 38),
		BackgroundColor3 = theme.panel,
		BorderSizePixel = 0,
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = theme.line,
		ScrollingDirection = Enum.ScrollingDirection.X,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.X,
	}, content)
	make("UICorner", { CornerRadius = UDim.new(0, 8) }, tabScroll)

	local tabNames = { "Aimbot", "Silent Aim", "Triggerbot", "Ragebot" }
	local tabButtons = {}

	local function renderTab(name)
		activeTab = name
		for n, b in pairs(tabButtons) do
			b.BackgroundColor3 = (n == name) and Color3.fromRGB(43, 43, 43) or theme.panel
			b.TextColor3 = (n == name) and theme.text or theme.muted
		end
		for _, c in ipairs(content:GetChildren()) do
			if c.Name == "CardsScroll" then
				c:Destroy()
			end
		end

		local cardsScroll = make("ScrollingFrame", {
			Name = "CardsScroll",
			Position = UDim2.fromOffset(0, 44),
			Size = UDim2.new(1, 0, 1, -44),
			BackgroundTransparency = 1,
			ScrollBarThickness = 4,
			ScrollBarImageColor3 = theme.line,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			CanvasSize = UDim2.new(0, 0, 0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
		}, content)

		local cards = make("Frame", {
			Name = "Cards",
			Size = UDim2.new(1, -6, 0, 500),
			BackgroundTransparency = 1,
		}, cardsScroll)

		local left = make("Frame", {
			Size = UDim2.new(0.49, 0, 1, 0),
			BackgroundTransparency = 1,
		}, cards)
		local right = make("Frame", {
			Position = UDim2.new(0.51, 0, 0, 0),
			Size = UDim2.new(0.49, 0, 1, 0),
			BackgroundTransparency = 1,
		}, cards)

		if name == "Aimbot" then
			cards.Size = UDim2.new(1, -6, 0, 520)
			local a, ab = section(left, "Aimbot")
			a.Size = UDim2.new(1, 0, 0, 210)
			toggle(ab, "Enable Aimbot", Config.Aimbot.Enabled, function(v)
				Config.Aimbot.Enabled = v
				if not v then
					AimbotState.LockedPlayer = nil
				end
			end)
			dropdown(ab, "Aimbot Type", { "Sticky", "Dynamic", "Camera" }, Config.Aimbot.Type, function(v)
				Config.Aimbot.Type = v
			end)
			slider(ab, "Smoothness", 1, 30, Config.Aimbot.Smoothness, "", function(v)
				Config.Aimbot.Smoothness = v
			end)
			slider(ab, "Distance", 10, 1500, Config.Aimbot.Distance, " studs", function(v)
				Config.Aimbot.Distance = v
			end)

			local t, tb = section(left, "Targeting")
			t.Position = UDim2.fromOffset(0, 218)
			t.Size = UDim2.new(1, 0, 0, 280)
			dropdown(tb, "Targeting", { "Closest", "Lowest Health" }, Config.Aimbot.Targeting, function(v)
				Config.Aimbot.Targeting = v
			end)
			dropdown(tb, "Target Part", { "Head", "UpperTorso", "HumanoidRootPart", "LowerTorso" }, Config.Aimbot.Part, function(v)
				Config.Aimbot.Part = v
			end)
			toggle(tb, "Visible Check", Config.Aimbot.Checks.Visible, function(v)
				Config.Aimbot.Checks.Visible = v
			end)
			toggle(tb, "Immunity Check", Config.Aimbot.Checks.Immunity, function(v)
				Config.Aimbot.Checks.Immunity = v
			end)
			toggle(tb, "Skip Katana/Shield", Config.Aimbot.Checks.Katana, function(v)
				Config.Aimbot.Checks.Katana = v
				Config.Aimbot.Checks.Shield = v
			end)

			local f, fb = section(right, "FOV")
			f.Size = UDim2.new(1, 0, 0, 350)
			toggle(fb, "Show FOV", Config.FOV.Show, function(v) Config.FOV.Show = v end)
			toggle(fb, "Outline", Config.FOV.Outline, function(v) Config.FOV.Outline = v end)
			toggle(fb, "Fill", Config.FOV.Fill, function(v) Config.FOV.Fill = v end)
			slider(fb, "Radius", 1, 500, Config.FOV.Radius, " px", function(v) Config.FOV.Radius = v end)
			slider(fb, "Thickness", 1, 10, Config.FOV.Thickness, " px", function(v) Config.FOV.Thickness = v end)
			toggle(fb, "Animation", Config.FOV.Animation, function(v) Config.FOV.Animation = v end)
			slider(fb, "Rotation", 0, 360, Config.FOV.Rotation, "°", function(v) Config.FOV.Rotation = v end)
			slider(fb, "Speed", 1, 20, Config.FOV.Speed, " rps", function(v) Config.FOV.Speed = v end)

		elseif name == "Silent Aim" then
			cards.Size = UDim2.new(1, -6, 0, 410)
			local a, b = section(left, "Silent Aim Settings")
			a.Size = UDim2.new(1, 0, 0, 355)
			toggle(b, "Enable Silent Aim", Config.SilentAim.Enabled, function(v)
				Config.SilentAim.Enabled = v
				if not v and SA_FOVCircle then
					SA_FOVCircle.Visible = false
				end
			end)
			dropdown(b, "Target Part", { "Smart", "Head", "UpperTorso", "HumanoidRootPart" }, Config.SilentAim.Part, function(v)
				Config.SilentAim.Part = v
			end)
			slider(b, "Hit Chance", 0, 100, Config.SilentAim.HitChance, "%", function(v)
				Config.SilentAim.HitChance = v
			end)
			toggle(b, "Wall Check", Config.SilentAim.WallCheck, function(v)
				Config.SilentAim.WallCheck = v
			end)
			toggle(b, "Immunity Check", Config.SilentAim.ImmunityCheck, function(v)
				Config.SilentAim.ImmunityCheck = v
			end)
			toggle(b, "Sticky Target", Config.SilentAim.StickyTarget, function(v)
				Config.SilentAim.StickyTarget = v
			end)

			local f, fb = section(right, "Silent Aim FOV & Range")
			f.Size = UDim2.new(1, 0, 0, 210)
			toggle(fb, "Show SA FOV", Config.SilentAim.ShowFOV, function(v) Config.SilentAim.ShowFOV = v end)
			slider(fb, "FOV Radius", 10, 500, Config.SilentAim.FOV, " px", function(v) Config.SilentAim.FOV = v end)
			slider(fb, "Max Distance", 25, 1000, Config.SilentAim.MaxHitDistance, " studs", function(v) Config.SilentAim.MaxHitDistance = v end)


		elseif name == "Triggerbot" then
			cards.Size = UDim2.new(1, -6, 0, 260)
			local a, b = section(left, "Triggerbot")
			a.Size = UDim2.new(1, 0, 0, 210)
			toggle(b, "Enable Triggerbot", Config.Triggerbot.Enabled, function(v)
				Config.Triggerbot.Enabled = v
			end)
			slider(b, "Fire Interval", 5, 1000, math.floor(Config.Triggerbot.Interval * 1000), " ms", function(v)
				Config.Triggerbot.Interval = v / 1000
			end)
			label(b, "Fires only when the center ray is on a living enemy player.", 11, theme.muted).Size = UDim2.new(1, 0, 0, 40)

		elseif name == "Ragebot" then
			cards.Size = UDim2.new(1, -6, 0, 590)
			local a, b = section(left, "Ragebot")
			a.Size = UDim2.new(1, 0, 0, 550)
			toggle(b, "Enable Head Ragebot", Config.Ragebot.Enabled, function(v)
				setRagebot(v)
			end)
			toggle(b, "Immunity Check", Config.Ragebot.ImmunityCheck, function(v)
				Config.Ragebot.ImmunityCheck = v
			end)
			toggle(b, "FOV Filter", Config.Ragebot.FovCheck, function(v)
				Config.Ragebot.FovCheck = v
				if _rageFovCircle then
					_rageFovCircle.Visible = Config.Ragebot.Enabled and v and main.Visible
				end
			end)
			toggle(b, "Team Check", Config.Ragebot.TeamCheck, function(v)
				Config.Ragebot.TeamCheck = v
			end)
			slider(b, "Ragebot FOV", 10, 600, Config.Ragebot.Fov, " px", function(v)
				Config.Ragebot.Fov = v
				if _rageFovCircle then
					_rageFovCircle.Radius = v
				end
			end)

			local rCard, rb = section(right, "Head Hit Tuning & Range")
			rCard.Size = UDim2.new(1, 0, 0, 320)
			slider(rb, "Head Aim Offset (x10)", -10, 10, math.floor((Config.Ragebot.HeadOffsetY or 0.15) * 10 + 0.5), "", function(v)
				Config.Ragebot.HeadOffsetY = v / 10
			end)
			slider(rb, "Fire Interval (ms)", 10, 250, math.floor((Config.Ragebot.FireInterval or 0.04) * 1000 + 0.5), " ms", function(v)
				Config.Ragebot.FireInterval = math.max(0.01, v / 1000)
			end)
			slider(rb, "Max Distance", 50, 2000, Config.Ragebot.MaxDistance, " studs", function(v)
				Config.Ragebot.MaxDistance = v
			end)

		else
			cards.Size = UDim2.new(1, -6, 0, 190)
			local a, b = section(left, name)
			a.Size = UDim2.new(1, 0, 0, 130)
			label(b, name .. " configuration panel ready.", 11, theme.muted).Size = UDim2.new(1, 0, 0, 32)
		end
	end

	for i, n in ipairs(tabNames) do
		local b = make("TextButton", {
			Position = UDim2.fromOffset((i - 1) * 86 + 3, 3),
			Size = UDim2.fromOffset(82, 32),
			BackgroundColor3 = theme.panel,
			Text = n,
			TextColor3 = theme.muted,
			Font = Enum.Font.Gotham,
			TextSize = 10,
			AutoButtonColor = false,
		}, tabScroll)
		make("UICorner", { CornerRadius = UDim.new(0, 6) }, b)
		tabButtons[n] = b
		b.Activated:Connect(function()
			renderTab(n)
		end)
	end

	renderTab(activeTab)
end

local function buildConfigPage()
	clearContent()

	local scroll = make("ScrollingFrame", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		ScrollBarThickness = 4,
		ScrollBarImageColor3 = theme.line,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
	}, content)

	local left = make("Frame", {
		Size = UDim2.new(0.49, 0, 0, 430),
		BackgroundTransparency = 1,
	}, scroll)
	local right = make("Frame", {
		Position = UDim2.new(0.51, 0, 0, 0),
		Size = UDim2.new(0.49, 0, 0, 430),
		BackgroundTransparency = 1,
	}, scroll)

	local cCard, cb = section(left, "Config Create & Save")
	cCard.Size = UDim2.new(1, 0, 0, 385)

	local statusLbl = label(cb, "Status: Ready", 10, theme.muted)
	statusLbl.Size = UDim2.new(1, 0, 0, 24)
	local shareBox = make("TextBox", {Size=UDim2.new(1,0,0,58), BackgroundColor3=theme.field, Text="", PlaceholderText="Export JSON appears here; paste JSON here to import.", PlaceholderColor3=theme.muted, TextColor3=theme.text, Font=Enum.Font.Code, TextSize=9, TextWrapped=true, TextXAlignment=Enum.TextXAlignment.Left, TextYAlignment=Enum.TextYAlignment.Top, ClearTextOnFocus=false, MultiLine=true}, cb)
	make("UICorner", {CornerRadius=UDim.new(0,7)}, shareBox)
	local shareRow=row(cb,28)
	local exportBtn=make("TextButton",{Size=UDim2.new(0.49,0,1,0),BackgroundColor3=theme.field,Text="Export / Copy",TextColor3=theme.text,Font=Enum.Font.GothamSemibold,TextSize=10,AutoButtonColor=false},shareRow)
	local importBtn=make("TextButton",{Position=UDim2.new(0.51,0,0,0),Size=UDim2.new(0.49,0,1,0),BackgroundColor3=theme.accent,Text="Import JSON",TextColor3=Color3.new(0,0,0),Font=Enum.Font.GothamBold,TextSize=10,AutoButtonColor=false},shareRow)
	make("UICorner",{CornerRadius=UDim.new(0,7)},exportBtn); make("UICorner",{CornerRadius=UDim.new(0,7)},importBtn)
	exportBtn.Activated:Connect(function()
		local encoded=HttpService:JSONEncode(Config); shareBox.Text=encoded
		if setclipboard then pcall(setclipboard,encoded) end
		statusLbl.Text="Status: config exported"
	end)
	importBtn.Activated:Connect(function()
		local ok,decoded=pcall(HttpService.JSONDecode,HttpService,shareBox.Text)
		if not ok or type(decoded)~="table" then statusLbl.Text="Status: invalid JSON"; return end
		mergeTable(Config,decoded)
		setRagebot(Config.Ragebot.Enabled==true); setCosmeticsUnlock(Config.Cosmetics.UnlockAll==true)
		setWorldSkybox(Config.World.SkyboxEnabled==true); setWorldWeather(Config.World.WeatherEnabled==true)
		setWorldLighting(Config.World.LightingEnabled==true); setGraphicsOptimization(Config.World.GraphicsEnabled==true)
		if rebuildCurrentPage then rebuildCurrentPage() end
		statusLbl.Text="Status: config imported"
	end)

	local createRow = row(cb, 30)
	local nameBox = make("TextBox", {
		Position = UDim2.fromOffset(0, 0),
		Size = UDim2.new(0.65, -3, 1, 0),
		BackgroundColor3 = theme.field,
		Text = SelectedConfigName ~= "" and SelectedConfigName or "",
		PlaceholderText = "Config name...",
		PlaceholderColor3 = theme.muted,
		TextColor3 = theme.text,
		Font = Enum.Font.Gotham,
		TextSize = 11,
		ClearTextOnFocus = false,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, createRow)
	make("UICorner", { CornerRadius = UDim.new(0, 7) }, nameBox)
	make("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 6) }, nameBox)

	local createBtn = make("TextButton", {
		Position = UDim2.new(0.65, 3, 0, 0),
		Size = UDim2.new(0.35, -3, 1, 0),
		BackgroundColor3 = theme.accent,
		Text = "Create",
		TextColor3 = Color3.new(0, 0, 0),
		Font = Enum.Font.GothamBold,
		TextSize = 11,
		AutoButtonColor = false,
	}, createRow)
	make("UICorner", { CornerRadius = UDim.new(0, 7) }, createBtn)

	local saveBtn = make("TextButton", {
		Size = UDim2.new(1, 0, 0, 30),
		BackgroundColor3 = theme.field,
		Text = "Save Current Settings",
		TextColor3 = theme.text,
		Font = Enum.Font.GothamSemibold,
		TextSize = 11,
		AutoButtonColor = false,
	}, cb)
	make("UICorner", { CornerRadius = UDim.new(0, 7) }, saveBtn)

	local mCard, mb = section(right, "Saved Configs (Load / Delete)")
	mCard.Size = UDim2.new(1, 0, 0, 385)

	local savedList = listSavedConfigs()
	local cfgDropdown = dropdown(mb, "Select Config", savedList, SelectedConfigName, function(chosen)
		SelectedConfigName = chosen
		nameBox.Text = chosen
	end)

	local loadBtn = make("TextButton", {
		Size = UDim2.new(1, 0, 0, 30),
		BackgroundColor3 = theme.accent,
		Text = "Load & Enable Config",
		TextColor3 = Color3.new(0, 0, 0),
		Font = Enum.Font.GothamBold,
		TextSize = 11,
		AutoButtonColor = false,
	}, mb)
	make("UICorner", { CornerRadius = UDim.new(0, 7) }, loadBtn)

	local delBtn = make("TextButton", {
		Size = UDim2.new(1, 0, 0, 30),
		BackgroundColor3 = Color3.fromRGB(55, 20, 20),
		Text = "Delete Config",
		TextColor3 = theme.text,
		Font = Enum.Font.GothamBold,
		TextSize = 11,
		AutoButtonColor = false,
	}, mb)
	make("UICorner", { CornerRadius = UDim.new(0, 7) }, delBtn)

	local function refreshDropdown(preferred)
		local list = listSavedConfigs()
		local target = preferred or cfgDropdown.GetSelected() or SelectedConfigName
		cfgDropdown.SetOptions(list, target)
		SelectedConfigName = cfgDropdown.GetSelected() or ""
	end

	createBtn.Activated:Connect(function()
		local ok, msg = createConfigByName(nameBox.Text)
		statusLbl.Text = "Status: " .. msg
		if ok then
			refreshDropdown(sanitizeConfigName(nameBox.Text))
		end
	end)

	saveBtn.Activated:Connect(function()
		local targetName = nameBox.Text ~= "" and nameBox.Text or cfgDropdown.GetSelected() or "Default"
		local ok, msg = saveConfigByName(targetName)
		statusLbl.Text = "Status: " .. msg
		if ok then
			nameBox.Text = SelectedConfigName
			refreshDropdown(SelectedConfigName)
		end
	end)

	loadBtn.Activated:Connect(function()
		local targetName = cfgDropdown.GetSelected() or nameBox.Text
		local ok, msg = loadConfigByName(targetName)
		statusLbl.Text = "Status: " .. msg
		if ok then
			nameBox.Text = SelectedConfigName
			refreshDropdown(SelectedConfigName)
		end
	end)

	delBtn.Activated:Connect(function()
		local targetName = cfgDropdown.GetSelected() or nameBox.Text
		local ok, msg = deleteConfigByName(targetName)
		statusLbl.Text = "Status: " .. msg
		if ok then
			refreshDropdown(SelectedConfigName)
			nameBox.Text = SelectedConfigName
		end
	end)
end

local function buildSimplePage(name)
	clearContent()
	local scroll = make("ScrollingFrame", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		ScrollBarThickness = 4,
		ScrollBarImageColor3 = theme.line,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
	}, content)
	local pageHeight = (name == "World" and 600) or (name == "Cosmetics" and 560) or 360
	local l = make("Frame", {
		Size = UDim2.new(0.72, 0, 0, pageHeight),
		BackgroundTransparency = 1,
	}, scroll)
	local a, b = section(l, name)
	a.Size = UDim2.new(1, 0, 0, pageHeight - 35)

	if name == "ESP" then
		toggle(b, "Enable Player ESP", Config.ESP.Enabled, function(v)
			Config.ESP.Enabled = v
			if not v then for plr in pairs(ESPObjects) do removeESP(plr) end end
		end)
		label(b, "Enemy name, distance, health, weapon and immunity state.", 11, theme.muted).Size = UDim2.new(1, 0, 0, 48)
	elseif name == "World" then
		toggle(b, "Custom Skybox", Config.World.SkyboxEnabled, function(v) Config.World.SkyboxEnabled=v; setWorldSkybox(v) end)
		local skyRow = row(b, 48)
		local skyLabel = label(skyRow, "Skybox Asset ID", 11); skyLabel.Size = UDim2.new(1,0,0,16)
		local skyBox = make("TextBox", {Position=UDim2.fromOffset(0,18), Size=UDim2.new(1,0,0,28), BackgroundColor3=theme.field, Text=Config.World.SkyboxId, PlaceholderText="Roblox image asset ID", TextColor3=theme.text, PlaceholderColor3=theme.muted, Font=Enum.Font.Gotham, TextSize=11, ClearTextOnFocus=false}, skyRow)
		make("UICorner", {CornerRadius=UDim.new(0,7)}, skyBox)
		skyBox.FocusLost:Connect(function() Config.World.SkyboxId=skyBox.Text; if Config.World.SkyboxEnabled then setWorldSkybox(true) end end)
		toggle(b, "Local Weather / Atmosphere", Config.World.WeatherEnabled, function(v) Config.World.WeatherEnabled=v; setWorldWeather(v) end)
		dropdown(b, "Weather Preset", {"Clear","Heavy Rain","Fog"}, Config.World.Weather, function(v) Config.World.Weather=v; if Config.World.WeatherEnabled then setWorldWeather(true) end end)
		toggle(b, "Custom Lighting", Config.World.LightingEnabled, function(v) Config.World.LightingEnabled=v; setWorldLighting(v) end)
		slider(b, "Clock Time", 0, 24, Config.World.ClockTime, "", function(v) Config.World.ClockTime=v; if Config.World.LightingEnabled then setWorldLighting(true) end end)
		slider(b, "Brightness", 0, 10, Config.World.Brightness, "", function(v) Config.World.Brightness=v; if Config.World.LightingEnabled then setWorldLighting(true) end end)
		toggle(b, "Graphics Optimization", Config.World.GraphicsEnabled, function(v) Config.World.GraphicsEnabled=v; setGraphicsOptimization(v) end)
	elseif name == "Cosmetics" then
		toggle(b, "Unlock All Cosmetics", Config.Cosmetics.UnlockAll, function(v) setCosmeticsUnlock(v) end)
		local loadRow = row(b, 28)
		local loadCos = make("TextButton", {Size=UDim2.new(1,0,1,0), BackgroundColor3=theme.field, Text="Load Cosmetic Catalog", TextColor3=theme.text, Font=Enum.Font.GothamSemibold, TextSize=11, AutoButtonColor=false}, loadRow)
		make("UICorner", {CornerRadius=UDim.new(0,7)}, loadCos)
		local status = label(b, "Load the catalog before selecting a skin, wrap or charm.", 10, theme.muted); status.Size=UDim2.new(1,0,0,28)
		local weaponDrop = dropdown(b, "Weapon", {"Assault Rifle","Shotgun","Sniper","Handgun"}, Config.Cosmetics.SelectedWeapon or "Assault Rifle", function(v) Config.Cosmetics.SelectedWeapon=v end)
		local skinDrop = dropdown(b, "Skin", {"None"}, "None", function(v) Config.Cosmetics.SelectedSkin=v end)
		local wrapDrop = dropdown(b, "Wrap", {"None"}, "None", function(v) Config.Cosmetics.SelectedWrap=v end)
		local charmDrop = dropdown(b, "Charm", {"None"}, "None", function(v) Config.Cosmetics.SelectedCharm=v end)
		local function cosmeticOptions(slot)
			local out={"None"}
			if Cos_State.Lib and type(Cos_State.Lib.Cosmetics)=="table" then
				for nm,item in pairs(Cos_State.Lib.Cosmetics) do if type(item)=="table" and item.Type==slot then table.insert(out,nm) end end
			end
			table.sort(out); return out
		end
		loadCos.Activated:Connect(function()
			task.spawn(function()
				if not Cos_InitModules() then status.Text="Status: cosmetic modules unavailable"; return end
				local weapons={}; local inv=Cos_GetData("WeaponInventory")
				if type(inv)=="table" then for _,w in pairs(inv) do if w.Name then table.insert(weapons,w.Name) end end end
				table.sort(weapons)
				if #weapons>0 then weaponDrop.SetOptions(weapons,Config.Cosmetics.SelectedWeapon or weapons[1]) end
				skinDrop.SetOptions(cosmeticOptions("Skin"),Config.Cosmetics.SelectedSkin)
				wrapDrop.SetOptions(cosmeticOptions("Wrap"),Config.Cosmetics.SelectedWrap)
				charmDrop.SetOptions(cosmeticOptions("Charm"),Config.Cosmetics.SelectedCharm)
				status.Text="Status: catalog loaded"
			end)
		end)
		local applyRow=row(b,28)
		local applyCos=make("TextButton",{Size=UDim2.new(1,0,1,0),BackgroundColor3=theme.accent,Text="Apply Skin / Wrap / Charm",TextColor3=Color3.new(0,0,0),Font=Enum.Font.GothamBold,TextSize=11,AutoButtonColor=false},applyRow)
		make("UICorner",{CornerRadius=UDim.new(0,7)},applyCos)
		applyCos.Activated:Connect(function()
			if not Cos_InitModules() then status.Text="Status: cosmetic modules unavailable"; return end
			local weapon=weaponDrop.GetSelected()
			for slot,value in pairs({Skin=skinDrop.GetSelected(),Wrap=wrapDrop.GetSelected(),Charm=charmDrop.GetSelected()}) do
				Cos_Equip(weapon,slot,(value and value~="None") and value or nil)
			end
			status.Text="Status: applied locally to "..tostring(weapon)
		end)
		label(b, "Uses the local Rivals cosmetic catalog. Choices are stored in the script's cosmetic save file.", 10, theme.muted).Size=UDim2.new(1,0,0,36)
	elseif name == "Settings" then
		slider(b, "UI Scale", 35, 120, Config.UI.ScalePercent or 52, "%", function(v)
			Config.UI.ScalePercent = v
			applyUISizeAndScale()
		end)

		local presetRow = row(b, 26)
		local presets = {
			{ txt = "50%", pct = 50 },
			{ txt = "75%", pct = 75 },
			{ txt = "100%", pct = 100 },
		}
		for idx, p in ipairs(presets) do
			local btn = make("TextButton", {
				Position = UDim2.new((idx - 1) / 3, (idx - 1) * 2, 0, 0),
				Size = UDim2.new(1 / 3, -2, 1, 0),
				BackgroundColor3 = theme.field,
				Text = p.txt,
				TextColor3 = theme.text,
				Font = Enum.Font.GothamBold,
				TextSize = 10,
				AutoButtonColor = false,
			}, presetRow)
			make("UICorner", { CornerRadius = UDim.new(0, 6) }, btn)
			btn.Activated:Connect(function()
				Config.UI.ScalePercent = p.pct
				applyUISizeAndScale()
				rebuildCurrentPage()
			end)
		end

		dropdown(b, "Mobile Toggle Position", { "BottomRight", "BottomLeft", "TopRight", "TopLeft", "Hidden" }, Config.UI.MobileButtonPos, function(v)
			applyMobileTogglePosition(v)
		end)

		local unloadBtn = make("TextButton", {
			Size = UDim2.new(1, 0, 0, 30),
			BackgroundColor3 = Color3.fromRGB(140, 28, 28),
			Text = "Unload Script",
			TextColor3 = Color3.new(1, 1, 1),
			Font = Enum.Font.GothamBold,
			TextSize = 11,
			AutoButtonColor = false,
		}, b)
		make("UICorner", { CornerRadius = UDim.new(0, 7) }, unloadBtn)

		unloadBtn.Activated:Connect(function()
			if type(env.CRUX_Cleanup) == "function" then
				env.CRUX_Cleanup()
			end
		end)
	else
		label(b, name .. " settings", 11, theme.muted).Size = UDim2.new(1, 0, 0, 28)
	end
end

rebuildCurrentPage = function()
	if activePage == "Combat" then
		buildCombat()
	elseif activePage == "Config" then
		buildConfigPage()
	else
		buildSimplePage(activePage)
	end
end

local pagesNames = { "Combat", "ESP", "World", "Cosmetics", "Config", "Settings" }
for i, n in ipairs(pagesNames) do
	local b = make("TextButton", {
		Size = UDim2.new(1, -6, 0, 34),
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
		Text = n,
		TextColor3 = theme.muted,
		Font = Enum.Font.GothamSemibold,
		TextSize = 10,
		AutoButtonColor = false,
	}, nav)
	make("UICorner", { CornerRadius = UDim.new(0, 7) }, b)
	b.Activated:Connect(function()
		activePage = n
		pageTitle.Text = n
		for _, x in ipairs(nav:GetChildren()) do
			if x:IsA("TextButton") then
				x.TextColor3 = (x == b) and theme.text or theme.muted
				x.BackgroundColor3 = (x == b) and Color3.fromRGB(25, 25, 25) or Color3.fromRGB(0, 0, 0)
			end
		end
		rebuildCurrentPage()
	end)
	if i == 1 then
		b.TextColor3 = theme.text
		b.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
	end
end

buildCombat()

-- Drag window by header
local dragging, dragStart, startPos, dragInput = false, nil, nil, nil
header.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragInput = i
		dragStart = i.Position
		startPos = main.Position
	end
end)
trackConn(UserInputService.InputChanged:Connect(function(i)
	if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or (i.UserInputType == Enum.UserInputType.Touch and i == dragInput)) then
		local d = i.Position - dragStart
		main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
	end
end))
trackConn(UserInputService.InputEnded:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 or (i.UserInputType == Enum.UserInputType.Touch and i == dragInput) then
		dragging = false
		dragInput = nil
	end
end))
trackConn(UserInputService.InputBegan:Connect(function(i, gp)
	if not gp and i.KeyCode == Enum.KeyCode.RightShift then
		main.Visible = not main.Visible
	end
end))

-- ============================================================================
-- 9. FOV RING & RENDER LOOP
-- ============================================================================
local fovRing = make("Frame", {
	Name = "CRUX_FOV",
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(Config.FOV.Radius * 2, Config.FOV.Radius * 2),
	BackgroundColor3 = Color3.fromRGB(245, 245, 245),
	BackgroundTransparency = Config.FOV.Fill and 0.9 or 1,
	Visible = Config.FOV.Show,
	ZIndex = 5,
}, gui)
make("UICorner", { CornerRadius = UDim.new(1, 0) }, fovRing)
local fovStroke = make("UIStroke", {
	Color = Color3.fromRGB(235, 235, 235),
	Thickness = Config.FOV.Thickness,
	Transparency = Config.FOV.Outline and 0 or 0.35,
}, fovRing)

trackConn(RunService.RenderStepped:Connect(function(dt)
	Camera = Workspace.CurrentCamera
	if not Camera or not gui.Parent then
		return
	end

	if fovRing and fovRing.Parent then
		fovRing.Visible = Config.FOV.Show and main.Visible
		fovRing.Size = UDim2.fromOffset(Config.FOV.Radius * 2, Config.FOV.Radius * 2)
		fovRing.BackgroundTransparency = Config.FOV.Fill and 0.9 or 1
		if Config.FOV.Animation then
			Config.FOV.Rotation = (Config.FOV.Rotation + dt * (Config.FOV.Speed or 1) * 60) % 360
		end
		fovRing.Rotation = Config.FOV.Rotation
		if fovStroke then
			fovStroke.Thickness = Config.FOV.Thickness
			fovStroke.Transparency = Config.FOV.Outline and 0 or 0.35
		end
	end

	if _rageFovCircle then
		local vp = Camera.ViewportSize
		_rageFovCircle.Position = Vector2.new(vp.X / 2, vp.Y / 2)
		_rageFovCircle.Radius = Config.Ragebot.Fov or 360
		_rageFovCircle.Visible = Config.Ragebot.Enabled and Config.Ragebot.FovCheck and main.Visible
	end

	if SA_FOVCircle then
		local vp = Camera.ViewportSize
		SA_FOVCircle.Position = Vector2.new(vp.X * 0.5, vp.Y * 0.5)
		SA_FOVCircle.Radius = Config.SilentAim.FOV
		SA_FOVCircle.Visible = Config.SilentAim.Enabled and Config.SilentAim.ShowFOV and main.Visible
		SA_FOVCircle.Color = env.__SA_Lock and Color3.fromRGB(255, 0, 0) or Color3.fromRGB(125, 125, 140)
	end

	pcall(triggerbotStep)

	if Config.Aimbot.Enabled and main.Parent then
		local targetPart = findAimbotTarget()
		if targetPart and targetPart.Parent then
			local goal = CFrame.lookAt(Camera.CFrame.Position, targetPart.Position)
			local alpha = math.clamp(dt * (Config.Aimbot.Smoothness or 12), 0, 1)
			Camera.CFrame = Camera.CFrame:Lerp(goal, alpha)
		end
	end

	SA_State.TickAcc += dt
	if SA_State.TickAcc >= 0.016 then
		SA_State.TickAcc = 0
		if Config.SilentAim.Enabled then
			SA_AcquireTarget(false)
		else
			env.__SA_Lock = false
		end
	end

	SA_State.EspAcc += dt
	if SA_State.EspAcc >= 0.15 then
		SA_State.EspAcc = 0
		if Config.ESP.Enabled then
			pcall(updateESP)
		end
	end
end))

env.CRUX_Cleanup = function()
	Config.Aimbot.Enabled = false
	Config.SilentAim.Enabled = false
	Config.Triggerbot.Enabled = false
	setRagebot(false)
	setCosmeticsUnlock(false)
	setWorldSkybox(false)
	setWorldWeather(false)
	setWorldLighting(false)
	setGraphicsOptimization(false)

	pcall(function() RunService:UnbindFromRenderStep("crux_ragebot_aim") end)

	if GunModule and OriginalGunStartShooting and GunModule.StartShooting ~= OriginalGunStartShooting then
		GunModule.StartShooting = OriginalGunStartShooting
	end

	for _, c in ipairs(Connections) do
		pcall(function() c:Disconnect() end)
	end
	table.clear(Connections)

	if _rageFovCircle then
		pcall(function() _rageFovCircle:Remove() end)
	end
	if SA_FOVCircle then
		pcall(function() SA_FOVCircle:Remove() end)
	end
	for plr in pairs(ESPObjects) do
		removeESP(plr)
	end
	if ESPFolder then
		pcall(function() ESPFolder:Destroy() end)
	end
	if gui then
		pcall(function() gui:Destroy() end)
	end
	env.CRUX_Cleanup = nil
end
