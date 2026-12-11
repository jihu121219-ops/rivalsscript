-- ============================================================================
-- 1. SERVICES, ENVIRONMENT & BASE CONFIG
-- ============================================================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer
local playerGui = LocalPlayer:WaitForChild("PlayerGui")
local Camera = Workspace.CurrentCamera
local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

local env = (getgenv and getgenv()) or _G
if type(env.CRUX_Cleanup) == "function" then
	pcall(env.CRUX_Cleanup)
end

local Connections = {}
local function trackConn(conn)
	if conn then
		table.insert(Connections, conn)
	end
	return conn
end

local function deepCopy(orig)
	if type(orig) ~= "table" then
		return orig
	end
	local copy = {}
	for k, v in pairs(orig) do
		copy[k] = deepCopy(v)
	end
	return copy
end

local function mergeTable(target, src)
	if type(target) ~= "table" or type(src) ~= "table" then
		return
	end
	for k, v in pairs(src) do
		if type(v) == "table" and type(target[k]) == "table" then
			mergeTable(target[k], v)
		else
			target[k] = deepCopy(v)
		end
	end
end

local Config = {
	UI = {
		Width = isMobile and 430 or 540,
		Height = isMobile and 280 or 360,
		MinWidth = 320,
		MinHeight = 200,
		ScalePercent = isMobile and 52 or 100,
		MobileButtonPos = "BottomRight",
	},
	Aimbot = {
		Enabled = false,
		Type = "Camera",
		Smoothness = 12,
		Distance = 500,
		Targeting = "Closest",
		Part = "Head",
		Checks = {
			Visible = false,
			Immunity = true,
			Katana = false,
			Shield = false,
		},
	},
	FOV = {
		Show = false,
		Outline = true,
		Fill = false,
		Radius = 120,
		Thickness = 1,
		Animation = false,
		Rotation = 0,
		Speed = 1,
	},
	SilentAim = {
		Enabled = false,
		Part = "Smart",
		HitChance = 100,
		WallCheck = false,
		ImmunityCheck = true,
		StickyTarget = true,
		ESP = false,
		ShowFOV = false,
		FOV = 140,
		MaxHitDistance = 600,
	},
	Fastshot = {
		Enabled = false,
	},
	Ragebot = {
		Enabled = false,
		ImmunityCheck = true,
		AntiKatana = true,
		ShieldCheck = true,
		FovCheck = false,
		Fov = 360,
		FireInterval = 0.04,
		HeadOffsetY = 0.15,
		OriginDropY = 5,
		MaxDistance = 1000,
		TeamCheck = true,
		VoidSpam = false,
		VoidY = -100,
		VoidXZ = 30,
		CamLock = false,
		Desync = false,
		ProjTP = false,
	},
	Visuals = {
		DemonAura = false,
	},
	Cosmetics = {
		UnlockAll = false,
	},
}

-- ============================================================================
-- 2. CHARACTER & TARGET HELPERS
-- ============================================================================
local function getHumanoid(char)
	return char and char:FindFirstChildOfClass("Humanoid")
end

local function isAliveCharacter(char)
	local hum = getHumanoid(char)
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	return hum ~= nil and hrp ~= nil and hum.Health > 0
end

local function isEnemyPlayer(plr)
	if not plr or plr == LocalPlayer then
		return false
	end
	if Config.Ragebot.TeamCheck and LocalPlayer.Team and plr.Team and LocalPlayer.Team == plr.Team then
		return false
	end
	return true
end

local function isImmuneCharacter(char)
	if not char then
		return false
	end
	if char:FindFirstChildOfClass("ForceField") then
		return true
	end
	if char:FindFirstChild("InvincibilityParticles", true) then
		return true
	end
	local attrImm = char:GetAttribute("Immune") or char:GetAttribute("Invulnerable") or char:GetAttribute("SpawnProtection")
	if attrImm == true then
		return true
	end
	local hum = getHumanoid(char)
	if hum and hum:GetAttribute("Immune") == true then
		return true
	end
	local root = char:FindFirstChild("HumanoidRootPart")
	if root then
		for _, obj in ipairs(root:GetChildren()) do
			if obj:IsA("Attachment") and obj.Name == "Attachment" then
				return true
			end
		end
	end
	return false
end

local function getTargetWeaponKind(plr, char)
	if not char then
		return ""
	end
	for _, object in ipairs(char:GetDescendants()) do
		local lower = object.Name:lower()
		if lower:find("riot", 1, true) or lower:find("shield", 1, true) then
			return "riot shield"
		elseif lower:find("katana", 1, true) then
			return "katana"
		end
	end
	local viewModels = Workspace:FindFirstChild("ViewModels")
	if plr and viewModels then
		local pLower = plr.Name:lower()
		for _, model in ipairs(viewModels:GetDescendants()) do
			if model:IsA("Model") then
				local lower = model.Name:lower()
				if lower:find(pLower, 1, true) then
					if lower:find("riot", 1, true) or lower:find("shield", 1, true) then
						return "riot shield"
					elseif lower:find("katana", 1, true) then
						return "katana"
					end
				end
			end
		end
	end
	return ""
end

local function isKatanaDeflecting(plr, char)
	local blocker = rawget(_G, "ShouldBlockShotForKatana")
	if type(blocker) == "function" then
		local ok, blocked = pcall(blocker, char)
		if ok and blocked == true then
			return true
		end
	end
	local deflectMap = rawget(_G, "LionSilentDeflecting")
	if plr and type(deflectMap) == "table" then
		local expires = deflectMap[plr.UserId]
		if type(expires) == "number" then
			if expires > tick() then
				return true
			end
			deflectMap[plr.UserId] = nil
		end
	end
	if getTargetWeaponKind(plr, char) == "katana" then
		if char and (char:GetAttribute("Deflecting") == true or char:GetAttribute("Parrying") == true) then
			return true
		end
	end
	return false
end

local function isBlockedByRiotShield(plr, char)
	if getTargetWeaponKind(plr, char) ~= "riot shield" then
		return false
	end
	local targetRoot = char and char:FindFirstChild("HumanoidRootPart")
	local localRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
	if not targetRoot or not localRoot then
		return false
	end
	local offset = localRoot.Position - targetRoot.Position
	return offset.Magnitude > 0 and targetRoot.CFrame.LookVector:Dot(offset.Unit) > 0
end

local function getEquippedWeaponName(plr)
	local char = plr and plr.Character
	if not char then
		return ""
	end
	for _, item in ipairs(char:GetChildren()) do
		if item:IsA("Tool") then
			return item.Name
		end
	end
	return ""
end

local function isVisiblePart(part)
	if not part or not part:IsA("BasePart") then
		return false
	end
	Camera = Workspace.CurrentCamera
	if not Camera then
		return true
	end
	local origin = Camera.CFrame.Position
	local dir = part.Position - origin
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = { LocalPlayer.Character, part.Parent }
	local result = Workspace:Raycast(origin, dir, params)
	return result == nil
end

local AimbotState = {
	LockedPlayer = nil,
}

