-- CRUX Integrated Script (UI + Toggleable Aimbot + Silent Aim + Fastshot + Ragebot)

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CollectionService = game:GetService("CollectionService")
local TweenService = game:GetService("TweenService")
local VirtualInputManager = game:GetService("VirtualInputManager")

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

local old = playerGui:FindFirstChild("CRUX")
if old then
	old:Destroy()
end

local Config = {
	Aimbot = {
		Enabled = false,
		Type = "Sticky",
		Delay = 0,
		Distance = 1000,
		Targeting = "Closest",
		Part = "Head",
		Checks = { Katana = true, Shield = true, Visible = true },
		Rules = "Not Reloading",
		Smoothness = 12,
	},
	SilentAim = {
		Enabled = false,
		Part = "Smart",
		FOV = 180,
		HitChance = 100,
		WallCheck = true,
		StickyTarget = true,
		MaxHitDistance = 350,
		MaxAngle = 30,
		Prediction = 0.06,
		ShowFOV = true,
		ESP = false,
	},
	Fastshot = {
		Enabled = false,
		Applied = false,
	},
	Ragebot = {
		Enabled = false,
		Mode = "Teleport",
		TargetMode = "Closest",
		AutoSwitch = true,
		Hyper = false,
		UseManipulation = false,
		AutoSwapSecondary = true,
		AutoReloadPrimary = true,
		PrimarySlot = 1,
		SecondarySlot = 2,
		ShootDelay = 0,
		AcSpd = 0.05,
		TeleportDelay = 0.04,
		StrafeSpeed = 5,
		OrbitDist = 3,
		OrbitHeight = 2,
		UndergroundDepth = 6,
		RandomMovement = false,
		RandomOffsetRange = 3,
		RandomHeightRange = 2,
		RandomRefresh = 0.08,
		AntiAim = false,
		DirBack = true,
		DirFront = false,
		DirLeft = true,
		DirRight = true,
		DirUp = false,
		DirDown = false,
		VoidHideTime = 0.1,
		VoidShootTime = 0.05,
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
		UnlockAllPreview = false,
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

-- ============================================================================
-- SHARED GAME HELPERS (Rivals / General)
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
	LastAcquiredAt = 0,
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

	-- Keep sticky target if valid
	if Config.Aimbot.Type == "Sticky" and AimbotState.LockedPlayer then
		local lpChar = AimbotState.LockedPlayer.Character
		if isEnemyPlayer(AimbotState.LockedPlayer) and isAliveCharacter(lpChar) then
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
			if isAliveCharacter(char) then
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
-- 2. SILENT AIM MODULE (From 에임봇.txt / Silent-Aim-(open-source).txt)
-- ============================================================================
local SA_State = {
	Cached = {},
	LastCache = 0,
	LastTarget = nil,
	LastPart = nil,
	LastScan = 0,
	TickAcc = 0,
	EspAcc = 0,
	CurrentTargetPlayer = nil,
	CurrentTargetPart = nil,
	CurrentTargetLostAt = 0,
	LockGrace = 0.18,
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

	local now = os.clock()
	if not forceFresh and SA_State.LastPart and SA_State.LastPart.Parent and Config.SilentAim.StickyTarget then
		local screenDistance, worldDistance = SA_GetPartMetrics(SA_State.LastPart)
		if screenDistance and worldDistance <= Config.SilentAim.MaxHitDistance and screenDistance <= Config.SilentAim.FOV * 1.2 then
			if SA_State.LastTarget then
				env.__SA_Shot = { Pos = SA_State.LastTarget, T = tick() }
				env.__SA_Lock = true
				return SA_State.LastTarget, SA_State.LastPart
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

-- Hook Gun.StartShooting (from 에임봇.txt)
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

-- Hook Fighter Remotes (from Silent-Aim-(open-source).txt)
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
-- 3. FASTSHOT MODULE (From fastshot.txt, Toggleable ON/OFF)
-- ============================================================================
local FastshotBackups = {}

local function setFastshot(enabled)
	Config.Fastshot.Enabled = enabled
	if game.GameId ~= 6035872082 then
		return
	end

	local okLib, itemLib = pcall(function()
		return require(ReplicatedStorage:WaitForChild("Modules"):WaitForChild("ItemLibrary"))
	end)
	if not okLib or not itemLib or type(itemLib.Items) ~= "table" then
		return
	end

	local gunExceptions = {
		["Sniper"] = false,
		["Crossbow"] = false,
		["Bow"] = false,
		["RPG"] = false,
	}

	local gunFields = { "ShootSpread", "ShootAccuracy", "ShootRecoil", "ShootCooldown", "ShootBurstCooldown" }
	local meleeFields = { "AttackCooldown", "SwingCooldown", "MeleeCooldown", "Cooldown", "RecoveryTime", "ResetTime" }

	if enabled then
		for name, data in pairs(itemLib.Items) do
			if typeof(data) == "table" then
				if not FastshotBackups[name] then
					FastshotBackups[name] = {}
				end
				if not gunExceptions[name] then
					for _, key in ipairs(gunFields) do
						if data[key] ~= nil then
							if FastshotBackups[name][key] == nil then
								FastshotBackups[name][key] = data[key]
							end
							if key == "ShootCooldown" or key == "ShootBurstCooldown" then
								data[key] = 0.001
							else
								data[key] = 0
							end
						end
					end
				end
				for _, key in ipairs(meleeFields) do
					if data[key] ~= nil then
						if FastshotBackups[name][key] == nil then
							FastshotBackups[name][key] = data[key]
						end
						data[key] = 0.001
					end
				end
			end
		end
		Config.Fastshot.Applied = true
	else
		for name, saved in pairs(FastshotBackups) do
			local data = itemLib.Items[name]
			if typeof(data) == "table" and type(saved) == "table" then
				for key, origVal in pairs(saved) do
					data[key] = origVal
				end
			end
		end
		Config.Fastshot.Applied = false
	end
end

-- ============================================================================
-- 4. RAGEBOT MODULE (From Ragebot.txt, Toggleable ON/OFF)
-- ============================================================================
local _s = {
	rbActive = false,
	rbTarget = nil,
	rbConn = nil,
	rbACThread = nil,
	rbVoidHbConn = nil,
	rbVoidThread = nil,
	rbVoidTargetCF = nil,
	rbNextTeleportAt = 0,
	rbAmmoActionAt = 0,
	rbRandPos = nil,
	rbRandT = 0,
	rbLastFakePos = nil,
	csyncCF = nil,
	csyncLV = nil,
	csyncAV = nil,
	csyncLocalCF = nil,
	csyncLocalLV = nil,
	csyncLocalAV = nil,
	csyncConn = nil,
	csyncWarmRoot = nil,
	csyncWarmFrames = 0,
	csyncReadyAt = 0,
	csyncIdleT = 0,
	noclipConn = nil,
}

local _rbGen = 0
local _rbDuelMod = nil
local _rbInMatchT = 0
local _rbInMatch = false
local _rbDSTgt = nil
local _rbTgtT = 0
local _TAU = math.pi * 2
local _RND_LO, _RND_HI, _RND_DLO, _RND_DHI = -2147483646, 2147483646, -1147483646, 1147483646

local _slotKey = {
	[1] = Enum.KeyCode.One,
	[2] = Enum.KeyCode.Two,
	[3] = Enum.KeyCode.Three,
	[4] = Enum.KeyCode.Four,
}

local function RB_IsUnloaded()
	return not LocalPlayer or not LocalPlayer.Parent
end

local function RB_PressKey(kc)
	pcall(function()
		VirtualInputManager:SendKeyEvent(true, kc, false, game)
		task.wait(0.03)
		VirtualInputManager:SendKeyEvent(false, kc, false, game)
	end)
end

local function RB_GetFighter()
	if not FighterController then
		return nil
	end
	if FighterController.LocalFighter then
		return FighterController.LocalFighter
	end
	if FighterController.GetFighter then
		local ok, f = pcall(FighterController.GetFighter, FighterController, LocalPlayer)
		if ok then
			return f
		end
	end
	return nil
end

local function RB_GetBestTarget()
	local lc = LocalPlayer.Character
	local lhrp = lc and lc:FindFirstChild("HumanoidRootPart")
	if not lhrp then
		return nil
	end
	local lpos = lhrp.Position
	local best, bestV = nil, math.huge
	local useHP = Config.Ragebot.TargetMode == "Lowest Health"

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr == LocalPlayer or not isEnemyPlayer(plr) or isDangerousWeapon(plr) then
			continue
		end
		local c = plr.Character
		if not isAliveCharacter(c) then
			continue
		end
		local hrp = c:FindFirstChild("HumanoidRootPart")
		local hum = getHumanoid(c)
		if not hrp or not hum or hum.Health <= 0 then
			continue
		end
		local val = useHP and hum.Health or (hrp.Position - lpos).Magnitude
		if val < bestV then
			bestV = val
			best = plr
		end
	end
	return best
end

local function RB_HasValidTarget()
	return _s.rbTarget ~= nil and _s.rbTarget.Parent ~= nil and isAliveCharacter(_s.rbTarget.Character)
end

local function RB_ShouldShoot()
	return RB_HasValidTarget() and not isDangerousWeapon(_s.rbTarget)
end

local function RB_StopAutoClick()
	_s.rbACThread = nil
end

local function RB_HandleAmmo()
	local fighter = RB_GetFighter()
	local item = fighter and fighter.EquippedItem
	if not fighter or not item or not item.Get or not fighter.Get then
		return false
	end
	local ammo = item:Get("Ammo") or 0
	local slot = item:Get("Slot") or 1
	if fighter:Get("Reloading") then
		return true
	end
	if ammo > 0 then
		return false
	end
	local now = tick()
	if now < _s.rbAmmoActionAt then
		return true
	end
	local ps = Config.Ragebot.PrimarySlot or 1
	local ss = Config.Ragebot.SecondarySlot or 2
	if slot == ps and Config.Ragebot.AutoSwapSecondary then
		_s.rbAmmoActionAt = now + 0.45
		RB_PressKey(_slotKey[ss] or Enum.KeyCode.Two)
		return true
	end
	if slot == ss and Config.Ragebot.AutoReloadPrimary then
		_s.rbAmmoActionAt = now + 0.6
		RB_PressKey(_slotKey[ps] or Enum.KeyCode.One)
		task.delay(0.18, function()
			if not _s.rbActive or RB_IsUnloaded() then
				return
			end
			local f2 = RB_GetFighter()
			local i2 = f2 and f2.EquippedItem
			if not f2 or not i2 then
				return
			end
			if (i2:Get("Slot") or 1) == ps and (i2:Get("Ammo") or 0) <= 0 and not f2:Get("Reloading") then
				RB_PressKey(Enum.KeyCode.R)
			end
		end)
		return true
	end
	if slot == ps and Config.Ragebot.AutoReloadPrimary then
		_s.rbAmmoActionAt = now + 0.5
		RB_PressKey(Enum.KeyCode.R)
		return true
	end
	return true
end

local function RB_DoFire(thead)
	Camera = Workspace.CurrentCamera or Camera
	local f = RB_GetFighter()
	local i = f and f.EquippedItem
	if i and i.UseItem then
		pcall(function() i:UseItem() end)
	elseif f and f.UseItem then
		pcall(function() f:UseItem() end)
	end
end

local function RB_StartAmmoLoop()
	if _s.rbACThread then
		return
	end
	_s.rbACThread = task.spawn(function()
		while _s.rbActive and Config.Ragebot.Enabled and not RB_IsUnloaded() do
			if not RB_HandleAmmo() and RB_ShouldShoot() and not Config.Ragebot.Hyper then
				local tc = _s.rbTarget.Character
				local thead = tc and (tc:FindFirstChild("Head") or tc:FindFirstChild("HumanoidRootPart"))
				if thead then
					if Config.Ragebot.ShootDelay > 0 then
						task.wait(Config.Ragebot.ShootDelay)
					end
					RB_DoFire(thead)
				end
			end
			task.wait(math.max(0.01, Config.Ragebot.AcSpd))
		end
		_s.rbACThread = nil
	end)
end

local function RB_InMatch()
	local now = tick()
	if now - _rbInMatchT < 1 then
		return _rbInMatch
	end
	_rbInMatchT = now
	if not _rbDuelMod then
		local ps = LocalPlayer:FindFirstChild("PlayerScripts")
		local ct = ps and ps:FindFirstChild("Controllers")
		local dc = ct and ct:FindFirstChild("DuelController")
		if dc then
			local ok, m = pcall(require, dc)
			if ok and m then
				_rbDuelMod = m
			end
		end
	end
	if _rbDuelMod and _rbDuelMod.GetDuel then
		local ok, duel = pcall(_rbDuelMod.GetDuel, _rbDuelMod, LocalPlayer)
		_rbInMatch = ok and duel ~= nil
	else
		_rbInMatch = isAliveCharacter(LocalPlayer.Character)
	end
	return _rbInMatch
end

local function _rand(mi, ma, dmi, dma)
	local r = math.random(mi, ma)
	while r >= dmi and r <= dma do
		r = math.random(mi, ma)
	end
	return r
end

local function _fakev()
	return Vector3.new(
		_rand(_RND_LO, _RND_HI, _RND_DLO, _RND_DHI),
		_rand(_RND_LO, _RND_HI, _RND_DLO, _RND_DHI),
		_rand(_RND_LO, _RND_HI, _RND_DLO, _RND_DHI)
	)
end

local function _sliding(h)
	return h:FindFirstChildOfClass("BodyVelocity") ~= nil
end

local function EnableNoclip()
	if _s.noclipConn then
		return
	end
	_s.noclipConn = RunService.Stepped:Connect(function()
		local lc = LocalPlayer.Character
		if not lc then
			return
		end
		for _, p in ipairs(lc:GetDescendants()) do
			if p:IsA("BasePart") then
				p.CanCollide = false
			end
		end
	end)
end

local function StopCsync()
	pcall(function() RunService:UnbindFromRenderStep("sh_csync") end)
	if _s.csyncConn then
		_s.csyncConn:Disconnect()
		_s.csyncConn = nil
	end
	_s.csyncCF = nil; _s.csyncLV = nil; _s.csyncAV = nil
	_s.csyncLocalCF = nil; _s.csyncLocalLV = nil; _s.csyncLocalAV = nil
	_s.csyncWarmRoot = nil; _s.csyncWarmFrames = 0
	_s.csyncReadyAt = 0; _s.csyncIdleT = 0
end

local function StartCsync()
	StopCsync()
	_s.csyncReadyAt = tick() + 0.2

	_s.csyncConn = RunService.Heartbeat:Connect(function()
		if not _s.csyncCF and not _s.rbActive then
			_s.csyncIdleT += 1
			if _s.csyncIdleT >= 30 then
				StopCsync()
				return
			end
		else
			_s.csyncIdleT = 0
		end

		local c = LocalPlayer.Character
		local h = c and c:FindFirstChild("HumanoidRootPart")
		if not h then
			return
		end

		if h ~= _s.csyncWarmRoot then
			_s.csyncWarmRoot = h
			_s.csyncWarmFrames = 0
			_s.csyncReadyAt = tick() + 0.25
		else
			_s.csyncWarmFrames += 1
		end

		_s.csyncLocalCF = h.CFrame
		_s.csyncLocalLV = h.AssemblyLinearVelocity
		_s.csyncLocalAV = h.AssemblyAngularVelocity

		local cf = _s.csyncCF
		if not cf or _s.csyncWarmFrames < 3 or tick() < _s.csyncReadyAt then
			return
		end

		if _sliding(h) then
			local q = cf.Position
			h.CFrame = CFrame.new(q.X, q.Y, q.Z) * _s.csyncLocalCF.Rotation
			h.AssemblyAngularVelocity = _s.csyncAV or _fakev()
		else
			h.CFrame = cf
			h.AssemblyLinearVelocity = _s.csyncLV or _fakev()
			h.AssemblyAngularVelocity = _s.csyncAV or _fakev()
		end
	end)

	RunService:BindToRenderStep("sh_csync", Enum.RenderPriority.First.Value, function()
		local cf = _s.csyncLocalCF
		if not cf then
			return
		end
		local c = LocalPlayer.Character
		local h = c and c:FindFirstChild("HumanoidRootPart")
		if not h then
			return
		end
		h.CFrame = cf
		h.AssemblyLinearVelocity = _s.csyncLocalLV or Vector3.zero
		h.AssemblyAngularVelocity = _s.csyncLocalAV or Vector3.zero
	end)
end

local _voidSavedCF, _voidSavedLV, _voidSavedAV

local function DisableVoidCsync()
	if _s.rbVoidHbConn then
		_s.rbVoidHbConn:Disconnect()
		_s.rbVoidHbConn = nil
	end
	pcall(function() RunService:UnbindFromRenderStep("sh_rbvoid") end)
	_s.rbVoidTargetCF = nil
	_s.rbVoidThread = nil
	_voidSavedCF = nil; _voidSavedLV = nil; _voidSavedAV = nil
end

local function EnableVoidCsync()
	if _s.rbVoidHbConn then
		return
	end
	_s.rbVoidHbConn = RunService.Heartbeat:Connect(function()
		pcall(function()
			local lc = LocalPlayer.Character
			local h = lc and lc:FindFirstChild("HumanoidRootPart")
			if not h then
				return
			end
			_voidSavedCF = h.CFrame
			_voidSavedLV = h.AssemblyLinearVelocity
			_voidSavedAV = h.AssemblyAngularVelocity
			local tcf = _s.rbVoidTargetCF
			if tcf then
				h.CFrame = tcf
				h.AssemblyLinearVelocity = Vector3.zero
				h.AssemblyAngularVelocity = Vector3.zero
			elseif _sliding(h) then
				local p = _voidSavedCF.Position
				h.CFrame = CFrame.new(p.X + _fakev().X, p.Y + _fakev().Y, p.Z + _fakev().Z) * _voidSavedCF.Rotation
				h.AssemblyAngularVelocity = _fakev()
			else
				h.CFrame = CFrame.new(_fakev()) * CFrame.Angles(math.pi, math.pi, math.pi)
				h.AssemblyLinearVelocity = _fakev()
				h.AssemblyAngularVelocity = _fakev()
			end
		end)
	end)
	RunService:BindToRenderStep("sh_rbvoid", Enum.RenderPriority.First.Value, function()
		if not _voidSavedCF then
			return
		end
		pcall(function()
			local lc = LocalPlayer.Character
			local h = lc and lc:FindFirstChild("HumanoidRootPart")
			if not h then
				return
			end
			h.CFrame = _voidSavedCF
			h.AssemblyLinearVelocity = _voidSavedLV
			h.AssemblyAngularVelocity = _voidSavedAV
		end)
	end)
end

local function RB_StartVoidLoop(myGen)
	if _s.rbVoidThread then
		return
	end
	EnableVoidCsync()
	_s.rbVoidThread = task.spawn(function()
		local rb = Config.Ragebot
		while _s.rbActive and rb.Enabled and _rbGen == myGen and not RB_IsUnloaded() do
			if not RB_HasValidTarget() then
				_s.rbVoidTargetCF = nil
				task.wait(0.05)
				continue
			end
			_s.rbVoidTargetCF = nil
			if rb.VoidHideTime > 0 then
				task.wait(rb.VoidHideTime)
			end
			if not _s.rbActive or not rb.Enabled or _rbGen ~= myGen then
				break
			end
			local tgt = _s.rbTarget
			if tgt and isAliveCharacter(tgt.Character) then
				local tc = tgt.Character
				local tr = tc and tc:FindFirstChild("HumanoidRootPart")
				local thead = tc and (tc:FindFirstChild("Head") or tr)
				if tr and thead then
					local shootCF = CFrame.new(thead.Position)
					_s.rbVoidTargetCF = shootCF
					_s.csyncCF = shootCF
					if rb.VoidShootTime > 0 then
						task.wait(rb.VoidShootTime)
					end
					if not isDangerousWeapon(tgt) and RB_HasValidTarget() then
						RB_DoFire(thead)
					end
					_s.csyncCF = nil
				end
			end
		end
		_s.rbVoidThread = nil
		if _rbGen == myGen then
			DisableVoidCsync()
		end
	end)
end

local function RB_UGPos(thead, tr)
	local d = math.clamp(Config.Ragebot.UndergroundDepth or 6, 3, 8)
	local r = math.clamp(Config.Ragebot.OrbitDist or 3, 1.25, 4)
	return thead.Position - tr.CFrame.LookVector * r + Vector3.new(0, -d, 0)
end

local function RB_GetDirs(tr)
	local t = {}
	local lv = tr.CFrame.LookVector
	local rv = tr.CFrame.RightVector
	if Config.Ragebot.DirBack then t[#t + 1] = -lv end
	if Config.Ragebot.DirFront then t[#t + 1] = lv end
	if Config.Ragebot.DirLeft then t[#t + 1] = -rv end
	if Config.Ragebot.DirRight then t[#t + 1] = rv end
	if #t == 0 then
		t[1] = -lv; t[2] = rv; t[3] = -rv
	end
	return t
end

local function RB_PickOffset(tr, thead)
	local ds = RB_GetDirs(tr)
	local d = ds[math.random(1, #ds)]
	local r = math.clamp(Config.Ragebot.OrbitDist or 3, 1.25, 5)
	local h = math.clamp(Config.Ragebot.OrbitHeight or 2, -2, 6)
	local pos = thead.Position + d * r + Vector3.new(0, h, 0)
	if Config.Ragebot.DirUp and math.random() < 0.2 then
		pos += Vector3.new(0, math.max(1, h), 0)
	elseif Config.Ragebot.DirDown and math.random() < 0.15 then
		pos += Vector3.new(0, -math.clamp(Config.Ragebot.UndergroundDepth or 2, 1, 3), 0)
	end
	return pos
end

local function RB_SetCsync(cf, pos, dt)
	local old = _s.rbLastFakePos
	_s.csyncCF = cf
	_s.csyncLV = (old and dt > 0) and (pos - old) / dt or Vector3.zero
	_s.csyncAV = Vector3.zero
	_s.rbLastFakePos = pos
end

local function StopRageBot()
	Config.Ragebot.Enabled = false
	_rbGen += 1
	_s.rbActive = false
	if _s.rbConn then
		_s.rbConn:Disconnect()
		_s.rbConn = nil
	end
	RB_StopAutoClick()
	_s.rbTarget = nil; _s.rbNextTeleportAt = 0; _s.rbAmmoActionAt = 0
	_s.rbRandPos = nil; _s.rbRandT = 0; _s.rbLastFakePos = nil
	_rbDSTgt = nil; _rbInMatchT = 0; _rbInMatch = false
	_s.csyncCF = nil; _s.csyncLV = nil; _s.csyncAV = nil
	StopCsync()
	DisableVoidCsync()
	if _s.noclipConn then
		_s.noclipConn:Disconnect()
		_s.noclipConn = nil
	end
	local lc = LocalPlayer.Character
	if lc then
		for _, p in ipairs(lc:GetDescendants()) do
			if p:IsA("BasePart") then
				p.CanCollide = true
			end
		end
	end
end

local function StartRageBot()
	if not Config.Ragebot.Enabled then
		StopRageBot()
		return
	end
	_rbGen += 1
	local myGen = _rbGen
	_s.rbActive = false
	if _s.rbConn then
		_s.rbConn:Disconnect()
		_s.rbConn = nil
	end
	DisableVoidCsync()
	RB_StopAutoClick()

	task.spawn(function()
		task.wait(0.05)
		if myGen ~= _rbGen or not Config.Ragebot.Enabled then
			return
		end

		_s.rbActive = true; _s.rbTarget = nil; _s.rbNextTeleportAt = 0
		_s.rbAmmoActionAt = 0; _s.rbRandPos = nil; _s.rbRandT = 0
		_s.rbLastFakePos = nil
		_rbDSTgt = nil; _rbInMatchT = 0; _rbInMatch = false; _rbTgtT = 0

		RB_StartAmmoLoop()
		EnableNoclip()

		local rb = Config.Ragebot
		if rb.Mode == "Void" then
			RB_StartVoidLoop(myGen)
		else
			StartCsync()
		end

		local aaPhase = 0
		local orbitAngle = math.random() * _TAU

		_s.rbConn = RunService.Stepped:Connect(function(_, dt)
			if not _s.rbActive or not rb.Enabled or _rbGen ~= myGen or RB_IsUnloaded() then
				if _s.rbConn then
					_s.rbConn:Disconnect()
					_s.rbConn = nil
				end
				RB_StopAutoClick()
				return
			end

			local lc = LocalPlayer.Character
			local lhrp = lc and lc:FindFirstChild("HumanoidRootPart")
			if not lhrp then
				return
			end

			if not RB_InMatch() then
				_s.csyncCF = nil; _s.csyncLV = nil; _s.csyncAV = nil
				_s.rbLastFakePos = nil
				return
			end

			local now = tick()
			local tgt = _s.rbTarget
			if tgt and not isAliveCharacter(tgt.Character) then
				_s.rbTarget = nil
				tgt = nil
			end

			if now - _rbTgtT >= 0.1 and (rb.AutoSwitch or not tgt) then
				_rbTgtT = now
				local t = RB_GetBestTarget()
				if t then
					_s.rbTarget = t
					tgt = t
					_rbDSTgt = t
				end
			end

			if not tgt then
				_rbDSTgt = nil
				_s.csyncCF = nil; _s.csyncLV = nil; _s.csyncAV = nil
				_s.rbLastFakePos = nil
				return
			end

			local tc = tgt.Character
			local tr = tc and tc:FindFirstChild("HumanoidRootPart")
			local thead = tc and (tc:FindFirstChild("Head") or tr)
			if not tc or not tr or not thead then
				_s.rbTarget = nil
				return
			end

			local mode = rb.Mode
			if mode == "Void" then
				return
			end

			local isUG = mode == "Underground"
			local h = math.clamp(rb.OrbitHeight or 2, -2, 6)
			local r = math.clamp(rb.OrbitDist or 3, 1.25, 5)
			local targetPos

			if isUG then
				targetPos = RB_UGPos(thead, tr)
			elseif mode == "Teleport" then
				if rb.RandomMovement then
					if not _s.rbRandPos or (now - _s.rbRandT) >= (rb.RandomRefresh or 0.08) then
						_s.rbRandT = now
						local hr = math.clamp(rb.RandomOffsetRange or 3, 1, 6)
						local hh = math.clamp(rb.RandomHeightRange or 2, 0, 4)
						local ang = math.random() * _TAU
						_s.rbRandPos = RB_PickOffset(tr, thead)
							+ Vector3.new(math.cos(ang), 0, math.sin(ang)) * (math.random() * hr * 0.35)
							+ Vector3.new(0, (math.random() * 2 - 1) * hh * 0.35, 0)
					end
					targetPos = _s.rbRandPos
				else
					targetPos = RB_PickOffset(tr, thead)
				end
			elseif mode == "Orbit" then
				orbitAngle += dt * math.max(1, (rb.StrafeSpeed or 5) * 1.5)
				targetPos = thead.Position + Vector3.new(math.cos(orbitAngle) * r, h, math.sin(orbitAngle) * r)
			else
				targetPos = RB_UGPos(thead, tr)
			end

			local faceCF = CFrame.new(targetPos, thead.Position)
			if rb.AntiAim then
				aaPhase += dt * 20
				faceCF = faceCF * CFrame.Angles(0, math.rad(math.sin(aaPhase) * 70), 0)
			end
			RB_SetCsync(faceCF, targetPos, dt)

			local shouldFire = not isDangerousWeapon(tgt) and RB_HasValidTarget()
			if shouldFire then
				if rb.Hyper or (mode == "Orbit" and not isUG) then
					RB_DoFire(thead)
				elseif mode == "Teleport" and not isUG and now >= _s.rbNextTeleportAt then
					_s.rbNextTeleportAt = now + math.max(0.01, rb.TeleportDelay or 0.04)
					RB_DoFire(thead)
				end
			end
		end)
	end)
end

local function setRagebot(enabled)
	Config.Ragebot.Enabled = enabled
	if enabled then
		StartRageBot()
	else
		StopRageBot()
	end
end

trackConn(LocalPlayer.CharacterAdded:Connect(function()
	if not _s.rbActive or not Config.Ragebot.Enabled then
		return
	end
	_s.csyncCF = nil; _s.csyncLV = nil; _s.csyncAV = nil; _s.rbLastFakePos = nil
	task.wait(1.5)
	if Config.Ragebot.Enabled then
		StartRageBot()
	end
end))

-- ============================================================================
-- 5. ESP MODULE (From 에임봇.txt)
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
			if not Config.SilentAim.ESP or not isEnemyPlayer(plr) or not isAliveCharacter(character) or not head then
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
-- 6. CRUX UI WITH SCROLL SUPPORT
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
	Size = UDim2.fromOffset(820, 700),
	Position = UDim2.new(0.5, -410, 0.5, -350),
	BackgroundColor3 = theme.bg,
	BorderSizePixel = 0,
}, gui)

local touchDevice = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
local mobileToggle
if touchDevice then
	main.AnchorPoint = Vector2.new(0.5, 0.5)
	main.Size = UDim2.fromOffset(820, 700)
	main.Position = UDim2.new(0.5, 0, 0.5, 0)
	local mobileScale = make("UIScale", { Scale = 0.5 }, main)
	local function fitMobileUI()
		local viewport = Workspace.CurrentCamera and Workspace.CurrentCamera.ViewportSize or UserInputService:GetViewportSize()
		local sx = math.max(0.35, (viewport.X - 20) / 820)
		local sy = math.max(0.35, (viewport.Y - 110) / 700)
		mobileScale.Scale = math.min(sx, sy, 0.72)
	end
	fitMobileUI()
	if Workspace.CurrentCamera then
		trackConn(Workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fitMobileUI))
	end
	mobileToggle = make("TextButton", {
		Name = "MobileToggle",
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -14, 1, -18),
		Size = UDim2.fromOffset(104, 38),
		BackgroundColor3 = Color3.fromRGB(12, 12, 12),
		Text = "CRUX  •  HIDE",
		TextColor3 = Color3.fromRGB(245, 245, 245),
		Font = Enum.Font.GothamBold,
		TextSize = 12,
		AutoButtonColor = true,
		ZIndex = 100,
	}, gui)
	make("UICorner", { CornerRadius = UDim.new(0, 10) }, mobileToggle)
	make("UIStroke", { Color = Color3.fromRGB(75, 75, 75), Thickness = 1 }, mobileToggle)
	mobileToggle.Activated:Connect(function()
		main.Visible = not main.Visible
		mobileToggle.Text = main.Visible and "CRUX  •  HIDE" or "CRUX  •  SHOW"
	end)
end

make("UICorner", { CornerRadius = UDim.new(0, 12) }, main)
make("UIStroke", { Color = Color3.fromRGB(18, 18, 18), Thickness = 1 }, main)

local sidebar = make("Frame", {
	Size = UDim2.new(0, 100, 1, 0),
	BackgroundColor3 = Color3.fromRGB(0, 0, 0),
	BorderSizePixel = 0,
}, main)
make("UIStroke", { Color = theme.line, Thickness = 1 }, sidebar)

make("TextLabel", {
	Size = UDim2.new(1, 0, 0, 64),
	BackgroundTransparency = 1,
	Text = "CRUX",
	TextColor3 = theme.text,
	Font = Enum.Font.GothamBlack,
	TextSize = 27,
}, sidebar)

local header = make("Frame", {
	Position = UDim2.fromOffset(100, 0),
	Size = UDim2.new(1, -100, 0, 64),
	BackgroundTransparency = 1,
}, main)

local pageTitle = make("TextLabel", {
	Position = UDim2.fromOffset(16, 0),
	Size = UDim2.new(1, -30, 1, 0),
	BackgroundTransparency = 1,
	Text = "Combat",
	TextColor3 = theme.text,
	Font = Enum.Font.GothamSemibold,
	TextSize = 15,
	TextXAlignment = Enum.TextXAlignment.Left,
}, header)

make("Frame", {
	Position = UDim2.fromOffset(100, 63),
	Size = UDim2.new(1, -100, 0, 1),
	BackgroundColor3 = theme.line,
	BorderSizePixel = 0,
}, main)

local content = make("Frame", {
	Position = UDim2.fromOffset(112, 75),
	Size = UDim2.new(1, -124, 1, -87),
	BackgroundTransparency = 1,
}, main)

local nav = make("ScrollingFrame", {
	Position = UDim2.fromOffset(0, 70),
	Size = UDim2.new(1, 0, 1, -75),
	BackgroundTransparency = 1,
	ScrollBarThickness = 3,
	ScrollBarImageColor3 = theme.line,
	CanvasSize = UDim2.new(0, 0, 0, 0),
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, sidebar)
make("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, nav)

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

	local t = label(box, title, 14, theme.text)
	t.Position = UDim2.fromOffset(12, 9)
	t.Size = UDim2.new(1, -24, 0, 22)

	make("Frame", {
		Position = UDim2.fromOffset(12, 37),
		Size = UDim2.new(1, -24, 0, 1),
		BackgroundColor3 = theme.line,
		BorderSizePixel = 0,
	}, box)

	local body = make("Frame", {
		Position = UDim2.fromOffset(12, 46),
		Size = UDim2.new(1, -24, 1, -54),
		BackgroundTransparency = 1,
	}, box)
	local list = make("UIListLayout", {
		Padding = UDim.new(0, 7),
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
	local r = row(parent, 26)
	local b = make("TextButton", {
		Size = UDim2.fromOffset(20, 20),
		Position = UDim2.fromOffset(0, 2),
		BackgroundColor3 = initial and theme.accent or theme.field,
		Text = initial and "✓" or "",
		TextColor3 = Color3.new(0, 0, 0),
		Font = Enum.Font.GothamBold,
		TextSize = 13,
		AutoButtonColor = false,
	}, r)
	make("UICorner", { CornerRadius = UDim.new(0, 6) }, b)
	local l = label(r, text, 12)
	l.Position = UDim2.fromOffset(29, 0)
	l.Size = UDim2.new(1, -32, 1, 0)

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
	local wrap = row(parent, 53)
	local l = label(wrap, text, 12)
	l.Size = UDim2.new(1, 0, 0, 18)
	local idx = table.find(options, initial) or 1
	local b = make("TextButton", {
		Position = UDim2.fromOffset(0, 20),
		Size = UDim2.new(1, 0, 0, 30),
		BackgroundColor3 = theme.field,
		Text = options[idx] .. "     ﹀",
		TextColor3 = theme.text,
		Font = Enum.Font.Gotham,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		AutoButtonColor = false,
	}, wrap)
	make("UICorner", { CornerRadius = UDim.new(0, 8) }, b)
	b.Activated:Connect(function()
		idx = idx % #options + 1
		b.Text = options[idx] .. "     ﹀"
		if callback then
			callback(options[idx])
		end
	end)
end

local function slider(parent, text, min, max, initial, suffix, callback)
	local wrap = row(parent, 54)
	local l = label(wrap, text, 12)
	l.Size = UDim2.new(0.7, 0, 0, 18)
	local val = label(wrap, tostring(initial) .. (suffix or ""), 12)
	val.Size = UDim2.new(0.3, 0, 0, 18)
	val.Position = UDim2.new(0.7, 0, 0, 0)
	val.TextXAlignment = Enum.TextXAlignment.Right

	local pct = math.clamp((initial - min) / math.max(1, (max - min)), 0, 1)
	local bar = make("Frame", {
		Position = UDim2.fromOffset(0, 25),
		Size = UDim2.new(1, 0, 0, 18),
		BackgroundColor3 = theme.field,
		BorderSizePixel = 0,
		Active = true,
	}, wrap)
	make("UICorner", { CornerRadius = UDim.new(0, 7) }, bar)

	local fill = make("Frame", {
		Size = UDim2.new(pct, 0, 1, 0),
		BackgroundColor3 = theme.accent,
		BorderSizePixel = 0,
	}, bar)
	make("UICorner", { CornerRadius = UDim.new(0, 7) }, fill)

	local knob = make("TextButton", {
		Size = UDim2.fromOffset(14, 22),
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
		local norm = math.clamp((value - min) / math.max(1, (max - min)), 0, 1)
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
		Size = UDim2.new(1, 0, 0, 50),
		BackgroundColor3 = theme.panel,
		BorderSizePixel = 0,
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = theme.line,
		ScrollingDirection = Enum.ScrollingDirection.X,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.X,
	}, content)
	make("UICorner", { CornerRadius = UDim.new(0, 9) }, tabScroll)

	local tabNames = { "Aimbot", "Silent Aim", "Fastshot", "Triggerbot", "Ragebot", "HvH Helper", "Counter", "Weapons" }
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
			Position = UDim2.fromOffset(0, 60),
			Size = UDim2.new(1, 0, 1, -60),
			BackgroundTransparency = 1,
			ScrollBarThickness = 5,
			ScrollBarImageColor3 = theme.line,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			CanvasSize = UDim2.new(0, 0, 0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
		}, content)

		local cards = make("Frame", {
			Name = "Cards",
			Size = UDim2.new(1, -10, 0, 560),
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
			cards.Size = UDim2.new(1, -10, 0, 560)
			local a, ab = section(left, "Aimbot")
			a.Size = UDim2.new(1, 0, 0, 230)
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
			t.Position = UDim2.fromOffset(0, 240)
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
			toggle(tb, "Skip Katana/Shield", Config.Aimbot.Checks.Katana, function(v)
				Config.Aimbot.Checks.Katana = v
				Config.Aimbot.Checks.Shield = v
			end)

			local f, fb = section(right, "FOV")
			f.Size = UDim2.new(1, 0, 0, 385)
			toggle(fb, "Show FOV", Config.FOV.Show, function(v) Config.FOV.Show = v end)
			toggle(fb, "Outline", Config.FOV.Outline, function(v) Config.FOV.Outline = v end)
			toggle(fb, "Fill", Config.FOV.Fill, function(v) Config.FOV.Fill = v end)
			slider(fb, "Radius", 1, 500, Config.FOV.Radius, " px", function(v) Config.FOV.Radius = v end)
			slider(fb, "Thickness", 1, 10, Config.FOV.Thickness, " px", function(v) Config.FOV.Thickness = v end)
			toggle(fb, "Animation", Config.FOV.Animation, function(v) Config.FOV.Animation = v end)
			slider(fb, "Rotation", 0, 360, Config.FOV.Rotation, "°", function(v) Config.FOV.Rotation = v end)
			slider(fb, "Speed", 1, 20, Config.FOV.Speed, " rps", function(v) Config.FOV.Speed = v end)

		elseif name == "Silent Aim" then
			cards.Size = UDim2.new(1, -10, 0, 420)
			local a, b = section(left, "Silent Aim Settings")
			a.Size = UDim2.new(1, 0, 0, 360)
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
			toggle(b, "Sticky Target", Config.SilentAim.StickyTarget, function(v)
				Config.SilentAim.StickyTarget = v
			end)
			toggle(b, "ESP", Config.SilentAim.ESP, function(v)
				Config.SilentAim.ESP = v
				if not v then
					for plr in pairs(ESPObjects) do
						removeESP(plr)
					end
				end
			end)

			local f, fb = section(right, "Silent Aim FOV & Range")
			f.Size = UDim2.new(1, 0, 0, 230)
			toggle(fb, "Show SA FOV", Config.SilentAim.ShowFOV, function(v) Config.SilentAim.ShowFOV = v end)
			slider(fb, "FOV Radius", 10, 500, Config.SilentAim.FOV, " px", function(v) Config.SilentAim.FOV = v end)
			slider(fb, "Max Distance", 25, 1000, Config.SilentAim.MaxHitDistance, " studs", function(v) Config.SilentAim.MaxHitDistance = v end)

		elseif name == "Fastshot" then
			cards.Size = UDim2.new(1, -10, 0, 260)
			local a, b = section(left, "Fastshot Settings")
			a.Size = UDim2.new(1, 0, 0, 210)
			toggle(b, "Enable Fastshot", Config.Fastshot.Enabled, function(v)
				setFastshot(v)
			end)
			label(b, "Modifies ItemLibrary spread, recoil, and cooldown values (GameId 6035872082) and restores backups when toggled off.", 11, theme.muted).Size = UDim2.new(1, 0, 0, 64)

		elseif name == "Ragebot" then
			cards.Size = UDim2.new(1, -10, 0, 620)
			local a, b = section(left, "Ragebot")
			a.Size = UDim2.new(1, 0, 0, 540)
			toggle(b, "Enable Ragebot", Config.Ragebot.Enabled, function(v)
				setRagebot(v)
			end)
			dropdown(b, "Mode", { "Teleport", "Orbit", "Underground", "Void" }, Config.Ragebot.Mode, function(v)
				Config.Ragebot.Mode = v
				if Config.Ragebot.Enabled then
					StartRageBot()
				end
			end)
			dropdown(b, "Target Mode", { "Closest", "Lowest Health" }, Config.Ragebot.TargetMode, function(v)
				Config.Ragebot.TargetMode = v
			end)
			toggle(b, "Auto Switch", Config.Ragebot.AutoSwitch, function(v) Config.Ragebot.AutoSwitch = v end)
			toggle(b, "Hyper Fire", Config.Ragebot.Hyper, function(v) Config.Ragebot.Hyper = v end)
			toggle(b, "Anti-Aim", Config.Ragebot.AntiAim, function(v) Config.Ragebot.AntiAim = v end)
			toggle(b, "Random Movement", Config.Ragebot.RandomMovement, function(v) Config.Ragebot.RandomMovement = v end)
			slider(b, "Orbit Dist", 1, 10, Config.Ragebot.OrbitDist, " studs", function(v) Config.Ragebot.OrbitDist = v end)
			slider(b, "Orbit Height", -2, 8, Config.Ragebot.OrbitHeight, " studs", function(v) Config.Ragebot.OrbitHeight = v end)

			local rCard, rb = section(right, "Ragebot Ammo & Timing")
			rCard.Size = UDim2.new(1, 0, 0, 320)
			toggle(rb, "Auto Swap Secondary", Config.Ragebot.AutoSwapSecondary, function(v) Config.Ragebot.AutoSwapSecondary = v end)
			toggle(rb, "Auto Reload Primary", Config.Ragebot.AutoReloadPrimary, function(v) Config.Ragebot.AutoReloadPrimary = v end)
			slider(rb, "Teleport Delay", 0, 50, math.floor((Config.Ragebot.TeleportDelay or 0.04) * 100), " x0.01s", function(v)
				Config.Ragebot.TeleportDelay = v / 100
			end)
			slider(rb, "Shoot Interval", 1, 50, math.floor((Config.Ragebot.AcSpd or 0.05) * 100), " x0.01s", function(v)
				Config.Ragebot.AcSpd = v / 100
			end)

		else
			cards.Size = UDim2.new(1, -10, 0, 220)
			local a, b = section(left, name)
			a.Size = UDim2.new(1, 0, 0, 150)
			label(b, name .. " configuration panel ready.", 12, theme.muted).Size = UDim2.new(1, 0, 0, 36)
		end
	end

	for i, n in ipairs(tabNames) do
		local b = make("TextButton", {
			Position = UDim2.fromOffset((i - 1) * 102 + 4, 4),
			Size = UDim2.fromOffset(96, 42),
			BackgroundColor3 = theme.panel,
			Text = n,
			TextColor3 = theme.muted,
			Font = Enum.Font.Gotham,
			TextSize = 11,
			AutoButtonColor = false,
		}, tabScroll)
		make("UICorner", { CornerRadius = UDim.new(0, 7) }, b)
		tabButtons[n] = b
		b.Activated:Connect(function()
			renderTab(n)
		end)
	end

	renderTab(activeTab)
end

local function buildSimplePage(name)
	clearContent()
	local scroll = make("ScrollingFrame", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		ScrollBarThickness = 5,
		ScrollBarImageColor3 = theme.line,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
	}, content)
	local l = make("Frame", {
		Size = UDim2.new(0.49, 0, 0, 320),
		BackgroundTransparency = 1,
	}, scroll)
	local a, b = section(l, name)
	a.Size = UDim2.new(1, 0, 0, 220)
	if name == "Cosmetics" then
		toggle(b, "Unlock All (local preview only)", Config.Cosmetics.UnlockAllPreview, function(v)
			Config.Cosmetics.UnlockAllPreview = v
		end)
		label(b, "Local UI preview state only.", 11, theme.muted).Size = UDim2.new(1, 0, 0, 36)
	else
		label(b, name .. " settings", 12, theme.muted).Size = UDim2.new(1, 0, 0, 30)
	end
end

local pagesNames = { "Combat", "Visuals", "Players", "World", "Misc", "Cosmetics", "Settings" }
for i, n in ipairs(pagesNames) do
	local b = make("TextButton", {
		Size = UDim2.new(1, -8, 0, 54),
		BackgroundColor3 = Color3.fromRGB(0, 0, 0),
		Text = n,
		TextColor3 = theme.muted,
		Font = Enum.Font.GothamSemibold,
		TextSize = 12,
		AutoButtonColor = false,
	}, nav)
	make("UICorner", { CornerRadius = UDim.new(0, 9) }, b)
	b.Activated:Connect(function()
		activePage = n
		pageTitle.Text = n
		for _, x in ipairs(nav:GetChildren()) do
			if x:IsA("TextButton") then
				x.TextColor3 = (x == b) and theme.text or theme.muted
				x.BackgroundColor3 = (x == b) and Color3.fromRGB(25, 25, 25) or Color3.fromRGB(0, 0, 0)
			end
		end
		if n == "Combat" then
			buildCombat()
		else
			buildSimplePage(n)
		end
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
	if not touchDevice and not gp and i.KeyCode == Enum.KeyCode.RightShift then
		main.Visible = not main.Visible
	end
end))

-- ============================================================================
-- 7. FOV RING & RENDER LOOP (Aimbot + Silent Aim + ESP)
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

	if SA_FOVCircle then
		local vp = Camera.ViewportSize
		SA_FOVCircle.Position = Vector2.new(vp.X * 0.5, vp.Y * 0.5)
		SA_FOVCircle.Radius = Config.SilentAim.FOV
		SA_FOVCircle.Visible = Config.SilentAim.Enabled and Config.SilentAim.ShowFOV and main.Visible
		SA_FOVCircle.Color = env.__SA_Lock and Color3.fromRGB(255, 0, 0) or Color3.fromRGB(125, 125, 140)
	end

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
		if Config.SilentAim.ESP then
			pcall(updateESP)
		end
	end
end))

env.CRUX_Cleanup = function()
	Config.Aimbot.Enabled = false
	Config.SilentAim.Enabled = false
	setFastshot(false)
	StopRageBot()

	if GunModule and OriginalGunStartShooting and GunModule.StartShooting ~= OriginalGunStartShooting then
		GunModule.StartShooting = OriginalGunStartShooting
	end

	for _, c in ipairs(Connections) do
		pcall(function() c:Disconnect() end)
	end
	table.clear(Connections)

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
