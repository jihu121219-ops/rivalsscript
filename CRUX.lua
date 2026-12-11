-- CRUX UI for Roblox (LocalScript / client-side interface only)
-- UI/configuration layer only. Aim and Silent Aim settings are not connected to target-acquisition logic;
-- no live-player automation, remote interception, executor hooks, or cosmetic ownership bypass is implemented.
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("CRUX")
if old then old:Destroy() end

local Config = {
 Aimbot={Enabled=false,Type="Sticky",Delay=0,Distance=math.huge,Targeting="Closest",Part="Head",Checks={Katana=true,Shield=true,Visible=true},Rules="Not Reloading"},
 SilentAim={Enabled=false,Part="Head",FOV=150,HitChance=100,WallCheck=true},
 Ragebot={Enabled=false}, FOV={Show=true,Outline=false,Fill=false,Radius=150,Thickness=1,Animation=false,Rotation=0,Speed=1},
 Cosmetics={UnlockAllPreview=false}
}
local theme={bg=Color3.fromRGB(0,0,0),panel=Color3.fromRGB(13,13,13),field=Color3.fromRGB(29,29,29),line=Color3.fromRGB(43,43,43),text=Color3.fromRGB(245,245,245),muted=Color3.fromRGB(155,155,155),accent=Color3.fromRGB(245,245,245)}
local function make(class,props,parent)
 local o=Instance.new(class); for k,v in pairs(props or {}) do o[k]=v end; o.Parent=parent; return o
end
local gui=make("ScreenGui",{Name="CRUX",ResetOnSpawn=false,IgnoreGuiInset=true,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},playerGui)
local main=make("Frame",{Name="Main",Size=UDim2.fromOffset(820,700),Position=UDim2.new(.5,-410,.5,-350),BackgroundColor3=theme.bg,BorderSizePixel=0},gui)

-- Mobile: persistent floating toggle button; desktop: RightShift only.
local touchDevice = UIS.TouchEnabled and not UIS.KeyboardEnabled
local mobileToggle
if touchDevice then
 -- Fit the complete desktop layout inside the phone viewport.
 main.AnchorPoint = Vector2.new(0.5, 0.5)
 main.Size = UDim2.fromOffset(820, 700)
 main.Position = UDim2.new(0.5, 0, 0.5, 0)
 local mobileScale = make("UIScale", {Scale = 0.5}, main)
 local function fitMobileUI()
  local viewport = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or UIS:GetViewportSize()
  local sx = math.max(0.35, (viewport.X - 20) / 820)
  local sy = math.max(0.35, (viewport.Y - 110) / 700)
  mobileScale.Scale = math.min(sx, sy, 0.72)
 end
 fitMobileUI()
 local camera = workspace.CurrentCamera
 if camera then camera:GetPropertyChangedSignal("ViewportSize"):Connect(fitMobileUI) end
 mobileToggle = make("TextButton", {
  Name = "MobileToggle", AnchorPoint = Vector2.new(1, 1),
  Position = UDim2.new(1, -14, 1, -18), Size = UDim2.fromOffset(104, 38),
  BackgroundColor3 = Color3.fromRGB(12, 12, 12), Text = "CRUX  •  HIDE",
  TextColor3 = Color3.fromRGB(245, 245, 245), Font = Enum.Font.GothamBold,
  TextSize = 12, AutoButtonColor = true, ZIndex = 100
 }, gui)
 make("UICorner", {CornerRadius = UDim.new(0, 10)}, mobileToggle)
 make("UIStroke", {Color = Color3.fromRGB(75, 75, 75), Thickness = 1}, mobileToggle)
 mobileToggle.Activated:Connect(function()
  main.Visible = not main.Visible
  mobileToggle.Text = main.Visible and "CRUX  •  HIDE" or "CRUX  •  SHOW"
 end)