local function findAimbotTarget()
	Camera = Workspace.CurrentCamera
	if not Camera then
		return nil
	end
	local vpCenter = Vector2.new(Camera.ViewportSize.X * 0.5, Camera.ViewportSize.Y * 0.5)
	local bestPart = nil
	local bestScore = math.huge

	if Config.Aimbot.Type == "Sticky" and AimbotState.LockedPlayer then
		local lp = AimbotState.LockedPlayer
		local char = lp.Character
		local part = char and (char:FindFirstChild(Config.Aimbot.Part) or char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart"))
		if isEnemyPlayer(lp) and isAliveCharacter(char) and part and part:IsA("BasePart") then
			if not (Config.Aimbot.Checks.Immunity and isImmuneCharacter(char)) then
				if not Config.Aimbot.Checks.Visible or isVisiblePart(part) then
					return part
				end
			end
		end
		AimbotState.LockedPlayer = nil
	end

	for _, plr in ipairs(Players:GetPlayers()) do
		if not isEnemyPlayer(plr) then continue end
		local char = plr.Character
		if not isAliveCharacter(char) then continue end
		if Config.Aimbot.Checks.Immunity and isImmuneCharacter(char) then continue end

		local part = char:FindFirstChild(Config.Aimbot.Part)
			or char:FindFirstChild("Head")
			or char:FindFirstChild("UpperTorso")
			or char:FindFirstChild("HumanoidRootPart")
		if not part or not part:IsA("BasePart") then continue end

		local myHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		if myHRP and (part.Position - myHRP.Position).Magnitude > (Config.Aimbot.Distance or 500) then
			continue
		end

		if Config.Aimbot.Checks.Visible and not isVisiblePart(part) then
			continue
		end

		local screenPos, onScreen = Camera:WorldToViewportPoint(part.Position)
		if not onScreen or screenPos.Z <= 0 then continue end

		local screenDist = (Vector2.new(screenPos.X, screenPos.Y) - vpCenter).Magnitude
		if screenDist > (Config.FOV.Radius or 120) then continue end

		local hum = getHumanoid(char)
		local score = (Config.Aimbot.Targeting == "Lowest Health" and hum) and hum.Health or screenDist
		if score < bestScore then
			bestScore = score
			bestPart = part
			AimbotState.LockedPlayer = plr
		end
	end

	return bestPart
end

-- ============================================================================
-- 3. SILENT AIM & FASTSHOT MODULES
-- ============================================================================
local SA_State = {
	TickAcc = 0,
	EspAcc = 0,
	TargetPart = nil,
	LockedPlayer = nil,
}
env.__SA_Lock = false

local SA_FOVCircle = nil
pcall(function()
	if Drawing and Drawing.new then
		SA_FOVCircle = Drawing.new("Circle")
		SA_FOVCircle.Visible = false
		SA_FOVCircle.Color = Color3.fromRGB(125, 125, 140)
		SA_FOVCircle.Thickness = 1.5
		SA_FOVCircle.Transparency = 0.6
		SA_FOVCircle.Filled = false
	end
end)

local function SA_PickPart(char)
	if not char then return nil end
	local mode = Config.SilentAim.Part or "Smart"
	if mode == "Smart" then
		local head = char:FindFirstChild("Head")
		if head and head:IsA("BasePart") and (not Config.SilentAim.WallCheck or isVisiblePart(head)) then
			return head
		end
		return char:FindFirstChild("UpperTorso") or char:FindFirstChild("HumanoidRootPart")
	end
	return char:FindFirstChild(mode) or char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
end

local function SA_AcquireTarget(force)
	Camera = Workspace.CurrentCamera
	if not Camera then
		SA_State.TargetPart = nil
		env.__SA_Lock = false
		return nil
	end
	local vpCenter = Vector2.new(Camera.ViewportSize.X * 0.5, Camera.ViewportSize.Y * 0.5)
	local myHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

	if Config.SilentAim.StickyTarget and SA_State.LockedPlayer and not force then
		local lp = SA_State.LockedPlayer
		local char = lp.Character
		local part = SA_PickPart(char)
		if isEnemyPlayer(lp) and isAliveCharacter(char) and part and part:IsA("BasePart") then
			if not (Config.SilentAim.ImmunityCheck and isImmuneCharacter(char)) then
				if not Config.SilentAim.WallCheck or isVisiblePart(part) then
					local sp, onScreen = Camera:WorldToViewportPoint(part.Position)
					if onScreen and sp.Z > 0 and (Vector2.new(sp.X, sp.Y) - vpCenter).Magnitude <= (Config.SilentAim.FOV or 140) then
						SA_State.TargetPart = part
						env.__SA_Lock = true
						return part
					end
				end
			end
		end
		SA_State.LockedPlayer = nil
	end

	local bestPart = nil
	local bestPlr = nil
	local bestDist = math.huge

	for _, plr in ipairs(Players:GetPlayers()) do
		if not isEnemyPlayer(plr) then continue end
		local char = plr.Character
		if not isAliveCharacter(char) then continue end
		if Config.SilentAim.ImmunityCheck and isImmuneCharacter(char) then continue end

		local part = SA_PickPart(char)
		if not part or not part:IsA("BasePart") then continue end

		if myHRP and (part.Position - myHRP.Position).Magnitude > (Config.SilentAim.MaxHitDistance or 600) then
			continue
		end
		if Config.SilentAim.WallCheck and not isVisiblePart(part) then
			continue
		end

		local sp, onScreen = Camera:WorldToViewportPoint(part.Position)
		if not onScreen or sp.Z <= 0 then continue end

		local d = (Vector2.new(sp.X, sp.Y) - vpCenter).Magnitude
		if d <= (Config.SilentAim.FOV or 140) and d < bestDist then
			bestDist = d
			bestPart = part
			bestPlr = plr
		end
	end

	SA_State.TargetPart = bestPart
	SA_State.LockedPlayer = bestPlr
	env.__SA_Lock = bestPart ~= nil
	return bestPart
end

local GunModule = nil
local OriginalGunStartShooting = nil
local FastshotBackups = {}

local function setFastshot(enabled)
	Config.Fastshot.Enabled = enabled == true
	if game.GameId ~= 6035872082 then
		return
	end
	pcall(function()
		local itemLibMod = ReplicatedStorage:FindFirstChild("Modules") and ReplicatedStorage.Modules:FindFirstChild("ItemLibrary")
		if not itemLibMod or not itemLibMod:IsA("ModuleScript") then return end
		local itemLib = require(itemLibMod)
		if type(itemLib) ~= "table" then return end

		if enabled then
			for k, v in pairs(itemLib) do
				if type(v) == "table" and FastshotBackups[k] == nil then
					FastshotBackups[k] = {
						Cooldown = v.Cooldown,
						FireCooldown = v.FireCooldown,
						Spread = v.Spread,
						MaxSpread = v.MaxSpread,
						Recoil = v.Recoil,
					}
					if type(v.Cooldown) == "number" then v.Cooldown = 0.01 end
					if type(v.FireCooldown) == "number" then v.FireCooldown = 0.01 end
					if type(v.Spread) == "number" then v.Spread = 0 end
					if type(v.MaxSpread) == "number" then v.MaxSpread = 0 end
					if type(v.Recoil) == "number" then v.Recoil = 0 end
				end
			end
		else
			for k, bak in pairs(FastshotBackups) do
				local target = itemLib[k]
				if type(target) == "table" and type(bak) == "table" then
					for prop, val in pairs(bak) do
						if val ~= nil then
							target[prop] = val
						end
					end
				end
			end
			table.clear(FastshotBackups)
		end
	end)
end

-- ============================================================================
-- 4. RAGEBOT, VOID SPAM & DESYNC MODULE
-- ============================================================================
local _rbUseItemRemote = nil
local _rbSsEnum = nil
local _desyncConn = nil
local _voidConn = nil
local savedCam = nil

pcall(function()
	local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	if remotes then
		_rbUseItemRemote = remotes:FindFirstChild("UseItem", true) or remotes:FindFirstChild("FireWeapon", true)
	end
	local enums = ReplicatedStorage:FindFirstChild("Enums") or ReplicatedStorage:FindFirstChild("Modules")
	if enums then
		for _, d in ipairs(enums:GetDescendants()) do
			if d:IsA("ModuleScript") and d.Name:lower():find("shot") then
				local ok, mod = pcall(require, d)
				if ok and type(mod) == "table" then
					_rbSsEnum = mod.Shoot or mod.Fire or mod.SingleShot or next(mod)
					break
				end
			end
		end
	end
end)

local function _rbIsValidEnemy(plr)
	if not isEnemyPlayer(plr) then return false end
	local char = plr.Character
	if not isAliveCharacter(char) then return false end
	if Config.Ragebot.ImmunityCheck and isImmuneCharacter(char) then return false end
	if Config.Ragebot.AntiKatana and isKatanaDeflecting(plr, char) then return false end
	if Config.Ragebot.ShieldCheck and isBlockedByRiotShield(plr, char) then return false end
	return true
end

local function _rbIsWithinFov(worldPos)
	if not Config.Ragebot.FovCheck then return true end
	Camera = Workspace.CurrentCamera
	if not Camera then return true end
	local sp, onScreen = Camera:WorldToViewportPoint(worldPos)
	if not onScreen or sp.Z <= 0 then return false end
	local center = Vector2.new(Camera.ViewportSize.X * 0.5, Camera.ViewportSize.Y * 0.5)
	return (Vector2.new(sp.X, sp.Y) - center).Magnitude <= (Config.Ragebot.Fov or 360)
end

local function _rbGetEquippedObjId()
	local char = LocalPlayer.Character
	if not char then return nil end
	for _, child in ipairs(char:GetChildren()) do
		if child:IsA("Tool") then
			return child:GetAttribute("ObjectId") or child:GetAttribute("Id") or child.Name
		end
	end
	return nil
end

local function _rbGetHeadAimPoint(headPart)
	if not headPart then return nil end
	local offY = Config.Ragebot.HeadOffsetY or 0.15
	return headPart.Position + Vector3.new(0, offY, 0)
end

local function _rbBuildShotData(origin, targetPart, aimPos)
	local dir = (aimPos - origin).Unit
	return {
		Origin = origin,
		Direction = dir,
		HitPosition = aimPos,
		HitPart = targetPart,
		Normal = -dir,
	}
end

local function _startPTP(enabled)
	pcall(function() RunService:UnbindFromRenderStep("crux_ragebot_aim") end)
	if not enabled then return end
	RunService:BindToRenderStep("crux_ragebot_aim", Enum.RenderPriority.Camera.Value + 1, function()
		if not Config.Ragebot.Enabled or not Config.Ragebot.ProjTP then return end
		Camera = Workspace.CurrentCamera
		local myHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		if not Camera or not myHRP then return end
		local maxDist = Config.Ragebot.MaxDistance or 1000
		for _, p in ipairs(Players:GetPlayers()) do
			if _rbIsValidEnemy(p) then
				local head = p.Character and p.Character:FindFirstChild("Head")
				if head and head:IsA("BasePart") and (head.Position - myHRP.Position).Magnitude <= maxDist and _rbIsWithinFov(head.Position) then
					local aimPos = _rbGetHeadAimPoint(head) or head.Position
					Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, aimPos)
					break
				end
			end
		end
	end)
end

local function setDesync(enabled)
	Config.Ragebot.Desync = enabled == true
	if _desyncConn then
		_desyncConn:Disconnect()
		_desyncConn = nil
	end
	if not enabled then return end
	_desyncConn = RunService.Heartbeat:Connect(function()
		if not Config.Ragebot.Desync then return end
		local char = LocalPlayer.Character
		local hrp = char and char:FindFirstChild("HumanoidRootPart")
		if hrp and hrp:IsA("BasePart") then
			local origCF = hrp.CFrame
			local origVel = hrp.AssemblyLinearVelocity
			hrp.CFrame = origCF * CFrame.new(math.random(-6, 6), 0, math.random(-6, 6))
			hrp.AssemblyLinearVelocity = Vector3.new(math.random(-80, 80), origVel.Y, math.random(-80, 80))
			RunService.RenderStepped:Wait()
			if hrp and hrp.Parent then
				hrp.CFrame = origCF
				hrp.AssemblyLinearVelocity = origVel
			end
		end
	end)
end

local function _applyVoidSpamAndCamLock()
	if _voidConn then
		_voidConn:Disconnect()
		_voidConn = nil
	end
	pcall(function() RunService:UnbindFromRenderStep("_riv_vs_cam") end)

	if not Config.Ragebot.VoidSpam then
		savedCam = nil
		return
	end

	if Config.Ragebot.CamLock then
		Camera = Workspace.CurrentCamera
		if Camera then
			savedCam = Camera.CFrame
		end
		RunService:BindToRenderStep("_riv_vs_cam", Enum.RenderPriority.Camera.Value + 2, function()
			if Config.Ragebot.VoidSpam and Config.Ragebot.CamLock and savedCam then
				Camera = Workspace.CurrentCamera
				if Camera then
					Camera.CFrame = savedCam
				end
			end
		end)
	end

	local baseX, baseZ = nil, nil
	_voidConn = RunService.Heartbeat:Connect(function()
		if not Config.Ragebot.VoidSpam then
			return
		end
		Camera = Workspace.CurrentCamera
		local char = LocalPlayer.Character
		local hrp = char and char:FindFirstChild("HumanoidRootPart")
		if not hrp then return end

		if not baseX then
			baseX = hrp.Position.X
			baseZ = hrp.Position.Z
		end

		if Config.Ragebot.CamLock and Camera then
			savedCam = Camera.CFrame
		end
		local xz = Config.Ragebot.VoidXZ or 30
		local y = Config.Ragebot.VoidY or -100
		local randX = baseX + math.random(-xz, xz)
		local randZ = baseZ + math.random(-xz, xz)
		hrp.CFrame = CFrame.new(randX, y, randZ)
	end)
end

local function setVoidSpam(enabled)
	Config.Ragebot.VoidSpam = enabled == true
	_applyVoidSpamAndCamLock()
end

local function setVoidCamLock(enabled)
	Config.Ragebot.CamLock = enabled == true
	_applyVoidSpamAndCamLock()
end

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
-- 6. ESP & DEMON AURA MODULE (Toggleable ON/OFF)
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

local AuraInstances = {}
local AuraCharConn = nil

local AURA_R6_MAP = {
	UpperTorso = "Torso", LowerTorso = "Torso",
	LeftUpperArm = "Left Arm", LeftLowerArm = "Left Arm", LeftHand = "Left Arm",
	RightUpperArm = "Right Arm", RightLowerArm = "Right Arm", RightHand = "Right Arm",
	LeftUpperLeg = "Left Leg", LeftLowerLeg = "Left Leg", LeftFoot = "Left Leg",
	RightUpperLeg = "Right Leg", RightLowerLeg = "Right Leg", RightFoot = "Right Leg",
}

local function clearDemonAura()
	for _, inst in ipairs(AuraInstances) do
		pcall(function()
			if inst and inst.Parent then
				inst:Destroy()
			end
		end)
	end
	table.clear(AuraInstances)
end

local function trackAuraInst(inst)
	if inst then
		table.insert(AuraInstances, inst)
	end
	return inst
end

local function getAuraPart(char, name)
	if not char then
		return nil
	end
	return char:FindFirstChild(name)
		or (AURA_R6_MAP[name] and char:FindFirstChild(AURA_R6_MAP[name]))
		or char:FindFirstChild("HumanoidRootPart")
end