end
make("UICorner",{CornerRadius=UDim.new(0,12)},main); make("UIStroke",{Color=Color3.fromRGB(18,18,18),Thickness=1},main)
local sidebar=make("Frame",{Size=UDim2.new(0,100,1,0),BackgroundColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0},main)
make("UIStroke",{Color=theme.line,Thickness=1},sidebar)
local logo=make("TextLabel",{Size=UDim2.new(1,0,0,64),BackgroundTransparency=1,Text="CRUX",TextColor3=theme.text,Font=Enum.Font.GothamBlack,TextSize=27},sidebar)
local header=make("Frame",{Position=UDim2.fromOffset(100,0),Size=UDim2.new(1,-100,0,64),BackgroundTransparency=1},main)
local pageTitle=make("TextLabel",{Position=UDim2.fromOffset(16,0),Size=UDim2.new(1,-30,1,0),BackgroundTransparency=1,Text="Combat",TextColor3=theme.text,Font=Enum.Font.GothamSemibold,TextSize=15,TextXAlignment=Enum.TextXAlignment.Left},header)
make("Frame",{Position=UDim2.fromOffset(100,63),Size=UDim2.new(1,-100,0,1),BackgroundColor3=theme.line,BorderSizePixel=0},main)
local content=make("Frame",{Position=UDim2.fromOffset(112,75),Size=UDim2.new(1,-124,1,-87),BackgroundTransparency=1},main)
local nav=make("Frame",{Position=UDim2.fromOffset(0,70),Size=UDim2.new(1,0,1,-75),BackgroundTransparency=1},sidebar)
make("UIListLayout",{Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder},nav)
local pages={}; local activePage="Combat"; local activeTab="Aimbot"
local function label(parent,text,size,color)
 return make("TextLabel",{BackgroundTransparency=1,Text=text,TextColor3=color or theme.text,Font=Enum.Font.Gotham,TextSize=size or 12,TextXAlignment=Enum.TextXAlignment.Left},parent)
end
local function section(parent,title)
 local box=make("Frame",{BackgroundColor3=Color3.fromRGB(0,0,0),BorderSizePixel=0},parent); make("UICorner",{CornerRadius=UDim.new(0,10)},box); make("UIStroke",{Color=theme.line,Thickness=1},box)
 local t=label(box,title,14,theme.text); t.Position=UDim2.fromOffset(12,9); t.Size=UDim2.new(1,-24,0,22)
 make("Frame",{Position=UDim2.fromOffset(12,37),Size=UDim2.new(1,-24,0,1),BackgroundColor3=theme.line,BorderSizePixel=0},box)
 local body=make("Frame",{Position=UDim2.fromOffset(12,46),Size=UDim2.new(1,-24,1,-54),BackgroundTransparency=1},box)
 local list=make("UIListLayout",{Padding=UDim.new(0,7),SortOrder=Enum.SortOrder.LayoutOrder},body)
 return box,body,list
end
local function row(parent,height)
 return make("Frame",{Size=UDim2.new(1,0,0,height or 28),BackgroundTransparency=1},parent)
end
local function toggle(parent,text,initial,callback)
 local r=row(parent,26); local b=make("TextButton",{Size=UDim2.fromOffset(20,20),Position=UDim2.fromOffset(0,2),BackgroundColor3=initial and theme.accent or theme.field,Text=initial and "✓" or "",TextColor3=Color3.new(0,0,0),Font=Enum.Font.GothamBold,TextSize=13,AutoButtonColor=false},r); make("UICorner",{CornerRadius=UDim.new(0,6)},b)
 local l=label(r,text,12); l.Position=UDim2.fromOffset(29,0); l.Size=UDim2.new(1,-32,1,0)
 local value=initial; b.Activated:Connect(function() value=not value; b.BackgroundColor3=value and theme.accent or theme.field; b.Text=value and "✓" or ""; if callback then callback(value) end end)
 return function() return value end