local function applyDemonAuraToCharacter(char)
	clearDemonAura()
	if not Config.Visuals.DemonAura or not char then
		return
	end

	local rightArm = getAuraPart(char, "RightUpperArm")
	local leftArm = getAuraPart(char, "LeftUpperArm")
	local headPart = getAuraPart(char, "Head")
	local torsoPart = getAuraPart(char, "UpperTorso")
	if not (rightArm and leftArm and headPart and torsoPart) then
		return
	end

	local v1 = trackAuraInst(Instance.new("Attachment"))
	v1.Name = "CRUX_DemonAura_ArmR"
	pcall(function() v1.Position = Vector3.new(0, -1, 0) end)
	pcall(function() v1.Orientation = Vector3.new(0, 0, 0) end)
	pcall(function() v1.CFrame = CFrame.new(0, -1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) end)
	v1.Parent = rightArm

	local v2 = trackAuraInst(Instance.new("ParticleEmitter"))
	v2.Name = "specs"
	pcall(function() v2.Texture = "rbxassetid://8920075832" end)
	pcall(function() v2.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.933333, 0.337255, 0.52549)), ColorSequenceKeypoint.new(1, Color3.new(0.933333, 0, 0.278431))}) end)
	pcall(function() v2.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0.1), NumberSequenceKeypoint.new(1, 0.2, 0.1)}) end)
	pcall(function() v2.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7, 0.3), NumberSequenceKeypoint.new(1, 1, 0)}) end)
	pcall(function() v2.Lifetime = NumberRange.new(0.8, 1.7) end)
	pcall(function() v2.Rate = 25 end)
	pcall(function() v2.Speed = NumberRange.new(3, 3) end)
	pcall(function() v2.Rotation = NumberRange.new(-360, 360) end)
	pcall(function() v2.RotSpeed = NumberRange.new(-80, 80) end)
	pcall(function() v2.SpreadAngle = Vector2.new(90, 90) end)
	pcall(function() v2.LightEmission = 1 end)
	pcall(function() v2.LightInfluence = 0 end)
	pcall(function() v2.Brightness = 1 end)
	pcall(function() v2.ZOffset = 0.6 end)
	pcall(function() v2.LockedToPart = true end)
	pcall(function() v2.EmissionDirection = Enum.NormalId.Top end)
	pcall(function() v2.Orientation = Enum.ParticleOrientation.FacingCamera end)
	pcall(function() v2.Drag = 5 end)
	pcall(function() v2.Acceleration = Vector3.new(0, 8, 0) end)
	pcall(function() v2.Squash = NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0.15), NumberSequenceKeypoint.new(1, 0, 3)}) end)
	pcall(function() v2.TimeScale = 0.25 end)
	pcall(function() v2.VelocityInheritance = 0 end)
	pcall(function() v2.Shape = Enum.ParticleEmitterShape.Box end)
	pcall(function() v2.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward end)
	pcall(function() v2.ShapePartial = 1 end)
	pcall(function() v2.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume end)
	pcall(function() v2.FlipbookLayout = Enum.ParticleFlipbookLayout.None end)
	pcall(function() v2.Enabled = true end)
	v2.Parent = v1

	local v3 = trackAuraInst(Instance.new("ParticleEmitter"))
	v3.Name = "flames"
	pcall(function() v3.Texture = "http://www.roblox.com/asset/?id=5813586550" end)
	pcall(function() v3.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.811765, 0.137255, 0.294118)), ColorSequenceKeypoint.new(1, Color3.new(1, 0, 0.231373))}) end)
	pcall(function() v3.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.2), NumberSequenceKeypoint.new(1, 0.6, 0.1)}) end)
	pcall(function() v3.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7, 0.259), NumberSequenceKeypoint.new(1, 1, 0)}) end)
	pcall(function() v3.Lifetime = NumberRange.new(0.8, 1.7) end)
	pcall(function() v3.Rate = 60 end)
	pcall(function() v3.Speed = NumberRange.new(2, 2) end)
	pcall(function() v3.Rotation = NumberRange.new(-360, 360) end)
	pcall(function() v3.RotSpeed = NumberRange.new(-80, 80) end)
	pcall(function() v3.SpreadAngle = Vector2.new(90, 90) end)
	pcall(function() v3.LightEmission = 1 end)
	pcall(function() v3.LightInfluence = 0 end)
	pcall(function() v3.Brightness = 4 end)
	pcall(function() v3.ZOffset = 0.6 end)
	pcall(function() v3.LockedToPart = true end)
	pcall(function() v3.EmissionDirection = Enum.NormalId.Top end)
	pcall(function() v3.Orientation = Enum.ParticleOrientation.FacingCamera end)
	pcall(function() v3.Drag = 7 end)
	pcall(function() v3.Acceleration = Vector3.new(0, 8, 0) end)
	pcall(function() v3.Squash = NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0.15), NumberSequenceKeypoint.new(1, 0, 0.5)}) end)
	pcall(function() v3.TimeScale = 0.65 end)
	pcall(function() v3.VelocityInheritance = 0 end)
	pcall(function() v3.Shape = Enum.ParticleEmitterShape.Box end)
	pcall(function() v3.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward end)
	pcall(function() v3.ShapePartial = 1 end)
	pcall(function() v3.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume end)
	pcall(function() v3.FlipbookLayout = Enum.ParticleFlipbookLayout.None end)
	pcall(function() v3.Enabled = true end)
	v3.Parent = v1

	local v4 = trackAuraInst(Instance.new("ParticleEmitter"))
	v4.Name = "extra specs"
	pcall(function() v4.Texture = "rbxassetid://8984297489" end)
	pcall(function() v4.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.933333, 0.337255, 0.52549)), ColorSequenceKeypoint.new(1, Color3.new(0.933333, 0, 0.278431))}) end)
	pcall(function() v4.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.2), NumberSequenceKeypoint.new(1, 0.6, 0.1)}) end)
	pcall(function() v4.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0.4), NumberSequenceKeypoint.new(1, 1, 0)}) end)
	pcall(function() v4.Lifetime = NumberRange.new(0.8, 1.7) end)
	pcall(function() v4.Rate = 5 end)
	pcall(function() v4.Speed = NumberRange.new(3, 3) end)
	pcall(function() v4.Rotation = NumberRange.new(-360, 360) end)
	pcall(function() v4.RotSpeed = NumberRange.new(-80, 80) end)
	pcall(function() v4.SpreadAngle = Vector2.new(90, 90) end)
	pcall(function() v4.LightEmission = 1 end)
	pcall(function() v4.LightInfluence = 0 end)
	pcall(function() v4.Brightness = 1 end)
	pcall(function() v4.ZOffset = 0.6 end)
	pcall(function() v4.LockedToPart = true end)
	pcall(function() v4.EmissionDirection = Enum.NormalId.Top end)
	pcall(function() v4.Orientation = Enum.ParticleOrientation.FacingCamera end)
	pcall(function() v4.Drag = 5 end)
	pcall(function() v4.Acceleration = Vector3.new(0, 8, 0) end)
	pcall(function() v4.Squash = NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0.15), NumberSequenceKeypoint.new(1, 0, 0.5)}) end)
	pcall(function() v4.TimeScale = 0.15 end)
	pcall(function() v4.VelocityInheritance = 0 end)
	pcall(function() v4.Shape = Enum.ParticleEmitterShape.Box end)
	pcall(function() v4.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward end)
	pcall(function() v4.ShapePartial = 1 end)
	pcall(function() v4.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume end)
	pcall(function() v4.FlipbookLayout = Enum.ParticleFlipbookLayout.None end)
	pcall(function() v4.Enabled = true end)
	v4.Parent = v1

	local v5 = trackAuraInst(Instance.new("ParticleEmitter"))
	v5.Name = "smoke1"
	pcall(function() v5.Texture = "rbxassetid://9075197234" end)
	pcall(function() v5.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.478431, 0.027451, 0.215686)), ColorSequenceKeypoint.new(1, Color3.new(0.270588, 0, 0.298039))}) end)
	pcall(function() v5.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7, 0.2), NumberSequenceKeypoint.new(1, 1, 0.1)}) end)
	pcall(function() v5.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.794118, 0.205882), NumberSequenceKeypoint.new(0.264574, 0.841176, 0.158824), NumberSequenceKeypoint.new(0.467115, 0.885294, 0.114706), NumberSequenceKeypoint.new(0.606876, 0.911765, 0.0882353), NumberSequenceKeypoint.new(0.701046, 0.932353, 0.067647), NumberSequenceKeypoint.new(0.80867, 0.955882, 0.0441176), NumberSequenceKeypoint.new(1, 1, 0)}) end)
	pcall(function() v5.Lifetime = NumberRange.new(1.4, 2.7) end)
	pcall(function() v5.Rate = 37.5 end)
	pcall(function() v5.Speed = NumberRange.new(3, 3) end)
	pcall(function() v5.Rotation = NumberRange.new(-360, 360) end)
	pcall(function() v5.RotSpeed = NumberRange.new(-80, 80) end)
	pcall(function() v5.SpreadAngle = Vector2.new(90, 90) end)
	pcall(function() v5.LightEmission = 0.075 end)
	pcall(function() v5.LightInfluence = 0 end)
	pcall(function() v5.Brightness = 0.075 end)
	pcall(function() v5.ZOffset = 0.7 end)
	pcall(function() v5.LockedToPart = true end)
	pcall(function() v5.EmissionDirection = Enum.NormalId.Top end)
	pcall(function() v5.Orientation = Enum.ParticleOrientation.FacingCamera end)
	pcall(function() v5.Drag = 7 end)
	pcall(function() v5.Acceleration = Vector3.new(0, 5, 0) end)
	pcall(function() v5.Squash = NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0.15), NumberSequenceKeypoint.new(1, 0, 0.15)}) end)
	pcall(function() v5.TimeScale = 0.45 end)
	pcall(function() v5.VelocityInheritance = 0 end)
	pcall(function() v5.Shape = Enum.ParticleEmitterShape.Box end)
	pcall(function() v5.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward end)
	pcall(function() v5.ShapePartial = 1 end)
	pcall(function() v5.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume end)
	pcall(function() v5.FlipbookLayout = Enum.ParticleFlipbookLayout.None end)
	pcall(function() v5.Enabled = true end)
	v5.Parent = v1

	local v6 = trackAuraInst(Instance.new("Attachment"))
	v6.Name = "CRUX_DemonAura_ArmL"
	pcall(function() v6.Position = Vector3.new(0, -1, 0) end)
	pcall(function() v6.Orientation = Vector3.new(0, 0, 0) end)
	pcall(function() v6.CFrame = CFrame.new(0, -1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) end)
	v6.Parent = leftArm

	local v7 = trackAuraInst(Instance.new("ParticleEmitter"))
	v7.Name = "specs"
	pcall(function() v7.Texture = "rbxassetid://8920075832" end)
	pcall(function() v7.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.933333, 0.337255, 0.52549)), ColorSequenceKeypoint.new(1, Color3.new(0.933333, 0, 0.278431))}) end)
	pcall(function() v7.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0.1), NumberSequenceKeypoint.new(1, 0.2, 0.1)}) end)
	pcall(function() v7.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7, 0.3), NumberSequenceKeypoint.new(1, 1, 0)}) end)
	pcall(function() v7.Lifetime = NumberRange.new(0.8, 1.7) end)
	pcall(function() v7.Rate = 25 end)
	pcall(function() v7.Speed = NumberRange.new(3, 3) end)
	pcall(function() v7.Rotation = NumberRange.new(-360, 360) end)
	pcall(function() v7.RotSpeed = NumberRange.new(-80, 80) end)
	pcall(function() v7.SpreadAngle = Vector2.new(90, 90) end)
	pcall(function() v7.LightEmission = 1 end)
	pcall(function() v7.LightInfluence = 0 end)
	pcall(function() v7.Brightness = 1 end)
	pcall(function() v7.ZOffset = 0.6 end)
	pcall(function() v7.LockedToPart = true end)
	pcall(function() v7.EmissionDirection = Enum.NormalId.Top end)
	pcall(function() v7.Orientation = Enum.ParticleOrientation.FacingCamera end)
	pcall(function() v7.Drag = 5 end)
	pcall(function() v7.Acceleration = Vector3.new(0, 8, 0) end)
	pcall(function() v7.Squash = NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0.15), NumberSequenceKeypoint.new(1, 0, 3)}) end)
	pcall(function() v7.TimeScale = 0.25 end)
	pcall(function() v7.VelocityInheritance = 0 end)
	pcall(function() v7.Shape = Enum.ParticleEmitterShape.Box end)
	pcall(function() v7.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward end)
	pcall(function() v7.ShapePartial = 1 end)
	pcall(function() v7.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume end)
	pcall(function() v7.FlipbookLayout = Enum.ParticleFlipbookLayout.None end)
	pcall(function() v7.Enabled = true end)
	v7.Parent = v6

	local v8 = trackAuraInst(Instance.new("ParticleEmitter"))
	v8.Name = "smoke1"
	pcall(function() v8.Texture = "rbxassetid://9075197234" end)
	pcall(function() v8.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.478431, 0.027451, 0.215686)), ColorSequenceKeypoint.new(1, Color3.new(0.270588, 0, 0.298039))}) end)
	pcall(function() v8.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7, 0.2), NumberSequenceKeypoint.new(1, 1, 0.1)}) end)
	pcall(function() v8.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.794118, 0.205882), NumberSequenceKeypoint.new(0.264574, 0.841176, 0.158824), NumberSequenceKeypoint.new(0.467115, 0.885294, 0.114706), NumberSequenceKeypoint.new(0.606876, 0.911765, 0.0882353), NumberSequenceKeypoint.new(0.701046, 0.932353, 0.067647), NumberSequenceKeypoint.new(0.80867, 0.955882, 0.0441176), NumberSequenceKeypoint.new(1, 1, 0)}) end)
	pcall(function() v8.Lifetime = NumberRange.new(1.4, 2.7) end)
	pcall(function() v8.Rate = 37.5 end)
	pcall(function() v8.Speed = NumberRange.new(3, 3) end)
	pcall(function() v8.Rotation = NumberRange.new(-360, 360) end)
	pcall(function() v8.RotSpeed = NumberRange.new(-80, 80) end)
	pcall(function() v8.SpreadAngle = Vector2.new(90, 90) end)
	pcall(function() v8.LightEmission = 0.075 end)
	pcall(function() v8.LightInfluence = 0 end)
	pcall(function() v8.Brightness = 0.075 end)
	pcall(function() v8.ZOffset = 0.7 end)
	pcall(function() v8.LockedToPart = true end)
	pcall(function() v8.EmissionDirection = Enum.NormalId.Top end)
	pcall(function() v8.Orientation = Enum.ParticleOrientation.FacingCamera end)
	pcall(function() v8.Drag = 7 end)
	pcall(function() v8.Acceleration = Vector3.new(0, 5, 0) end)
	pcall(function() v8.Squash = NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0.15), NumberSequenceKeypoint.new(1, 0, 0.15)}) end)
	pcall(function() v8.TimeScale = 0.45 end)
	pcall(function() v8.VelocityInheritance = 0 end)
	pcall(function() v8.Shape = Enum.ParticleEmitterShape.Box end)
	pcall(function() v8.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward end)
	pcall(function() v8.ShapePartial = 1 end)
	pcall(function() v8.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume end)
	pcall(function() v8.FlipbookLayout = Enum.ParticleFlipbookLayout.None end)
	pcall(function() v8.Enabled = true end)
	v8.Parent = v6

	local v9 = trackAuraInst(Instance.new("ParticleEmitter"))
	v9.Name = "extra specs"
	pcall(function() v9.Texture = "rbxassetid://8984297489" end)
	pcall(function() v9.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.933333, 0.337255, 0.52549)), ColorSequenceKeypoint.new(1, Color3.new(0.933333, 0, 0.278431))}) end)
	pcall(function() v9.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.2), NumberSequenceKeypoint.new(1, 0.6, 0.1)}) end)
	pcall(function() v9.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0.4), NumberSequenceKeypoint.new(1, 1, 0)}) end)
	pcall(function() v9.Lifetime = NumberRange.new(0.8, 1.7) end)
	pcall(function() v9.Rate = 5 end)
	pcall(function() v9.Speed = NumberRange.new(3, 3) end)
	pcall(function() v9.Rotation = NumberRange.new(-360, 360) end)
	pcall(function() v9.RotSpeed = NumberRange.new(-80, 80) end)
	pcall(function() v9.SpreadAngle = Vector2.new(90, 90) end)
	pcall(function() v9.LightEmission = 1 end)
	pcall(function() v9.LightInfluence = 0 end)
	pcall(function() v9.Brightness = 1 end)
	pcall(function() v9.ZOffset = 0.6 end)
	pcall(function() v9.LockedToPart = true end)
	pcall(function() v9.EmissionDirection = Enum.NormalId.Top end)
	pcall(function() v9.Orientation = Enum.ParticleOrientation.FacingCamera end)
	pcall(function() v9.Drag = 5 end)
	pcall(function() v9.Acceleration = Vector3.new(0, 8, 0) end)
	pcall(function() v9.Squash = NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0.15), NumberSequenceKeypoint.new(1, 0, 0.5)}) end)
	pcall(function() v9.TimeScale = 0.15 end)
	pcall(function() v9.VelocityInheritance = 0 end)
	pcall(function() v9.Shape = Enum.ParticleEmitterShape.Box end)
	pcall(function() v9.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward end)
	pcall(function() v9.ShapePartial = 1 end)
	pcall(function() v9.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume end)
	pcall(function() v9.FlipbookLayout = Enum.ParticleFlipbookLayout.None end)
	pcall(function() v9.Enabled = true end)
	v9.Parent = v6

	local v10 = trackAuraInst(Instance.new("ParticleEmitter"))
	v10.Name = "flames"
	pcall(function() v10.Texture = "http://www.roblox.com/asset/?id=5813586550" end)
	pcall(function() v10.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.811765, 0.137255, 0.294118)), ColorSequenceKeypoint.new(1, Color3.new(1, 0, 0.231373))}) end)
	pcall(function() v10.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.2), NumberSequenceKeypoint.new(1, 0.6, 0.1)}) end)
	pcall(function() v10.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7, 0.259), NumberSequenceKeypoint.new(1, 1, 0)}) end)
	pcall(function() v10.Lifetime = NumberRange.new(0.8, 1.7) end)
	pcall(function() v10.Rate = 60 end)
	pcall(function() v10.Speed = NumberRange.new(2, 2) end)
	pcall(function() v10.Rotation = NumberRange.new(-360, 360) end)
	pcall(function() v10.RotSpeed = NumberRange.new(-80, 80) end)
	pcall(function() v10.SpreadAngle = Vector2.new(90, 90) end)
	pcall(function() v10.LightEmission = 1 end)
	pcall(function() v10.LightInfluence = 0 end)
	pcall(function() v10.Brightness = 4 end)
	pcall(function() v10.ZOffset = 0.6 end)
	pcall(function() v10.LockedToPart = true end)
	pcall(function() v10.EmissionDirection = Enum.NormalId.Top end)
	pcall(function() v10.Orientation = Enum.ParticleOrientation.FacingCamera end)
	pcall(function() v10.Drag = 7 end)
	pcall(function() v10.Acceleration = Vector3.new(0, 8, 0) end)
	pcall(function() v10.Squash = NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0.15), NumberSequenceKeypoint.new(1, 0, 0.5)}) end)
	pcall(function() v10.TimeScale = 0.65 end)
	pcall(function() v10.VelocityInheritance = 0 end)
	pcall(function() v10.Shape = Enum.ParticleEmitterShape.Box end)
	pcall(function() v10.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward end)
	pcall(function() v10.ShapePartial = 1 end)
	pcall(function() v10.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume end)
	pcall(function() v10.FlipbookLayout = Enum.ParticleFlipbookLayout.None end)
	pcall(function() v10.Enabled = true end)
	v10.Parent = v6

	local v11 = trackAuraInst(Instance.new("Attachment"))
	v11.Name = "CRUX_DemonAura_EyeL"
	pcall(function() v11.Position = Vector3.new(-0.114998, 0.275, -0.638573) end)
	pcall(function() v11.Orientation = Vector3.new(0, 0, 0) end)
	pcall(function() v11.CFrame = CFrame.new(-0.114998, 0.275, -0.638573, 1, 0, 0, 0, 1, 0, 0, 0, 1) end)
	v11.Parent = headPart

	local v12 = trackAuraInst(Instance.new("ParticleEmitter"))
	v12.Name = "glow"
	pcall(function() v12.Texture = "rbxassetid://9075230254" end)
	pcall(function() v12.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.172549, 0.6)), ColorSequenceKeypoint.new(1, Color3.new(0.615686, 0, 1))}) end)
	pcall(function() v12.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0.075), NumberSequenceKeypoint.new(1, 0.2, 0.2)}) end)
	pcall(function() v12.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2, 0.2), NumberSequenceKeypoint.new(1, 1, 0)}) end)
	pcall(function() v12.Lifetime = NumberRange.new(0.7, 1.8) end)
	pcall(function() v12.Rate = 25 end)
	pcall(function() v12.Speed = NumberRange.new(0, 0) end)
	pcall(function() v12.Rotation = NumberRange.new(-70, 70) end)
	pcall(function() v12.RotSpeed = NumberRange.new(-120, 120) end)
	pcall(function() v12.SpreadAngle = Vector2.new(0, 0) end)
	pcall(function() v12.LightEmission = 1 end)
	pcall(function() v12.LightInfluence = 0 end)
	pcall(function() v12.Brightness = 1 end)
	pcall(function() v12.ZOffset = 0.35 end)
	pcall(function() v12.LockedToPart = true end)
	pcall(function() v12.EmissionDirection = Enum.NormalId.Top end)
	pcall(function() v12.Orientation = Enum.ParticleOrientation.FacingCamera end)
	pcall(function() v12.Drag = 0 end)
	pcall(function() v12.Acceleration = Vector3.new(-1, 0.33, 0.66) end)
	pcall(function() v12.Squash = NumberSequence.new({NumberSequenceKeypoint.new(0, -0.2, 0.3), NumberSequenceKeypoint.new(1, -0.2, 0.2)}) end)
	pcall(function() v12.TimeScale = 0.65 end)
	pcall(function() v12.VelocityInheritance = 0 end)
	pcall(function() v12.Shape = Enum.ParticleEmitterShape.Box end)
	pcall(function() v12.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward end)
	pcall(function() v12.ShapePartial = 1 end)
	pcall(function() v12.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume end)
	pcall(function() v12.FlipbookLayout = Enum.ParticleFlipbookLayout.None end)
	pcall(function() v12.Enabled = true end)
	v12.Parent = v11

	local v13 = trackAuraInst(Instance.new("ParticleEmitter"))
	v13.Name = "Shine"
	pcall(function() v13.Texture = "rbxassetid://8966830600" end)
	pcall(function() v13.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.0117647, 0.572549)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.0117647, 0.572549))}) end)
	pcall(function() v13.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 1, 0)}) end)
	pcall(function() v13.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.1, 0, 0), NumberSequenceKeypoint.new(0.234679, 0.0323529, 0), NumberSequenceKeypoint.new(0.389387, 0.144118, 0), NumberSequenceKeypoint.new(0.483558, 0.329412, 0), NumberSequenceKeypoint.new(0.591181, 0.573529, 0), NumberSequenceKeypoint.new(0.680867, 0.820588, 0), NumberSequenceKeypoint.new(0.752616, 0.920588, 0), NumberSequenceKeypoint.new(0.837818, 0.964706, 0), NumberSequenceKeypoint.new(1, 0.988235, 0)}) end)
	pcall(function() v13.Lifetime = NumberRange.new(5, 5) end)
	pcall(function() v13.Rate = 0.15 end)
	pcall(function() v13.Speed = NumberRange.new(0, 0) end)
	pcall(function() v13.Rotation = NumberRange.new(-360, 360) end)
	pcall(function() v13.RotSpeed = NumberRange.new(50, 50) end)
	pcall(function() v13.SpreadAngle = Vector2.new(0, 0) end)
	pcall(function() v13.LightEmission = 1 end)
	pcall(function() v13.LightInfluence = 0 end)
	pcall(function() v13.Brightness = 9.465 end)
	pcall(function() v13.ZOffset = 1 end)
	pcall(function() v13.LockedToPart = true end)
	pcall(function() v13.EmissionDirection = Enum.NormalId.Top end)
	pcall(function() v13.Orientation = Enum.ParticleOrientation.FacingCameraWorldUp end)
	pcall(function() v13.Drag = 0 end)
	pcall(function() v13.Acceleration = Vector3.new(0, 0, 0) end)
	pcall(function() v13.Squash = NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.418535, -0.0882354, 0), NumberSequenceKeypoint.new(0.560538, -0.211765, 0), NumberSequenceKeypoint.new(0.670404, -0.741177, 0), NumberSequenceKeypoint.new(0.743647, -1.8, 0), NumberSequenceKeypoint.new(0.769058, -3, 0), NumberSequenceKeypoint.new(1, -3, 0)}) end)
	pcall(function() v13.TimeScale = 0.85 end)
	pcall(function() v13.VelocityInheritance = 0 end)
	pcall(function() v13.Shape = Enum.ParticleEmitterShape.Box end)
	pcall(function() v13.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward end)
	pcall(function() v13.ShapePartial = 1 end)
	pcall(function() v13.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume end)
	pcall(function() v13.FlipbookLayout = Enum.ParticleFlipbookLayout.None end)
	pcall(function() v13.Enabled = true end)
	v13.Parent = v11

	local v14 = trackAuraInst(Instance.new("PointLight"))
	v14.Name = "PointLight"
	pcall(function() v14.Color = Color3.new(1, 0.2, 0.505882) end)
	pcall(function() v14.Brightness = 7 end)
	pcall(function() v14.Range = 4 end)
	pcall(function() v14.Shadows = true end)
	pcall(function() v14.Enabled = true end)
	v14.Parent = v11

	local v15 = trackAuraInst(Instance.new("Attachment"))
	v15.Name = "CRUX_DemonAura_EyeR"
	pcall(function() v15.Position = Vector3.new(0.115002, 0.275, -0.638573) end)
	pcall(function() v15.Orientation = Vector3.new(0, 0, 0) end)
	pcall(function() v15.CFrame = CFrame.new(0.115002, 0.275, -0.638573, 1, 0, 0, 0, 1, 0, 0, 0, 1) end)
	v15.Parent = headPart

	local v16 = trackAuraInst(Instance.new("ParticleEmitter"))
	v16.Name = "glow"
	pcall(function() v16.Texture = "rbxassetid://9075230254" end)
	pcall(function() v16.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.172549, 0.6)), ColorSequenceKeypoint.new(1, Color3.new(0.615686, 0, 1))}) end)
	pcall(function() v16.Size = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0.075), NumberSequenceKeypoint.new(1, 0.2, 0.2)}) end)
	pcall(function() v16.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2, 0.2), NumberSequenceKeypoint.new(1, 1, 0)}) end)
	pcall(function() v16.Lifetime = NumberRange.new(0.7, 1.8) end)
	pcall(function() v16.Rate = 25 end)
	pcall(function() v16.Speed = NumberRange.new(0, 0) end)
	pcall(function() v16.Rotation = NumberRange.new(-70, 70) end)
	pcall(function() v16.RotSpeed = NumberRange.new(-120, 120) end)
	pcall(function() v16.SpreadAngle = Vector2.new(0, 0) end)
	pcall(function() v16.LightEmission = 1 end)
	pcall(function() v16.LightInfluence = 0 end)
	pcall(function() v16.Brightness = 1 end)
	pcall(function() v16.ZOffset = 0.35 end)
	pcall(function() v16.LockedToPart = true end)
	pcall(function() v16.EmissionDirection = Enum.NormalId.Top end)
	pcall(function() v16.Orientation = Enum.ParticleOrientation.FacingCamera end)
	pcall(function() v16.Drag = 0 end)
	pcall(function() v16.Acceleration = Vector3.new(1, 0.33, 0.66) end)
	pcall(function() v16.Squash = NumberSequence.new({NumberSequenceKeypoint.new(0, -0.2, 0.3), NumberSequenceKeypoint.new(1, -0.2, 0.2)}) end)
	pcall(function() v16.TimeScale = 0.65 end)
	pcall(function() v16.VelocityInheritance = 0 end)
	pcall(function() v16.Shape = Enum.ParticleEmitterShape.Box end)
	pcall(function() v16.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward end)
	pcall(function() v16.ShapePartial = 1 end)
	pcall(function() v16.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume end)
	pcall(function() v16.FlipbookLayout = Enum.ParticleFlipbookLayout.None end)
	pcall(function() v16.Enabled = true end)
	v16.Parent = v15

	local v17 = trackAuraInst(Instance.new("PointLight"))
	v17.Name = "PointLight"
	pcall(function() v17.Color = Color3.new(1, 0.2, 0.505882) end)
	pcall(function() v17.Brightness = 7 end)
	pcall(function() v17.Range = 4 end)
	pcall(function() v17.Shadows = true end)
	pcall(function() v17.Enabled = true end)
	v17.Parent = v15

	local v18 = trackAuraInst(Instance.new("PointLight"))
	v18.Name = "CRUX_DemonAura_TorsoLight"
	pcall(function() v18.Color = Color3.new(0.933333, 0, 1) end)
	pcall(function() v18.Brightness = 2 end)
	pcall(function() v18.Range = 10 end)
	pcall(function() v18.Shadows = false end)
	pcall(function() v18.Enabled = true end)
	v18.Parent = torsoPart

	local v19 = trackAuraInst(Instance.new("Beam"))
	v19.Name = "First"
	pcall(function() v19.Texture = "rbxassetid://8971465962" end)
	pcall(function() v19.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.0470588, 0.141176)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.0470588, 0.141176))}) end)
	pcall(function() v19.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.109118, 0.0470588, 0), NumberSequenceKeypoint.new(0.240658, 0.0647058, 0), NumberSequenceKeypoint.new(0.431988, 0.229412, 0), NumberSequenceKeypoint.new(0.607623, 0.517647, 0), NumberSequenceKeypoint.new(0.705531, 0.782353, 0), NumberSequenceKeypoint.new(0.7713, 0.917647, 0), NumberSequenceKeypoint.new(0.844544, 0.973529, 0), NumberSequenceKeypoint.new(1, 1, 0)}) end)
	pcall(function() v19.Width0 = 1.4 end)
	pcall(function() v19.Width1 = 1.4 end)
	pcall(function() v19.CurveSize0 = 0 end)
	pcall(function() v19.CurveSize1 = 0 end)
	pcall(function() v19.TextureSpeed = 0.4 end)
	pcall(function() v19.TextureLength = 0.2 end)
	pcall(function() v19.TextureMode = Enum.TextureMode.Stretch end)
	pcall(function() v19.LightEmission = 0.3 end)
	pcall(function() v19.LightInfluence = 0 end)
	pcall(function() v19.Brightness = 1 end)
	pcall(function() v19.FaceCamera = false end)
	pcall(function() v19.Segments = 10 end)
	pcall(function() v19.ZOffset = 0 end)
	pcall(function() v19.Enabled = true end)
	v19.Parent = torsoPart

	local v20 = trackAuraInst(Instance.new("Beam"))
	v20.Name = "Second"
	pcall(function() v20.Texture = "rbxassetid://8971465962" end)
	pcall(function() v20.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.0470588, 0.141176)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.0470588, 0.141176))}) end)
	pcall(function() v20.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.0956652, 0.0382352, 0), NumberSequenceKeypoint.new(0.147982, 0.0264705, 0), NumberSequenceKeypoint.new(0.230942, 0.0705882, 0), NumberSequenceKeypoint.new(0.339312, 0.226471, 0), NumberSequenceKeypoint.new(0.458146, 0.497059, 0), NumberSequenceKeypoint.new(0.61136, 0.808824, 0), NumberSequenceKeypoint.new(0.742152, 0.967647, 0), NumberSequenceKeypoint.new(0.9, 1, 0), NumberSequenceKeypoint.new(1, 1, 0)}) end)
	pcall(function() v20.Width0 = 1.4 end)
	pcall(function() v20.Width1 = 1.4 end)
	pcall(function() v20.CurveSize0 = 0 end)
	pcall(function() v20.CurveSize1 = 0 end)
	pcall(function() v20.TextureSpeed = -0.4 end)
	pcall(function() v20.TextureLength = 0.2 end)
	pcall(function() v20.TextureMode = Enum.TextureMode.Stretch end)
	pcall(function() v20.LightEmission = 0.3 end)
	pcall(function() v20.LightInfluence = 0 end)
	pcall(function() v20.Brightness = 1 end)
	pcall(function() v20.FaceCamera = false end)
	pcall(function() v20.Segments = 10 end)
	pcall(function() v20.ZOffset = 0 end)
	pcall(function() v20.Enabled = true end)
	v20.Parent = torsoPart