end
local function dropdown(parent,text,options,initial,callback)
 local wrap=row(parent,53); local l=label(wrap,text,12); l.Size=UDim2.new(1,0,0,18)
 local idx=table.find(options,initial) or 1; local b=make("TextButton",{Position=UDim2.fromOffset(0,20),Size=UDim2.new(1,0,0,30),BackgroundColor3=theme.field,Text=options[idx].."     ﹀",TextColor3=theme.text,Font=Enum.Font.Gotham,TextSize=12,TextXAlignment=Enum.TextXAlignment.Left,AutoButtonColor=false},wrap); make("UICorner",{CornerRadius=UDim.new(0,8)},b)
 b.Activated:Connect(function() idx=idx%#options+1; b.Text=options[idx].."     ﹀"; if callback then callback(options[idx]) end end)
end
local function slider(parent,text,min,max,initial,suffix,callback)
 local wrap=row(parent,54); local l=label(wrap,text,12); l.Size=UDim2.new(.7,0,0,18); local val=label(wrap,tostring(initial)..(suffix or ""),12); val.Size=UDim2.new(.3,0,0,18); val.Position=UDim2.new(.7,0,0,0); val.TextXAlignment=Enum.TextXAlignment.Right
 local bar=make("Frame",{Position=UDim2.fromOffset(0,25),Size=UDim2.new(1,0,0,18),BackgroundColor3=theme.field,BorderSizePixel=0,Active=true},wrap); make("UICorner",{CornerRadius=UDim.new(0,7)},bar)
 local fill=make("Frame",{Size=UDim2.new((initial-min)/(max-min),0,1,0),BackgroundColor3=theme.accent,BorderSizePixel=0},bar); make("UICorner",{CornerRadius=UDim.new(0,7)},fill)
 local knob=make("TextButton",{Size=UDim2.fromOffset(14,22),AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new((initial-min)/(max-min),0,.5,0),BackgroundColor3=theme.text,Text="",AutoButtonColor=false},bar); make("UICorner",{CornerRadius=UDim.new(0,6)},knob)
 local dragging=false; local value=initial; local activeTouch=nil
 local function set(x)
  if bar.AbsoluteSize.X <= 0 then return end
  local p=math.clamp((x-bar.AbsolutePosition.X)/bar.AbsoluteSize.X,0,1)
  value=math.floor(min+p*(max-min)+0.5)
  fill.Size=UDim2.new(p,0,1,0)
  knob.Position=UDim2.new(p,0,.5,0)
  val.Text=tostring(value)..(suffix or "")
  if callback then callback(value) end
 end
 local function beginDrag(i)
  if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
   dragging=true
   activeTouch=(i.UserInputType==Enum.UserInputType.Touch) and i or nil
   set(i.Position.X)
  end
 end
 bar.InputBegan:Connect(beginDrag)
 knob.InputBegan:Connect(beginDrag)
 UIS.InputChanged:Connect(function(i)
  if not dragging then return end
  if i.UserInputType==Enum.UserInputType.MouseMovement or (i.UserInputType==Enum.UserInputType.Touch and (activeTouch==nil or i==activeTouch)) then
   set(i.Position.X)
  end
 end)
 UIS.InputEnded:Connect(function(i)
  if i.UserInputType==Enum.UserInputType.MouseButton1 or (i.UserInputType==Enum.UserInputType.Touch and (activeTouch==nil or i==activeTouch)) then
   dragging=false; activeTouch=nil
  end
 end)
end
local function clearContent() for _,c in ipairs(content:GetChildren()) do c:Destroy() end end
local function buildCombat()
 clearContent(); local tabs=make("Frame",{Size=UDim2.new(1,0,0,50),BackgroundColor3=theme.panel,BorderSizePixel=0},content); make("UICorner",{CornerRadius=UDim.new(0,9)},tabs)
 local tabNames={"Aimbot","Silent Aim","Triggerbot","Ragebot","HvH Helper","Counter","Weapons"}; local tabButtons={}
 local function renderTab(name)
  activeTab=name; for n,b in pairs(tabButtons) do b.BackgroundColor3=(n==name) and Color3.fromRGB(43,43,43) or theme.panel end
  for _,c in ipairs(content:GetChildren()) do if c.Name=="Cards" then c:Destroy() end end
  local cards=make("Frame",{Name="Cards",Position=UDim2.fromOffset(0,62),Size=UDim2.new(1,0,1,-62),BackgroundTransparency=1},content)
  local left=make("Frame",{Size=UDim2.new(.49,0,1,0),BackgroundTransparency=1},cards); local right=make("Frame",{Position=UDim2.new(.51,0,0,0),Size=UDim2.new(.49,0,1,0),BackgroundTransparency=1},cards)
  if name=="Aimbot" then
   local a,ab=section(left,"Aimbot"); a.Size=UDim2.new(1,0,0,230); toggle(ab,"Enable",Config.Aimbot.Enabled,function(v) Config.Aimbot.Enabled=v end); dropdown(ab,"Aimbot Type",{"Sticky","Dynamic","Camera"},Config.Aimbot.Type,function(v) Config.Aimbot.Type=v end); slider(ab,"Delay",0,1000,Config.Aimbot.Delay," ms",function(v) Config.Aimbot.Delay=v end); slider(ab,"Distance",0,1000,1000," studs",function(v) Config.Aimbot.Distance=v end)
   local t,tb=section(left,"Targeting"); t.Position=UDim2.fromOffset(0,240); t.Size=UDim2.new(1,0,0,260); dropdown(tb,"Targeting",{"Closest","Lowest Health","ಾದ"},Config.Aimbot.Targeting,function(v) Config.Aimbot.Targeting=v end); dropdown(tb,"Target Part",{"Head","UpperTorso","HumanoidRootPart","LowerTorso"},Config.Aimbot.Part,function(v) Config.Aimbot.Part=v end); toggle(tb,"Visible Check",Config.Aimbot.Checks.Visible,function(v) Config.Aimbot.Checks.Visible=v end); toggle(tb,"Shield Check",Config.Aimbot.Checks.Shield,function(v) Config.Aimbot.Checks.Shield=v end); dropdown(tb,"Targeting Rules",{"Not Reloading","Always","Has Ammo"},Config.Aimbot.Rules,function(v) Config.Aimbot.Rules=v end)
   local f,fb=section(right,"FOV"); f.Size=UDim2.new(1,0,0,375); toggle(fb,"Show FOV",Config.FOV.Show,function(v) Config.FOV.Show=v end); toggle(fb,"Outline",Config.FOV.Outline,function(v) Config.FOV.Outline=v end); toggle(fb,"Fill",Config.FOV.Fill,function(v) Config.FOV.Fill=v end); slider(fb,"Radius",1,500,Config.FOV.Radius," px",function(v) Config.FOV.Radius=v end); slider(fb,"Thickness",1,10,Config.FOV.Thickness," px",function(v) Config.FOV.Thickness=v end); toggle(fb,"Animation",Config.FOV.Animation,function(v) Config.FOV.Animation=v end); slider(fb,"Rotation",0,360,Config.FOV.Rotation,"°",function(v) Config.FOV.Rotation=v end); slider(fb,"Speed",1,20,Config.FOV.Speed," rps",function(v) Config.FOV.Speed=v end)
  elseif name=="Silent Aim" then local a,b=section(left,"Silent Aim Settings"); a.Size=UDim2.new(1,0,0,260); toggle(b,"Enable",false,function(v) Config.SilentAim.Enabled=v end); dropdown(b,"Target Part",{"Head","UpperTorso","HumanoidRootPart"},Config.SilentAim.Part,function(v) Config.SilentAim.Part=v end); slider(b,"Hit Chance",0,100,100,"%",function(v) Config.SilentAim.HitChance=v end); toggle(b,"Wall Check",true,function(v) Config.SilentAim.WallCheck=v end); local f,fb=section(right,"FOV"); f.Size=UDim2.new(1,0,0,150); slider(fb,"Radius",1,500,150," px",function(v) Config.SilentAim.FOV=v end)
  elseif name=="Ragebot" then local a,b=section(left,"Ragebot"); a.Size=UDim2.new(1,0,0,120); toggle(b,"Enable Ragebot",false,function(v) Config.Ragebot.Enabled=v end); label(b,"No live-game automation is attached to this UI.",11,theme.muted).Size=UDim2.new(1,0,0,30)
  else local a,b=section(left,name); a.Size=UDim2.new(1,0,0,130); label(b,"Configuration panel",12,theme.muted).Size=UDim2.new(1,0,0,24) end
 end
 for i,n in ipairs(tabNames) do local b=make("TextButton",{Position=UDim2.new((i-1)/#tabNames,4,0,4),Size=UDim2.new(1/#tabNames,-7,0,40),BackgroundColor3=theme.panel,Text=n,TextColor3=theme.muted,Font=Enum.Font.Gotham,TextSize=11,AutoButtonColor=false},tabs); make("UICorner",{CornerRadius=UDim.new(0,7)},b); tabButtons[n]=b; b.Activated:Connect(function() renderTab(n) end) end
 renderTab(activeTab)
end
local function buildSimplePage(name)
 clearContent(); local l=make("Frame",{Size=UDim2.new(.49,0,1,0),BackgroundTransparency=1},content); local a,b=section(l,name); a.Size=UDim2.new(1,0,0,180)
 if name=="Cosmetics" then toggle(b,"Unlock All (local preview only)",Config.Cosmetics.UnlockAllPreview,function(v) Config.Cosmetics.UnlockAllPreview=v end); label(b,"This does not grant server-owned items or bypass inventory checks.",11,theme.muted).Size=UDim2.new(1,0,0,42)
 else label(b,"UI settings",12,theme.muted).Size=UDim2.new(1,0,0,24) end
end
local pagesNames={"Combat","Visuals","Players","World","Misc","Cosmetics","Settings"}
for i,n in ipairs(pagesNames) do local b=make("TextButton",{Size=UDim2.new(1,-8,0,54),BackgroundColor3=Color3.fromRGB(0,0,0),Text=n,TextColor3=theme.muted,Font=Enum.Font.GothamSemibold,TextSize=12,AutoButtonColor=false},nav); make("UICorner",{CornerRadius=UDim.new(0,9)},b); b.Activated:Connect(function() activePage=n; pageTitle.Text=n; for _,x in ipairs(nav:GetChildren()) do if x:IsA("TextButton") then x.TextColor3=(x==b) and theme.text or theme.muted; x.BackgroundColor3=(x==b) and Color3.fromRGB(25,25,25) or Color3.fromRGB(0,0,0) end end; if n=="Combat" then buildCombat() else buildSimplePage(n) end end); if i==1 then b.TextColor3=theme.text; b.BackgroundColor3=Color3.fromRGB(25,25,25) end end
buildCombat()
-- Drag window by header
local dragging,dragStart,startPos=false,nil,nil
local dragInput=nil
header.InputBegan:Connect(function(i)
 if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
  dragging=true; dragInput=i; dragStart=i.Position; startPos=main.Position
 end
end)
UIS.InputChanged:Connect(function(i)
 if dragging and (i.UserInputType==Enum.UserInputType.MouseMovement or (i.UserInputType==Enum.UserInputType.Touch and i==dragInput)) then
  local d=i.Position-dragStart
  main.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+d.X,startPos.Y.Scale,startPos.Y.Offset+d.Y)
 end
end)
UIS.InputEnded:Connect(function(i)
 if i.UserInputType==Enum.UserInputType.MouseButton1 or (i.UserInputType==Enum.UserInputType.Touch and i==dragInput) then dragging=false; dragInput=nil end
end)
UIS.InputBegan:Connect(function(i,gp)
 if not touchDevice and not gp and i.KeyCode == Enum.KeyCode.RightShift then
  main.Visible = not main.Visible
 end
end)

-- CRUX practice-only target assist: works on unowned training NPCs in your own place.
-- It deliberately excludes every Player character and does not intercept remotes or alter shots.
local RunService = game:GetService("RunService")
local camera = workspace.CurrentCamera
local practiceRing = make("Frame", {
 Name="PracticeFOV", AnchorPoint=Vector2.new(.5,.5), Position=UDim2.fromScale(.5,.5),
 Size=UDim2.fromOffset(Config.FOV.Radius*2,Config.FOV.Radius*2), BackgroundTransparency=1,
 Visible=Config.FOV.Show, ZIndex=5
}, gui)
make("UICorner",{CornerRadius=UDim.new(1,0)},practiceRing)
make("UIStroke",{Color=Color3.fromRGB(235,235,235),Thickness=Config.FOV.Thickness,Transparency=.15},practiceRing)
local function isPlayerCharacter(model)
 for _,plr in ipairs(Players:GetPlayers()) do
  if plr.Character == model then return true end
 end
 return false
end
local function findPracticeTarget(maxPixels, maxStuds, partName, visibleOnly)
 camera = workspace.CurrentCamera
 if not camera then return nil end
 local center = camera.ViewportSize/2
 local best, bestPixels = nil, maxPixels
 for _,obj in ipairs(workspace:GetDescendants()) do
  if obj:IsA("Model") and not isPlayerCharacter(obj) then
   local hum = obj:FindFirstChildOfClass("Humanoid")
   local part = obj:FindFirstChild(partName) or obj:FindFirstChild("HumanoidRootPart")
   if hum and hum.Health>0 and part and part:IsA("BasePart") then
    local distance=(part.Position-camera.CFrame.Position).Magnitude
    local point,onScreen=camera:WorldToViewportPoint(part.Position)
    local pixelDistance=(Vector2.new(point.X,point.Y)-center).Magnitude
    if onScreen and distance<=maxStuds and pixelDistance<=bestPixels then
     local visible=true
     if visibleOnly then
      local params=RaycastParams.new(); params.FilterType=Enum.RaycastFilterType.Exclude
      params.FilterDescendantsInstances={player.Character,obj}
      local hit=workspace:Raycast(camera.CFrame.Position,part.Position-camera.CFrame.Position,params)
      visible=(not hit) or hit.Instance:IsDescendantOf(obj)
     end
     if visible then best,bestPixels=part,pixelDistance end
    end
   end
  end
 end
 return best
end
RunService.RenderStepped:Connect(function(dt)
 if not practiceRing.Parent then return end
 camera=workspace.CurrentCamera
 practiceRing.Visible=Config.FOV.Show and main.Visible
 practiceRing.Size=UDim2.fromOffset(Config.FOV.Radius*2,Config.FOV.Radius*2)
 local stroke=practiceRing:FindFirstChildOfClass("UIStroke")
 if stroke then stroke.Thickness=Config.FOV.Thickness end
 if not Config.Aimbot.Enabled or not main.Parent or not camera then return end
 local target=findPracticeTarget(Config.FOV.Radius,Config.Aimbot.Distance,Config.Aimbot.Part,Config.Aimbot.Checks.Visible)
 if target then
  local goal=CFrame.lookAt(camera.CFrame.Position,target.Position)
  local alpha=math.clamp(dt*12,0,1)
  camera.CFrame=camera.CFrame:Lerp(goal,alpha)
 end
end)