end

local function setDemonAura(enabled)
	Config.Visuals.DemonAura = enabled == true
	if Config.Visuals.DemonAura then
		if LocalPlayer.Character then
			applyDemonAuraToCharacter(LocalPlayer.Character)
		end
		if not AuraCharConn then
			AuraCharConn = trackConn(LocalPlayer.CharacterAdded:Connect(function(newChar)
				if Config.Visuals.DemonAura then
					task.wait(0.2)
					applyDemonAuraToCharacter(newChar)
				end
			end))
		end
	else
		clearDemonAura()
	end
end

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

local applyMobileTogglePosition
local applyUISizeAndScale
local rebuildCurrentPage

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

	setFastshot(Config.Fastshot.Enabled == true)
	setRagebot(Config.Ragebot.Enabled == true)
	setVoidSpam(Config.Ragebot.VoidSpam == true)
	setDesync(Config.Ragebot.Desync == true)
	setDemonAura(Config.Visuals and Config.Visuals.DemonAura == true)
	setCosmeticsUnlock(Config.Cosmetics.UnlockAll == true)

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
-- 8. CRUX UI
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
	make("UIListLayout", {
		Padding = UDim.new(0, 6),
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, body)
	return box, body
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
			toggle(b, "ESP", Config.SilentAim.ESP, function(v)
				Config.SilentAim.ESP = v
				if not v then
					for plr in pairs(ESPObjects) do
						removeESP(plr)
					end
				end
			end)

			local f, fb = section(right, "Silent Aim FOV & Range")
			f.Size = UDim2.new(1, 0, 0, 210)
			toggle(fb, "Show SA FOV", Config.SilentAim.ShowFOV, function(v) Config.SilentAim.ShowFOV = v end)
			slider(fb, "FOV Radius", 10, 500, Config.SilentAim.FOV, " px", function(v) Config.SilentAim.FOV = v end)
			slider(fb, "Max Distance", 25, 1000, Config.SilentAim.MaxHitDistance, " studs", function(v) Config.SilentAim.MaxHitDistance = v end)

		elseif name == "Fastshot" then
			cards.Size = UDim2.new(1, -6, 0, 230)
			local a, b = section(left, "Fastshot Settings")
			a.Size = UDim2.new(1, 0, 0, 190)
			toggle(b, "Enable Fastshot", Config.Fastshot.Enabled, function(v)
				setFastshot(v)
			end)
			label(b, "Modifies ItemLibrary spread, recoil, and cooldown values (GameId 6035872082) and restores backups when toggled off.", 11, theme.muted).Size = UDim2.new(1, 0, 0, 56)

		elseif name == "Ragebot" then
			cards.Size = UDim2.new(1, -6, 0, 660)
			local a, b = section(left, "Head Ragebot & Void Spam")
			a.Size = UDim2.new(1, 0, 0, 620)
			toggle(b, "Enable Head Ragebot", Config.Ragebot.Enabled, function(v)
				setRagebot(v)
			end)
			toggle(b, "Immunity Check", Config.Ragebot.ImmunityCheck, function(v)
				Config.Ragebot.ImmunityCheck = v
			end)
			toggle(b, "Anti Katana", Config.Ragebot.AntiKatana, function(v)
				Config.Ragebot.AntiKatana = v
			end)
			toggle(b, "Shield Check", Config.Ragebot.ShieldCheck, function(v)
				Config.Ragebot.ShieldCheck = v
			end)
			toggle(b, "FOV Filter", Config.Ragebot.FovCheck, function(v)
				Config.Ragebot.FovCheck = v
				if _rageFovCircle then
					_rageFovCircle.Visible = Config.Ragebot.Enabled and v and main.Visible
				end
			end)
			toggle(b, "Void Spam", Config.Ragebot.VoidSpam, function(v)
				setVoidSpam(v)
			end)
			toggle(b, "Cam Lock (Void)", Config.Ragebot.CamLock, function(v)
				setVoidCamLock(v)
			end)
			toggle(b, "Desync", Config.Ragebot.Desync, function(v)
				setDesync(v)
			end)
			toggle(b, "Projectile TP (Head)", Config.Ragebot.ProjTP, function(v)
				Config.Ragebot.ProjTP = v
				if Config.Ragebot.Enabled then
					_startPTP(v)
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
			slider(b, "Void Y", -250, -10, math.abs(Config.Ragebot.VoidY), " studs", function(v)
				Config.Ragebot.VoidY = -math.abs(v)
			end)

			local rCard, rb = section(right, "Head Hit Tuning & Range")
			rCard.Size = UDim2.new(1, 0, 0, 320)
			slider(rb, "Head Aim Offset (x10)", -10, 10, math.floor((Config.Ragebot.HeadOffsetY or 0.15) * 10 + 0.5), "", function(v)
				Config.Ragebot.HeadOffsetY = v / 10
			end)
			slider(rb, "Fire Interval (ms)", 10, 250, math.floor((Config.Ragebot.FireInterval or 0.04) * 1000 + 0.5), " ms", function(v)
				Config.Ragebot.FireInterval = math.max(0.01, v / 1000)
			end)
			slider(rb, "Void XZ Spread", 0, 120, Config.Ragebot.VoidXZ, " studs", function(v)
				Config.Ragebot.VoidXZ = v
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
		Size = UDim2.new(0.49, 0, 0, 320),
		BackgroundTransparency = 1,
	}, scroll)
	local right = make("Frame", {
		Position = UDim2.new(0.51, 0, 0, 0),
		Size = UDim2.new(0.49, 0, 0, 320),
		BackgroundTransparency = 1,
	}, scroll)

	local cCard, cb = section(left, "Config Create & Save")
	cCard.Size = UDim2.new(1, 0, 0, 275)

	local statusLbl = label(cb, "Status: Ready", 10, theme.muted)
	statusLbl.Size = UDim2.new(1, 0, 0, 24)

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
	mCard.Size = UDim2.new(1, 0, 0, 275)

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
	local l = make("Frame", {
		Size = UDim2.new(0.54, 0, 0, 360),
		BackgroundTransparency = 1,
	}, scroll)
	local a, b = section(l, name)
	a.Size = UDim2.new(1, 0, 0, 325)

	if name == "Visuals" then
		toggle(b, "Demon Aura", Config.Visuals.DemonAura, function(v)
			setDemonAura(v)
		end)
		label(b, "Toggles Demon Aura particles, lights, and beams on your character and persists across respawns.", 11, theme.muted).Size = UDim2.new(1, 0, 0, 50)
	elseif name == "Cosmetics" then
		toggle(b, "Unlock All Cosmetics", Config.Cosmetics.UnlockAll, function(v)
			setCosmeticsUnlock(v)
		end)
		label(b, "Toggles Rivals cosmetic inventory unlock, skin/wrap/charm hooks, and restores on disable.", 11, theme.muted).Size = UDim2.new(1, 0, 0, 50)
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

local pagesNames = { "Combat", "Visuals", "Players", "World", "Misc", "Cosmetics", "Config", "Settings" }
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
	setRagebot(false)
	setVoidSpam(false)
	setDesync(false)
	setDemonAura(false)
	setCosmeticsUnlock(false)

	pcall(function() RunService:UnbindFromRenderStep("crux_ragebot_aim") end)
	pcall(function() RunService:UnbindFromRenderStep("_riv_vs_cam") end)
	pcall(function() RunService:UnbindFromRenderStep("_wbDs") end)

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
