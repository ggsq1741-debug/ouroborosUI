local SCRIPT_NAME = "港猫的Wanted中国🇨🇳希望"
local SCRIPT_VERSION = "v9.8.1"

local Library
local Window

local ok, result = pcall(function()
    local url = "https://raw.githubusercontent.com/sixfourshi/Games/refs/heads/main/fip?cb=" .. tostring(os.time())
    local chunk, compileErr = loadstring(game:HttpGet(url))
    if type(chunk) ~= "function" then
        error("library failed to compile: " .. tostring(compileErr), 0)
    end
    local lib = chunk()
    if type(lib) ~= "table" then
        error("library file did not return a table", 0)
    end
    return lib
end)
if not ok then
    error("failed to load UI library: " .. tostring(result), 0)
end
Library = result
Library:SetDefaultTheme("Midnight")

Window = Library:CreateWindow({
    Name = SCRIPT_NAME,
    LoadingSubtitle = SCRIPT_VERSION,
    ToggleUIKeybind = "F",
    ConfigurationSaving = { Enabled = true, FolderName = "WantedUI", FileName = "default" },
    ToggleButton = { Platform = "Mobile", Icon = customIcon, Image = customIcon, IconImage = customIcon },
    Home = {
        Title = "欢迎使用 " .. SCRIPT_NAME,
        Tier = SCRIPT_VERSION,
        Discord = "QQ售后1109337389",
        Website = "https://t.me/gangmao0259",
        Stats = { "在线人数", "会话时长", "FPS", "Ping" },
    },
})

local MainTab   = Window:CreateTab({ Name = "玩家",       Icon = "users" })
local tankeTab   = Window:CreateTab({ Name = "新版坦克+地堡",       Icon = "car" })
local flupTab = Window:CreateTab({ Name = "防录屏设置选项",     Icon = "rbxassetid://7733655834" })
local qiangTab = Window:CreateTab({ Name = "枪械属性修改",     Icon = "rbxassetid://140713420056179" })
local hunhuanTab  = Window:CreateTab({ Name = "太极魂环",       Icon = "badge" })
local CrossTab  = Window:CreateTab({ Name = "准心",       Icon = "crosshair" })
local MusicTab  = Window:CreateTab({ Name = "音乐",       Icon = "music" })
local SwingTab  = Window:CreateTab({ Name = "甩飞",       Icon = "wind" })
local CarTab    = Window:CreateTab({ Name = "亚洲车王",   Icon = "car" })
local FarmTab   = Window:CreateTab({ Name = "自动农场",   Icon = "wheat" })
local RemoteTab = Window:CreateTab({ Name = "远程击杀",   Icon = "target" })
local AuraTab   = Window:CreateTab({ Name = "光环",       Icon = "award" })
local AimTab    = Window:CreateTab({ Name = "辅助瞄准",   Icon = "crosshair" })
local RangeTab  = Window:CreateTab({ Name = "范围",       Icon = "move" })
local SilentTab = Window:CreateTab({ Name = "子弹追踪",   Icon = "target" })
local ESPTab    = Window:CreateTab({ Name = "ESP",        Icon = "eye" })
local ESP2Tab   = Window:CreateTab({ Name = "ESP2",       Icon = "eye" })
local ItemTab   = Window:CreateTab({ Name = "物品ESP",    Icon = "box" })
local DeleteTab = Window:CreateTab({ Name = "删除",       Icon = "trash-2" })
local FunTab    = Window:CreateTab({ Name = "娱乐",       Icon = "zap" })
local ShopTab   = Window:CreateTab({ Name = "购买",       Icon = "shopping-cart" })
local FPSTab   = Window:CreateTab({ Name = "FPS优化",       Icon = "rbxassetid://94212016861936" })
local SettingsTab = Window:CreateTab({ Name = "设置",     Icon = "settings" })

local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local UIS=game:GetService("UserInputService")
local RS=game:GetService("ReplicatedStorage")
local LP=Players.LocalPlayer

local function N(t,c,d) Library:Notify({Title=t or "通知",Content=c or "本次更新了远程吸取坦克无伤刷",Type="Info",Duration=d or 3}) end

local BLOCK_VEL, BLOCK_FLY = false, false
do
    local m = getrawmetatable(game)
    local o = m.__index
    setreadonly(m, false)
    m.__index = newcclosure(function(s, k)
        if (BLOCK_VEL or BLOCK_FLY)
            and (k == "AssemblyLinearVelocity" or k == "Velocity")
            and typeof(s) == "Instance"
            and s:IsA("BasePart") then
            return Vector3.zero
        end
        return o(s, k)
    end)
    setreadonly(m, true)
end

Library:Notify({Title="更新",Content="12/20更新了什么我也不知道",Type="Success",Duration=35})

local PG_Main_L1 = MainTab:AddLeftGroupbox({Name="联系信息",Icon="info"})
PG_Main_L1:CreateButton({Name="查看联系方式",Callback=function() Library:Notify({Title="联系方式",Content="QQ：1109337389\ndc：https://discord.gg/rEAd5RdNe",Type="Info",Duration=15}) end})

local PG_Main_L2 = MainTab:AddLeftGroupbox({Name="移动增强",Icon="zap"})
local curSpeed,speedConn=1,nil
local function updChar()
    local c=LP.Character; local h=c and c:FindFirstChildOfClass("Humanoid")
    if speedConn then speedConn:Disconnect(); speedConn=nil end
    if not h or curSpeed<=1 then return end
    speedConn=RunService.Heartbeat:Connect(function(dt)
        local cc=LP.Character; if not cc then return end
        local hh=cc:FindFirstChildOfClass("Humanoid")
        if hh and hh.MoveDirection.Magnitude>0 then cc:TranslateBy(hh.MoveDirection*curSpeed*dt) end
    end)
end
LP.CharacterAdded:Connect(updChar); task.spawn(updChar)
PG_Main_L2:CreateSlider({Name="超级快跑",Range={1,200},Increment=1,CurrentValue=1,Flag="SuperRun",Callback=function(v) curSpeed=v; updChar() end})

local isInfJump,isHighJump=false,false
local highJumpVel=300
UIS.JumpRequest:Connect(function()
    local c=LP.Character; if not c then return end
    local h=c:FindFirstChildOfClass("Humanoid"); if not h then return end
    if isHighJump then
        local hrp=c:FindFirstChild("HumanoidRootPart")
        if hrp then
            h:ChangeState(Enum.HumanoidStateType.Jumping)
            hrp.AssemblyLinearVelocity=Vector3.new(hrp.AssemblyLinearVelocity.X,highJumpVel,hrp.AssemblyLinearVelocity.Z)
        end
    elseif isInfJump then
        h:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)
PG_Main_L2:CreateToggle({Name="无限跳",CurrentValue=false,Flag="InfJump",Callback=function(v) isInfJump=v end})
PG_Main_L2:CreateToggle({Name="高跳",CurrentValue=false,Flag="HighJump",Callback=function(v) isHighJump=v end})
PG_Main_L2:CreateSlider({Name="跳跃力度",Range={40,400},Increment=5,CurrentValue=300,Flag="JumpVel",Callback=function(v) highJumpVel=v end})

local clipConn=nil
PG_Main_L2:CreateToggle({Name="穿墙",CurrentValue=false,Flag="NoClip",Callback=function(v)
    if clipConn then clipConn:Disconnect(); clipConn=nil end
    if v then
        clipConn=RunService.Stepped:Connect(function()
            local c=LP.Character; if not c then return end
            for _,p in ipairs(c:GetChildren()) do if p:IsA("BasePart") then p.CanCollide=false end end
        end)
    else
        local c=LP.Character; if c then for _,p in ipairs(c:GetChildren()) do if p:IsA("BasePart") then p.CanCollide=true end end end
    end
end})

local PG_Main_R1 = MainTab:AddRightGroupbox({Name="飞行模式",Icon="wind"})
local Flying,FlySpeed=false,150
local CAO,CLV,CAT,FConn
local function getCM() return require(LP:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule"):WaitForChild("ControlModule")) end
local function startFly()
    if Flying then return end
    local c=LP.Character or LP.CharacterAdded:Wait(); if not c then return end
    local hrp=c:WaitForChild("HumanoidRootPart"); local mp=workspace:FindFirstChildOfClass("Terrain") or workspace
    local at=Instance.new("Attachment",hrp); at.Name="FlyAtt"
    CAO=Instance.new("AlignOrientation"); CAO.Mode=Enum.OrientationAlignmentMode.OneAttachment; CAO.RigidityEnabled=true
    CAO.MaxTorque=Vector3.new(9e9,9e9,9e9); CAO.CFrame=hrp.CFrame; CAO.Attachment0=at; CAO.Parent=mp
    CLV=Instance.new("LinearVelocity"); CLV.VectorVelocity=Vector3.new(0,0,0); CLV.MaxForce=9e9; CLV.Attachment0=at; CLV.Parent=mp
    CAT=at; Flying=true; BLOCK_FLY=true
    pcall(function() hrp:SetNetworkOwner(LP) end)
    local cm=getCM()
    FConn=RunService.Heartbeat:Connect(function()
        if not Flying or not CLV or not CAO then if FConn then FConn:Disconnect(); FConn=nil end; return end
        local mv=cm:GetMoveVector(); local cam=workspace.CurrentCamera
        local F,B,L,R,Q,E=0,0,0,0,0,0
        F=-mv.Z; B=mv.Z; L=-mv.X; R=mv.X
        if UIS:IsKeyDown(Enum.KeyCode.W) then F=1 end
        if UIS:IsKeyDown(Enum.KeyCode.S) then B=1 end
        if UIS:IsKeyDown(Enum.KeyCode.A) then L=1 end
        if UIS:IsKeyDown(Enum.KeyCode.D) then R=1 end
        if UIS:IsKeyDown(Enum.KeyCode.Space) then Q=1 end
        if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then E=1 end
        local fv=cam.CFrame.LookVector*(F-B)+cam.CFrame.RightVector*(R-L)+Vector3.new(0,1,0)*(Q-E)
        if fv.Magnitude>0 then CLV.VectorVelocity=fv.Unit*FlySpeed else CLV.VectorVelocity=Vector3.new(0,0,0) end
        CAO.CFrame=cam.CFrame
        if c and c:FindFirstChild("Humanoid") then c.Humanoid.PlatformStand=true end
    end)
end
local function stopFly()
    if not Flying then return end; Flying=false; BLOCK_FLY=false
    if FConn then FConn:Disconnect(); FConn=nil end
    local c=LP.Character; if c and c:FindFirstChild("Humanoid") then c.Humanoid.PlatformStand=false end
    if CAO then CAO:Destroy(); CAO=nil end
    if CLV then CLV:Destroy(); CLV=nil end
    if CAT then CAT:Destroy(); CAT=nil end
end
PG_Main_R1:CreateToggle({Name="飞行模式",CurrentValue=false,Flag="FlyMode",Callback=function(v) if v then startFly(); N("飞行","已开启") else stopFly(); N("飞行","已关闭") end end})
PG_Main_R1:CreateSlider({Name="飞行速度",Range={50,400},Increment=10,CurrentValue=150,Flag="FlySpeed",Callback=function(v) FlySpeed=v end})

local SpinOn,SpinSpeed,SpinConn=false,5,nil
local function StartSpin()
    if SpinConn then return end
    SpinConn=RunService.RenderStepped:Connect(function(dt)
        if not SpinOn then return end
        local c=LP.Character; if not c then return end
        local h=c:FindFirstChild("HumanoidRootPart"); if not h then return end
        h.CFrame=h.CFrame*CFrame.Angles(0,math.rad(SpinSpeed)*dt,0)
    end)
end
LP.CharacterAdded:Connect(function() if SpinOn then task.wait(0.5); StartSpin() end end)
local PG_Main_R2 = MainTab:AddRightGroupbox({Name="特殊功能",Icon="star"})

local SpinOn, SpinSpeed = false, 300
local SpinConn = nil
local spinPhase = 0

local function StartSpin()
    if SpinConn then return end
    local c = LP.Character
    if not c then return end
    local h = c:FindFirstChildOfClass("Humanoid")

    if h then pcall(function() h.AutoRotate = false end) end

    SpinConn = RunService.RenderStepped:Connect(function(dt)
        if not SpinOn then return end
        local cc = LP.Character
        if not cc then return end
        local hrp = cc:FindFirstChild("HumanoidRootPart")
        if not hrp then return end

        spinPhase = (spinPhase + SpinSpeed * dt) % 360
        hrp.CFrame = CFrame.new(hrp.Position) * CFrame.Angles(0, math.rad(spinPhase), 0)
    end)
end

local function StopSpin()
    SpinOn = false
    if SpinConn then SpinConn:Disconnect(); SpinConn = nil end
    local c = LP.Character
    if not c then return end
    local h = c:FindFirstChildOfClass("Humanoid")
    local hrp = c:FindFirstChild("HumanoidRootPart")
    if h then pcall(function() h.AutoRotate = true end) end
    if hrp then pcall(function() hrp.AssemblyAngularVelocity = Vector3.zero end) end
end

LP.CharacterAdded:Connect(function() if SpinOn then task.wait(0.5); StartSpin() end end)

PG_Main_R2:CreateToggle({Name="人物自转",CurrentValue=false,Flag="Spin",Callback=function(v) SpinOn=v; if v then StartSpin() else StopSpin() end end})
PG_Main_R2:CreateSlider({Name="旋转速度",Range={30, 3000},Increment=30,CurrentValue=300,Flag="SpinSpeed",Callback=function(v) SpinSpeed=v end})

local HS={Enabled=false,Size=1,Orig={}}
local function applyHead(p)
    if p==LP then return end
    local c=p.Character; if not c then return end
    local hd=c:FindFirstChild("Head"); if not hd then return end
    if HS.Orig[p]==nil then HS.Orig[p]=hd.Size end
    local s=HS.Size
    pcall(function() hd.Size=Vector3.new(s,s,s); hd.CanCollide=false end)
end
local function restoreHead(p)
    local c=p.Character; if not c then return end
    local hd=c:FindFirstChild("Head"); if not hd then return end
    local o=HS.Orig[p]
    if o then pcall(function() hd.Size=o end) end
end
local function bindHead(p)
    if p==LP then return end
    p.CharacterAdded:Connect(function() task.wait(0.5); if HS.Enabled then applyHead(p) end end)
end
for _,p in ipairs(Players:GetPlayers()) do if p~=LP then bindHead(p) end end
Players.PlayerAdded:Connect(bindHead)
PG_Main_R2:CreateToggle({Name="修改别人头部大小",CurrentValue=false,Flag="HeadScaler",Callback=function(v)
    HS.Enabled=v
    if not v then for _,p in ipairs(Players:GetPlayers()) do restoreHead(p) end; return end
    for _,p in ipairs(Players:GetPlayers()) do applyHead(p) end
end})
PG_Main_R2:CreateSlider({Name="头部尺寸",Range={1,100},Increment=1,CurrentValue=1,Flag="HeadSize",Callback=function(v)
    HS.Size=v; if HS.Enabled then for _,p in ipairs(Players:GetPlayers()) do applyHead(p) end end
end})

PG_Main_R2:CreateToggle({
    Name = "取消坠落状态",
    CurrentValue = false,
    Flag = "AntiFall",
    Callback = function(v)
        BLOCK_VEL = v
        N("防摔落", v and "已开启" or "已关闭")
    end
})
PG_Main_R2:CreateButton({Name="踏空行走",Callback=function() task.spawn(function() loadstring(game:HttpGet('https://raw.githubusercontent.com/GhostPlayer352/Test4/main/Float'))() end) end})

PG_Main_R2:CreateButton({Name="空中定住",Callback=function()
    local fz,ly,ch,rt=false,nil,nil,nil
    local function LC() ch=LP.Character or LP.CharacterAdded:Wait(); rt=ch:WaitForChild("HumanoidRootPart") end
    LC(); LP.CharacterAdded:Connect(function() task.wait(1); LC() end)
    local g=Instance.new("ScreenGui"); g.Name="AirFreeze"; g.ResetOnSpawn=false; g.Parent=LP:WaitForChild("PlayerGui")
    local m=Instance.new("Frame",g); m.Size=UDim2.new(0,90,0,90); m.Position=UDim2.new(0.5,-45,0.65,0); m.BackgroundColor3=Color3.fromRGB(25,25,30); m.Active=true; m.Draggable=true
    Instance.new("UICorner",m).CornerRadius=UDim.new(0,12)
    local tl=Instance.new("TextLabel",m); tl.Size=UDim2.new(1,0,0,26); tl.BackgroundTransparency=1; tl.Text="定"; tl.TextColor3=Color3.new(1,1,1); tl.TextSize=16
    local b=Instance.new("TextButton",m); b.Size=UDim2.new(0,100,0,32); b.Position=UDim2.new(0.5,-50,0.48,0); b.BackgroundColor3=Color3.fromRGB(0,170,255); b.Text="开启"; b.TextColor3=Color3.new(1,1,1); b.TextSize=14
    Instance.new("UICorner",b).CornerRadius=UDim.new(0,8)
    b.MouseButton1Click:Connect(function()
        fz=not fz
        if fz then b.Text="关闭"; b.BackgroundColor3=Color3.fromRGB(255,70,70); if rt then ly=rt.Position.Y end
        else b.Text="开启"; b.BackgroundColor3=Color3.fromRGB(0,170,255); ly=nil end
    end)
    RunService.Heartbeat:Connect(function()
        if fz and rt and ly then
            local p=rt.Position; rt.AssemblyLinearVelocity=Vector3.zero; rt.AssemblyAngularVelocity=Vector3.zero
            rt.CFrame=CFrame.new(p.X,ly,p.Z)*rt.CFrame.Rotation
        end
    end)
end})

local PG_Main_R3 = MainTab:AddLeftGroupbox({Name="实时信息",Icon="activity"})

local fpsValue, fpsAcc, fpsFrames = 60, 0, 0
RunService.RenderStepped:Connect(function(dt)
    fpsAcc = fpsAcc + dt
    fpsFrames = fpsFrames + 1
    if fpsAcc >= 0.5 then
        fpsValue = math.floor(fpsFrames / fpsAcc + 0.5)
        fpsAcc, fpsFrames = 0, 0
    end
end)

local function getPing()
    local ok, ping = pcall(function()
        return math.floor(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue())
    end)
    if ok and ping then return tostring(ping) .. " ms" end
    return "-"
end

local function getNearestEnemy()
    local c = LP.Character
    local root = c and c:FindFirstChild("HumanoidRootPart")
    if not root then return "-" end
    local best, bestD = nil, math.huge
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character then
            local pr = p.Character:FindFirstChild("HumanoidRootPart")
            local ph = p.Character:FindFirstChildOfClass("Humanoid")
            if pr and ph and ph.Health > 0 then
                local d = (pr.Position - root.Position).Magnitude
                if d < bestD then bestD = d; best = p.Name end
            end
        end
    end
    if best then return string.format("%s (%.0fm)", best, bestD) end
    return "-"
end

local okStatus = pcall(function()
    PG_Main_R3:CreateStatusList({
        Name = "运行状态",
        MaxRows = 6,
        UpdateRate = 1,
        Update = function()
            local c = LP.Character
            local h = c and c:FindFirstChildOfClass("Humanoid")
            local root = c and c:FindFirstChild("HumanoidRootPart")
            local rows = {}

            table.insert(rows, { Text = "在线人数", Value = tostring(#Players:GetPlayers()) })
            table.insert(rows, { Text = "FPS",     Value = tostring(fpsValue) })
            table.insert(rows, { Text = "延迟",    Value = getPing() })

            if h then
                table.insert(rows, { Text = "血量",
                    Value = string.format("%d / %d", math.floor(h.Health), math.floor(h.MaxHealth)) })
            else
                table.insert(rows, { Text = "血量", Value = "-" })
            end

            if root then
                table.insert(rows, { Text = "坐标",
                    Value = string.format("%.0f, %.0f, %.0f", root.Position.X, root.Position.Y, root.Position.Z) })
            else
                table.insert(rows, { Text = "坐标", Value = "-" })
            end

            table.insert(rows, { Text = "最近敌人", Value = getNearestEnemy() })

            return rows
        end,
    })
end)

if not okStatus then
    PG_Main_R3:CreateButton({
        Name = "该UI版本不支持状态列表",
        Callback = function() end,
    })
end

local PG_Flup_L = flupTab:AddLeftGroupbox({Name="防录屏与范围",Icon="shield"})
local PG_Flup_R = flupTab:AddRightGroupbox({Name="参数与说明",Icon="move"})

PG_Flup_L:CreateButton({
    Name = "删除忍者图标和脚本",
    Callback = function()
        task.spawn(function()
            if getgenv()._DK then N("提示", "清理脚本已在运行中", 3) return end
            getgenv()._DK = true

            local function hui()
                if type(gethui) == "function" then
                    local ok, r = pcall(gethui)
                    if ok and r then return r end
                end
                for _, n in ipairs({"get_hidden_gui", "get_hidden_ui", "getprotectedui"}) do
                    local f = rawget(getfenv(), n)
                    if type(f) == "function" then
                        local ok, r = pcall(f)
                        if ok and r then return r end
                    end
                end
                return nil
            end

            local H = hui()
            if not H then
                N("清理失败", "当前执行器不支持获取隐藏 UI", 4)
                return
            end

            local function bad(c)
                if not c:IsA("ScreenGui") then return false end
                local n = c.Name
                if n == "TopbarStandard" or n == "TopbarCentered" then return false end
                if n == "NinjaManager" then return false end
                for i = 1, #n do
                    if string.byte(n, i) > 127 then return true end
                end
                return n:match("^[^%w_%s]") ~= nil
            end

            local function clean()
                local k = 0
                for _, c in ipairs(H:GetChildren()) do
                    if bad(c) then
                        pcall(function() c:Destroy() end)
                        k = k + 1
                    end
                end
                return k
            end

            local n = clean()
            N("清理成功", "首次清理了 " .. n .. " 个隐藏 UI", 3)

            H.ChildAdded:Connect(function()
                task.wait(0.1)
                clean()
            end)

            task.spawn(function()
                while getgenv()._DK do
                    task.wait(1)
                    clean()
                end
            end)
        end)
    end,
})

local RangeA = {
    Enabled = false, Size = 8, Transparency = 1,
    Color = Color3.fromRGB(190,190,190), Material = Enum.Material.ForceField,
    Camp = "全部", DebugAlpha = nil,
}
local RangeB = {
    Enabled = false, Size = 8, Transparency = 0.85,
    Color = Color3.fromRGB(190,190,190), Material = Enum.Material.Neon,
    Camp = "全部", DebugAlpha = nil,
}

local CAMP_OPTIONS = { "全部", "仅警察", "仅辛迪加", "仅平民" }
local CAMP_KEY = {
    ["全部"]     = nil,
    ["仅警察"]   = "police",
    ["仅辛迪加"] = "syndicate",
    ["仅平民"]   = "civilian",
}

local function getCamp(p)
    if not p then return "civilian" end
    local t
    pcall(function() t = p:GetAttribute("currentTeam") end)
    if t == "police" or t == "cop" then return "police" end
    if t == "syndicate" or t == "gang" or t == "criminal" then return "syndicate" end
    if type(t) == "string" and t ~= "" then
        local low = string.lower(t)
        if string.find(low, "police", 1, true) or string.find(low, "cop", 1, true) then return "police" end
        if string.find(low, "syndicate", 1, true) or string.find(low, "gang", 1, true)
           or string.find(low, "criminal", 1, true) then return "syndicate" end
    end
    return "civilian"
end

local function campMatch(p, camp)
    if camp == nil or camp == "全部" then return true end
    local want = CAMP_KEY[camp]
    if want == nil then return true end
    return getCamp(p) == want
end

local function effectiveTransparency(cfg)
    if type(cfg.DebugAlpha) == "number" then
        return math.clamp(cfg.DebugAlpha, 0, 1)
    end
    return cfg.Transparency
end

local RANGE_COLORS = {
    ["透明"] = { Color = Color3.fromRGB(190,190,190), Transparency = 1,    Material = Enum.Material.ForceField },
    ["红色"] = { Color = Color3.fromRGB(255, 60, 60), Transparency = 0.5, Material = Enum.Material.Neon },
    ["绿色"] = { Color = Color3.fromRGB(60, 255, 60),  Transparency = 0.5, Material = Enum.Material.Neon },
    ["蓝色"] = { Color = Color3.fromRGB(60, 120, 255), Transparency = 0.5, Material = Enum.Material.Neon },
    ["黄色"] = { Color = Color3.fromRGB(255, 230, 60), Transparency = 0.5, Material = Enum.Material.Neon },
    ["紫色"] = { Color = Color3.fromRGB(180, 60, 255), Transparency = 0.5, Material = Enum.Material.Neon },
    ["白色"] = { Color = Color3.fromRGB(255, 255, 255), Transparency = 0.5, Material = Enum.Material.Neon },
}
local RANGE_COLOR_OPTIONS = { "透明", "红色", "绿色", "蓝色", "黄色", "紫色", "白色" }

local function applyRangeColorPreset(cfg, colorName)
    local c = RANGE_COLORS[colorName]
    if not c then return end
    cfg.Color        = c.Color
    cfg.Transparency = c.Transparency
    cfg.Material     = c.Material
end

local rangeConns = {}
local RangeOrig  = {}
_G.RangeWL       = _G.RangeWL or {}

local function isWL(p)
    return p ~= nil and _G.RangeWL[p.Name] == true
end

local function saveOrig(hrp)
    if RangeOrig[hrp] then return end
    RangeOrig[hrp] = {
        Size         = hrp.Size,
        Transparency = hrp.Transparency,
        Color        = hrp.Color,
        Material     = hrp.Material,
        CanCollide   = hrp.CanCollide,
    }
end

local AppliedState = {}
local watchedRoot = setmetatable({}, { __mode = "k" })

local function applyRangePart(hrp, s, cfg)
    saveOrig(hrp)
    local t = effectiveTransparency(cfg)
    local c = cfg.Color or Color3.fromRGB(190,190,190)
    local m = cfg.Material

    local target = Vector3.new(s, s, s)
    local st = AppliedState[hrp]
    local cached = st and st.s == s and st.t == t and st.c == c and st.m == m

    local actual = (hrp.Size == target)
        and (hrp.Transparency == t)
        and (hrp.Material == m)
        and (hrp.CanCollide == false)
    if cached and actual then
        return
    end
    AppliedState[hrp] = { s = s, t = t, c = c, m = m }

    hrp.Size         = target
    hrp.Transparency = t
    hrp.Color        = c
    hrp.Material     = m
    hrp.CanCollide   = false
end

local function resetRangePart(hrp)
    AppliedState[hrp] = nil
    local o = RangeOrig[hrp]
    if not o then return end
    hrp.Size         = o.Size
    hrp.Transparency = o.Transparency
    hrp.Color        = o.Color
    hrp.Material     = o.Material
    hrp.CanCollide   = o.CanCollide
    RangeOrig[hrp]   = nil
end

local function applyRangeToPlayer(p, cfg)
    if not p or p==LP or not p.Character then return end
    local h = p.Character:FindFirstChild("HumanoidRootPart")
    if h then pcall(applyRangePart, h, math.clamp(cfg.Size,1,100), cfg) end
end

local function resetRangeToPlayer(p)
    if not p or p==LP or not p.Character then return end
    local h = p.Character:FindFirstChild("HumanoidRootPart")
    if h then pcall(resetRangePart, h) end
end

local function applyRangeAll(cfg)
    for _,p in ipairs(Players:GetPlayers()) do
        if p~=LP then
            local pass = campMatch(p, cfg.Camp)
            if cfg == RangeB then
                pass = pass and isWL(p)
            end
            if pass then
                applyRangeToPlayer(p, cfg)
            else

                resetRangeToPlayer(p)
            end
        end
    end
end

local function resetRangeAll()
    for _,p in ipairs(Players:GetPlayers()) do
        if p~=LP then resetRangeToPlayer(p) end
    end
end

local function applyForPlayer(p)
    if not p or p == LP then return end
    local ch = p.Character
    local h = ch and ch:FindFirstChild("HumanoidRootPart")
    if not h then return end

    if not watchedRoot[h] then
        watchedRoot[h] = true
        pcall(function()
            h:GetPropertyChangedSignal("Size"):Connect(function()
                task.defer(function() applyForPlayer(p) end)
            end)
        end)
    end

    if RangeA.Enabled and campMatch(p, RangeA.Camp) then
        pcall(applyRangePart, h, math.clamp(RangeA.Size,1,100), RangeA)
    elseif RangeB.Enabled and isWL(p) and campMatch(p, RangeB.Camp) then
        pcall(applyRangePart, h, math.clamp(RangeB.Size,1,100), RangeB)
    else
        pcall(resetRangePart, h)
    end
end

local teamConns = {}
local function bindTeamWatch(p)
    if p == LP then return end
    if teamConns[p] then
        pcall(function() teamConns[p]:Disconnect() end)
        teamConns[p] = nil
    end
    pcall(function()
        teamConns[p] = p:GetAttributeChangedSignal("currentTeam"):Connect(function()
            task.wait(0.15)
            applyForPlayer(p)
        end)
    end)
end

local function bindRangePlayer(p)
    if p == LP then return end
    if rangeConns[p] then pcall(function() rangeConns[p]:Disconnect() end) end

    rangeConns[p] = p.CharacterAdded:Connect(function()
        task.wait(1.0)
        applyForPlayer(p)
        task.wait(0.8)
        applyForPlayer(p)
        task.wait(1.2)
        applyForPlayer(p)
    end)

    bindTeamWatch(p)

    task.spawn(function()
        task.wait(0.4)
        applyForPlayer(p)
        task.wait(1.0)
        applyForPlayer(p)
        task.wait(1.5)
        applyForPlayer(p)
        task.wait(2.5)
        applyForPlayer(p)
    end)
end

local rangeSweep = nil
local function startRangeSweep()
    if rangeSweep then return end
    rangeSweep = task.spawn(function()
        while true do
            task.wait(1)
            if RangeA.Enabled or RangeB.Enabled then
                for _,p in ipairs(Players:GetPlayers()) do
                    if p ~= LP then applyForPlayer(p) end
                end
            end
        end
    end)
end

for _,p in ipairs(Players:GetPlayers()) do bindRangePlayer(p) end

Players.PlayerAdded:Connect(function(p)
    bindRangePlayer(p)
    startRangeSweep()
end)

Players.PlayerRemoving:Connect(function(p)
    if teamConns[p] then pcall(function() teamConns[p]:Disconnect() end); teamConns[p] = nil end
    if rangeConns[p] then pcall(function() rangeConns[p]:Disconnect() end); rangeConns[p] = nil end
    if p.Character then
        local h = p.Character:FindFirstChild("HumanoidRootPart")
        if h then RangeOrig[h] = nil end
    end
end)

startRangeSweep()

local function setRangeA(on)
    if on==RangeA.Enabled then return end
    RangeA.Enabled = on
    if on then RangeB.Enabled=false; applyRangeAll(RangeA)
    else resetRangeAll() end
end

local function setRangeB(on)
    if on==RangeB.Enabled then return end
    RangeB.Enabled = on
    if on then
        RangeA.Enabled = false
        local cnt = 0
        for _ in pairs(_G.RangeWL) do cnt=cnt+1 end
        if cnt==0 then N("范围","白名单为空,请先勾选玩家",4) end
        applyRangeAll(RangeB)
    else
        resetRangeAll()
    end
end

PG_Flup_L:CreateToggle({
    Name = "开启范围",
    CurrentValue = false,
    Flag = "Flup_BT_Enable",
    Callback = function(state)
        setRangeA(state)
        if state then
            N("范围", "已开启 · 阵营 " .. tostring(RangeA.Camp or "全部"), 3)
        else N("范围","已关闭",3) end
    end,
})

PG_Flup_R:CreateSlider({
    Name = "范围大小",
    Range = {1,100}, Increment = 1, CurrentValue = 8, Flag = "Flup_BT_Size",
    Callback = function(value)
        RangeA.Size = value
        if RangeA.Enabled then applyRangeAll(RangeA) end
    end,
})

PG_Flup_R:CreateDropdown({
    Name = "范围颜色",
    Options = RANGE_COLOR_OPTIONS,
    CurrentOption = "透明",
    AllowNone = false,
    Flag = "Flup_BT_Color",
    Callback = function(v)
        applyRangeColorPreset(RangeA, v)
        if RangeA.Enabled then applyRangeAll(RangeA) end
        if v == "透明" then
            N("范围颜色", "已切回透明(防录屏)", 3)
        else
            N("范围颜色", "已切到 " .. v .. "（全体玩家可见）", 3)
        end
    end,
})

PG_Flup_R:CreateDropdown({
    Name = "生效阵营",
    Options = CAMP_OPTIONS,
    CurrentOption = "全部",
    AllowNone = false,
    Flag = "Flup_BT_Camp",
    Callback = function(v)
        RangeA.Camp = v
        if RangeA.Enabled then applyRangeAll(RangeA) end
        N("范围阵营", "防录屏范围 → " .. v, 3)
    end,
})

PG_Flup_R:CreateToggle({
    Name = "调试透明度",
    CurrentValue = false,
    Flag = "Flup_BT_DbgTgl",
    Callback = function(on)
        RangeA.DebugAlpha = on and 0.5 or nil
        if RangeA.Enabled then applyRangeAll(RangeA) end
        if on then
            N("调试透明度", "已开启，当前 50%", 3)
        else
            N("调试透明度", "已关闭，回到颜色预设", 3)
        end
    end,
})

PG_Flup_R:CreateSlider({
    Name = "透明度数值",
    Range = {0,100}, Increment = 5, CurrentValue = 50,
    Flag = "Flup_BT_DbgVal",
    Callback = function(v)
        if RangeA.DebugAlpha ~= nil then
            RangeA.DebugAlpha = v / 100
            if RangeA.Enabled then applyRangeAll(RangeA) end
        end
    end,
})

PG_Flup_R:CreateButton({
    Name = "功能说明",
    Callback = function()
        N("防录屏/范围说明",
          "1. 删除防录屏用于清理本地核心脚本。\n"..
          "2. 开启范围后，敌碰撞箱放大，作用于全体玩家。\n"..
          "3. 颜色选「透明」= 隐形防录屏；选其它颜色 = 自己看得到碰撞箱。\n"..
          "4. 生效阵营：只放大指定阵营（仅警察 / 仅辛迪加 / 仅平民），切阵营自动还原。\n"..
          "5. 调试透明度：开关打开后忽略颜色预设，用下方滑条自定透明度。\n"..
          "6. 新玩家加入 / 复活 / 换阵营会自愈，无需重开开关。\n"..
          "7. 范围 Tab 的白名单仅控制范围 Tab，不影响此处。",9)
    end,
})

local PG_Range_L = RangeTab:AddLeftGroupbox({Name="范围",Icon="move"})
local PG_Range_R = RangeTab:AddRightGroupbox({Name="参数",Icon="sliders"})

PG_Range_L:CreateToggle({
    Name="范围",
    CurrentValue=false,
    Flag="RangeOn",
    Callback=function(v)
        setRangeB(v)
    end
})

PG_Range_R:CreateSlider({
    Name="范围大小",
    Range={1,100}, Increment=1, CurrentValue=8, Flag="RangeSz",
    Callback=function(v)
        RangeB.Size=v
        if RangeB.Enabled then applyRangeAll(RangeB) end
    end,
})

PG_Range_R:CreateDropdown({
    Name = "范围颜色",
    Options = RANGE_COLOR_OPTIONS,
    CurrentOption = "透明",
    AllowNone = false,
    Flag = "Range_Color",
    Callback = function(v)
        applyRangeColorPreset(RangeB, v)
        if RangeB.Enabled then applyRangeAll(RangeB) end
        N("范围颜色", "白名单范围颜色 → " .. v, 3)
    end,
})

PG_Range_R:CreateDropdown({
    Name = "生效阵营",
    Options = CAMP_OPTIONS,
    CurrentOption = "全部",
    AllowNone = false,
    Flag = "Range_Camp",
    Callback = function(v)
        RangeB.Camp = v
        if RangeB.Enabled then applyRangeAll(RangeB) end
        N("范围阵营", "白名单范围 → " .. v, 3)
    end,
})

PG_Range_R:CreateToggle({
    Name = "调试透明度",
    CurrentValue = false,
    Flag = "Range_DbgTgl",
    Callback = function(on)
        RangeB.DebugAlpha = on and 0.5 or nil
        if RangeB.Enabled then applyRangeAll(RangeB) end
        if on then
            N("调试透明度", "已开启，当前 50%", 3)
        else
            N("调试透明度", "已关闭，回到颜色预设", 3)
        end
    end,
})

PG_Range_R:CreateSlider({
    Name = "透明度数值",
    Range = {0,100}, Increment = 5, CurrentValue = 50,
    Flag = "Range_DbgVal",
    Callback = function(v)
        if RangeB.DebugAlpha ~= nil then
            RangeB.DebugAlpha = v / 100
            if RangeB.Enabled then applyRangeAll(RangeB) end
        end
    end,
})

local PG_Range_WL = RangeTab:AddRightGroupbox({Name="范围白名单",Icon="shield"})
local wlCreated = {}

local function wlAdd(plr)
    local name = plr.Name
    if wlCreated[name] then return end
    local dn = plr.DisplayName
    local display = (dn ~= "" and dn ~= name)
        and (dn .. " (@" .. name .. ")")
        or name
    local cur = (_G.RangeWL[name] == true)

    local t = PG_Range_WL:CreateToggle({
        Name = display,
        CurrentValue = cur,
        Flag = "RangeWL_" .. name,
        Callback = function(v)
            _G.RangeWL = _G.RangeWL or {}
            if v then
                _G.RangeWL[name] = true
                if RangeA.Enabled then
                    applyRangeToPlayer(plr, RangeA)
                elseif RangeB.Enabled then
                    applyRangeToPlayer(plr, RangeB)
                end
            else
                _G.RangeWL[name] = nil
                resetRangeToPlayer(plr)
            end
        end
    })
    wlCreated[name] = t
end

local function wlRemove(name)
    local t = wlCreated[name]
    if t then pcall(function() t:Destroy() end); wlCreated[name] = nil end
    if _G.RangeWL then _G.RangeWL[name] = nil end
end

for _,p in ipairs(Players:GetPlayers()) do
    if p~=LP then wlAdd(p) end
end
Players.PlayerAdded:Connect(function(p)
    if p~=LP then task.wait(0.3); wlAdd(p) end
end)
Players.PlayerRemoving:Connect(function(p)
    if p~=LP then wlRemove(p.Name) end
end)

PG_Range_WL:CreateButton({
    Name="刷新白名单列表",
    Callback=function()
        for _,p in ipairs(Players:GetPlayers()) do
            if p~=LP then wlAdd(p) end
        end
        N("范围白名单","已刷新")
    end
})

local PG_Qiang_L1 = qiangTab:AddLeftGroupbox({Name="弹药",Icon="box"})
local PG_Qiang_L2 = qiangTab:AddLeftGroupbox({Name="全自动",Icon="repeat"})
local PG_Qiang_R1 = qiangTab:AddRightGroupbox({Name="射速",Icon="gauge"})

local Devv, ClientTools
pcall(function()
    Devv = require(RS:WaitForChild("Devv"))
    ClientTools = Devv.load("ClientTools")
end)

local function getTool()

    if ClientTools and ClientTools.GetLocalEquippedTool then
        local okT, t = pcall(function() return ClientTools.GetLocalEquippedTool() end)
        if okT and t then return t end
    end

    local char = LP.Character
    return char and char:FindFirstChildOfClass("Tool") or nil
end

local function getShooter(tool)
    if not tool or type(tool.GetComponent) ~= "function" then return nil end
    local okS, s = pcall(function() return tool:GetComponent("Shooter") end)
    return okS and s or nil
end

local W = {
    InfAmmo      = false,
    AutoData     = false,
    AutoValue    = "自动推导",
    RateMult     = 1,
    RateOverride = 0,
    UnlockFire   = false,
    NoRecoil     = false,
    Rapid        = false,
    RapidPerFrame = 10,
    SkipChamber  = true,
    RapidStat    = 0,
}

local stat = { tool = "-", mode = "-", ammo = "-", shoot = "-" }

local rateOrigin = setmetatable({}, { __mode = "k" })

local RATE_INTERVAL = {
    "fireDebounce", "pumpFireDebounce", "fireDelay", "fireInterval",
    "shootDelay", "shotDelay", "cooldown", "delay", "timeBetweenShots",
    "fireTime", "cooldownTime", "delayBetweenShots",
}

local RATE_SPEED = {
    "fireRate", "rate", "rpm", "cadence", "burstRate",
    "shotsPerSecond", "shotsPerMinute", "roundsPerMinute", "firePerSecond",
}

local function applyRate(tbl)
    if type(tbl) ~= "table" then return end
    if not rateOrigin[tbl] then rateOrigin[tbl] = {} end
    local o = rateOrigin[tbl]

    for _, k in ipairs(RATE_INTERVAL) do
        local v = tbl[k]
        if type(v) == "number" and v > 0 then
            if o[k] == nil then o[k] = v end
            local target = (W.RateOverride > 0) and W.RateOverride or (o[k] / W.RateMult)
            if target < 0.002 then target = 0.002 end
            pcall(function() tbl[k] = target end)
        end
    end

    for _, k in ipairs(RATE_SPEED) do
        local v = tbl[k]
        if type(v) == "number" and v > 0 then
            if o[k] == nil then o[k] = v end
            local base = o[k]
            local perMinute = base > 60

            local target
            if W.RateOverride > 0 then
                local perSec = 1 / math.max(W.RateOverride, 0.002)
                target = perMinute and (perSec * 60) or perSec
            else
                target = base * W.RateMult
            end

            pcall(function() tbl[k] = target end)
        end
    end
end

local morphed = setmetatable({}, { __mode = "k" })

local AUTO_MAP = {
    semi = "Auto", single = "Auto", pump = "Auto",
    burst = "Auto", bolt = "Auto", boltaction = "Auto",
    singleshot = "Auto", pumpaction = "Auto",
}

local function resolveTarget(tool, origMode)
    if W.AutoValue ~= "自动推导" then return W.AutoValue end
    local m = origMode or tool.fireMode
    if type(m) == "string" then
        local key = m:lower():gsub("%s", "")
        if AUTO_MAP[key] then return AUTO_MAP[key] end
        if key == "auto" or key == "automatic" or key == "fullauto" then return m end
    end
    return "Auto"
end

local function capture(tool)
    local rec = morphed[tool]
    if rec then return rec end

    local sh = getShooter(tool)
    rec = {
        fireMode     = tool.fireMode,
        isPumpAction = tool.isPumpAction,
        stateFire    = (type(tool.toolState) == "table") and tool.toolState.fireMode or nil,
        shooterFire  = sh and sh.fireMode or nil,
        shooterPump  = sh and sh.isPumpAction or nil,
        target       = nil,
    }
    rec.target = resolveTarget(tool, tool.fireMode)
    morphed[tool] = rec
    return rec
end

local function applyAuto(tool)
    local rec = capture(tool)
    local value = (W.AutoValue ~= "自动推导") and W.AutoValue or rec.target

    if tool.fireMode ~= value then
        pcall(function() tool.fireMode = value end)
    end
    if tool.isPumpAction then
        pcall(function() tool.isPumpAction = false end)
    end
    if type(tool.toolState) == "table" and tool.toolState.fireMode ~= value then
        pcall(function() tool.toolState.fireMode = value end)
    end

    pcall(function() tool.overrideChamber = true end)
    if type(tool.toolState) == "table" then
        pcall(function() tool.toolState.chambered = true end)
    end

    local sh = getShooter(tool)
    if sh then
        if sh.fireMode ~= value then
            pcall(function() sh.fireMode = value end)
        end
        if sh.isPumpAction then
            pcall(function() sh.isPumpAction = false end)
        end
    end
end

local function restoreOne(tool, rec)
    pcall(function() tool.fireMode = rec.fireMode end)
    pcall(function() tool.isPumpAction = rec.isPumpAction end)
    if type(tool.toolState) == "table" and rec.stateFire ~= nil then
        pcall(function() tool.toolState.fireMode = rec.stateFire end)
    end
    local sh = getShooter(tool)
    if sh then
        if rec.shooterFire ~= nil then pcall(function() sh.fireMode = rec.shooterFire end) end
        if rec.shooterPump ~= nil then pcall(function() sh.isPumpAction = rec.shooterPump end) end
    end
end

local function restoreAll()
    local list = {}
    for tool, rec in pairs(morphed) do
        table.insert(list, { tool = tool, rec = rec })
    end
    for _, e in ipairs(list) do
        if e.tool then restoreOne(e.tool, e.rec) end
        morphed[e.tool] = nil
    end
end

local function unlockShooter(sh)
    if not sh then return end
    for _, k in ipairs({ "shooting", "firing", "isFiring", "canFire", "canShoot", "isReloading" }) do
        if type(sh[k]) == "boolean" then
            pcall(function() sh[k] = false end)
        end
    end
    for _, k in ipairs({ "lastFire", "lastShot", "lastShotTime", "nextFire", "nextShotTime", "fireTimer", "cooldownTimer" }) do
        if type(sh[k]) == "number" then
            pcall(function() sh[k] = 0 end)
        end
    end
end

local rapidOrigin = setmetatable({}, { __mode = "k" })

local function rapidPrep(tool, shooter)
    if type(tool) ~= "table" then return end
    if not rapidOrigin[tool] then
        rapidOrigin[tool] = { overrideChamber = tool.overrideChamber }
    end
    if W.SkipChamber then
        pcall(function() tool.overrideChamber = true end)
        pcall(function()
            if type(tool.toolState) == "table" then
                tool.toolState.chambered = true
            end
        end)
    end
end

local function rapidRestore(tool)
    if type(tool) ~= "table" then return end
    local o = rapidOrigin[tool]
    if not o then return end
    pcall(function() tool.overrideChamber = o.overrideChamber end)
    rapidOrigin[tool] = nil
end

local function rapidBurst(tool, shooter, count)
    if type(shooter) ~= "table" then return 0 end
    if type(tool) ~= "table" then return 0 end

    if tool.shooting ~= true then return 0 end

    local fn = shooter._shoot
    if type(fn) ~= "function" then return -1 end

    local maxChamber = tonumber(count) or 1
    if maxChamber < 1 then maxChamber = 1 end
    if maxChamber > 60 then maxChamber = 60 end

    if type(tool.toolState) == "table" and W.SkipChamber then
        tool.toolState.chambered = true
    end

    local fired = 0
    local mag = tool.ammoData and tool.ammoData.magSize

    for i = 1, maxChamber do

        if tool.shooting ~= true then break end

        local a = shooter.ammo
        if type(a) == "number" and a <= 0 and not W.InfAmmo then break end

        shooter.lastShot = 0
        if type(shooter.lastFire) == "number" then shooter.lastFire = 0 end
        if type(tool.toolState) == "table" and W.SkipChamber then
            tool.toolState.chambered = true
        end

        local ok = pcall(fn, shooter)
        if not ok then break end
        fired = fired + 1

        if W.InfAmmo and type(mag) == "number" and mag > 0 then
            shooter.ammo = mag
            if type(tool.toolState) == "table" then
                pcall(function() tool.toolState.ammo = mag end)
            end
        end
    end

    return fired
end

local wasAuto = false

RunService.Heartbeat:Connect(function()
    if wasAuto and not W.AutoData then
        restoreAll()
        N("全自动", "已还原所有枪械模式", 3)
    end
    wasAuto = W.AutoData

    local tool = getTool()
    if not tool then
        stat.tool, stat.mode, stat.ammo, stat.shoot = "-", "-", "-", "-"
        return
    end

    stat.tool = tool.name or "-"
    stat.mode = tostring(tool.fireMode)

    if W.AutoData then
        applyAuto(tool)
    end

    local rateOn = (W.RateMult ~= 1) or (W.RateOverride > 0)
    if rateOn then
        applyRate(tool)
        applyRate(tool.ammoData)
    end

    local shooter = getShooter(tool)
    if not shooter then return end

    stat.shoot = tostring(shooter.ammo)

    if rateOn then applyRate(shooter) end
    if W.UnlockFire then unlockShooter(shooter) end

    if W.Rapid then
        rapidPrep(tool, shooter)
        local n = rapidBurst(tool, shooter, W.RapidPerFrame)
        W.RapidStat = (type(n) == "number") and n or 0
    else
        rapidRestore(tool)
    end

    if W.NoRecoil then
        pcall(function()
            if type(shooter.spread) == "number" then shooter.spread = 0 end
            if type(shooter.recoilMod) == "number" then shooter.recoilMod = 0 end
        end)
        if type(tool.aim) == "table" then
            pcall(function() tool.aim.spreadAngle = 0.0001 end)
        end
        if type(tool.recoil) == "table" then
            for k, v in pairs(tool.recoil) do
                if type(v) == "number" then
                    pcall(function() tool.recoil[k] = 0.0001 end)
                end
            end
        end
    end

    if not W.InfAmmo then return end

    local mag = tool.ammoData and tool.ammoData.magSize
    if type(mag) == "number" and mag > 0 then
        pcall(function() shooter.ammo = mag end)
        stat.ammo = tostring(mag)
    end
    pcall(function() shooter.totalAmmo = -1 end)

    if type(tool.toolState) == "table" then
        pcall(function()
            tool.toolState.ammo = mag or tool.toolState.ammo
            tool.toolState.totalAmmo = -1
        end)
    end
end)

PG_Qiang_L1:CreateToggle({
    Name = "无限子弹娱乐",
    CurrentValue = false,
    Flag = "W_InfAmmo",
    Callback = function(v)
        W.InfAmmo = v
        N("无限子弹", v and "已开启" or "已关闭")
    end,
})

PG_Qiang_L2:CreateToggle({
    Name = "单发改全自动",
    CurrentValue = false,
    Flag = "W_AutoData",
    Callback = function(v)
        W.AutoData = v
        if not v then restoreAll() end
        N("全自动", v and "已开启" or "已关闭")
    end,
})

PG_Qiang_L2:CreateDropdown({
    Name = "模式值",
    Options = { "自动推导", "Auto", "Automatic", "FullAuto", "AutoFire" },
    CurrentOption = "自动推导",
    AllowNone = false,
    Flag = "W_AutoValue",
    Callback = function(v)
        W.AutoValue = type(v) == "table" and v[1] or v
        if W.AutoData then restoreAll() end
    end,
})

PG_Qiang_R1:CreateSlider({
    Name = "射速倍率",
    Range = { 1, 30 },
    Increment = 1,
    CurrentValue = 1,
    Flag = "W_RateMult",
    Callback = function(v) W.RateMult = math.max(1, v) end,
})

PG_Qiang_R1:CreateSlider({
    Name = "射速强制(ms)",
    Range = { 0, 200 },
    Increment = 5,
    CurrentValue = 0,
    Flag = "W_RateOverride",
    Callback = function(v)
        W.RateOverride = v > 0 and (v / 1000) or 0
        N("射速强制", v > 0 and (v .. " ms") or "已关闭", 3)
    end,
})

PG_Qiang_R1:CreateToggle({
    Name = "瞬发·按住清空",
    CurrentValue = false,
    Flag = "W_Rapid",
    Callback = function(v)
        W.Rapid = v
        if not v then
            local t = getTool()
            if t then rapidRestore(t) end
            N("瞬发", "已关闭，射速还原", 3)
        else
            N("瞬发", "已开启 · 按住开火键清空弹匣（每帧 " .. tostring(W.RapidPerFrame) .. " 发）", 4)
        end
    end,
})

PG_Qiang_R1:CreateSlider({
    Name = "每帧弹数",
    Range = { 1, 10 },
    Increment = 1,
    CurrentValue = 10,
    Flag = "W_RapidPerFrame",
    Callback = function(v)
        W.RapidPerFrame = math.clamp(math.floor(v), 1, 10)
        N("瞬发", "每帧 " .. W.RapidPerFrame .. " 发", 2)
    end,
})

PG_Qiang_R1:CreateToggle({
    Name = "自动清理开火残留",
    CurrentValue = false,
    Flag = "W_UnlockFire",
    Callback = function(v)
        W.UnlockFire = v
        N("解锁冷却", v and "已开启" or "已关闭", 3)
    end,
})

PG_Qiang_R1:CreateToggle({
    Name = "无后座",
    CurrentValue = false,
    Flag = "W_NoRecoil",
    Callback = function(v) W.NoRecoil = v end,
})

local PG_Cross_L = CrossTab:AddLeftGroupbox({Name="准星样式",Icon="crosshair"})
local PG_Cross_R = CrossTab:AddRightGroupbox({Name="外观",Icon="sliders"})
do
    local C={Enabled=true,Style="十字",Color=Color3.fromRGB(0,255,160),Size=12,Thickness=2,Gap=4,Alpha=0,DotSize=2,Follow=false,Rotate=false,RSpeed=60,Rot=0,AutoColor=true,CSpeed=0.3,Hue=0}
    local g=Instance.new("ScreenGui"); g.Name="CH"; g.ResetOnSpawn=false; g.IgnoreGuiInset=true; g.DisplayOrder=9999
    local okg=pcall(function() g.Parent=game:GetService("CoreGui") end); if not okg or not g.Parent then g.Parent=LP:WaitForChild("PlayerGui") end
    local ct=Instance.new("Frame",g); ct.AnchorPoint=Vector2.new(0.5,0.5); ct.Position=UDim2.fromScale(0.5,0.5); ct.Size=UDim2.fromOffset(100,100); ct.BackgroundTransparency=1
    local ln=Instance.new("Frame",ct); ln.AnchorPoint=Vector2.new(0.5,0.5); ln.Position=UDim2.fromScale(0.5,0.5); ln.Size=UDim2.fromOffset(0,0); ln.BackgroundTransparency=1
    local els={}; local strokes={}
    local function clear() for _,e in ipairs(els) do if e and e.Parent then e:Destroy() end end; table.clear(els); table.clear(strokes) end
    local function line(w,h,ox,oy)
        local l=Instance.new("Frame",ln); l.AnchorPoint=Vector2.new(0.5,0.5); l.Position=UDim2.new(0.5,ox,0.5,oy); l.Size=UDim2.fromOffset(w,h); l.BackgroundColor3=C.Color; l.BackgroundTransparency=C.Alpha; l.BorderSizePixel=0
        table.insert(els,l); table.insert(strokes,nil); return l
    end
    local function dot(s)
        local d=Instance.new("Frame",ln); d.AnchorPoint=Vector2.new(0.5,0.5); d.Position=UDim2.fromScale(0.5,0.5); d.Size=UDim2.fromOffset(s,s); d.BackgroundColor3=C.Color; d.BackgroundTransparency=C.Alpha; d.BorderSizePixel=0; Instance.new("UICorner",d).CornerRadius=UDim.new(1,0)
        table.insert(els,d); table.insert(strokes,nil); return d
    end
    local function circle(s,t)
        local c=Instance.new("Frame",ln); c.AnchorPoint=Vector2.new(0.5,0.5); c.Position=UDim2.fromScale(0.5,0.5); c.Size=UDim2.fromOffset(s,s); c.BackgroundTransparency=1; Instance.new("UICorner",c).CornerRadius=UDim.new(1,0)
        local st=Instance.new("UIStroke",c); st.Color=C.Color; st.Thickness=t; st.Transparency=C.Alpha
        table.insert(els,c); table.insert(strokes,st); return c
    end
    local function upColors()
        for i,e in ipairs(els) do
            local st=strokes[i]
            if st then st.Color=C.Color; st.Transparency=C.Alpha
            else e.BackgroundColor3=C.Color; e.BackgroundTransparency=C.Alpha end
        end
    end
    local function draw()
        clear(); if not C.Enabled then return end
        local S,T,G=C.Size,C.Thickness,C.Gap
        if C.Style=="十字" then line(T,S,0,-(G+S/2)); line(T,S,0,(G+S/2)); line(S,T,-(G+S/2),0); line(S,T,(G+S/2),0)
        elseif C.Style=="点" then dot(C.DotSize*2)
        elseif C.Style=="圆" then circle(S*2,T)
        elseif C.Style=="十字+点" then line(T,S,0,-(G+S/2)); line(T,S,0,(G+S/2)); line(S,T,-(G+S/2),0); line(S,T,(G+S/2),0); dot(C.DotSize*2)
        elseif C.Style=="圆+点" then circle(S*2,T); dot(C.DotSize*2)
        elseif C.Style=="X形" then for _,o in ipairs({{G+S/2,0},{-(G+S/2),0},{0,G+S/2},{0,-(G+S/2)}}) do line(T,S,o[1],o[2]).Rotation=45 end end
        upColors()
    end
    local colorAcc=0
    RunService.RenderStepped:Connect(function(dt)
        if C.Follow then local m=UIS:GetMouseLocation(); ct.Position=UDim2.fromOffset(m.X,m.Y) else ct.Position=UDim2.fromScale(0.5,0.5) end
        if C.Rotate then C.Rot=(C.Rot+C.RSpeed*dt)%360; ct.Rotation=C.Rot end
        if C.AutoColor then
            colorAcc=colorAcc+dt
            if colorAcc>=0.05 then
                colorAcc=0
                C.Hue=(C.Hue+C.CSpeed*0.05)%1; C.Color=Color3.fromHSV(C.Hue,1,1); upColors()
            end
        end
    end)
    draw()
    PG_Cross_L:CreateToggle({Name="启用准星",CurrentValue=true,Flag="CHOn",Callback=function(v) C.Enabled=v; ct.Visible=v; draw() end})
    PG_Cross_L:CreateDropdown({Name="样式",Options={"十字","点","圆","十字+点","圆+点","X形"},CurrentOption="十字",AllowNone=false,Flag="CHStyle",Callback=function(v) C.Style=v; draw() end})
    PG_Cross_L:CreateToggle({Name="跟随鼠标",CurrentValue=false,Flag="CHFollow",Callback=function(v) C.Follow=v end})
    PG_Cross_R:CreateToggle({Name="启用旋转",CurrentValue=false,Flag="CHRot",Callback=function(v) C.Rotate=v; if not v then C.Rot=0; ct.Rotation=0 end end})
    PG_Cross_R:CreateSlider({Name="旋转速度",Range={5,360},Increment=5,CurrentValue=60,Flag="CHRSpeed",Callback=function(v) C.RSpeed=v end})
    PG_Cross_R:CreateToggle({Name="自动变色",CurrentValue=true,Flag="CHAutoColor",Callback=function(v) C.AutoColor=v end})
    PG_Cross_R:CreateSlider({Name="变色速度",Range={0.05,2},Increment=0.05,CurrentValue=0.3,Flag="CHCSpeed",Callback=function(v) C.CSpeed=v end})
    PG_Cross_R:CreateSlider({Name="准星大小",Range={2,40},Increment=1,CurrentValue=12,Flag="CHSize",Callback=function(v) C.Size=v; draw() end})
    PG_Cross_R:CreateSlider({Name="线条粗细",Range={1,8},Increment=1,CurrentValue=2,Flag="CHT",Callback=function(v) C.Thickness=v; draw() end})
    PG_Cross_R:CreateSlider({Name="中心间隙",Range={0,30},Increment=1,CurrentValue=4,Flag="CHGap",Callback=function(v) C.Gap=v; draw() end})
    PG_Cross_R:CreateSlider({Name="中心点大小",Range={1,10},Increment=1,CurrentValue=2,Flag="CHDot",Callback=function(v) C.DotSize=v; draw() end})
    PG_Cross_R:CreateSlider({Name="透明度",Range={0,1},Increment=0.05,CurrentValue=0,Flag="CHAlpha",Callback=function(v) C.Alpha=v; upColors() end})
end

local PG_Music_L = MusicTab:AddLeftGroupbox({Name="曲目控制",Icon="music"})
local PG_Music_R = MusicTab:AddRightGroupbox({Name="播放参数",Icon="volume"})
do
local SS=game:GetService("SoundService")
local TR={
    ["挂哥进行曲"]={url="https://raw.githubusercontent.com/ggsq1741-debug/cQ/refs/heads/main/beibeibei.ogg",f="t2.ogg"},
    ["10年老兵"]={url="https://raw.githubusercontent.com/ggsq1741-debug/cQ/refs/heads/main/nklw.ogg",f="t3.ogg"},
    ["美国人"]={url="https://raw.githubusercontent.com/ggsq1741-debug/BAL/refs/heads/main/%E7%BE%8E%E5%9B%BD%E4%BA%BA.ogg",f="t4.ogg"},
    ["游京"]={url="https://raw.githubusercontent.com/ggsq1741-debug/cQ/refs/heads/main/youjin.ogg",f="t5.ogg"},
    ["不知名"]={url="https://raw.githubusercontent.com/ggsq1741-debug/cQ/refs/heads/main/bzm.ogg",f="t6.ogg"}
}
local DEF="游京"; local names={}; for n in pairs(TR) do table.insert(names,n) end; table.sort(names)
    _G.WindUIMusic=_G.WindUIMusic or Instance.new("Sound")
    local snd=_G.WindUIMusic; snd.Name="MPlayer"; snd.Volume=0.5; snd.Looped=true; snd.Parent=SS
    local ready,cur=false,DEF
    local function dl(url)
        local c
        if request then local o,r=pcall(request,{Url=url,Method="GET"}); if o and r and r.Body and #r.Body>10000 then c=r.Body end end
        if not c and syn and syn.request then local o,r=pcall(syn.request,{Url=url,Method="GET"}); if o and r and r.Body and #r.Body>10000 then c=r.Body end end
        if not c then local o,x=pcall(function() return game:HttpGet(url) end); if o and x and #x>10000 then c=x end end
        return c
    end
    local function load(name,auto)
        local t=TR[name]; if not t then return end
        cur=name; ready=false; pcall(function() snd:Stop() end)
        task.spawn(function()
            local c=dl(t.url); if not c then N("音乐","下载失败"); return end
            if string.sub(c,1,4)~="OggS" then N("音乐","非ogg"); return end
            if writefile then writefile(t.f,c) end
            snd.SoundId=(getcustomasset or getsynasset)(t.f)
            local t0=tick(); while (snd.TimeLength or 0)<=0 and tick()-t0<8 do task.wait(0.1) end
            ready=true; N("音乐","已加载: "..name); if auto then pcall(function() snd:Play() end) end
        end)
    end
    load(DEF,true)
    PG_Music_L:CreateDropdown({Name="选择曲目",Options=names,CurrentOption=DEF,AllowNone=false,Flag="MusTrack",Callback=function(v) snd:Stop(); load(v,true) end})
    PG_Music_L:CreateToggle({Name="播放/暂停",CurrentValue=true,Flag="MusPlay",Callback=function(v) if v then if not ready then N("音乐","加载中"); return end; snd:Play() else snd:Pause() end end})
    PG_Music_L:CreateButton({Name="重新播放",Callback=function() snd.TimePosition=0; snd:Play() end})
    PG_Music_L:CreateButton({Name="停止",Callback=function() snd:Stop() end})
    PG_Music_R:CreateSlider({Name="音量",Range={0,10},Increment=1,CurrentValue=5,Flag="MusVol",Callback=function(v) snd.Volume=v/10 end})
    PG_Music_R:CreateToggle({Name="循环播放",CurrentValue=true,Flag="MusLoop",Callback=function(v) snd.Looped=v end})
end

local PG_Swing_L = SwingTab:AddLeftGroupbox({Name="甩飞触发",Icon="wind"})
local PG_Swing_R = SwingTab:AddRightGroupbox({Name="甩飞参数",Icon="sliders"})
do
    local C={SwingRange=8,SwingFreq=20,SwingSpeed=0.03,TPPerTick=8,AngForce=200000,VMul=3.0,TgtF=2000,TgtA=500000,TPDur=4,CamOff=Vector3.new(0,3,15)}
    local Cam=workspace.CurrentCamera
    local function GC(p) if not p or not p.Parent then return nil end; local c=p.Character; return c and c.Parent and c end
    local function GHRP(c) return c and c:FindFirstChild("HumanoidRootPart") end
    local function GH(c) return c and c:FindFirstChildOfClass("Humanoid") end
    local camConn,camSub
    local function lockCam(s)
        camSub=s; Cam.CameraType=Enum.CameraType.Scriptable; Cam.CameraSubject=s
        if camConn then camConn:Disconnect() end
        camConn=RunService.RenderStepped:Connect(function()
            if not camSub or not camSub.Parent then return end
            local tp=camSub.Position; Cam.CFrame=CFrame.new(tp+C.CamOff,tp); Cam.Focus=CFrame.new(tp)
        end)
    end
    local function unlockCam()
        if camConn then camConn:Disconnect(); camConn=nil end; camSub=nil
        local c=LP.Character; if c then local h=c:FindFirstChildOfClass("Humanoid"); if h then Cam.CameraSubject=h; Cam.CameraType=Enum.CameraType.Custom end end
    end
    local selfC,selfS
    local function enableSelf()
        if selfC then return end
        selfC=RunService.Heartbeat:Connect(function()
            local c=LP.Character; if not c then return end
            local h,hm=GHRP(c),GH(c); if not h or not hm then return end
            pcall(function()
                hm.PlatformStand=false; hm.Sit=false; hm.AutoRotate=true
                local s=hm:GetState()
                if s==Enum.HumanoidStateType.Physics or s==Enum.HumanoidStateType.FallingDown or s==Enum.HumanoidStateType.Ragdoll then hm:ChangeState(Enum.HumanoidStateType.GettingUp) end
                hm:ChangeState(Enum.HumanoidStateType.Running)
                local v=h.AssemblyLinearVelocity; local sy=math.clamp(v.Y,-40,40)
                h.AssemblyAngularVelocity=Vector3.new(C.AngForce,C.AngForce,C.AngForce)
                h.AssemblyLinearVelocity=Vector3.new(v.X*C.VMul,sy,v.Z*C.VMul)
            end)
        end)
        selfS=RunService.PostSimulation:Connect(function()
            local h=GHRP(LP.Character)
            if h then h.AssemblyAngularVelocity=Vector3.zero end
        end)
    end
    local function disableSelf()
        if selfC then selfC:Disconnect(); selfC=nil end
        if selfS then selfS:Disconnect(); selfS=nil end
    end
    local function forceT(p)
        if not p then return end
        local c=GC(p); if not c then return end
        local h=GHRP(c); if not h then return end
        pcall(function() h:SetNetworkOwner(LP) end)
        pcall(function() h.AssemblyLinearVelocity=Vector3.new(C.TgtF,C.TgtF,C.TgtF); h.AssemblyAngularVelocity=Vector3.new(C.TgtA,C.TgtA,C.TgtA) end)
        local hm=GH(c); if hm then pcall(function() hm.PlatformStand=true; hm:ChangeState(Enum.HumanoidStateType.Physics) end) end
    end
    local sel,isFly=nil,false
    local LF={Running=false,Target=nil,Orig=nil,Conn=nil,Leave=nil}
    local function tpFly(tg,dur)
        if isFly then return false end
        dur=dur or C.TPDur; if not tg then return false end
        local tc=GC(tg); if not tc then return false end
        local mc=GC(LP); local mh=GHRP(mc); if not mh then return false end
        isFly=true; local orig=mh.Position
        lockCam(mh); enableSelf()
        local t0=tick(); local dir=1; local ls=tick(); local det=false
        while tick()-t0<dur do
            local tc2=GC(tg); if not tc2 then break end
            local th=GHRP(tc2)
            if th then
                if tick()-ls>C.SwingSpeed then dir=dir*-1; ls=tick() end
                local mc2=GC(LP); local mh2=GHRP(mc2)
                if mh2 then
                    for i=1,C.TPPerTick do local off=dir*C.SwingRange*(i/C.TPPerTick); pcall(function() mh2.CFrame=CFrame.new(th.Position+th.CFrame.LookVector*off) end) end
                    forceT(tg)
                end
                if not det and th.AssemblyLinearVelocity.Magnitude>30 then det=true end
            end
            task.wait(0.02)
        end
        local fc=GC(LP); local fh=GHRP(fc)
        if fh then pcall(function() fh.CFrame=CFrame.new(orig); fh.AssemblyAngularVelocity=Vector3.zero; fh.AssemblyLinearVelocity=Vector3.zero end) end
        disableSelf(); unlockCam(); isFly=false
        return det
    end
    function LF.Stop()
        if not LF.Running then return end; LF.Running=false
        if LF.Conn then LF.Conn:Disconnect(); LF.Conn=nil end
        if LF.Leave then LF.Leave:Disconnect(); LF.Leave=nil end
        local mc=GC(LP); local mh=GHRP(mc)
        if mh and LF.Orig then pcall(function() mh.CFrame=CFrame.new(LF.Orig); mh.AssemblyAngularVelocity=Vector3.zero; mh.AssemblyLinearVelocity=Vector3.zero end) end
        disableSelf(); unlockCam(); LF.Target=nil; LF.Orig=nil
    end
    local function loopStart(tg)
        if LF.Running then LF.Stop(); task.wait(0.2) end
        if not tg then return false end
        local tc=GC(tg); if not tc then return false end
        local mc=GC(LP); local mh=GHRP(mc); if not mh then return false end
        LF.Running=true; LF.Target=tg; LF.Orig=mh.Position
        lockCam(mh); enableSelf()
        LF.Conn=RunService.Heartbeat:Connect(function()
            if not LF.Running then return end
            local tc2=GC(LF.Target); if not tc2 then LF.Stop(); return end
            local th=GHRP(tc2); if not th then return end
            local dir=math.sin(tick()*C.SwingFreq); local off=dir*C.SwingRange
            local mc2=GC(LP); local mh2=GHRP(mc2)
            if mh2 then for i=1,C.TPPerTick do local sub=off*(i/C.TPPerTick); pcall(function() mh2.CFrame=CFrame.new(th.Position+th.CFrame.LookVector*sub) end) end; forceT(LF.Target) end
        end)
        LF.Leave=Players.PlayerRemoving:Connect(function(p) if p==LF.Target and LF.Running then LF.Stop() end end)
        return true
    end
    local function getNames()
        local t={}; for _,p in pairs(Players:GetPlayers()) do if p~=LP then table.insert(t,p.Name) end end; return t
    end
    PG_Swing_L:CreateDropdown({Name="选择目标",Options=getNames(),CurrentOption=nil,AllowNone=true,Flag="SwingTgt",Callback=function(v) if v and v~="" then sel=Players:FindFirstChild(v); N("已选",v); if LF.Running then LF.Stop(); task.wait(0.2); loopStart(sel) end end end})
    PG_Swing_L:CreateButton({Name="刷新玩家",Callback=function() N("已刷新","共 "..#getNames().." 人") end})
    PG_Swing_L:CreateButton({Name="传送甩飞（单次）",Callback=function()
        if not sel then N("未选择"); return end
        if isFly then N("执行中"); return end
        task.spawn(function() local ok2=tpFly(sel); N(ok2 and "成功" or "结束",sel.Name) end)
    end})
    PG_Swing_L:CreateToggle({Name="循环甩飞",CurrentValue=false,Flag="SwingLoop",Callback=function(v) if v then if not sel then N("未选择"); return end; loopStart(sel); N("循环甩飞","开") else LF.Stop(); N("循环甩飞","关") end end})
    PG_Swing_R:CreateSlider({Name="摆动幅度",Range={2,20},Increment=1,CurrentValue=8,Flag="SwingR",Callback=function(v) C.SwingRange=v end})
    PG_Swing_R:CreateSlider({Name="摆动频率",Range={5,50},Increment=1,CurrentValue=20,Flag="SwingF",Callback=function(v) C.SwingFreq=v end})
    PG_Swing_R:CreateSlider({Name="每次传送",Range={1,20},Increment=1,CurrentValue=8,Flag="SwingT",Callback=function(v) C.TPPerTick=v end})
    PG_Swing_R:CreateSlider({Name="目标施力",Range={100,10000},Increment=100,CurrentValue=2000,Flag="SwingFrc",Callback=function(v) C.TgtF=v end})
    PG_Swing_R:CreateSlider({Name="传送时长",Range={1,10},Increment=1,CurrentValue=4,Flag="SwingD",Callback=function(v) C.TPDur=v end})
    PG_Swing_R:CreateButton({Name="重置默认",Callback=function()
        C.SwingRange=8; C.SwingFreq=20; C.SwingSpeed=0.03; C.TPPerTick=8; C.AngForce=200000; C.VMul=3.0; C.TgtF=2000; C.TgtA=500000; C.TPDur=4; N("已重置")
    end})
    LP.CharacterAdded:Connect(function() task.wait(0.5); if LF.Running then LF.Stop() end; unlockCam() end)
end

local PG_Car_L = CarTab:AddLeftGroupbox({Name="视角稳定",Icon="camera"})
local PG_Car_R = CarTab:AddRightGroupbox({Name="防抖参数",Icon="sliders"})
do
    local S={Enabled=false,Mode="稳定跟随",Smooth=0.3,LastCF=nil,Conn=nil,SubConn=nil}
    local function getCam() return workspace.CurrentCamera end
    local function restore()
        local c=getCam(); if not c then return end
        if S.SubConn then S.SubConn:Disconnect(); S.SubConn=nil end
        local ch=LP.Character; if ch then local h=ch:FindFirstChildOfClass("Humanoid"); if h then c.CameraSubject=h end end
        c.CameraType=Enum.CameraType.Custom
    end
    local function start()
        local c=getCam(); if not c then return end
        if S.Conn then S.Conn:Disconnect(); S.Conn=nil end
        if S.SubConn then S.SubConn:Disconnect(); S.SubConn=nil end
        if S.Mode=="稳定跟随" then
            local function setSub() local ch=LP.Character; if ch then local h=ch:FindFirstChild("HumanoidRootPart"); if h then c.CameraSubject=h end end end
            setSub()
            S.SubConn=RunService.Heartbeat:Connect(function()
                if not S.Enabled then return end
                local ch=LP.Character; if ch then local h=ch:FindFirstChild("HumanoidRootPart"); if h and c.CameraSubject~=h then c.CameraSubject=h end end
            end)
        elseif S.Mode=="固定朝向" then
            c.CameraType=Enum.CameraType.Scriptable
            local r=c.CFrame-c.CFrame.Position
            S.Conn=RunService.RenderStepped:Connect(function()
                if not S.Enabled then return end
                local cc=getCam(); if not cc then return end
                local ch=LP.Character; if ch then local h=ch:FindFirstChild("HumanoidRootPart"); if h then cc.CFrame=CFrame.new(h.Position+Vector3.new(0,2,0))*r end end
            end)
        elseif S.Mode=="抗抖动" then
            c.CameraType=Enum.CameraType.Custom; S.LastCF=nil
            S.Conn=RunService.RenderStepped:Connect(function()
                if not S.Enabled then return end
                local cc=getCam(); if not cc then return end
                local cur=cc.CFrame
                if not S.LastCF then S.LastCF=cur else local sm=math.clamp(S.Smooth,0,0.95); local ncf=S.LastCF:Lerp(cur,1-sm); cc.CFrame=CFrame.new(ncf.Position)*(cur-cur.Position); S.LastCF=cc.CFrame end
            end)
        end
    end
    local function stop()
        if S.Conn then S.Conn:Disconnect(); S.Conn=nil end
        if S.SubConn then S.SubConn:Disconnect(); S.SubConn=nil end
        restore(); S.LastCF=nil
    end
    LP.CharacterAdded:Connect(function() if S.Enabled then task.wait(1); stop(); S.Enabled=true; start() end end)
    PG_Car_L:CreateToggle({Name="启用视角稳定",CurrentValue=false,Flag="CamStab",Callback=function(v) S.Enabled=v; if v then start() else stop() end end})
    PG_Car_L:CreateDropdown({Name="防抖模式",Options={"稳定跟随","固定朝向","抗抖动"},CurrentOption="稳定跟随",AllowNone=false,Flag="CamStabMode",Callback=function(v) S.Mode=v; if S.Enabled then stop(); S.Enabled=true; start() end end})
    PG_Car_L:CreateButton({Name="重新应用",Callback=function() if not S.Enabled then return end; stop(); S.Enabled=true; start() end})
    PG_Car_R:CreateSlider({Name="平滑程度",Range={0,0.9},Increment=0.05,CurrentValue=0.3,Flag="CamStabSmooth",Callback=function(v) S.Smooth=v end})
    PG_Car_R:CreateButton({Name="飞车脚本",Callback=function() task.spawn(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/ggsq1741-debug/cQ/refs/heads/main/GUI.lua"))() end) end})
end

local PG_Car_L2 = CarTab:AddLeftGroupbox({Name="车辆加速",Icon="gauge"})
local PG_Car_R2 = CarTab:AddRightGroupbox({Name="加速参数",Icon="sliders"})
do
    local VEH = { on = true, mul = 1.6, resp = 4, cap = 170, strict = true }
    ;(getgenv and getgenv() or _G).VehBoost = VEH

    local function findMySeat()
        local ch = LP.Character
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        local seat = hum and hum.SeatPart
        if not seat or not seat:IsA("VehicleSeat") then return nil end
        if not VEH.strict then return seat end
        local cur = seat.Parent
        while cur do
            if cur:IsA("Model") and cur:GetAttribute("ownerId") == LP.UserId then return seat end
            cur = cur.Parent
        end
        return nil
    end

    local function setForwardSpeed(target)
        local seat = findMySeat()
        if not seat then return false end
        local look = seat.CFrame.LookVector
        local v = seat.AssemblyLinearVelocity
        local cur = look:Dot(v)
        seat.AssemblyLinearVelocity = v + look * (target - cur)
        return true
    end

    RunService.Heartbeat:Connect(function(dt)
        if not VEH.on then return end
        local seat = findMySeat()
        if not seat then return end
        local look = seat.CFrame.LookVector
        local v = seat.AssemblyLinearVelocity
        local cur = look:Dot(v)
        local want
        if VEH.mul <= 1 then
            want = cur
        else
            if cur <= 1 then return end
            want = math.min(cur * VEH.mul, VEH.cap)
        end
        local delta = (want - cur) * math.min(1, dt * VEH.resp)
        if math.abs(delta) > 0.05 then
            seat.AssemblyLinearVelocity = v + look * delta
        end
    end)

    PG_Car_L2:CreateToggle({Name="开启车辆加速",CurrentValue=true,Flag="VehBoostOn",Callback=function(v) VEH.on=v end})
    PG_Car_L2:CreateButton({Name="恢复默认（车速降到 30）",Callback=function()
        VEH.mul, VEH.resp, VEH.cap = 1.6, 4, 170
        local seat = findMySeat()
        if seat then
            local look = seat.CFrame.LookVector
            local v = seat.AssemblyLinearVelocity
            local cur = look:Dot(v)
            seat.AssemblyLinearVelocity = v + look * (math.min(cur, 30) - cur)
        end
    end})
    PG_Car_L2:CreateButton({Name="停车（车速归零）",Callback=function()
        setForwardSpeed(0)
    end})

    PG_Car_R2:CreateSlider({Name="速度倍率",Range={1,3},Increment=0.1,CurrentValue=1.6,Flag="VehBoostMul",Callback=function(v)
        VEH.mul = math.clamp(tonumber(v) or 1.6, 1, 3)
    end})
    PG_Car_R2:CreateSlider({Name="加速响应",Range={1,10},Increment=1,CurrentValue=4,Flag="VehBoostResp",Callback=function(v)
        VEH.resp = math.clamp(tonumber(v) or 4, 1, 10)
    end})
    PG_Car_R2:CreateSlider({Name="速度上限",Range={60,400},Increment=5,CurrentValue=170,Flag="VehBoostCap",Callback=function(v)
        VEH.cap = math.clamp(tonumber(v) or 170, 60, 400)
    end})
    PG_Car_R2:CreateToggle({Name="只加速自己的车（严格）",CurrentValue=true,Flag="VehBoostStrict",Callback=function(v) VEH.strict=v end})
end

local PG_Farm_L = FarmTab:AddLeftGroupbox({Name="农场主功能",Icon="wheat"})
local PG_Farm_R = FarmTab:AddRightGroupbox({Name="参数/交互类型",Icon="sliders"})
do
    local TS=game:GetService("TweenService")
    local Net,CP,CT,CG,CPs,FS,IS
    pcall(function()
        local df=RS:FindFirstChild("Devv") or RS:FindFirstChild("devv"); if not df then error("devv") end
        local dm=require(df); local ld=dm.load; Net=ld("Network"); CP=ld("ClientPlayers")
        CT=require(RS.Client.Wanted.Modules.ClientTools); CG=require(RS.Client.Wanted.Modules.ClientGizmos); CPs=require(RS.Client.Wanted.Modules.ClientProps)
        FS=Net.FireServer; IS=Net.InvokeServer
    end)
    local NAMES={["GasStationSafe"]="加油站",["ATM"]="ATM",["Register"]="收银机",["Lootable"]="可搜",["WorldItem"]="世界物品",["WorldBag"]="世界背包",["MainCashPile"]="主钱堆",["CashPallet"]="钱托",["Cash"]="现金",["MilitaryChest"]="军需箱",["PelicanCase"]="鹈鹕箱",["WorldSafe"]="保险箱",["PC Block"]="PC",["WorldItemSpawn"]="刷新点",["Break Glass"]="打玻璃"}
    local function gHRP() local c=LP.Character; return c and c:FindFirstChild("HumanoidRootPart") end
    local function gHum() local c=LP.Character; return c and c:FindFirstChildOfClass("Humanoid") end
    local function gGizmos(hrp)
        local list={}; if not CG then return list end
        local ok2,a,b=pcall(debug.getupvalue,CG.Get,1)
        local src = type(a)=="table" and a or (type(b)=="table" and b or nil)
        if not ok2 or not src then return list end
        for k,v in pairs(src) do if k and type(v)=="table" and v.position then v.objectId=v.objectId or k; v.dist=hrp and (hrp.Position-v.position).Magnitude or math.huge; table.insert(list,v) end end
        table.sort(list,function(a,b) return a.dist<b.dist end); return list
    end
    local function isCash(g) if type(g)~="table" then return false end; if g.isCurrency==true then return true end; local t=g.gizmoType; return t=="Cash" or t=="CashPallet" or t=="MainCashPile" end
    local function cashLeft(g) if type(g)~="table" then return nil end; if type(g.cashLeft)=="number" then return g.cashLeft end; if g.gizmoState and type(g.gizmoState.amount)=="number" then return g.gizmoState.amount end; return nil end
    local function canInt(g)
        if type(g)~="table" or not g.gizmoType then return false end
        local gs=g.gizmoState; if gs and (gs.broken or gs.searched or gs.robbed or gs.used or gs.isDestroyed) then return false end
        if g.broken or g.searched or g.robbed or g.isCollected then return false end
        if isCash(g) then local l=cashLeft(g); if l~=nil and l<=0 then return false end; return g.objectId~=nil end
        if g.gizmoType=="ATM" or g.gizmoType=="Register" then return g.position~=nil end
        if g.gizmoType=="WorldSafe" or g.gizmoType=="GasStationSafe" then return g.objectId~=nil end
        if g.gizmoType=="PC Block" then return g.objectId~=nil end
        if type(g.AttemptCollect)=="function" or type(g.Interact)=="function" then return true end
        return false
    end
    local function interact(g)
        if type(g)~="table" then return false end
        local t=g.gizmoType
        if t=="ATM" or t=="Register" then local c=CP and CP.Get(); if c and g.position then pcall(function() c:Melee(g.position) end); return true end; return false end
        if t=="WorldSafe" or t=="GasStationSafe" then if g.objectId then FS("gizmoInteraction",g.objectId,"OpenSafe"); return true end; return false end
        if t=="PC Block" then if g.objectId then FS("gizmoInteraction",g.objectId,"Search"); return true end; return false end
        if isCash(g) then if not g.objectId then return false end; local cnt=(t=="CashPallet" or t=="MainCashPile") and 10 or 1; local ids=table.create(cnt,g.objectId); pcall(IS,"collectCurrency",ids); return true end
        if type(g.AttemptCollect)=="function" then pcall(g.AttemptCollect,g); return true end
        if type(g.Interact)=="function" then pcall(g.Interact,g); return true end
        return false
    end
    local F={Enabled=false,Range=15,Opts={"GasStationSafe","ATM","Register","Lootable","WorldItem","WorldBag","MainCashPile","CashPallet","Cash","MilitaryChest","PelicanCase","WorldSafe","PC Block","WorldItemSpawn","Break Glass"}}
    local A={Enabled=false,Opts={"GasStationSafe","ATM","Register","Lootable","WorldItem","WorldBag","MainCashPile","CashPallet","Cash","MilitaryChest","PelicanCase","WorldSafe","PC Block","WorldItemSpawn"},SellPos=Vector3.new(-2826,37,1738),BagThr=0.8}
    local SPOTS={CFrame.new(-616,42,-2855),CFrame.new(-517,66,-2836),CFrame.new(-572,42,-2865),CFrame.new(-386,617,-1193),CFrame.new(-3139,36,1638),CFrame.new(212,40,-2918),CFrame.new(-1678,181,3336),CFrame.new(-490,128,-1677),CFrame.new(-941,74,-1542),CFrame.new(-484,44,-1957),CFrame.new(1874,172,-538),CFrame.new(-1395,272,3205),CFrame.new(-1390,272,3188),CFrame.new(-3185,37,1716)}
    local function match(g,opts) for _,o in ipairs(opts) do if o==g.gizmoType then return true end; if o=="Break Glass" and g.isJewelry then return true end end; return false end
    local function tw(hrp,dur,cf) if not hrp or not hrp.Parent then return end; if not F.Enabled and not A.Enabled then return end; local t=TS:Create(hrp,TweenInfo.new(dur,Enum.EasingStyle.Linear),{CFrame=cf}); t:Play(); while t.PlaybackState==Enum.PlaybackState.Playing do if not F.Enabled and not A.Enabled then t:Cancel(); return end; task.wait(0.05) end end
    local function hasBuzz() if not CT then return false end; local o,it=pcall(CT.GetItems); if not o or type(it)~="table" then return false end; for _,cat in pairs(it) do if type(cat)=="table" then for _,d in pairs(cat) do if d and (d.name=="Buzzsaw" or d.isBuzzSaw) then return true end end end end; return false end
    local function breakGlass(hrp)
        if not CPs or type(CPs.worldPropsById)~="table" then return false end
        local best,bd=nil,12
        for _,p in pairs(CPs.worldPropsById) do if type(p)=="table" and p.name=="JewelSpawn" and not p.isShattered then local pos=(p.GetPosition and p:GetPosition()) or (p.model and p.model.PrimaryPart and p.model.PrimaryPart.Position); if pos then local d=(hrp.Position-pos).Magnitude; if d<bd then bd=d; best=p end end end end
        if not best then return false end
        local c=CP and CP.Get(); if not c then return false end
        local pos=(best.GetPosition and best:GetPosition()) or (best.model and best.model.PrimaryPart and best.model.PrimaryPart.Position)
        if pos then pcall(function() c:Melee(pos) end); return true end; return false
    end
    local function tickAura()
        local h=gHRP(); if not h then return end
        if hasBuzz() then breakGlass(h) end
        local gz=gGizmos(h); local cash,other={},{}
        for _,g in ipairs(gz) do if g.dist<F.Range and canInt(g) and match(g,F.Opts) then if isCash(g) then table.insert(cash,g) else table.insert(other,g) end end end
        for i=1,#cash do interact(cash[i]) end
        table.sort(other,function(a,b) return a.dist<b.dist end)
        for i=1,math.min(3,#other) do interact(other[i]) end
    end
    local auraConn
    local function startAura() if auraConn then return end; auraConn=RunService.Heartbeat:Connect(function() pcall(tickAura) end) end
    local function stopAura() if auraConn then auraConn:Disconnect(); auraConn=nil end end
    local function bagPct()
        local o,d=pcall(function() return require(RS.Devv).load("ClientData").Get() end); if not o or type(d)~="table" or type(d.bag)~="table" then return 0 end
        local tot=0; if type(d.bag.contents)=="table" then local O=require(RS.Shared.Wanted.Indicies.Objects); for _,n in pairs(d.bag.contents) do if type(n)=="string" then local w=O.GetDataProperty(n,"weight"); if type(w)=="number" then tot=tot+w end end end end
        local U=require(RS.Shared.Wanted.Modules.UpgradeUtil); local cap=U.GetBagCapacity(); if type(cap)~="number" or cap<=0 then cap=type(d.bag.capacity)=="number" and d.bag.capacity or 1 end; return tot/cap
    end
    local function bagFull() if LP:GetAttribute("isBagFull") then return true end; if not LP:GetAttribute("hasLootBag") then return false end; return bagPct()>=A.BagThr end
    local autoRun=false
    local function startAuto()
        if autoRun then return end; autoRun=true
        task.spawn(function()
            while A.Enabled do
                pcall(function()
                    local h=gHRP(); if not h or not gHum() then return end
                    if bagFull() then local dest=Vector3.new(A.SellPos.X,h.Position.Y,A.SellPos.Z); tw(h,(h.Position-dest).Magnitude/140,CFrame.new(dest)); if not A.Enabled then return end; h=gHRP(); if not h then return end; tw(h,3,CFrame.new(A.SellPos)); if not A.Enabled then return end; pcall(IS,"sellLoot","Ofy"); return end
                    local sp=SPOTS[math.random(1,#SPOTS)]; tw(h,math.max((h.Position-sp.Position).Magnitude/100,0.3),sp); if not A.Enabled then return end
                    local gz=gGizmos(gHRP()); local list={}; for _,g in ipairs(gz) do if canInt(g) and match(g,A.Opts) then table.insert(list,g) end end; table.sort(list,function(a,b) return a.dist<b.dist end)
                    for _,g in ipairs(list) do if not A.Enabled then return end; if bagFull() then return end; h=gHRP(); if not h then return end; local cf=g.cframe and (g.cframe*CFrame.new(0,1,-1)) or CFrame.new(g.position); tw(h,math.max((h.Position-cf.Position).Magnitude/60,0.05),cf); interact(g); task.wait((g.gizmoType=="ATM" or g.gizmoType=="Register") and 2.5 or 0.6) end
                end)
                task.wait(0.1)
            end
            autoRun=false
        end)
    end
    PG_Farm_L:CreateToggle({Name="农场光环",CurrentValue=false,Flag="FarmAura",Callback=function(v) F.Enabled=v; if v then startAura() else stopAura() end end})
    PG_Farm_L:CreateToggle({Name="自动农场",CurrentValue=false,Flag="AutoFarm",Callback=function(v) A.Enabled=v; if v then startAuto() end end})
    PG_Farm_R:CreateSlider({Name="触发距离",Range={5,50},Increment=1,CurrentValue=15,Flag="FarmRange",Callback=function(v) F.Range=v end})
    PG_Farm_R:CreateSlider({Name="背包出售阈值",Range={0.5,1},Increment=0.05,CurrentValue=0.8,Flag="FarmBag",Callback=function(v) A.BagThr=v end})
    local AG={Enabled=false,Interval=1.0}
    local glassConn
    local function startGlass()
        if glassConn then return end
        glassConn=RunService.Heartbeat:Connect(function()
            if not AG.Enabled or not CPs or type(CPs.worldPropsById)~="table" then return end
            pcall(function()
                local c=LP.Character; local h=c and c:FindFirstChild("HumanoidRootPart")
                if not h then return end
                local bg,bd=nil,math.huge
                for g,p in pairs(CPs.worldPropsById) do if type(p)=="table" and p.name=="JewelSpawn" and not p.isShattered then local pos=(p.GetPosition and p:GetPosition()) or (p.model and p.model.PrimaryPart and p.model.PrimaryPart.Position); if pos then local d=(h.Position-pos).Magnitude; if d<bd then bd=d; bg=g end end end end
                if bg then pcall(function() FS("breakJewelCase",bg) end) end
            end)
        end)
    end
    local function stopGlass() if glassConn then glassConn:Disconnect(); glassConn=nil end end
    PG_Farm_R:CreateToggle({Name="自动打玻璃",CurrentValue=false,Flag="AutoGlass",Callback=function(v) AG.Enabled=v; if v then startGlass() else stopGlass() end; N("打玻璃",v and "开" or "关") end})
    PG_Farm_R:CreateSlider({Name="打玻璃间隔",Range={0.2,5},Increment=0.1,CurrentValue=1.0,Flag="GlassInt",Callback=function(v) AG.Interval=v end})
    for opt,label in pairs(NAMES) do
        PG_Farm_R:CreateToggle({Name=label,CurrentValue=true,Flag="Farm_"..opt,Callback=function(v) if v then if not table.find(F.Opts,opt) then table.insert(F.Opts,opt) end else for i=#F.Opts,1,-1 do if F.Opts[i]==opt then table.remove(F.Opts,i) end end end end})
    end
end

local PG_Rem_L = RemoteTab:AddLeftGroupbox({Name="远程击杀",Icon="target"})
local PG_Rem_R = RemoteTab:AddRightGroupbox({Name="说明",Icon="info"})
do
    local sel="无"; local loop=false
    local function gH(p) if p and p.Character then return p.Character:FindFirstChild("HumanoidRootPart") end end
    local function names() local t={"无"}; for _,p in ipairs(Players:GetPlayers()) do if p~=LP then table.insert(t,p.Name) end end; return t end
    local function tp()
        if sel=="无" then return end
        local mh=gH(LP); if not mh then return end
        local t=Players:FindFirstChild(sel); local th=gH(t); if not th then return end
        pcall(function() th.CFrame=mh.CFrame*CFrame.new(0,0,-4) end)
    end
    PG_Rem_L:CreateDropdown({Name="选择玩家",Options=names(),CurrentOption="无",AllowNone=false,Flag="RemoteTgt",Callback=function(v) sel=v end})
    PG_Rem_L:CreateToggle({Name="循环传送",CurrentValue=false,Flag="RemoteLoop",Callback=function(v) loop=v end})
    PG_Rem_L:CreateButton({Name="远程传送击杀",Callback=function() task.spawn(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/ggsq1741-debug/cQ/refs/heads/main/%E8%BF%9C%E7%A8%8B%E5%87%BB%E6%9D%80.lua"))() end) end})
    PG_Rem_R:CreateButton({Name="使用说明",Callback=function() Library:Notify({Title="说明",Content="先开ESP看名字 → 选目标 → 循环传送 → 击杀",Type="Info",Duration=8}) end})
    RunService.RenderStepped:Connect(function() if loop and sel~="无" then tp() end end)
    Players.PlayerRemoving:Connect(function(p) if p.Name==sel then sel="无" end end)
end

local PG_Aura_L = AuraTab:AddLeftGroupbox({Name="踩踏/逮捕",Icon="award"})
local PG_Aura_R = AuraTab:AddRightGroupbox({Name="抓取/救援",Icon="award"})
do
    local df=RS:FindFirstChild("Devv") or RS:FindFirstChild("devv")
    if df then
        local dm=require(df); local FS=dm.load("Network").FireServer
        local C={Stomp={Enabled=false,Interval=0.5,Range=50,Event="finish",SkipTeam=true},Arrest={Enabled=false,Interval=0.5,Range=50,Event="arrest",SkipTeam=false},Grab={Enabled=false,Interval=0.5,Range=50,Event="grab",SkipTeam=true},Revive={Enabled=false,Interval=0.5,Range=50,Event="revive",SkipTeam=false}}
        local function near(r,skipTeam)
            local c=LP.Character; if not c then return nil end; local mh=c:FindFirstChild("HumanoidRootPart"); if not mh then return nil end
            local best,bd=nil,math.huge
            for _,p in ipairs(Players:GetPlayers()) do
                if p~=LP and p.Character and not (_G.WL and _G.WL[p.Name]) then
                    local st=p.Team and LP.Team and p.Team==LP.Team
                    if not (skipTeam and st) then
                        local h=p.Character:FindFirstChild("HumanoidRootPart"); local hm=p.Character:FindFirstChildOfClass("Humanoid")
                        if h and hm and hm.Health>0 then
                            local dn=p:GetAttribute("isDowned") or p:GetAttribute("knocked") or p:GetAttribute("crawling")
                            local d=(h.Position-mh.Position).Magnitude
                            if d<=r and d<bd and dn~=false then bd=d; best=p end
                        end
                    end
                end
            end
            return best
        end
        task.spawn(function()
            local acc={Stomp=0,Arrest=0,Grab=0,Revive=0}
            while true do
                local dt=task.wait(0.05)
                for k,cfg in pairs(C) do
                    if cfg.Enabled then
                        acc[k]=acc[k]+dt
                        if acc[k]>=cfg.Interval then
                            acc[k]=0
                            local t=near(cfg.Range,cfg.SkipTeam)
                            if t then pcall(function() FS(cfg.Event,t.UserId) end) end
                        end
                    end
                end
            end
        end)
        PG_Aura_L:CreateToggle({Name="启用踩踏",CurrentValue=false,Flag="AuraStomp",Callback=function(v) C.Stomp.Enabled=v end})
        PG_Aura_L:CreateSlider({Name="踩踏间隔",Range={0.01,5},Increment=0.01,CurrentValue=0.5,Flag="AuraStompI",Callback=function(v) C.Stomp.Interval=v end})
        PG_Aura_L:CreateToggle({Name="启用逮捕",CurrentValue=false,Flag="AuraArrest",Callback=function(v) C.Arrest.Enabled=v end})
        PG_Aura_L:CreateSlider({Name="逮捕间隔",Range={0.01,5},Increment=0.01,CurrentValue=0.5,Flag="AuraArrestI",Callback=function(v) C.Arrest.Interval=v end})
        PG_Aura_R:CreateToggle({Name="启用抓取",CurrentValue=false,Flag="AuraGrab",Callback=function(v) C.Grab.Enabled=v end})
        PG_Aura_R:CreateSlider({Name="抓取间隔",Range={0.01,5},Increment=0.01,CurrentValue=0.5,Flag="AuraGrabI",Callback=function(v) C.Grab.Interval=v end})
        PG_Aura_R:CreateToggle({Name="启用救援",CurrentValue=false,Flag="AuraRevive",Callback=function(v) C.Revive.Enabled=v end})
        PG_Aura_R:CreateSlider({Name="救援间隔",Range={0.01,5},Increment=0.01,CurrentValue=0.5,Flag="AuraReviveI",Callback=function(v) C.Revive.Interval=v end})

        _G.WL = _G.WL or {}
        local PG_Aura_WL = AuraTab:AddRightGroupbox({Name="光环白名单",Icon="shield"})
        local AuraWL_Created = {}

        local function AuraWL_AddFor(plr)
            local name = plr.Name
            if AuraWL_Created[name] then return end
            local isAlreadyWL = (_G.WL and _G.WL[name] == true)
            local dn = plr.DisplayName
            local display = (dn ~= "" and dn ~= name)
                and (dn .. " (@" .. name .. ")")
                or name
            local t = PG_Aura_WL:CreateToggle({
                Name = display,
                CurrentValue = isAlreadyWL,
                Flag = "AuraWL_" .. name,
                Callback = function(v)
                    _G.WL = _G.WL or {}
                    if v then _G.WL[name] = true else _G.WL[name] = nil end
                end
            })
            AuraWL_Created[name] = t
        end

        local function AuraWL_RemoveFor(name)
            local t = AuraWL_Created[name]
            if t then
                pcall(function() t:Destroy() end)
                AuraWL_Created[name] = nil
            end
            if _G.WL then _G.WL[name] = nil end
        end

        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LP then AuraWL_AddFor(p) end
        end
        Players.PlayerAdded:Connect(function(p)
            if p ~= LP then task.wait(0.3); AuraWL_AddFor(p) end
        end)
        Players.PlayerRemoving:Connect(function(p)
            if p ~= LP then AuraWL_RemoveFor(p.Name) end
        end)
        PG_Aura_WL:CreateButton({
            Name = "刷新白名单列表",
            Callback = function()
                for _, p in ipairs(Players:GetPlayers()) do
                    if p ~= LP then AuraWL_AddFor(p) end
                end
                N("光环白名单", "已刷新")
            end
        })
    else
        AuraTab:AddLeftGroupbox({Name="光环",Icon="award"}):CreateButton({Name="提示",Callback=function() N("光环","需在《通缉》游戏内使用") end})
    end
end

local PG_Aim_L = AimTab:AddLeftGroupbox({Name="辅助瞄准",Icon="crosshair"})
local PG_Aim_R = AimTab:AddRightGroupbox({Name="FOV/阵营",Icon="circle"})
do
    local CS,SD,AAM
    local okM=pcall(function()
        local df=RS:FindFirstChild("Devv") or RS:FindFirstChild("devv"); if not df then error("devv") end
        local dm=require(df); local ld=dm.load; CS=ld("ClientSettings"); SD=require(RS.Shared.Wanted.Indicies.SettingsData); AAM=require(RS.Client.Wanted.Objects.ClientTool.Components.Tools.Guns.AimAssist)
    end)
    if okM then
        local A={
            Enabled=false,Part="Body",SX=2.7,SY=1,PX=2.8,PY=2.6,
            IgTeam=true,Camp="全部",Wall=true,
            IgDowned=false, IgCivilian=false,
            ShowFOV=false,FOVR=250,FOVFix=true,FOVC=Color3.fromRGB(190,120,255),FOVT=1.5,FOVA=0.3,FOVS=64,
        }
        local orig=AAM.Step
        local cir=Drawing.new("Circle"); cir.Visible=false; cir.Filled=false; cir.Thickness=A.FOVT; cir.Transparency=A.FOVA; cir.Color=A.FOVC; cir.NumSides=A.FOVS; cir.Radius=A.FOVR
        cir.Position=Vector2.new(workspace.CurrentCamera.ViewportSize.X/2,workspace.CurrentCamera.ViewportSize.Y/2)
        local function upCir()
            cir.Visible=A.ShowFOV and A.Enabled; cir.Radius=A.FOVR; cir.Thickness=A.FOVT; cir.Transparency=A.FOVA; cir.Color=A.FOVC; cir.NumSides=A.FOVS
            if A.ShowFOV and A.Enabled then
                if A.FOVFix then cir.Position=Vector2.new(workspace.CurrentCamera.ViewportSize.X/2,workspace.CurrentCamera.ViewportSize.Y/2)
                else local m=UIS:GetMouseLocation(); cir.Position=Vector2.new(m.X,m.Y) end
            end
        end
        RunService.RenderStepped:Connect(function() pcall(upCir) end)

        local function camp(p)
            if not p then return "civilian" end
            local t = p:GetAttribute("currentTeam")
            if type(t) == "string" and t ~= "" then return string.lower(t) end
            if p.Team then
                local tn = string.lower(p.Team.Name)
                if tn:find("police") then return "police" end
                if tn:find("syndicate") or tn:find("criminal") or tn:find("gang") then return "syndicate" end
                return "civilian"
            end
            return "civilian"
        end

        local function isTeam(p)
            if p==LP then return true end
            local a,b=camp(LP),camp(p)
            return a==b
        end

        local function allow(p)
            if _G.WL and _G.WL[p.Name] == true then return false end

            local c = camp(p)
            local isPol = (c == "police")
            local isSyn = (c == "syndicate")
            local isCiv = not (isPol or isSyn)

            if A.IgCivilian and isCiv then return false end

            if A.IgDowned then
                local ph = p.Character and p.Character:FindFirstChildOfClass("Humanoid")
                if ph then
                    if ph.Health < 200 then
                        return false
                    end
                end

                local dn = p:GetAttribute("isDowned") or p:GetAttribute("knocked") or p:GetAttribute("crawling")
                if dn == true then return false end
            end

            if A.Camp~="全部" then
                if A.Camp=="仅警察" and not isPol then return false end
                if A.Camp=="仅帮派" and not isSyn then return false end
                if A.Camp=="仅平民" and not isCiv then return false end
                return true
            end

            if A.IgTeam and isTeam(p) then return false end
            return true
        end

        local rp=RaycastParams.new(); rp.FilterType=Enum.RaycastFilterType.Exclude; rp.IgnoreWater=true
        local function wall(p)
            if not p or not p.Parent then return true end
            local c=LP.Character; if not c then return true end
            local o=workspace.CurrentCamera.CFrame.Position; local dir=p.Position-o; if dir.Magnitude<0.1 then return false end
            rp.FilterDescendantsInstances={c,workspace.CurrentCamera}
            local r=workspace:Raycast(o,dir,rp); if not r then return false end
            if r.Instance and r.Instance:IsDescendantOf(p.Parent) then return false end
            if (r.Position-p.Position).Magnitude<=0.6 then return false end; return true
        end
        local function step(self,dt)
            local tool=self and self.tool; local ts=tool and tool.toolState
            if not ts or (ts.ammo or 0)<=0 then return orig(self,dt) end
            local c=LP.Character; local h=c and c:FindFirstChild("HumanoidRootPart"); local cam=workspace.CurrentCamera
            if not c or not h or not cam then return orig(self,dt) end
            local cf=cam.CFrame; local vp=cam.ViewportSize; local sx,sy
            if UIS.TouchEnabled then sx,sy=vp.X*0.5,vp.Y*0.5 else local m=UIS:GetMouseLocation(); sx,sy=m.X,m.Y end
            local bs,by,bp=math.huge,nil,nil
            for _,p in ipairs(Players:GetPlayers()) do if p~=LP and allow(p) then
                local pc=p.Character; local ph=pc and pc:FindFirstChildOfClass("Humanoid"); local pr=pc and pc:FindFirstChild("HumanoidRootPart"); local phd=pc and pc:FindFirstChild("Head")
                if pc and ph and ph.Health>0 and pr then
                    local target; if A.Part=="Head" then target=phd or pr else target=pc:FindFirstChild("UpperTorso") or pc:FindFirstChild("Torso") or pr end
                    if not (A.Wall and wall(target)) then
                        local pred=target.Position+(target.AssemblyLinearVelocity or Vector3.zero)*(A.PX*0.01); local rel=cf:PointToObjectSpace(pred); local mag=rel.Magnitude
                        if mag>0.35 then local inv=1/mag; local fwd=-rel.Z*inv
                            if fwd>0.02 then local sp=cam:WorldToViewportPoint(pred); local dx,dy=sp.X-sx,sp.Y-sy; local pd=math.sqrt(dx*dx+dy*dy)
                                if pd<=A.FOVR then local sc=pd*pd; if sc<bs then bs=sc; by=math.deg(math.atan2(rel.X*inv,fwd)); bp=math.deg(math.atan2(rel.Y*inv,fwd)) end end
                            end
                        end
                    end
                end
            end end
            if by then
                local mod=1
                if tool and tool.GetData then local o,d=pcall(tool.GetData,tool); if o and d and d.aimAssistMod then mod=d.aimAssistMod end end
                local spX=A.SX*mod*dt*10; local spY=A.SY*mod*dt*10
                local cx=LP:GetAttribute("xAngle") or 0; local cy=LP:GetAttribute("yAngle") or 0
                LP:SetAttribute("xAngle",(cx-by*spX)%360); LP:SetAttribute("yAngle",math.clamp(cy+bp*spY,-80,80))
            end
        end

        local aimToggleObj = nil
        local applying = false
        local function setAim(on)
            if A.Enabled == on then return end
            A.Enabled = on
            AAM.Step = on and step or orig
            upCir()
            if aimToggleObj and not applying then
                applying = true
                pcall(function() aimToggleObj:SetValue(on) end)
                applying = false
            end
            N("辅助瞄准", on and "开" or "关")
        end

        aimToggleObj = PG_Aim_L:CreateToggle({
            Name="启用辅助瞄准",CurrentValue=false,Flag="AimOn",
            Callback=function(v)
                if applying then return end
                if A.Enabled == v then return end
                A.Enabled = v
                AAM.Step = v and step or orig
                upCir()
            end
        })

        local hotkeyMap = {
            ["无"]=nil,
            ["R"]=Enum.KeyCode.R, ["T"]=Enum.KeyCode.T, ["Y"]=Enum.KeyCode.Y,
            ["G"]=Enum.KeyCode.G, ["H"]=Enum.KeyCode.H, ["B"]=Enum.KeyCode.B,
            ["N"]=Enum.KeyCode.N, ["M"]=Enum.KeyCode.M, ["J"]=Enum.KeyCode.J,
            ["K"]=Enum.KeyCode.K, ["L"]=Enum.KeyCode.L, ["P"]=Enum.KeyCode.P,
            ["U"]=Enum.KeyCode.U, ["O"]=Enum.KeyCode.O,
            ["F1"]=Enum.KeyCode.F1, ["F2"]=Enum.KeyCode.F2, ["F3"]=Enum.KeyCode.F3,
            ["F4"]=Enum.KeyCode.F4,
        }
        local currentHotkey = nil
        PG_Aim_L:CreateDropdown({
            Name="快捷键开关",
            Options={"无","R","T","Y","G","H","B","N","M","J","K","L","P","U","O","F1","F2","F3","F4"},
            CurrentOption="无",AllowNone=false,Flag="AimHotkey",
            Callback=function(v) currentHotkey = hotkeyMap[v] end
        })
        UIS.InputBegan:Connect(function(input, gp)
            if gp then return end
            if currentHotkey and input.KeyCode == currentHotkey then
                setAim(not A.Enabled)
            end
        end)

        PG_Aim_L:CreateDropdown({Name="瞄准部位",Options={"Head","Body"},CurrentOption="Body",AllowNone=false,Flag="AimPart",Callback=function(v) A.Part=v end})
        PG_Aim_L:CreateSlider({Name="水平速度",Range={0.1,5},Increment=0.1,CurrentValue=2.7,Flag="AimSX",Callback=function(v) A.SX=v end})
        PG_Aim_L:CreateSlider({Name="垂直速度",Range={0.1,5},Increment=0.1,CurrentValue=1,Flag="AimSY",Callback=function(v) A.SY=v end})
        PG_Aim_L:CreateSlider({Name="水平预判",Range={0,7},Increment=0.01,CurrentValue=2.8,Flag="AimPX",Callback=function(v) A.PX=v end})
        PG_Aim_L:CreateSlider({Name="垂直预判",Range={0,7},Increment=0.01,CurrentValue=2.6,Flag="AimPY",Callback=function(v) A.PY=v end})

        PG_Aim_R:CreateToggle({Name="显示FOV圈",CurrentValue=false,Flag="AimFOV",Callback=function(v) A.ShowFOV=v; upCir() end})
        PG_Aim_R:CreateToggle({Name="屏幕中心固定",CurrentValue=true,Flag="AimFOVFix",Callback=function(v) A.FOVFix=v; upCir() end})
        PG_Aim_R:CreateSlider({Name="FOV半径",Range={20,1000},Increment=5,CurrentValue=250,Flag="AimFOVR",Callback=function(v) A.FOVR=v; upCir() end})
        PG_Aim_R:CreateSlider({Name="线条粗细",Range={1,8},Increment=1,CurrentValue=2,Flag="AimFOVT",Callback=function(v) A.FOVT=v; upCir() end})
        PG_Aim_R:CreateSlider({Name="透明度",Range={0,1},Increment=0.05,CurrentValue=0.3,Flag="AimFOVA",Callback=function(v) A.FOVA=v; upCir() end})
        PG_Aim_R:CreateDropdown({Name="圈颜色",Options={"紫","红","绿","蓝","白","黄"},CurrentOption="紫",AllowNone=false,Flag="AimFOVC",Callback=function(v) local M={["紫"]=Color3.fromRGB(190,120,255),["红"]=Color3.fromRGB(255,80,80),["绿"]=Color3.fromRGB(80,255,120),["蓝"]=Color3.fromRGB(80,160,255),["白"]=Color3.fromRGB(255,255,255),["黄"]=Color3.fromRGB(255,220,80)}; A.FOVC=M[v] or M["紫"]; upCir() end})

        PG_Aim_R:CreateToggle({Name="忽略队友(仅全部)",CurrentValue=true,Flag="AimIgTeam",Callback=function(v) A.IgTeam=v end})

        PG_Aim_R:CreateToggle({Name="倒地不瞄准",CurrentValue=false,Flag="AimIgDowned",Callback=function(v) A.IgDowned=v end})
        PG_Aim_R:CreateToggle({Name="平民不瞄准(强扫)",CurrentValue=false,Flag="AimIgCivilian",Callback=function(v) A.IgCivilian=v end})

        PG_Aim_R:CreateDropdown({Name="只吸附阵营",Options={"全部","仅警察","仅帮派","仅平民"},CurrentOption="全部",AllowNone=false,Flag="AimCamp",Callback=function(v) A.Camp=v end})
        PG_Aim_R:CreateToggle({Name="掩体检测",CurrentValue=true,Flag="AimWall",Callback=function(v) A.Wall=v end})

        local PG_Aim_WL = AimTab:AddRightGroupbox({Name="白名单",Icon="shield"})
        _G.WL = _G.WL or {}
        local AimWL_Created = {}

        local function AimWL_AddFor(plr)
            local playerName = plr.Name
            if AimWL_Created[playerName] then return end
            local isAlreadyWL = (_G.WL and _G.WL[playerName] == true)
            local displayName = plr.DisplayName
            local display = (displayName ~= "" and displayName ~= playerName)
                and (displayName .. " (@" .. playerName .. ")")
                or playerName
            local t = PG_Aim_WL:CreateToggle({
                Name = display,
                CurrentValue = isAlreadyWL,
                Flag = "AimWL_" .. playerName,
                Callback = function(v)
                    _G.WL = _G.WL or {}
                    if v then _G.WL[playerName] = true else _G.WL[playerName] = nil end
                end
            })
            AimWL_Created[playerName] = t
        end

        local function AimWL_RemoveFor(playerName)
            local t = AimWL_Created[playerName]
            if t then
                pcall(function() t:Destroy() end)
                AimWL_Created[playerName] = nil
            end
            if _G.WL then _G.WL[playerName] = nil end
        end

        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LP then AimWL_AddFor(p) end
        end
        Players.PlayerAdded:Connect(function(p)
            if p ~= LP then task.wait(0.3); AimWL_AddFor(p) end
        end)
        Players.PlayerRemoving:Connect(function(p)
            if p ~= LP then AimWL_RemoveFor(p.Name) end
        end)

        PG_Aim_WL:CreateButton({
            Name = "刷新白名单列表",
            Callback = function()
                for _, p in ipairs(Players:GetPlayers()) do
                    if p ~= LP then AimWL_AddFor(p) end
                end
                N("白名单", "已刷新")
            end
        })
    end
end

local PG_Silent_L = SilentTab:AddLeftGroupbox({Name="静默瞄准",Icon="target"})
local PG_Silent_R = SilentTab:AddRightGroupbox({Name="白名单(勾上=不打)",Icon="shield"})
do
    _G.WL=_G.WL or {}
    local S={On=false,Team=false,Vis=false,Part="HumanoidRootPart",FOVR=130,ShowFOV=false,ShowTgt=false,Hit=100,FixFOV=true,TgtR=20,MaxD=500,Prio="准星最近",Wall=false,ShowTr=false,TrFromB=true,TrT=1,TrA=0.3}
    local curPart=nil
    local tc=Drawing.new("Circle"); tc.Visible=false; tc.Thickness=2; tc.Filled=false; tc.Color=Color3.fromRGB(255,0,0)
    local tr=Drawing.new("Line"); tr.Visible=false; tr.Thickness=1; tr.Transparency=0.3; tr.Color=Color3.fromRGB(255,0,0); tr.ZIndex=999
    local fovG=Instance.new("ScreenGui",LP:WaitForChild("PlayerGui")); fovG.Name="SA_FOV"; fovG.ResetOnSpawn=false; fovG.IgnoreGuiInset=true; fovG.Enabled=false
    local fovF=Instance.new("Frame",fovG); fovF.AnchorPoint=Vector2.new(0.5,0.5); fovF.Position=UDim2.fromScale(0.5,0.5); fovF.BackgroundTransparency=1; fovF.Size=UDim2.fromOffset(260,260)
    local fovS=Instance.new("UIStroke",fovF); fovS.ApplyStrokeMode=Enum.ApplyStrokeMode.Border; fovS.Thickness=1; fovS.Transparency=0.5; fovS.Color=Color3.fromRGB(255,0,0)
    Instance.new("UICorner",fovF).CornerRadius=UDim.new(1,0)
    local function sp(v) local p,on=workspace.CurrentCamera:WorldToViewportPoint(v); return Vector2.new(p.X,p.Y),on end
    local function vis(part,o)
        if not part then return false end
        local c=LP.Character; if not c then return false end
        local oo=o or workspace.CurrentCamera.CFrame.Position; local dir=part.Position-oo
        local rp=RaycastParams.new(); rp.FilterType=Enum.RaycastFilterType.Exclude; rp.FilterDescendantsInstances={c,part.Parent}
        return not workspace:Raycast(oo,dir.Unit*dir.Magnitude,rp)
    end
    local function near()
        local c=LP.Character; local mr=c and c:FindFirstChild("HumanoidRootPart"); if not mr then return nil end
        local ap=S.FixFOV and (workspace.CurrentCamera.ViewportSize/2) or UIS:GetMouseLocation(); local list={}
        for _,p in ipairs(Players:GetPlayers()) do
            if p~=LP and not (_G.WL and _G.WL[p.Name]) and not (S.Team and p.Team==LP.Team) then
                local cc=p.Character; local h=cc and cc:FindFirstChildOfClass("Humanoid")
                if cc and h and h.Health>0 then
                    local pt=cc:FindFirstChild(S.Part) or cc:FindFirstChild("HumanoidRootPart")
                    if pt and not (S.Vis and not vis(pt,cc.Head.Position)) then
                        local d=(mr.Position-pt.Position).Magnitude
                        if d<=S.MaxD then
                            local s,on=sp(pt.Position)
                            if on then local fd=(ap-s).Magnitude; if fd<=S.FOVR then table.insert(list,{char=cc,fov=fd,dist=d,hp=h.Health}) end end
                        end
                    end
                end
            end
        end
        if #list==0 then return nil end
        table.sort(list,function(a,b) if S.Prio=="最低血量" then return a.hp<b.hp elseif S.Prio=="距离最近" then return a.dist<b.dist else return a.fov<b.fov end end)
        return list[1].char
    end
    PG_Silent_L:CreateToggle({Name="启用静默瞄准",CurrentValue=false,Flag="SAOn",Callback=function(v) S.On=v end})
    PG_Silent_L:CreateToggle({Name="队伍检查",CurrentValue=false,Flag="SATeam",Callback=function(v) S.Team=v end})
    PG_Silent_L:CreateToggle({Name="可见性检查",CurrentValue=false,Flag="SAVis",Callback=function(v) S.Vis=v end})
    PG_Silent_L:CreateSlider({Name="命中率",Range={0,100},Increment=1,CurrentValue=100,Flag="SAHit",Callback=function(v) S.Hit=v end})
    PG_Silent_L:CreateDropdown({Name="目标部位",Options={"Head","HumanoidRootPart"},CurrentOption="HumanoidRootPart",AllowNone=false,Flag="SAPart",Callback=function(v) S.Part=v end})
    PG_Silent_L:CreateDropdown({Name="优先模式",Options={"准星最近","距离最近","最低血量"},CurrentOption="准星最近",AllowNone=false,Flag="SAPrio",Callback=function(v) S.Prio=v end})
    PG_Silent_L:CreateSlider({Name="最大距离",Range={10,2000},Increment=10,CurrentValue=500,Flag="SAMaxD",Callback=function(v) S.MaxD=v end})
    PG_Silent_R:CreateToggle({Name="显示FOV圈",CurrentValue=false,Flag="SAFOV",Callback=function(v) fovG.Enabled=v; S.ShowFOV=v end})
    PG_Silent_R:CreateSlider({Name="FOV半径",Range={10,1000},Increment=10,CurrentValue=130,Flag="SAFOVR",Callback=function(v) fovF.Size=UDim2.fromOffset(v*2,v*2); S.FOVR=v end})
    PG_Silent_R:CreateToggle({Name="屏幕中心固定",CurrentValue=true,Flag="SAFix",Callback=function(v) S.FixFOV=v end})
    PG_Silent_R:CreateToggle({Name="显示目标指示器",CurrentValue=false,Flag="SAShow",Callback=function(v) S.ShowTgt=v end})
    PG_Silent_R:CreateSlider({Name="指示器大小",Range={5,50},Increment=1,CurrentValue=20,Flag="SAShowR",Callback=function(v) S.TgtR=v end})
    PG_Silent_R:CreateToggle({Name="显示瞄准射线",CurrentValue=false,Flag="SATr",Callback=function(v) S.ShowTr=v end})
    PG_Silent_R:CreateSlider({Name="射线粗细",Range={1,10},Increment=1,CurrentValue=1,Flag="SATrT",Callback=function(v) S.TrT=v; tr.Thickness=v end})
    PG_Silent_R:CreateSlider({Name="射线透明度",Range={0,1},Increment=0.05,CurrentValue=0.3,Flag="SATrA",Callback=function(v) S.TrA=v; tr.Transparency=v end})

    local created={}
    local function addWL(plr)
        local name=plr.Name
        if created[name] then return end
        local displayName=plr.DisplayName
        local display=(displayName~="" and displayName~=name)
            and (displayName.." (@"..name..")")
            or name
        local isAlreadyWL=(_G.WL and _G.WL[name]==true)
        PG_Silent_R:CreateToggle({
            Name=display,
            CurrentValue=isAlreadyWL,
            Flag="WL_"..name,
            Callback=function(v)
                _G.WL=_G.WL or {}
                if v then _G.WL[name]=true else _G.WL[name]=nil end
            end
        })
        created[name]=true
    end
    local function removeWL(name)
        if created[name] then created[name]=nil end
        if _G.WL then _G.WL[name]=nil end
    end

    for _,p in ipairs(Players:GetPlayers()) do if p~=LP then addWL(p) end end
    Players.PlayerAdded:Connect(function(p) if p~=LP then task.wait(0.3); addWL(p) end end)
    Players.PlayerRemoving:Connect(function(p) if p~=LP then removeWL(p.Name) end end)

    RunService.RenderStepped:Connect(function()
        curPart=nil; local tg=nil
        if S.On then tg=near() end
        if tg then local h=tg:FindFirstChildOfClass("Humanoid"); if h and h.Health>0 then curPart=tg:FindFirstChild(S.Part) or tg:FindFirstChild("HumanoidRootPart") end end
        if tc then tc.Visible=false; if curPart and S.ShowTgt then local s,on=sp(curPart.Position); if on then tc.Visible=true; tc.Position=s; tc.Radius=S.TgtR end end end
        tr.Visible=false
        if curPart and S.ShowTr and S.On then local s,on=sp(curPart.Position); if on then local fr; if S.TrFromB then fr=Vector2.new(workspace.CurrentCamera.ViewportSize.X/2,workspace.CurrentCamera.ViewportSize.Y) else fr=Vector2.new(workspace.CurrentCamera.ViewportSize.X/2,workspace.CurrentCamera.ViewportSize.Y/2) end; tr.From=fr; tr.To=s; tr.Thickness=S.TrT; tr.Transparency=S.TrA; tr.Visible=true end end
        if fovG.Enabled then if S.FixFOV then fovF.Position=UDim2.fromScale(0.5,0.5) else local m=UIS:GetMouseLocation(); fovF.Position=UDim2.fromOffset(m.X,m.Y) end end
    end)
    local oldNC
    oldNC=hookmetamethod(game,"__namecall",newcclosure(function(...)
        local m=getnamecallmethod()
        if S.On and not checkcaller() and curPart and m=="Raycast" then
            local a={...}
            if #a>=3 and typeof(a[2])=="Vector3" and typeof(a[3])=="Vector3" then
                if a[3].Magnitude>=100 and math.random()<=S.Hit/100 then
                    a[3]=(curPart.Position-a[2]).Unit*1000
                    return oldNC(unpack(a))
                end
            end
        end
        return oldNC(...)
    end))
end

local PG_ESP_L = ESPTab:AddLeftGroupbox({Name="基础显示",Icon="eye"})
local PG_ESP_R = ESPTab:AddRightGroupbox({Name="射线/属性",Icon="activity"})
do
    local C={On=false,MaxD=2000,Box=false,Name=false,HP=false,BoxT=1,TrOn=false,TrO="bottom",TrT=1,TrA=0.35,ShowRank=false,ShowWanted=false,ShowCash=false,ShowStates=false,Col_Police=Color3.fromRGB(80,180,255),Col_Syn=Color3.fromRGB(255,80,80),Col_Neut=Color3.fromRGB(200,200,200),Col_Want=Color3.fromRGB(255,60,60)}
    local Cam=workspace.CurrentCamera
    local function fmt(n) if type(n)~="number" then return "?" end; if n>=1e6 then return string.format("%.2fM",n/1e6) end; if n>=1e3 then return string.format("%.1fK",n/1e3) end; return tostring(math.floor(n)) end
    local function team(p) if not p then return "civilian",nil end; local t=p:GetAttribute("currentTeam"); if t=="police" then return "police",p:GetAttribute("policeRank") end; if t=="syndicate" then return "syndicate",p:GetAttribute("syndicateRank") end; return "civilian",nil end
    local function col(p) if not p then return C.Col_Neut end; if (p:GetAttribute("wantedLevel") or 0)>0 then return C.Col_Want end; local t=p:GetAttribute("currentTeam"); if t=="police" then return C.Col_Police end; if t=="syndicate" then return C.Col_Syn end; return C.Col_Neut end
    local g=Instance.new("ScreenGui"); g.Name="FullESP_"..math.random(1000,9999); g.ResetOnSpawn=false; g.IgnoreGuiInset=true; g.DisplayOrder=9998
    local okg=pcall(function() g.Parent=game:GetService("CoreGui") end); if not okg or not g.Parent then g.Parent=LP:WaitForChild("PlayerGui") end
    local ESP={}
    local function mk()
        local o={}
        o.tr=Drawing.new("Line"); o.tr.Thickness=1; o.tr.Transparency=0.35; o.tr.Color=Color3.new(1,1,1); o.tr.Visible=false
        o.box=Instance.new("Frame",g); o.box.BackgroundTransparency=1; o.box.BorderSizePixel=0; o.box.Visible=false; o.box.ZIndex=2
        o.st=Instance.new("UIStroke",o.box); o.st.Thickness=1; o.st.Color=Color3.new(1,1,1); o.st.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
        o.hpb=Instance.new("Frame",o.box); o.hpb.AnchorPoint=Vector2.new(1,0); o.hpb.Position=UDim2.new(0,-1,0,0); o.hpb.Size=UDim2.new(0,3,1,0); o.hpb.BackgroundColor3=Color3.fromRGB(15,15,15); o.hpb.BorderSizePixel=0
        o.hpf=Instance.new("Frame",o.hpb); o.hpf.AnchorPoint=Vector2.new(0,1); o.hpf.Position=UDim2.new(0,0,1,0); o.hpf.Size=UDim2.new(1,0,1,0); o.hpf.BackgroundColor3=Color3.fromRGB(80,255,80); o.hpf.BorderSizePixel=0
        o.nm=Instance.new("TextLabel",o.box); o.nm.AnchorPoint=Vector2.new(0.5,1); o.nm.Position=UDim2.new(0.5,0,0,-2); o.nm.Size=UDim2.new(1,20,0,14); o.nm.BackgroundTransparency=1; o.nm.Font=Enum.Font.GothamBold; o.nm.TextSize=12; o.nm.TextColor3=Color3.new(1,1,1); o.nm.TextStrokeTransparency=0; o.nm.TextXAlignment=Enum.TextXAlignment.Center
        o.l1=Instance.new("TextLabel",o.box); o.l1.AnchorPoint=Vector2.new(0.5,0); o.l1.Position=UDim2.new(0.5,0,1,2); o.l1.Size=UDim2.new(2,0,0,13); o.l1.BackgroundTransparency=1; o.l1.Font=Enum.Font.GothamBold; o.l1.TextSize=11; o.l1.TextColor3=Color3.fromRGB(255,220,100); o.l1.TextStrokeTransparency=0; o.l1.TextXAlignment=Enum.TextXAlignment.Center
        o.l2=Instance.new("TextLabel",o.box); o.l2.AnchorPoint=Vector2.new(0.5,0); o.l2.Position=UDim2.new(0.5,0,1,16); o.l2.Size=UDim2.new(2,0,0,12); o.l2.BackgroundTransparency=1; o.l2.Font=Enum.Font.GothamMedium; o.l2.TextSize=10; o.l2.TextColor3=Color3.fromRGB(200,200,200); o.l2.TextStrokeTransparency=0; o.l2.TextXAlignment=Enum.TextXAlignment.Center
        o.l3=Instance.new("TextLabel",o.box); o.l3.AnchorPoint=Vector2.new(0.5,0); o.l3.Position=UDim2.new(0.5,0,1,28); o.l3.Size=UDim2.new(2,0,0,12); o.l3.BackgroundTransparency=1; o.l3.Font=Enum.Font.GothamMedium; o.l3.TextSize=10; o.l3.TextColor3=Color3.fromRGB(150,220,255); o.l3.TextStrokeTransparency=0; o.l3.TextXAlignment=Enum.TextXAlignment.Center
        return o
    end
    local function destroy(o) if not o then return end; if o.box and o.box.Parent then pcall(function() o.box:Destroy() end) end; if o.tr then pcall(function() o.tr:Remove() end) end end
    local function hide(o) o.box.Visible=false; if o.tr then o.tr.Visible=false end end
    local ReuseList, ReuseSeen = {}, {}
    local r1buf, r2buf, r3buf = {}, {}, {}
    RunService.RenderStepped:Connect(function()
        for i=#ReuseList,1,-1 do ReuseList[i]=nil end
        for k in pairs(ReuseSeen) do ReuseSeen[k]=nil end
        for _,p in ipairs(Players:GetPlayers()) do if p~=LP and p.Character then table.insert(ReuseList,{c=p.Character,plr=p}); ReuseSeen[p.Character]=true end end
        for ch,o in pairs(ESP) do if not ReuseSeen[ch] or not ch.Parent then destroy(o); ESP[ch]=nil end end
        if not C.On then for _,o in pairs(ESP) do hide(o) end; return end
        local mh=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart"); local vp=Cam.ViewportSize
        for _,it in ipairs(ReuseList) do
            local ch,plr=it.c,it.plr
            if not ESP[ch] then ESP[ch]=mk() end
            local o=ESP[ch]; local h=ch:FindFirstChildOfClass("Humanoid"); local hrp=ch:FindFirstChild("HumanoidRootPart"); local hd=ch:FindFirstChild("Head")
            if not h or not hrp or not hd or h.Health<=0 then hide(o); continue end
            local d=mh and (mh.Position-hrp.Position).Magnitude or 9999
            if d>C.MaxD then hide(o); continue end
            local tp,ton=Cam:WorldToViewportPoint(hd.Position+Vector3.new(0,0.5,0)); local bp,bon=Cam:WorldToViewportPoint(hrp.Position-Vector3.new(0,2.8,0))
            if not ton or not bon then hide(o); continue end
            local ht=math.abs(bp.Y-tp.Y); if ht<1 then hide(o); continue end
            local wd=ht*0.55; local x,y=tp.X-wd/2,tp.Y; local cc=col(plr)
            if C.TrOn then local fx,fy; if C.TrO=="top" then fx,fy=vp.X/2,0 elseif C.TrO=="bottom" then fx,fy=vp.X/2,vp.Y else fx,fy=vp.X/2,vp.Y/2 end; o.tr.From=Vector2.new(fx,fy); o.tr.To=Vector2.new(tp.X,tp.Y); o.tr.Color=cc; o.tr.Thickness=C.TrT; o.tr.Transparency=C.TrA; o.tr.Visible=true else o.tr.Visible=false end
            o.box.Position=UDim2.fromOffset(x,y); o.box.Size=UDim2.fromOffset(wd,ht); o.box.Visible=C.Box; o.st.Color=cc; o.st.Thickness=C.BoxT; o.st.Transparency=C.Box and 0 or 1
            if C.HP then local r=math.clamp(h.Health/math.max(1,h.MaxHealth),0,1); o.hpb.Visible=true; o.hpf.Size=UDim2.new(1,0,r,0); if r>0.6 then o.hpf.BackgroundColor3=Color3.fromRGB(80,255,80) elseif r>0.3 then o.hpf.BackgroundColor3=Color3.fromRGB(255,200,60) else o.hpf.BackgroundColor3=Color3.fromRGB(255,60,60) end else o.hpb.Visible=false end
            if C.Name then o.nm.Text=plr.DisplayName; o.nm.TextColor3=cc; o.nm.Visible=true else o.nm.Visible=false end
            for i=#r1buf,1,-1 do r1buf[i]=nil end
            local tm,rk=team(plr)
            if C.ShowRank then if tm=="police" then table.insert(r1buf,rk and ("警察·"..rk) or "警察") elseif tm=="syndicate" then table.insert(r1buf,rk and ("帮派·"..rk) or "帮派") else table.insert(r1buf,"平民") end end
            if C.ShowWanted then local w=plr:GetAttribute("wantedLevel") or 0; local st=plr:GetAttribute("stars") or 0; if w>0 then local s=math.floor(st); local ss=s>0 and (" "..string.rep("★",math.min(s,5))) or ""; table.insert(r1buf,"通缉"..math.floor(w)..ss) end end
            o.l1.Text=table.concat(r1buf,"  ·  "); o.l1.TextColor3=cc; o.l1.Visible=C.ShowRank or C.ShowWanted
            for i=#r2buf,1,-1 do r2buf[i]=nil end
            if C.ShowCash then local c=plr:GetAttribute("cash"); if type(c)=="number" then table.insert(r2buf,"$"..fmt(c)) end end; table.insert(r2buf,string.format("%dm",math.floor(d))); o.l2.Text=table.concat(r2buf,"  ·  "); o.l2.Visible=C.ShowCash
            for i=#r3buf,1,-1 do r3buf[i]=nil end
            if C.ShowStates then if plr:GetAttribute("isDriving") then table.insert(r3buf,"驾驶·"..(plr:GetAttribute("vehicleType") or "车")) end; if plr:GetAttribute("aiming") then table.insert(r3buf,"瞄准") end; if plr:GetAttribute("isTyping") then table.insert(r3buf,"打字") end; if plr:GetAttribute("hasLootBag") then table.insert(r3buf,"赃物") end end
            if #r3buf>0 then o.l3.Text=table.concat(r3buf,"  ·  "); o.l3.Visible=true else o.l3.Visible=false end
        end
    end)
    PG_ESP_L:CreateToggle({Name="启用ESP",CurrentValue=false,Flag="ESPOn",Callback=function(v) C.On=v end})
    PG_ESP_L:CreateSlider({Name="最大距离",Range={100,5000},Increment=50,CurrentValue=2000,Flag="ESPD",Callback=function(v) C.MaxD=v end})
    PG_ESP_L:CreateToggle({Name="方框",CurrentValue=false,Flag="ESPBox",Callback=function(v) C.Box=v end})
    PG_ESP_L:CreateToggle({Name="名字",CurrentValue=false,Flag="ESPName",Callback=function(v) C.Name=v end})
    PG_ESP_L:CreateToggle({Name="血条",CurrentValue=false,Flag="ESPHP",Callback=function(v) C.HP=v end})
    PG_ESP_L:CreateSlider({Name="方框粗细",Range={1,4},Increment=1,CurrentValue=1,Flag="ESPBoxT",Callback=function(v) C.BoxT=v; for _,o in pairs(ESP) do o.st.Thickness=v end end})
    PG_ESP_R:CreateToggle({Name="显示射线",CurrentValue=false,Flag="ESPTr",Callback=function(v) C.TrOn=v end})
    PG_ESP_R:CreateDropdown({Name="射线起点",Options={"屏幕底部","屏幕中心","屏幕顶部"},CurrentOption="屏幕底部",AllowNone=false,Flag="ESPTrO",Callback=function(v) if v=="屏幕底部" then C.TrO="bottom" elseif v=="屏幕中心" then C.TrO="center" else C.TrO="top" end end})
    PG_ESP_R:CreateSlider({Name="射线粗细",Range={1,5},Increment=1,CurrentValue=1,Flag="ESPTrT",Callback=function(v) C.TrT=v end})
    PG_ESP_R:CreateSlider({Name="射线透明度",Range={0,1},Increment=0.05,CurrentValue=0.35,Flag="ESPTrA",Callback=function(v) C.TrA=v end})
    PG_ESP_R:CreateToggle({Name="显示阵营等级",CurrentValue=false,Flag="ESPRank",Callback=function(v) C.ShowRank=v end})
    PG_ESP_R:CreateToggle({Name="显示通缉星数",CurrentValue=false,Flag="ESPWanted",Callback=function(v) C.ShowWanted=v end})
    PG_ESP_R:CreateToggle({Name="显示金钱",CurrentValue=false,Flag="ESPCash",Callback=function(v) C.ShowCash=v end})
    PG_ESP_R:CreateToggle({Name="显示状态",CurrentValue=false,Flag="ESPStates",Callback=function(v) C.ShowStates=v end})
    Players.PlayerRemoving:Connect(function(p) if p.Character and ESP[p.Character] then destroy(ESP[p.Character]); ESP[p.Character]=nil end end)
end

local PG_ESP2_L = ESP2Tab:AddLeftGroupbox({Name="ESP2",Icon="eye"})
local PG_ESP2_R = ESP2Tab:AddRightGroupbox({Name="参数",Icon="sliders"})
do
    local FS=16; local MD=1500; local BT=1; local BS=2.2
    local Cam=workspace.CurrentCamera
    local en,box,dist,nm,tr,hp=false,false,false,false,false,false
    local obj={}; local inited=false
    local function toS(w) local s,on=Cam:WorldToViewportPoint(w); if not on then return nil end; return Vector2.new(s.X,s.Y) end
    local function get(p) local c=p.Character; if not c then return nil end; local h=c:FindFirstChildOfClass("Humanoid"); local r=c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("UpperTorso") or c:FindFirstChild("Torso"); local hd=c:FindFirstChild("Head"); if not h or not r or not hd then return nil end; return c,h,r,hd end
    local function mk()
        local o={}
        o.B=Drawing.new("Square"); o.B.Filled=false; o.B.Transparency=1
        o.N=Drawing.new("Text"); o.N.Size=FS; o.N.Center=true; o.N.Outline=true; o.N.Font=Drawing.Fonts.Monospace
        o.D=Drawing.new("Text"); o.D.Size=FS-2; o.D.Center=true; o.D.Outline=true; o.D.Font=Drawing.Fonts.Monospace
        o.H=Drawing.new("Text"); o.H.Size=FS-2; o.H.Center=true; o.H.Outline=true; o.H.Font=Drawing.Fonts.Monospace
        o.T=Drawing.new("Line"); o.T.Thickness=1; o.T.Transparency=0.5
        return o
    end
    local function kill(o) if not o then return end; for _,x in pairs(o) do if x and x.Remove then pcall(function() x:Remove() end) end end end
    local function upd(p,o)
        if p==LP then return end; local c,h,r,hd=get(p)
        if not c or not h or h.Health<=0 then for _,x in pairs(o) do x.Visible=false end; return end
        local d=(Cam.CFrame.Position-r.Position).Magnitude; if d>MD then for _,x in pairs(o) do x.Visible=false end; return end
        local hpP=toS(hd.Position+Vector3.new(0,0.5,0)); local rp=toS(r.Position)
        if not hpP or not rp then for _,x in pairs(o) do x.Visible=false end; return end
        local ht=math.abs(hpP.Y-rp.Y)*BS; local wd=ht*0.65; ht=math.max(ht,15); wd=math.max(wd,10)
        local tl=Vector2.new(hpP.X-wd/2,hpP.Y-ht*0.2); local br=Vector2.new(hpP.X+wd/2,tl.Y+ht)
        if box then o.B.Visible=true; o.B.Size=br-tl; o.B.Position=tl; o.B.Thickness=BT; local pc=h.Health/h.MaxHealth; if pc>0.5 then o.B.Color=Color3.fromRGB(0,255,0) elseif pc>0.25 then o.B.Color=Color3.fromRGB(255,165,0) else o.B.Color=Color3.fromRGB(255,0,0) end else o.B.Visible=false end
        if nm then o.N.Visible=true; o.N.Text=p.Name; o.N.Color=Color3.fromRGB(255,255,255); o.N.Position=Vector2.new(hpP.X,tl.Y-FS-2) else o.N.Visible=false end
        if dist then o.D.Visible=true; o.D.Text=string.format("[%d m]",math.floor(d)); o.D.Color=Color3.fromRGB(200,200,200); o.D.Position=Vector2.new(hpP.X,br.Y+2) else o.D.Visible=false end
        if hp then o.H.Visible=true; o.H.Text=string.format("HP: %d/%d",math.floor(h.Health),math.floor(h.MaxHealth)); o.H.Color=Color3.fromRGB(0,255,0); o.H.Position=Vector2.new(hpP.X,br.Y+FS+2) else o.H.Visible=false end
        if tr then o.T.Visible=true; o.T.From=Vector2.new(Cam.ViewportSize.X/2,0); o.T.To=Vector2.new(hpP.X,br.Y); o.T.Color=Color3.fromRGB(255,255,255) else o.T.Visible=false end
    end
    local function initP(p) if p==LP then return end; if obj[p] then kill(obj[p]) end; obj[p]=mk() end
    PG_ESP2_L:CreateButton({Name="初始化ESP2",Callback=function()
        if inited then N("ESP2","已初始化"); return end; inited=true
        for _,p in ipairs(Players:GetPlayers()) do initP(p) end
        Players.PlayerAdded:Connect(initP); Players.PlayerRemoving:Connect(function(p) if obj[p] then kill(obj[p]); obj[p]=nil end end)
        RunService.RenderStepped:Connect(function() if not en then return end; for p,o in pairs(obj) do if p.Parent then pcall(upd,p,o) else kill(o); obj[p]=nil end end end)
        N("ESP2","初始化完成")
    end})
    PG_ESP2_L:CreateToggle({Name="ESP2总开关",CurrentValue=false,Flag="ESP2On",Callback=function(v) en=v; if not v then for _,o in pairs(obj) do for _,x in pairs(o) do x.Visible=false end end end end})
    PG_ESP2_L:CreateToggle({Name="方框",CurrentValue=false,Flag="ESP2Box",Callback=function(v) box=v end})
    PG_ESP2_L:CreateToggle({Name="名字",CurrentValue=false,Flag="ESP2Name",Callback=function(v) nm=v end})
    PG_ESP2_L:CreateToggle({Name="距离",CurrentValue=false,Flag="ESP2Dist",Callback=function(v) dist=v end})
    PG_ESP2_L:CreateToggle({Name="血量",CurrentValue=false,Flag="ESP2HP",Callback=function(v) hp=v end})
    PG_ESP2_L:CreateToggle({Name="射线",CurrentValue=false,Flag="ESP2Tr",Callback=function(v) tr=v end})
    PG_ESP2_R:CreateSlider({Name="最大距离",Range={500,5000},Increment=100,CurrentValue=1500,Flag="ESP2MaxD",Callback=function(v) MD=v end})
    PG_ESP2_R:CreateSlider({Name="方框倍数",Range={1.5,3},Increment=0.1,CurrentValue=2.2,Flag="ESP2BS",Callback=function(v) BS=v end})
    PG_ESP2_R:CreateSlider({Name="方框粗细",Range={1,5},Increment=1,CurrentValue=1,Flag="ESP2BT",Callback=function(v) BT=v end})
end

local PG_Item_L = ItemTab:AddLeftGroupbox({Name="变卖物",Icon="coins"})
local PG_Item_R = ItemTab:AddRightGroupbox({Name="枪械/其他",Icon="crosshair"})
do
    local ActiveTags = {}
    local TARGETS = {}
    local ItemESPActive = false

    local function clearTag(obj)
        if not obj then return end
        local hl = obj:FindFirstChild("ESP_Highlight")
        if hl then pcall(function() hl:Destroy() end) end
        local bb = obj:FindFirstChild("ESP_Tag")
        if bb then pcall(function() bb:Destroy() end) end
        ActiveTags[obj] = nil
    end

    local function mk(obj,col,label,icon)
        if not ItemESPActive then return end
        if obj:FindFirstChild("ESP_Highlight") then return end
        local hl=Instance.new("Highlight",obj); hl.Name="ESP_Highlight"; hl.FillColor=col; hl.FillTransparency=0.2; hl.OutlineColor=col; hl.OutlineTransparency=0.05; hl.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
        local bb=Instance.new("BillboardGui",obj); bb.Name="ESP_Tag"; bb.Size=UDim2.new(0,180,0,45); bb.StudsOffset=Vector3.new(0,3,0); bb.AlwaysOnTop=true; bb.MaxDistance=999999
        local tl=Instance.new("TextLabel",bb); tl.Size=UDim2.new(1,0,0.5,0); tl.BackgroundTransparency=1; tl.Text=(icon or "").." "..(label or obj.Name); tl.TextColor3=col; tl.TextScaled=true; tl.Font=Enum.Font.GothamBold; tl.TextStrokeTransparency=0.3
        local dl=Instance.new("TextLabel",bb); dl.Size=UDim2.new(1,0,0.5,0); dl.Position=UDim2.new(0,0,0.5,0); dl.BackgroundTransparency=1; dl.Text=" --m"; dl.TextColor3=Color3.new(1,1,1); dl.TextScaled=true; dl.Font=Enum.Font.GothamBold; dl.TextStrokeTransparency=0.3
        ActiveTags[obj]=dl
    end

    RunService.Heartbeat:Connect(function()
        if not ItemESPActive then return end
        local c=LP.Character; local r=c and c:FindFirstChild("HumanoidRootPart")
        if not r then return end
        for obj, dl in pairs(ActiveTags) do
            if not obj.Parent then ActiveTags[obj]=nil; continue end
            local pos
            if obj:IsA("BasePart") then pos=obj.Position
            elseif obj:IsA("Model") then
                local pp=obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")
                pos=pp and pp.Position
            end
            if pos then dl.Text=string.format(" %.1fm",(r.Position-pos).Magnitude) end
        end
    end)

    local function scan(name,col,label,icon)
        if not ItemESPActive then N("ESP物品","请先开启总开关"); return end
        local n=0
        for _,obj in ipairs(workspace:GetDescendants()) do
            if (obj:IsA("BasePart") or obj:IsA("Model")) and obj.Name==name then mk(obj,col,label,icon); n=n+1 end
        end
        N("ESP物品","标记 "..n.." 个 "..label)
    end

    local function reg(name,col,label,icon)
        TARGETS[name]={col=col,label=label,icon=icon}
    end

    workspace.DescendantAdded:Connect(function(obj)
        if not ItemESPActive then return end
        if obj:IsA("BasePart") or obj:IsA("Model") then
            local cfg=TARGETS[obj.Name]
            if cfg then mk(obj,cfg.col,cfg.label,cfg.icon) end
        end
    end)

    PG_Item_L:CreateToggle({
        Name = "启用物品ESP",
        CurrentValue = false,
        Flag = "ItemESP_On",
        Callback = function(v)
            ItemESPActive = v
            if not v then

                for obj in pairs(ActiveTags) do clearTag(obj) end
                for _,obj in ipairs(workspace:GetDescendants()) do
                    if obj:FindFirstChild("ESP_Highlight") then clearTag(obj) end
                end
            end
            N("ESP物品", v and "已开启" or "已关闭")
        end,
    })

    local function btn(group,name,col,label,icon)
        reg(name,col,label,icon)
        group:CreateButton({Name=(icon~="" and icon.." " or "")..label,Callback=function() scan(name,col,label,icon) end})
    end
    btn(PG_Item_L,"MoneyPrinter",Color3.fromRGB(0,220,80),"印钞机","")
    btn(PG_Item_L,"Gold Bar",Color3.fromRGB(255,210,0),"金块","")
    btn(PG_Item_L,"Bitcoin",Color3.fromRGB(255,153,0),"比特币","")
    btn(PG_Item_L,"SafeDoor",Color3.fromRGB(255,200,80),"保险箱","")
    btn(PG_Item_L,"Amethyst Ring",Color3.fromRGB(180,50,255),"紫水晶","")
    btn(PG_Item_L,"Ruby",Color3.fromRGB(255,0,0),"红宝石","")
    btn(PG_Item_L,"Ruby Ring",Color3.fromRGB(255,50,50),"红宝石戒指","")
    btn(PG_Item_L,"Sapphire",Color3.fromRGB(100,50,255),"蓝宝石","")
    btn(PG_Item_L,"MilitaryChest",Color3.fromRGB(80,200,50),"军需箱","")
    btn(PG_Item_L,"GPU",Color3.fromRGB(50,220,255),"显卡","")
    btn(PG_Item_L,"Cargo Card",Color3.fromRGB(50,100,255),"货物卡","")
    btn(PG_Item_R,"AK-47",Color3.fromRGB(255,80,0),"AK-47","")
    btn(PG_Item_R,"AUG A1",Color3.fromRGB(160,50,255),"AUG A1","")
    btn(PG_Item_R,"AWM",Color3.fromRGB(255,50,50),"AWM","")
    btn(PG_Item_R,"M4A1",Color3.fromRGB(0,128,255),"M4A1","")
    btn(PG_Item_R,"RPG-7",Color3.fromRGB(255,128,0),"RPG-7","")
    btn(PG_Item_R,"ARX-160",Color3.fromRGB(50,128,255),"ARX-160","")
end

local PG_Del_L = DeleteTab:AddLeftGroupbox({Name="删除对象",Icon="trash-2"})
local PG_Del_R = DeleteTab:AddRightGroupbox({Name="说明",Icon="info"})
do
    PG_Del_L:CreateButton({Name="删除炮台",Callback=function()
        local t=workspace:FindFirstChild("Local"); t=t and t:FindFirstChild("Gizmos"); t=t and t:FindFirstChild("Turret")
        if t then t:Destroy(); N("删除","炮台已删") else N("删除","未找到炮台") end
    end})
    PG_Del_L:CreateButton({Name="删除红外线",Callback=function()
        local p=workspace:FindFirstChild("Props")
        if p then local l=p:FindFirstChild("Laser"); if l then l:Destroy() end; local la=p:FindFirstChild("LaserAssembly"); if la then la:Destroy() end; if #p:GetChildren()==0 then p:Destroy() end; N("删除","红外线已删") else N("删除","未找到Props") end
    end})
    PG_Del_L:CreateButton({Name="删除红色屏障",Callback=function()
        local p=workspace:FindFirstChild("Props")
        if p then local f=p:FindFirstChild("LaserForcefield"); if f then f:Destroy() end; if #p:GetChildren()==0 then p:Destroy() end; N("删除","屏障已删") else N("删除","未找到Props") end
    end})
    PG_Del_R:CreateButton({Name="仅本地删除",Callback=function() Library:Notify({Title="说明",Content="本页删除仅本地生效，别人视角仍存在",Type="Info",Duration=6}) end})
end

local PG_Fun_L = FunTab:AddLeftGroupbox({Name="娱乐功能",Icon="zap"})
local PG_Fun_R = FunTab:AddRightGroupbox({Name="天气/光照",Icon="cloud"})
do
    local burn,bint=false,0.2
    PG_Fun_L:CreateToggle({Name="烈焰战士",CurrentValue=false,Flag="Burn",Callback=function(v)
        burn=v; if not v then N("烈焰","关"); return end
        task.spawn(function()
            local df=RS:FindFirstChild("Devv") or RS:FindFirstChild("devv"); if not df then burn=false; N("烈焰","需在游戏内"); return end
            local dm=require(df); local FS=dm.load("Network").FireServer
            N("烈焰","开")
            while burn do pcall(function() FS("replicatePlayerProperty","burning",true) end); task.wait(bint) end
        end)
    end})
    PG_Fun_L:CreateSlider({Name="燃烧间隔",Range={0.05,2},Increment=0.05,CurrentValue=0.2,Flag="BurnInt",Callback=function(v) bint=v end})
    PG_Fun_L:CreateButton({Name="大肥鱼小宠物",Callback=function() task.spawn(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/ggsq1741-debug/cQ/refs/heads/main/%E5%8A%A8%E7%94%BB%E5%BC%B9%E8%B7%B3.lua"))() end) end})
    PG_Fun_L:CreateButton({Name="创造与魔法",Callback=function() task.spawn(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/ggsq1741-debug/Saint-Orry/refs/heads/main/3.lua"))() end) end})
    PG_Fun_R:CreateButton({Name="天气",Callback=function() task.spawn(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/ggsq1741-debug/Saint-Orry/refs/heads/main/%E9%80%9A%E7%BC%89%E5%A4%A9%E6%B0%94.lua"))() end) end})
    PG_Fun_R:CreateButton({Name="天黑1",Callback=function()
        local L=game:GetService("Lighting")
        task.spawn(function()
            while task.wait(0.3) do
                L.ClockTime=2; L.Brightness=0.45; L.Ambient=Color3.new(0.18,0.18,0.25); L.OutdoorAmbient=Color3.new(0.16,0.16,0.22); L.GlobalShadows=true
                local s=L:FindFirstChild("Realistic Skybox"); if s then s.TimeOfDay=0.15; s.StarsVisible=true; s.MoonBrightness=1; s.SunBrightness=0 end
            end
        end)
        N("天黑1","开")
    end})
    PG_Fun_R:CreateButton({Name="天黑2",Callback=function()
        local L=game:GetService("Lighting")
        L.ClockTime=2; L.Brightness=0.35; L.Ambient=Color3.new(0.12,0.12,0.18); L.OutdoorAmbient=Color3.new(0.10,0.10,0.15); L.GlobalShadows=true
        local s=L:FindFirstChild("Realistic Skybox")
        if s then s.TimeOfDay=0.15; s.StarsVisible=true; s.MoonBrightness=1; s.SunBrightness=0 end
        N("天黑2","已应用")
    end})
    PG_Fun_R:CreateButton({Name="恢复白天",Callback=function()
        local L=game:GetService("Lighting")
        L.ClockTime=14; L.Brightness=2; L.Ambient=Color3.fromRGB(70,70,70); L.OutdoorAmbient=Color3.fromRGB(128,128,128); L.GlobalShadows=true
        local s=L:FindFirstChild("Realistic Skybox")
        if s then s.TimeOfDay=14; s.StarsVisible=false; s.MoonBrightness=0; s.SunBrightness=1 end
        N("白天","已恢复")
    end})
end

do
    local SHOP = { Selling = false, BuyingC4 = false, Refilling = false, ChiefSell = false, ChiefStreak = 0 }

    local function getNet()
        local df = RS:FindFirstChild("Devv") or RS:FindFirstChild("devv")
        if not df then return nil end
        local ok, mod = pcall(require, df)
        if not ok or not mod then return nil end
        local ok2, net = pcall(function() return mod.load("Network") end)
        if not ok2 then return nil end
        return net
    end

    task.spawn(function()
        local last = 0
        while true do
            task.wait(0.05)
            if SHOP.Selling then
                local now = tick()
                if now - last >= 0.1 then
                    last = now
                    local Net = getNet()
                    if Net then
                        local ok, err = pcall(function()
                            local c = LP.Character
                            local h = c and c:FindFirstChild("HumanoidRootPart")
                            if h and (h.Position - Vector3.new(-2826, 37, 1738)).Magnitude <= 150 then
                                Net.InvokeServer("sellLoot", "Ofy")
                            end
                        end)
                        if not ok then
                            SHOP.Selling = false
                            N("出售出错", tostring(err), 6)
                        end
                    end
                end
            end
        end
    end)

    task.spawn(function()
        local acc = 0
        while true do
            local dt = task.wait(0.05)
            if SHOP.BuyingC4 then
                acc = acc + dt
                if acc >= 1.0 then
                    acc = 0
                    local Net = getNet()
                    if Net then
                        local ok, err = pcall(function()
                            Net.InvokeServer("purchaseAmmo", {
                                itemName       = "C4",
                                itemType       = "Ammo",
                                ammoToBuyIndex = 1,
                                categoryName   = "Explosives",
                                shopName       = "Guns",
                            })
                        end)
                        if not ok then
                            SHOP.BuyingC4 = false
                            N("购买出错", tostring(err), 8)
                        end
                    end
                end
            else
                acc = 0
            end
        end
    end)

    task.spawn(function()
        local acc = 0
        while true do
            local dt = task.wait(0.05)
            if SHOP.Refilling then
                acc = acc + dt
                if acc >= 0.1 then
                    acc = 0
                    local Net = getNet()
                    if Net then
                        local ok, err = pcall(function()
                            Net.InvokeServer("purchaseAmmo", { refillAll = true })
                        end)
                        if not ok then
                            SHOP.Refilling = false
                            N("补弹出错", tostring(err), 8)
                        end
                    end
                end
            else
                acc = 0
            end
        end
    end)

    task.spawn(function()
        local Net = nil
        while true do
            if SHOP.ChiefSell then
                Net = Net or getNet()
                if Net then
                    local ok, res = pcall(function()
                        return Net.InvokeServer("sellLoot", "Chief")
                    end)
                    if ok then
                        SHOP.ChiefStreak = 0
                    else
                        SHOP.ChiefStreak = (SHOP.ChiefStreak or 0) + 1
                        if SHOP.ChiefStreak == 1 then N("Chief 出售出错", tostring(res), 4) end
                        if SHOP.ChiefStreak >= 8 then
                            SHOP.ChiefSell = false
                            SHOP.ChiefStreak = 0
                            N("Chief 出售", "连续出错 8 次，已停", 4)
                        end
                        Net = nil
                    end
                    task.wait(0.01)
                else
                    task.wait(0.2)
                end
            else
                task.wait(0.1)
            end
        end
    end)

    local PG_Shop_L = ShopTab:AddLeftGroupbox({ Name = "自动出售", Icon = "dollar-sign" })
    local PG_Shop_R = ShopTab:AddRightGroupbox({ Name = "购买 / 补弹", Icon = "shopping-cart" })

    PG_Shop_L:CreateToggle({
        Name = "奥菲当铺循环出售",
        CurrentValue = false,
        Flag = "Shop_SellLoop",
        Callback = function(v) SHOP.Selling = v end,
    })

    PG_Shop_R:CreateToggle({
        Name = "循环购买 C4（250元）",
        CurrentValue = false,
        Flag = "Shop_C4Loop",
        Callback = function(v) SHOP.BuyingC4 = v end,
    })

    PG_Shop_R:CreateToggle({
        Name = "循环补充弹药",
        CurrentValue = false,
        Flag = "Shop_Refill",
        Callback = function(v) SHOP.Refilling = v end,
    })

    PG_Shop_L:CreateToggle({
        Name = "快速出售军事基地",
        CurrentValue = false,
        Flag = "Shop_ChiefSell",
        Callback = function(v) SHOP.ChiefSell = v; SHOP.ChiefStreak = 0 end,
    })

end

do
    local PERF = {
        Particles = false,
        Shadows   = false,
        Effects   = false,
        Materials = false,
        Water     = false,
    }

    local particleRecords, particleSeen = {}, {}
    local effectRecords, effectSeen     = {}, {}
    local materialRecords, materialSeen = {}, {}
    local waterRecord, shadowRecord     = nil, nil

    local PARTICLE_CLASS = {
        ParticleEmitter = true, Smoke = true, Fire = true,
        Sparkles = true, Trail = true, Beam = true,
    }

    local function disableOneParticle(obj)
        if particleSeen[obj] then return end
        local okVal, was = pcall(function() return obj.Enabled end)
        if not okVal then return end
        particleSeen[obj] = true
        table.insert(particleRecords, { obj = obj, was = was })
        pcall(function() obj.Enabled = false end)
    end

    local function applyParticles(on)
        PERF.Particles = on
        if on then
            for _, obj in ipairs(workspace:GetDescendants()) do
                if PARTICLE_CLASS[obj.ClassName] then disableOneParticle(obj) end
            end
            return 0
        else
            local n = 0
            for _, rec in ipairs(particleRecords) do
                local obj = rec.obj
                if obj and obj.Parent then
                    pcall(function() obj.Enabled = rec.was end)
                    n = n + 1
                end
            end
            particleRecords, particleSeen = {}, {}
            return n
        end
    end

    workspace.DescendantAdded:Connect(function(obj)
        if PERF.Particles and PARTICLE_CLASS[obj.ClassName] then
            task.defer(function()
                if obj and obj.Parent and PERF.Particles then disableOneParticle(obj) end
            end)
        end
    end)

    local function applyShadows(on)
        PERF.Shadows = on
        if on then
            if shadowRecord == nil then shadowRecord = Lighting.GlobalShadows end
            Lighting.GlobalShadows = false
        elseif shadowRecord ~= nil then
            Lighting.GlobalShadows = shadowRecord
            shadowRecord = nil
        end
    end

    local EFFECT_CLASS = {
        Atmosphere = true, BloomEffect = true, BlurEffect = true,
        DepthOfFieldEffect = true, SunRaysEffect = true,
    }

    local function applyEffects(on)
        PERF.Effects = on
        if on then
            for _, obj in ipairs(Lighting:GetDescendants()) do
                if EFFECT_CLASS[obj.ClassName] and not effectSeen[obj] then
                    local okVal, was = pcall(function() return obj.Enabled end)
                    if okVal then
                        effectSeen[obj] = true
                        table.insert(effectRecords, { obj = obj, was = was })
                        pcall(function() obj.Enabled = false end)
                    end
                end
            end
            return 0
        else
            local n = 0
            for _, rec in ipairs(effectRecords) do
                local obj = rec.obj
                if obj and obj.Parent then
                    pcall(function() obj.Enabled = rec.was end)
                    n = n + 1
                end
            end
            effectRecords, effectSeen = {}, {}
            return n
        end
    end

    local function simplifyOne(part)
        if not part:IsA("BasePart") then return end
        if materialSeen[part] then return end
        local okMat, mat = pcall(function() return part.Material end)
        if not okMat then return end
        materialSeen[part] = true
        table.insert(materialRecords, { obj = part, mat = mat })
        pcall(function() part.Material = Enum.Material.SmoothPlastic end)
    end

    local function applyMaterials(on)
        PERF.Materials = on
        if on then
            for _, obj in ipairs(workspace:GetDescendants()) do simplifyOne(obj) end
            return 0
        else
            local n = 0
            for _, rec in ipairs(materialRecords) do
                local part = rec.obj
                if part and part.Parent then
                    pcall(function() part.Material = rec.mat end)
                    n = n + 1
                end
            end
            materialRecords, materialSeen = {}, {}
            return n
        end
    end

    workspace.DescendantAdded:Connect(function(obj)
        if PERF.Materials then
            task.defer(function()
                if obj and obj.Parent and PERF.Materials then simplifyOne(obj) end
            end)
        end
    end)

    local function applyWater(on)
        PERF.Water = on
        local terrain = workspace:FindFirstChildOfClass("Terrain")
        if not terrain then return 0 end

        if on then
            if not waterRecord then
                waterRecord = {
                    WaveSize     = terrain.WaterWaveSize,
                    WaveSpeed    = terrain.WaterWaveSpeed,
                    Reflectance  = terrain.WaterReflectance,
                    Transparency = terrain.WaterTransparency,
                }
            end
            pcall(function()
                terrain.WaterWaveSize     = 0
                terrain.WaterWaveSpeed    = 0
                terrain.WaterReflectance  = 0
                terrain.WaterTransparency = 1
            end)
            return 0
        elseif waterRecord then
            pcall(function()
                terrain.WaterWaveSize     = waterRecord.WaveSize
                terrain.WaterWaveSpeed    = waterRecord.WaveSpeed
                terrain.WaterReflectance  = waterRecord.Reflectance
                terrain.WaterTransparency = waterRecord.Transparency
            end)
            waterRecord = nil
            return 1
        end
        return 0
    end

    local function restoreAll()
        local nPart = applyParticles(false)
        local nFx   = applyEffects(false)
        local nMat  = applyMaterials(false)
        local nWtr  = applyWater(false)
        applyShadows(false)

        N("还原完成", string.format("粒子 %d / 特效 %d / 材质 %d / 水面 %d",
            nPart, nFx, nMat, nWtr), 4)
    end

    local PG_FPS_L = FPSTab:AddLeftGroupbox({ Name = "降质项", Icon = "zap" })
    local PG_FPS_R = FPSTab:AddRightGroupbox({ Name = "批量与说明", Icon = "sliders" })

    PG_FPS_L:CreateToggle({
        Name = "关闭所有粒子",
        CurrentValue = false,
        Flag = "FPSParticle",
        Callback = function(v) applyParticles(v) end,
    })

    PG_FPS_L:CreateToggle({
        Name = "关闭阴影",
        CurrentValue = false,
        Flag = "FPSShadow",
        Callback = function(v) applyShadows(v) end,
    })

    PG_FPS_L:CreateToggle({
        Name = "关闭后处理",
        CurrentValue = false,
        Flag = "FPSEffect",
        Callback = function(v) applyEffects(v) end,
    })

    PG_FPS_L:CreateToggle({
        Name = "材质简化",
        CurrentValue = false,
        Flag = "FPSMaterial",
        Callback = function(v) applyMaterials(v) end,
    })

    PG_FPS_L:CreateToggle({
        Name = "水面简化",
        CurrentValue = false,
        Flag = "FPSWater",
        Callback = function(v) applyWater(v) end,
    })

    PG_FPS_R:CreateButton({
        Name = "一键全开降质",
        Callback = function()
            applyParticles(true)
            applyShadows(true)
            applyEffects(true)
            applyMaterials(true)
            applyWater(true)
            N("性能", "已全量降质", 2)
        end,
    })

    PG_FPS_R:CreateButton({
        Name = "一键全部还原",
        Callback = restoreAll,
    })

    PG_FPS_R:CreateButton({
        Name = "功能说明",
        Callback = function()
            N("性能说明",
              "关闭粒子：烟雾/火花/拖尾/光束，提帧最明显\n" ..
              "关闭阴影：室外白天明显\n" ..
              "关闭后处理：大气/泛光/景深/光晕\n" ..
              "材质简化：全部换平滑塑料，画面变平但GPU压力直降\n" ..
              "水面简化：关波浪和反射\n" ..
              "还原会逐项回滚并报出实际数量", 8)
        end,
    })
end

do
    local SR = {
        on = false,
        size = 5,
        taiji = 0.62,
        halo = 0.98,
        inner = 0.80,
        spin = 36,
        invert = false,
    }
    local plate, sGui, sRoot, sLastChar
    local sSpinA, sSpinB = 0, 0

    local function srNew(class, props, parent)
        local o = Instance.new(class)
        if props then
            for k, v in pairs(props) do o[k] = v end
        end
        if parent then o.Parent = parent end
        return o
    end

    local function srFit(frame, s)
        frame.Size = UDim2.fromScale(s, s)
        frame.Position = UDim2.fromScale((1 - s) / 2, (1 - s) / 2)
    end

    local function srCircle(parent, s, cx, cy, color)
        local f = srNew("Frame", {
            Size = UDim2.fromScale(s, s),
            Position = UDim2.fromScale(cx, cy),
            BackgroundColor3 = color,
            BorderSizePixel = 0,
        }, parent)
        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(1, 0)
        c.Parent = f
        return f
    end

    local LIGHT = Color3.fromRGB(245, 245, 250)
    local DARK = Color3.fromRGB(12, 12, 16)

    local function drawTaiji(body, WHITE, BLACK)
        local N = 100
        for j = 0, N - 1 do
            local y = (j + 0.5) / N
            local dy = y - 0.5
            local w2 = 0.25 - dy * dy
            if w2 > 0 then
                local w = math.sqrt(w2)
                local x0, x1 = 0.5 - w + 0.002, 0.5 + w - 0.002
                local s
                if y < 0.5 then
                    local t = 0.0625 - (y - 0.25) ^ 2
                    s = 0.5 + (t > 0 and math.sqrt(t) or 0)
                else
                    local t = 0.0625 - (y - 0.75) ^ 2
                    s = 0.5 - (t > 0 and math.sqrt(t) or 0)
                end
                local edge = math.clamp(s, x0, x1)
                if edge - x0 > 0.004 then
                    srNew("Frame", {
                        Size = UDim2.fromScale(edge - x0, 1 / N),
                        Position = UDim2.fromScale(x0, j / N),
                        BackgroundColor3 = BLACK,
                        BorderSizePixel = 0,
                    }, body)
                end
                if x1 - edge > 0.004 then
                    srNew("Frame", {
                        Size = UDim2.fromScale(x1 - edge, 1 / N),
                        Position = UDim2.fromScale(edge, j / N),
                        BackgroundColor3 = WHITE,
                        BorderSizePixel = 0,
                    }, body)
                end
            end
        end

        srCircle(body, 0.11, 0.445, 0.195, WHITE)
        srCircle(body, 0.11, 0.445, 0.695, BLACK)
    end

    local function buildGui(part)
        local sg = srNew("SurfaceGui", {
            Face = Enum.NormalId.Top,
            SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud,
            PixelsPerStud = 110,
            LightInfluence = 0,
        }, part)

        local root = srNew("Frame", {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
        }, sg)

        local halo = srNew("Frame", {
            Size = UDim2.fromScale(SR.halo, SR.halo),
            Position = UDim2.fromScale((1 - SR.halo) / 2, (1 - SR.halo) / 2),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
        }, root)
        Instance.new("UICorner", halo).CornerRadius = UDim.new(1, 0)
        local hs = srNew("UIStroke", { Thickness = 6, Color = Color3.fromRGB(255, 255, 255), Transparency = 0.15 }, halo)
        srNew("UIGradient", {
            Rotation = 0,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                ColorSequenceKeypoint.new(0.5, Color3.fromRGB(200, 210, 235)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
            }),
        }, hs)

        local inner = srNew("Frame", {
            Size = UDim2.fromScale(SR.inner, SR.inner),
            Position = UDim2.fromScale((1 - SR.inner) / 2, (1 - SR.inner) / 2),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
        }, root)
        Instance.new("UICorner", inner).CornerRadius = UDim.new(1, 0)
        srNew("UIStroke", { Thickness = 2, Color = Color3.fromRGB(230, 235, 250), Transparency = 0.35 }, inner)

        local dots = {}
        for i = 1, 8 do
            local d = srCircle(root, 0.032, 0.484, 0.484, Color3.fromRGB(255, 255, 255))
            dots[i] = d
        end

        local taiji = srNew("Frame", {
            Size = UDim2.fromScale(SR.taiji, SR.taiji),
            Position = UDim2.fromScale((1 - SR.taiji) / 2, (1 - SR.taiji) / 2),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
        }, root)

        local WHITE, BLACK
        if SR.invert then
            WHITE, BLACK = DARK, LIGHT
        else
            WHITE, BLACK = LIGHT, DARK
        end
        drawTaiji(taiji, WHITE, BLACK)

        local rim = srNew("Frame", {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
        }, taiji)
        Instance.new("UICorner", rim).CornerRadius = UDim.new(1, 0)
        srNew("UIStroke", { Thickness = 3, Color = Color3.fromRGB(255, 255, 255), Transparency = 0.2 }, rim)

        return { gui = sg, root = root, halo = halo, inner = inner, dots = dots, taiji = taiji }
    end

    local function destroyRing()
        if plate then pcall(function() plate:Destroy() end) end
        plate, sGui, sRoot = nil, nil, nil
    end

    local function buildRing()
        destroyRing()
        local char = LP and LP.Character
        local hrp = char and (char.PrimaryPart or char:FindFirstChild("HumanoidRootPart"))
        if not hrp then return false end

        local r = SR.size
        plate = srNew("Part", {
            Name = "sr_soulring",
            Size = Vector3.new(r * 2, 0.05, r * 2),
            Transparency = 1,
            CanCollide = false,
            CanQuery = false,
            CanTouch = false,
            Massless = true,
            Anchored = true,
            CastShadow = false,
            CFrame = hrp.CFrame * CFrame.new(0, -3, 0),
            Parent = workspace,
        })
        sGui = buildGui(plate)
        sRoot = sGui.root
        return true
    end

    RunService.Heartbeat:Connect(function(dt)
        if not SR.on then
            if plate then destroyRing() end
            return
        end
        local char = LP and LP.Character
        if char ~= sLastChar then
            sLastChar = char
            destroyRing()
        end
        if not plate or not plate.Parent then
            if not buildRing() then return end
        end
        if not sRoot then return end

        if plate and plate.Size.X ~= SR.size * 2 then
            plate.Size = Vector3.new(SR.size * 2, 0.05, SR.size * 2)
        end

        local hrp = char and (char.PrimaryPart or char:FindFirstChild("HumanoidRootPart"))
        if hrp and plate and plate.Parent then
            plate.CFrame = hrp.CFrame * CFrame.new(0, -3, 0) * CFrame.Angles(0, math.rad(sSpinA), 0)
        end
        srFit(sGui.halo, SR.halo)
        srFit(sGui.inner, SR.inner)
        srFit(sGui.taiji, SR.taiji)

        sSpinA = (sSpinA + SR.spin * dt) % 360
        sSpinB = (sSpinB - SR.spin * 1.6 * dt) % 360
        sRoot.Rotation = sSpinA
        sGui.taiji.Rotation = sSpinB
        sGui.inner.Rotation = sSpinA * 1.8

        local t = os.clock()
        for i, d in ipairs(sGui.dots) do
            local a = math.rad(sSpinA * 2 + i * 45)
            d.Position = UDim2.fromScale(0.5 + math.cos(a) * 0.4625 - 0.016, 0.5 + math.sin(a) * 0.4625 - 0.016)
            d.BackgroundTransparency = 0.15 + 0.35 * (0.5 + 0.5 * math.sin(t * 4 + i))
        end
    end)

    local srBox = hunhuanTab:AddLeftGroupbox({ Name = "魂环", Icon = "badge" })
    srBox:CreateToggle({
        Name = "魂环",
        CurrentValue = false,
        Flag = "SR_On",
        Callback = function(v)
            SR.on = v
            if not v then destroyRing() end
        end,
    })
    srBox:CreateSlider({
        Name = "整体半径(格)",
        Range = { 2, 16 },
        Increment = 1,
        CurrentValue = 5,
        Flag = "SR_Size",
        Callback = function(v) SR.size = v end,
    })
    srBox:CreateSlider({
        Name = "太极大小",
        Range = { 0.30, 0.95 },
        Increment = 0.02,
        CurrentValue = 0.62,
        Flag = "SR_Taiji",
        Callback = function(v) SR.taiji = v end,
    })
    srBox:CreateSlider({
        Name = "外环大小",
        Range = { 0.60, 1.00 },
        Increment = 0.02,
        CurrentValue = 0.98,
        Flag = "SR_Halo",
        Callback = function(v) SR.halo = v end,
    })
    srBox:CreateSlider({
        Name = "内环大小",
        Range = { 0.30, 0.90 },
        Increment = 0.02,
        CurrentValue = 0.80,
        Flag = "SR_Inner",
        Callback = function(v) SR.inner = v end,
    })
    srBox:CreateSlider({
        Name = "转速(°/s)",
        Range = { 0, 400 },
        Increment = 5,
        CurrentValue = 36,
        Flag = "SR_Spin",
        Callback = function(v) SR.spin = v end,
    })

    local srLook = hunhuanTab:AddRightGroupbox({ Name = "外观", Icon = "palette" })
    srLook:CreateDropdown({
        Name = "配色",
        Options = { "黑在左", "白在左" },
        CurrentOption = "黑在左",
        AllowNone = false,
        Flag = "SR_Invert",
        Callback = function(v)
            SR.invert = (v == "白在左")
            if SR.on then
                destroyRing()
            end
        end,
    })
    srLook:CreateButton({
        Name = "关闭魂环",
        Callback = function()
            SR.on = false
            destroyRing()
        end,
    })
end

do
    local TS = { ESP = false, Box = true, Name = true, Dist = true, Health = true, MaxDist = 600, BoxColor = Color3.fromRGB(255,70,70) }
    local st = { found = false, hp = nil, maxhp = nil, dist = nil }

    local tbox  = Drawing.new("Square"); tbox.Thickness = 1; tbox.Filled = false; tbox.Visible = false
    local thpbg = Drawing.new("Square"); thpbg.Filled = true; thpbg.Color = Color3.new(0,0,0); thpbg.Visible = false
    local thp   = Drawing.new("Square"); thp.Filled = true; thp.Color = Color3.fromRGB(60,255,90); thp.Visible = false
    local tname = Drawing.new("Text"); tname.Size = 14; tname.Center = true; tname.Outline = true; tname.Color = Color3.new(1,1,1); tname.Visible = false
    local thpt  = Drawing.new("Text"); thpt.Size = 13; thpt.Center = true; thpt.Outline = true; thpt.Color = Color3.new(1,1,1); thpt.Visible = false
    local tdist = Drawing.new("Text"); tdist.Size = 12; tdist.Center = true; tdist.Outline = true; tdist.Color = Color3.fromRGB(220,220,220); tdist.Visible = false

    local function tankHide()
        tbox.Visible = false; thpbg.Visible = false; thp.Visible = false
        tname.Visible = false; thpt.Visible = false; tdist.Visible = false
    end

    local function tankFind()
        local mobs = workspace:FindFirstChild("Mobs")
        if mobs then
            local t = mobs:FindFirstChild("Tank")
            if t and t:IsA("Model") then return t end
            for _, d in ipairs(mobs:GetDescendants()) do
                if d.Name == "Tank" and d:IsA("Model") then return d end
            end
        end
        local t = workspace:FindFirstChild("Tank", true)
        if t and t:IsA("Model") then return t end
        return nil
    end

    local function tnum(v) return type(v) == "number" and v or nil end

    local function tankHealth(mob)
        local hum = mob:FindFirstChildOfClass("Humanoid")
        if hum then return hum.Health, hum.MaxHealth end
        local h, m
        for _, k in ipairs({"Health","health","HP","Hp","hp","CurrentHealth","currentHealth","Vitality"}) do h = h or tnum(mob:GetAttribute(k)) end
        for _, k in ipairs({"MaxHealth","maxHealth","MaxHP","maxHp","maxhp","MaxVitality"}) do m = m or tnum(mob:GetAttribute(k)) end
        if h then return h, m or h end
        local cur, mx
        for _, d in ipairs(mob:GetDescendants()) do
            if d:IsA("ValueBase") and tnum(d.Value) then
                local n = d.Name:lower()
                if n:find("max") and (n:find("hp") or n:find("health")) then mx = mx or d.Value
                elseif (n:find("hp") or n:find("health")) then cur = cur or d.Value end
            end
        end
        if cur then return cur, mx or cur end
        for _, d in ipairs(mob:GetDescendants()) do
            if d:IsA("TextLabel") then
                local a, b = string.match(d.Text, "(%d+%.?%d*)%s*/%s*(%d+%.?%d*)")
                if a and b then return tonumber(a), tonumber(b) end
            end
        end
        return nil, nil
    end

    local function tproj(p)
        local sp = workspace.CurrentCamera:WorldToViewportPoint(p)
        if sp.Z <= 0 then return nil end
        return Vector2.new(sp.X, sp.Y)
    end

    RunService.RenderStepped:Connect(function()
        st.found = false
        if not TS.ESP then tankHide() return end
        local mob = tankFind()
        if not mob then tankHide() return end
        local cam = workspace.CurrentCamera
        local okb, cf, size = pcall(function() local c, s = mob:GetBoundingBox(); return c, s end)
        if not okb or not cf then tankHide() return end
        local dist = (cam.CFrame.Position - cf.Position).Magnitude
        st.found = true; st.dist = dist
        if dist > TS.MaxDist then tankHide() return end
        local hx, hy, hz = size.X/2, size.Y/2, size.Z/2
        local pts = {}
        for _, sx in ipairs({-1,1}) do for _, sy in ipairs({-1,1}) do for _, sz in ipairs({-1,1}) do
            local sp = tproj(cf * Vector3.new(sx*hx, sy*hy, sz*hz))
            if sp then pts[#pts+1] = sp end
        end end end
        if #pts < 4 then tankHide() return end
        local minX, minY, maxX, maxY = math.huge, math.huge, -math.huge, -math.huge
        for _, p in ipairs(pts) do
            if p.X < minX then minX = p.X end
            if p.Y < minY then minY = p.Y end
            if p.X > maxX then maxX = p.X end
            if p.Y > maxY then maxY = p.Y end
        end
        local w, hgt = maxX - minX, maxY - minY
        if w < 1 or hgt < 1 then tankHide() return end
        if TS.Box then
            tbox.Color = TS.BoxColor
            tbox.Position = Vector2.new(minX, minY); tbox.Size = Vector2.new(w, hgt); tbox.Visible = true
        else tbox.Visible = false end
        local hp, maxhp = tankHealth(mob); st.hp = hp; st.maxhp = maxhp
        if TS.Health then
            local bx = minX - 7
            if hp and maxhp and maxhp > 0 then
                local ratio = math.clamp(hp / maxhp, 0, 1)
                thpbg.Position = Vector2.new(bx, minY); thpbg.Size = Vector2.new(4, hgt); thpbg.Visible = true
                local fh = math.max(1, hgt * ratio)
                thp.Position = Vector2.new(bx, minY + (hgt - fh)); thp.Size = Vector2.new(4, fh); thp.Visible = true
                thpt.Text = string.format("%d / %d", math.floor(hp + 0.5), math.floor(maxhp + 0.5))
            else
                thpbg.Visible = false; thp.Visible = false; thpt.Text = "HP ?"
            end
            thpt.Position = Vector2.new((minX+maxX)/2, minY + hgt + 2); thpt.Visible = true
        else
            thpbg.Visible = false; thp.Visible = false; thpt.Visible = false
        end
        if TS.Name then
            tname.Text = mob.Name; tname.Position = Vector2.new((minX+maxX)/2, minY - 18); tname.Visible = true
        else tname.Visible = false end
        if TS.Dist then
            tdist.Text = math.floor(dist + 0.5) .. " studs"; tdist.Position = Vector2.new((minX+maxX)/2, minY + hgt + 18); tdist.Visible = true
        else tdist.Visible = false end
    end)

    local ctrl = { Lock = false, Target = nil }
    local function tankPivot(mob)
        local okp, p = pcall(function() return mob:GetPivot() end)
        if okp and p then return p end
        local pr = mob.PrimaryPart or mob:FindFirstChildWhichIsA("BasePart")
        return pr and pr.CFrame or nil
    end
    RunService.Heartbeat:Connect(function()
        if not ctrl.Lock or not ctrl.Target then return end
        local mob = tankFind(); if not mob then return end
        pcall(function() mob:PivotTo(ctrl.Target) end)
    end)
    local function tankBoom()
        local cam = workspace.CurrentCamera
        local origin = cam.CFrame.Position
        local dir = cam.CFrame.LookVector
        local rp = RaycastParams.new()
        rp.FilterType = Enum.RaycastFilterType.Exclude
        rp.FilterDescendantsInstances = { LP.Character }
        local res = workspace:Raycast(origin, dir * 500, rp)
        local pos = res and res.Position or (origin + dir * 40)
        local ex = Instance.new("Explosion")
        ex.Position = pos; ex.BlastRadius = 20; ex.BlastPressure = 0; ex.DestroyJointRadiusPercent = 0
        ex.Parent = workspace
    end

    local TG_E = tankeTab:AddLeftGroupbox({ Name = "坦克 ESP", Icon = "eye" })
    TG_E:CreateToggle({ Name = "启用坦克 ESP", CurrentValue = false, Flag = "TANK_ESP", Callback = function(v) TS.ESP = v end })
    TG_E:CreateToggle({ Name = "方框", CurrentValue = true, Flag = "TANK_BOX", Callback = function(v) TS.Box = v end })
    TG_E:CreateToggle({ Name = "名称", CurrentValue = true, Flag = "TANK_NAME", Callback = function(v) TS.Name = v end })
    TG_E:CreateToggle({ Name = "距离", CurrentValue = true, Flag = "TANK_DIST", Callback = function(v) TS.Dist = v end })
    TG_E:CreateToggle({ Name = "血量条", CurrentValue = true, Flag = "TANK_HP", Callback = function(v) TS.Health = v end })
    TG_E:CreateSlider({ Name = "最大绘制距离", Range = { 100, 2000 }, Increment = 50, CurrentValue = 600, Flag = "TANK_MAXDIST", Callback = function(v) TS.MaxDist = v end })
    TG_E:CreateDropdown({
        Name = "方框颜色",
        Options = { "红", "绿", "青", "白" },
        CurrentOption = "红",
        AllowNone = false,
        Flag = "TANK_COLOR",
        Callback = function(opt)
            local c = type(opt) == "table" and opt[1] or opt
            if c == "红" then TS.BoxColor = Color3.fromRGB(255,70,70)
            elseif c == "绿" then TS.BoxColor = Color3.fromRGB(70,255,90)
            elseif c == "青" then TS.BoxColor = Color3.fromRGB(70,220,255)
            else TS.BoxColor = Color3.fromRGB(255,255,255) end
        end,
    })

    local TG_C = tankeTab:AddRightGroupbox({ Name = "坦克本地控制", Icon = "hand" })
    TG_C:CreateToggle({
        Name = "冻结 / 锁定坦克位置",
        CurrentValue = false,
        Flag = "TANK_LOCK",
        Callback = function(v)
            ctrl.Lock = v
            if v then
                local m = tankFind(); ctrl.Target = m and tankPivot(m) or nil
                N("坦克", "已锁定坦克 (本地)")
            else
                ctrl.Target = nil; N("坦克", "解除锁定")
            end
        end,
    })
    TG_C:CreateButton({
        Name = "传送到我面前",
        Icon = "arrow-down-to-line",
        Callback = function()
            local mob = tankFind()
            local ch = LP.Character
            local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
            if not mob or not hrp then N("坦克", "没找到坦克或角色", 3) return end
            ctrl.Target = hrp.CFrame * CFrame.new(0, 0, -12)
            ctrl.Lock = true
            N("坦克", "已本地移到你面前 (仅你可见)")
        end,
    })
    TG_C:CreateButton({
        Name = "解除锁定",
        Icon = "lock-open",
        Callback = function() ctrl.Lock = false; ctrl.Target = nil end,
    })
    TG_C:CreateButton({
        Name = "视线前方引爆 (本地特效)",
        Icon = "bomb",
        Callback = function() tankBoom(); N("坦克", "本地爆炸: 有画面无伤害, 别人看不到") end,
    })
    TG_C:CreateStatusList({
        Name = "坦克状态",
        MaxRows = 3,
        UpdateRate = 0.5,
        Update = function()
            local mob = tankFind()
            return {
                { Text = "Tank", Value = st.found and "已刷新" or "未找到" },
                { Text = "血量", Value = st.hp and string.format("%d/%d", math.floor(st.hp+0.5), math.floor((st.maxhp or st.hp)+0.5)) or "?" },
                { Text = "距离", Value = st.dist and (math.floor(st.dist+0.5) .. " studs") or "-" },
            }
        end,
    })
end

local okIP, errIP = pcall(function()
    local cfg = { On = false, MaxDist = 300, From = "底部中间", OnlyPass = false,
                  SnowPile = false, SnowTool = false, Present = false, Coords = false }
    local function anySpecial()
        return cfg.SnowPile or cfg.SnowTool
    end

    local function isCharacter(o)
        if not o then return false end
        local okc, plr = pcall(function() return Players:GetPlayerFromCharacter(o) end)
        if okc and plr then return true end
        local p = o
        while p and p ~= workspace do
            if p:IsA("Model") and p:FindFirstChildOfClass("Humanoid") then return true end
            p = p.Parent
        end
        return false
    end
    local items = {}
    local COORD_POINTS = {
        { -2839.22998046875, 80.29338073730469, 1691.3040771484375 },
        { -2874.843505859375, 39.24869155883789, 1773.825927734375 },
        { 48.189945220947266, 175.02210998535156, 4707.90869140625 },
        { 1081.8984375, 179.39186096191406, -189.59413146972656 },
        { 2010.7265625, 208.7364044189453, -704.9757080078125 },
        { -387.645751953125, 43.358577728271484, -1188.9317626953125 },
        { -477.35626220703125, 244.9517059326172, -1701.2457275390625 },
        { -1513.2076416015625, 54.5959587097168, -4893.9091796875 },
        { -5053.7138671875, 87.88204193115234, -805.4081420898438 },
        { -6380.431640625, 405.19219970703125, -870.9547729492188 },
        { -6692.53857421875, 67.14429473876953, 1403.5074462890625 },
        { -6219.4111328125, 188.89727783203125, 2214.523193359375 },
        { -8007.92626953125, 21.58839225769043, 1233.4779052734375 },
        { -7040.2158203125, 103.94467163085938, 3140.45068359375 },
        { -4551.50439453125, 603.5465087890625, 2274.961181640625 },
        { -2315.288330078125, -655.2308349609375, 8045.67333984375 },
    }
    local coordBeacons = {}
    local function clearCoordBeacons()
        for id, b in pairs(coordBeacons) do
            if b.part then pcall(function() b.part:Destroy() end) end
            coordBeacons[id] = nil
        end
    end
    local function updateCoordBeacons()
        local cam = workspace.CurrentCamera
        local camPos = cam and cam.CFrame.Position
        for i, p in ipairs(COORD_POINTS) do
            local pos = Vector3.new(p[1], p[2], p[3])
            local b = coordBeacons[i]
            if not b then
                local part = Instance.new("Part")
                part.Name = "XXOO_CoordBeacon"
                part.Anchored = true
                part.CanCollide = false
                part.CanQuery = false
                part.CanTouch = false
                part.Material = Enum.Material.Neon
                part.Transparency = 0.5
                part.Color = Color3.fromRGB(120, 200, 255)
                part.Size = Vector3.new(2, 100, 2)
                part.Position = pos + Vector3.new(0, 50, 0)
                part.Parent = workspace
                local bg = Instance.new("BillboardGui")
                bg.Name = "XXOO_CoordTag"
                bg.Size = UDim2.fromOffset(280, 42)
                bg.AlwaysOnTop = true
                bg.StudsOffset = Vector3.new(0, 56, 0)
                bg.Adornee = part
                bg.Parent = part
                local lb = Instance.new("TextLabel")
                lb.BackgroundTransparency = 1
                lb.Size = UDim2.fromScale(1, 1)
                lb.Font = Enum.Font.GothamBold
                lb.TextSize = 15
                lb.TextColor3 = Color3.fromRGB(120, 200, 255)
                lb.TextStrokeColor3 = Color3.new(0, 0, 0)
                lb.TextStrokeTransparency = 0.2
                lb.TextWrapped = true
                lb.Text = tostring(i)
                lb.Parent = bg
                b = { part = part, bg = bg, label = lb }
                coordBeacons[i] = b
            end
            if camPos and b.label then
                local txt = tostring(i)
                if b.label.Text ~= txt then b.label.Text = txt end
            end
        end
        for id, b in pairs(coordBeacons) do
            if not COORD_POINTS[id] then pcall(function() b.part:Destroy() end); coordBeacons[id] = nil end
        end
    end

    pcall(function()
        for _, d in ipairs(workspace:GetChildren()) do
            if d.Name == "XXOO_ElfBeacon" or d.Name == "XXOO_CoordBeacon" then d:Destroy() end
        end
    end)

    local BLOCK_WORDS = {
        "npc", "player", "character", "humanoid", "ped", "citizen", "guard", "cop", "police",
        "enemy", "zombie", "building", "house", "wall", "door", "floor", "roof", "window",
        "fence", "gate", "sign", "lamp", "light", "tree", "rock", "prop", "decor",
        "street", "road", "turret", "vehicle", "car", "truck", "spawner",
    }
    local function blocked(name)
        local s = tostring(name):lower()
        for _, w in ipairs(BLOCK_WORDS) do
            if s:find(w, 1, true) then return true end
        end
        return false
    end

    local CN = {
        ["crate"] = "木箱", ["chest"] = "箱子", ["box"] = "盒子", ["case"] = "箱",
        ["cash"] = "现金", ["safe"] = "保险箱", ["jewel"] = "珠宝", ["weapon"] = "武器",
        ["ammo"] = "弹药", ["medkit"] = "医疗包", ["bag"] = "背包", ["container"] = "容器",
        ["vault"] = "金库", ["key"] = "钥匙", ["keycard"] = "门禁卡", ["code"] = "密码",
        ["shipping"] = "货运", ["package"] = "包裹", ["cargo"] = "货物", ["register"] = "收银机",
        ["worlditem"] = "世界物品", ["lootable"] = "可搜刮", ["spawn"] = "刷新点",
        ["worlditemspawn"] = "物品刷新点", ["worldbag"] = "世界背包", ["maincashpile"] = "主钱堆",
        ["cashpallet"] = "现金托盘", ["gasstationsafe"] = "加油站保险箱", ["atm"] = "ATM机",
        ["militarychest"] = "军用箱", ["pelicancase"] = "鹈鹕箱", ["worldsafe"] = "世界保险箱",
        ["jewelspawn"] = "珠宝柜", ["displaycase"] = "展示柜", ["pc block"] = "PC机箱",
        ["autobreakjewel"] = "自动打玻璃", ["break glass"] = "电锯打玻璃",
        ["large present"] = "大礼物盒", ["medium present"] = "中礼物盒",
        ["small present"] = "小礼物盒", ["present"] = "礼物盒",
    }
    local WORDMAP = {
        { "Assault Rifle", "突击步枪" }, { "Sniper Rifle", "狙击步枪" },
        { "Submachine Gun", "冲锋枪" }, { "Machine Gun", "机枪" },
        { "Rifle", "步枪" }, { "Pistol", "手枪" }, { "Shotgun", "霰弹枪" },
        { "Grenade", "手雷" }, { "Ammo", "弹药" }, { "Armor", "护甲" },
        { "Helmet", "头盔" }, { "Medkit", "医疗包" }, { "Bandage", "绷带" },
        { "Military", "军用" }, { "Chest", "箱子" }, { "Crate", "木箱" },
        { "Case", "箱" }, { "Cash", "现金" }, { "Pile", "堆" }, { "Pallet", "托盘" },
        { "Safe", "保险箱" }, { "Vault", "金库" }, { "Jewel", "珠宝" },
        { "Loot", "搜刮" }, { "Weapon", "武器" }, { "Item", "物品" },
        { "World", "世界" }, { "Bag", "背包" }, { "Backpack", "背包" },
        { "Container", "容器" }, { "Package", "包裹" }, { "Cargo", "货物" },
        { "Shipping", "货运" }, { "Register", "收银机" }, { "Vending", "售货" },
        { "Machine", "机" }, { "Turret", "炮台" }, { "Door", "门" },
        { "Code", "密码" }, { "Key", "钥匙" }, { "Card", "卡" },
        { "Spawn", "刷新点" }, { "Display", "展示" }, { "Station", "站" },
        { "Gas", "加油" }, { "Drink", "饮料" }, { "Food", "食物" },
        { "Main", "主" }, { "Break", "打" }, { "Glass", "玻璃" },
        { "Large Present", "大礼物盒" }, { "Medium Present", "中礼物盒" },
        { "Small Present", "小礼物盒" }, { "Present", "礼物盒" },
    }
    local function translate(name)
        local seg = tostring(name):match("([^%.]+)$") or tostring(name)
        local low = seg:lower()

        if low:find("present", 1, true) then
            if low:find("large", 1, true) then return "大礼物盒"
            elseif low:find("medium", 1, true) then return "中礼物盒"
            elseif low:find("small", 1, true) then return "小礼物盒"
            elseif low:find("pear", 1, true) then return "梨礼物盒"
            else return "礼物盒" end
        end
        if CN[low] then return CN[low] end

        local nospace = low:gsub("%s+", "")
        for k, v in pairs(CN) do
            if k:gsub("%s+", "") == nospace then return v end
        end
        local out = seg
        for _, p in ipairs(WORDMAP) do out = out:gsub(p[1], p[2]) end
        if out:match("[A-Za-z]") then return "物品" end
        return out
    end

    local PALETTE = {
        Color3.fromRGB(255,225,120), Color3.fromRGB(255,120,120), Color3.fromRGB(120,255,150),
        Color3.fromRGB(120,220,255), Color3.fromRGB(230,150,255), Color3.fromRGB(255,180,90),
        Color3.fromRGB(180,255,220), Color3.fromRGB(255,255,255), Color3.fromRGB(255,105,180),
        Color3.fromRGB(150,200,255), Color3.fromRGB(200,255,120), Color3.fromRGB(255,160,220),
    }
    local colorCache = {}
    local function typeColor(name)
        if colorCache[name] then return colorCache[name] end
        local h = 0
        for i = 1, #name do h = (h * 31 + name:byte(i)) % 1000000007 end
        local c = PALETTE[(h % #PALETTE) + 1]
        colorCache[name] = c
        return c
    end

    local function bbOf(o)
        if o:IsA("BasePart") then return o.CFrame, o.Size end
        if o:IsA("Attachment") then return CFrame.new(o.WorldPosition), Vector3.new(1, 1, 1) end
        if o:IsA("Model") then
            local okb, cf, size = pcall(function() local c, s = o:GetBoundingBox(); return c, s end)
            if okb and cf and size and size.Magnitude > 1e-4 then return cf, size end
            local okp, cfp = pcall(function() return o:GetPivot() end)
            if okp and cfp then return cfp, Vector3.new(1, 1, 1) end
        end
        local part = o:IsA("BasePart") and o or o:FindFirstChildWhichIsA("BasePart", true)
        if part then return part.CFrame, part.Size end
        return nil
    end

    local function passFilter(name)
        local n = tostring(name):lower()
        if n == "code" then return true end
        if n:find("code", 1, true)
            and not n:find("barcode", 1, true)
            and not n:find("encode", 1, true)
            and not n:find("decode", 1, true) then
            return true
        end
        return false
    end

    local function codeOf(model)
        local note = model:FindFirstChild("CodeNote")
        if not note then return nil end
        local sg = note:FindFirstChild("SurfaceGui")
        local lbl = sg and sg:FindFirstChild("TextLabel")
        if not lbl or type(lbl.Text) ~= "string" then return nil end
        local code = lbl.Text:match("CODE:%s*([%w%-_]+)")
        return code
    end

    local NAMEF_ATTRS = { "itemName","ItemName","displayName","DisplayName","Item","item",
                          "itemType","ItemType","Type","type","Name","name","title","Title" }
    local GENERIC_NAMES = { ["worlditem"]=true, ["world item"]=true, ["item"]=true,
        ["lootable"]=true, ["spawn"]=true, ["物品"]=true, ["世界物品"]=true,
        ["可搜刮"]=true, ["可搜"]=true, ["刷新点"]=true,
        ["gizmo"]=true, ["prop"]=true, ["static"]=true, ["dynamic"]=true }
    local function isGenericName(n)
        return GENERIC_NAMES[tostring(n):lower()] == true
    end

    local function isBadName(s)
        if type(s) ~= "string" then return true end
        local t = s:match("^%s*(.-)%s*$")
        if t == "" or isGenericName(t) then return true end
        if t:match("^%d+:$") or t:match("^%d+:%d+") or t:match("^[%d%s%.]+$") then return true end
        if #t > 40 then return true end
        return false
    end
    local function cleanItemName(s)
        s = tostring(s)
        s = s:gsub("^%s*(Grab|Take|Pick ?up|Open|Use|Collect)%s+", "")
        s = s:gsub("%s*CODE:.*$", "")
        return s:match("^%s*(.-)%s*$")
    end
    local function resolveName(o)

        for _, k in ipairs(NAMEF_ATTRS) do
            local ok, v = pcall(function() return o:GetAttribute(k) end)
            if ok and type(v) == "string" and v ~= "" then
                local c = cleanItemName(v)
                if not isBadName(c) then return c end
            end
        end
        local okd, descs = pcall(function() return o:GetDescendants() end)
        if okd and descs then

            for _, d in ipairs(descs) do
                if (d:IsA("Model") or d:IsA("BasePart")) and tostring(d.Name):lower():find("present", 1, true) then
                    return d.Name
                end
            end

            for _, d in ipairs(descs) do
                for _, k in ipairs(NAMEF_ATTRS) do
                    local ok, v = pcall(function() return d:GetAttribute(k) end)
                    if ok and type(v) == "string" and v ~= "" then
                        local c = cleanItemName(v)
                        if not isBadName(c) then return c end
                    end
                end
            end
        end

        return o.Name
    end

    local POOL = 400
    local SG_NAME = "TankeItemESP2"
    local oldGui = LP:FindFirstChild("PlayerGui") and LP.PlayerGui:FindFirstChild(SG_NAME)
    if oldGui then oldGui:Destroy() end

    local gui = Instance.new("ScreenGui")
    gui.Name = SG_NAME
    gui.IgnoreGuiInset = true
    gui.ResetOnSpawn = false
    gui.DisplayOrder = 999
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    local okh, hui = pcall(function() return gethui() end)
    gui.Parent = (okh and hui) or LP:WaitForChild("PlayerGui")

    local slots = {}
    local function slot(i)
        local s = slots[i]
        if s then return s end
        local box = Instance.new("Frame")
        box.BackgroundTransparency = 1
        box.BorderSizePixel = 0
        box.Visible = false
        box.ZIndex = 2
        box.Parent = gui
        local st = Instance.new("UIStroke")
        st.Thickness = 1
        st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        st.Parent = box
        local ray = Instance.new("Frame")
        ray.AnchorPoint = Vector2.new(0.5, 0.5)
        ray.BorderSizePixel = 0
        ray.BackgroundColor3 = Color3.new(1, 1, 1)
        ray.BackgroundTransparency = 0.55
        ray.Visible = false
        ray.ZIndex = 1
        ray.Parent = gui
        local lb = Instance.new("TextLabel")
        lb.BackgroundTransparency = 1
        lb.Size = UDim2.fromOffset(260, 18)
        lb.AnchorPoint = Vector2.new(0.5, 0.5)
        lb.Font = Enum.Font.SourceSansBold
        lb.TextSize = 14
        lb.TextColor3 = Color3.new(1, 1, 1)
        lb.TextStrokeColor3 = Color3.new(0, 0, 0)
        lb.TextStrokeTransparency = 0.3
        lb.TextWrapped = false
        lb.Visible = false
        lb.ZIndex = 3
        lb.Parent = gui
        s = { box = box, st = st, ray = ray, lb = lb }
        slots[i] = s
        return s
    end

    local function hideAll()
        for i = 1, POOL do
            local s = slots[i]
            if s then
                s.box.Visible = false
                s.ray.Visible = false
                s.lb.Visible = false
            end
        end
    end

    local function scan()
        local lf = workspace:FindFirstChild("Local")
        local f = lf and lf:FindFirstChild("Gizmos")
        local list = {}

        local registry = nil
        pcall(function()
            local CG = require(RS.Client.Wanted.Modules.ClientGizmos)
            local ok2, a, b = pcall(debug.getupvalue, CG.Get, 1)
            if ok2 then
                if type(b) == "table" then registry = b
                elseif type(a) == "table" then registry = a end
            end
        end)
        local function gizmoRealName(o)
            local oid = o and o:GetAttribute("objectId")
            local v = oid and registry and registry[oid]
            if type(v) == "table" then
                local p = v.properties
                local nm = (type(p) == "table" and p.toolName) or v.toolName
                if type(nm) == "string" and nm ~= "" and not isBadName(nm) then return nm end
                if type(v.gizmoType) == "string" and v.gizmoType ~= "" and not isGenericName(v.gizmoType) then
                    return v.gizmoType
                end
            end
            return nil
        end

        local presentPos = {}
        local GENERIC = { worlditem = true, ["world item"] = true, item = true, ["物品"] = true, ["世界物品"] = true }
        if cfg.Present then
            local seenPos = {}
            local function addAtPos(pos, label)
                if not pos then return end
                local key = math.floor(pos.X) .. "," .. math.floor(pos.Y) .. "," .. math.floor(pos.Z)
                if seenPos[key] then return end
                seenPos[key] = true
                presentPos[#presentPos + 1] = pos
                list[#list + 1] = { center = pos, radius = 0.9, top = pos, name = label, code = nil }
            end
            local function addObj(o, label)
                if not o then return end
                local cf, size = bbOf(o)
                if cf then
                    local pos = cf.Position
                    local key = math.floor(pos.X) .. "," .. math.floor(pos.Y) .. "," .. math.floor(pos.Z)
                    if seenPos[key] then return end
                    seenPos[key] = true
                    presentPos[#presentPos + 1] = pos
                    local rad = math.max(size.X, size.Y, size.Z) * 0.5
                    if rad < 0.05 then rad = 0.05 end
                    list[#list + 1] = { center = pos, radius = rad, top = pos + Vector3.new(0, size.Y * 0.5, 0), name = label or o.Name, code = nil }
                end
            end

            if registry then
                for k, v in pairs(registry) do
                    if type(v) == "table" then
                        local tn = (v.properties and v.properties.toolName) or v.toolName or v.name
                        if type(tn) == "string" and tn:lower():find("present", 1, true) then

                            local m = v.model
                            if m and m.Parent then
                                addObj(m, tn)
                            elseif v.position then
                                addAtPos(v.position, tn)
                            end
                        end
                    end
                end
            end

            local lt = lf and lf:FindFirstChild("Tools")
            if lt then
                for _, o in ipairs(lt:GetChildren()) do
                    if tostring(o.Name):lower():find("present", 1, true) then addObj(o, o.Name) end
                end
            end

            local props = workspace:FindFirstChild("Props")
            if props then
                local okp, allp = pcall(function() return props:GetDescendants() end)
                if okp and allp then
                    for _, o in ipairs(allp) do
                        if o:IsA("Model") then
                            local obj = tostring(o:GetAttribute("objectName") or "")
                            local pn  = tostring(o:GetAttribute("propName") or "")
                            local nm  = tostring(o.Name)
                            if obj:lower():find("present", 1, true) or pn:lower():find("present", 1, true) or nm:lower():find("present", 1, true) then
                                local label = obj
                                if label == "" then label = pn end
                                if label == "" then label = nm end
                                addObj(o, label)
                            end
                        end
                    end
                end
            end
        end

        local function nearPresent(pos)
            for _, pp in ipairs(presentPos) do
                if (pos - pp).Magnitude < 6 then return true end
            end
            return false
        end

        if cfg.On and (not anySpecial()) and f then
            for _, o in ipairs(f:GetChildren()) do
                if not blocked(o.Name) and not isCharacter(o) then
                    if (not cfg.OnlyPass) or passFilter(o.Name) then
                        local cf, size = bbOf(o)
                        if cf then
                            local rn = gizmoRealName(o) or resolveName(o)
                            local generic = GENERIC[tostring(rn):lower()] or GENERIC[tostring(o.Name):lower()]

                            if not (generic and nearPresent(cf.Position)) then
                                local rad = math.max(size.X, size.Y, size.Z) * 0.5
                                if rad < 0.05 then rad = 0.05 end
                                list[#list + 1] = {
                                    center = cf.Position,
                                    radius = rad,
                                    top = cf.Position + Vector3.new(0, size.Y * 0.5, 0),
                                    name = rn,
                                    code = codeOf(o),
                                }
                            end
                        end
                    end
                end
            end
        end

        local function addInst(o, label)
            local cf, size = bbOf(o)
            if cf then
                local rad = math.max(size.X, size.Y, size.Z) * 0.5
                if rad < 0.05 then rad = 0.05 end
                list[#list + 1] = {
                    center = cf.Position,
                    radius = rad,
                    top = cf.Position + Vector3.new(0, size.Y * 0.5, 0),
                    name = label,
                    code = nil,
                }
            end
        end

        if cfg.SnowPile then
            local props = workspace:FindFirstChild("Props")
            local sp = props and props:FindFirstChild("SnowballPile")
            if sp then addInst(sp, "雪球堆") end
        end

        if cfg.SnowTool then
            local lt = workspace:FindFirstChild("Local") and workspace.Local:FindFirstChild("Tools")
            local sn = lt and lt:FindFirstChild("Snowball")
            if sn then addInst(sn, "雪球") end
        end

        items = list
    end

    local function render()
        if not (cfg.On or anySpecial() or cfg.Present) then hideAll() return end
        local cam = workspace.CurrentCamera
        if not cam then hideAll() return end
        local camPos = cam.CFrame.Position
        local vp = cam.ViewportSize
        local fx, fy
        if cfg.From == "屏幕中间" then
            fx, fy = vp.X / 2, vp.Y / 2
        else
            fx, fy = vp.X / 2, vp.Y
        end

        local list = {}
        for _, it in ipairs(items) do
            local d = (camPos - it.center).Magnitude
            if d <= cfg.MaxDist or it.always then
                local sp = cam:WorldToViewportPoint(it.center)
                if sp.Z > 0 then
                    list[#list + 1] = { it = it, d = d, sx = sp.X, sy = sp.Y }
                elseif it.always then

                    local rel = cam.CFrame:PointToObjectSpace(it.center)
                    local dx, dy = rel.X, -rel.Y
                    if dx == 0 and dy == 0 then dy = 1 end
                    local mm = math.max(math.abs(dx), math.abs(dy))
                    dx, dy = dx / mm, dy / mm
                    local mg = 46
                    local sx = math.clamp(vp.X / 2 + dx * (vp.X / 2 - mg), mg, vp.X - mg)
                    local sy = math.clamp(vp.Y / 2 + dy * (vp.Y / 2 - mg), mg, vp.Y - mg)
                    list[#list + 1] = { it = it, d = d, sx = sx, sy = sy, edge = true }
                end
            end
        end
        table.sort(list, function(a, b) return a.d < b.d end)
        local cap = math.min(#list, POOL)

        for i = 1, POOL do
            local s = slots[i] or (i <= cap and slot(i))
            if s then
                if i <= cap then
                    local e = list[i]

                    local pu = cam:WorldToViewportPoint(e.it.center + cam.CFrame.UpVector * e.it.radius)
                    local pr = cam:WorldToViewportPoint(e.it.center + cam.CFrame.RightVector * e.it.radius)
                    local hh, hw = 6, 6
                    if pu.Z > 0 then hh = math.max(math.abs(e.sy - pu.Y), 4) end
                    if pr.Z > 0 then hw = math.max(math.abs(e.sx - pr.X), 4) end
                    local col = typeColor(e.it.name)
                    local txt = e.it.code and ("密码:" .. tostring(e.it.code)) or translate(e.it.name)
                    if e.it.always then txt = txt .. "  " .. math.floor(e.d) .. "m" .. (e.edge and " ↗" or "") end

                    s.box.Position = UDim2.fromOffset(e.sx - hw, e.sy - hh)
                    s.box.Size = UDim2.fromOffset(hw * 2, hh * 2)
                    s.st.Color = col
                    s.box.Visible = true

                    if s.lb.Text ~= txt then s.lb.Text = txt end
                    s.lb.TextColor3 = col
                    s.lb.Position = UDim2.fromOffset(e.sx, e.sy - hh - 10)
                    s.lb.Visible = true

                    local dx, dy = e.sx - fx, e.sy - fy
                    local len = math.sqrt(dx * dx + dy * dy)
                    if len > 2 then
                        s.ray.Position = UDim2.fromOffset(fx + dx / 2, fy + dy / 2)
                        s.ray.Size = UDim2.fromOffset(len, 1)
                        s.ray.Rotation = math.deg(math.atan2(dy, dx))
                        s.ray.BackgroundColor3 = col
                        s.ray.Visible = true
                    else
                        s.ray.Visible = false
                    end
                else
                    s.box.Visible = false
                    s.ray.Visible = false
                    s.lb.Visible = false
                end
            end
        end
    end

    RunService.RenderStepped:Connect(function() pcall(render) end)
    task.spawn(function()
        while true do
            task.wait(1)
            if cfg.On or anySpecial() or cfg.Present then pcall(scan) end
        end
    end)

    task.spawn(function()
        while true do
            task.wait(0.5)
            if cfg.Coords then
                pcall(updateCoordBeacons)
            elseif next(coordBeacons) then
                pcall(clearCoordBeacons)
            end
        end
    end)

    local gItem = tankeTab:AddLeftGroupbox({ Name = "物品 ESP", Icon = "box" })
    local gzOnToggle = gItem:CreateToggle({ Name = "显示物品", CurrentValue = false, Flag = "GZ_ON", Callback = function(v) cfg.On = v; if v then scan() else hideAll() end end })
    gItem:CreateToggle({
        Name = "只绘制密码",
        CurrentValue = false,
        Flag = "GZ_ONLYPASS",
        Callback = function(v)
            cfg.OnlyPass = v
            hideAll()
            if cfg.On then scan() end
        end,
    })
    gItem:CreateSlider({ Name = "显示距离", Range = { 10, 3000 }, Increment = 50, CurrentValue = 800, Flag = "GZ_RANGE", Callback = function(v) cfg.MaxDist = v end })
    gItem:CreateDropdown({
        Name = "射线起点",
        Options = { "底部中间", "屏幕中间" },
        CurrentOption = "底部中间",
        AllowNone = false,
        Flag = "GZ_FROM",
        Callback = function(opt) cfg.From = type(opt) == "table" and opt[1] or opt end,
    })

    gItem:CreateToggle({ Name = "雪球堆", CurrentValue = false, Flag = "GZ_SNOWPILE",
        Callback = function(v) cfg.SnowPile = v; hideAll(); if cfg.On or anySpecial() then scan() end end })
    gItem:CreateToggle({ Name = "雪球", CurrentValue = false, Flag = "GZ_SNOWTOOL",
        Callback = function(v) cfg.SnowTool = v; hideAll(); if cfg.On or anySpecial() then scan() end end })

    gItem:CreateToggle({ Name = "礼物盒显示", CurrentValue = false, Flag = "GZ_PRESENT",
        Callback = function(v) cfg.Present = v; hideAll(); if cfg.On or anySpecial() or cfg.Present then scan() end end })

    local gElf = tankeTab:AddRightGroupbox({ Name = "精灵显示", Icon = "map-pin" })
    gElf:CreateToggle({ Name = "显示精灵", CurrentValue = false, Flag = "GZ_COORD",
        Callback = function(v) cfg.Coords = v; if not v then pcall(clearCoordBeacons) else pcall(updateCoordBeacons) end end })

    if UIS then
        UIS.InputBegan:Connect(function(input, gp)
            if gp then return end
            if input.KeyCode == Enum.KeyCode.F then
                cfg.On = not cfg.On
                pcall(function() gzOnToggle:Set(cfg.On) end)
                if cfg.On then pcall(scan) else pcall(hideAll) end
            end
        end)
    end

    pcall(function()
        local DCFG = { Color = false, Text = false, Fill = 0.5, MaxDist = 1000, Refresh = 1.5 }

        local doorStore = {}
        local GRACE = 6

        local codeLock = getgenv().XXOO_CODE_LOCK
        if type(codeLock) ~= "table" then codeLock = {} end
        getgenv().XXOO_CODE_LOCK = codeLock

        pcall(function()
            for _, d in ipairs(workspace:GetDescendants()) do
                if d:IsA("Highlight") and d.Name == "PDoorHL" then d:Destroy() end
            end
        end)

        local function doorId(name, pos)
            return tostring(name) .. "@"
                .. math.floor(pos.X / 8) .. "," .. math.floor(pos.Y / 8) .. "," .. math.floor(pos.Z / 8)
        end

        local function topModelOf(d)
            if d:IsA("Model") then return d end
            local m = d:FindFirstAncestorOfClass("Model")
            if m then

                local ok, sz = pcall(function() return m:GetExtentsSize() end)
                if ok and sz and (sz.X > 60 or sz.Y > 60 or sz.Z > 60) then
                    return d
                end
                return m
            end
            return d
        end

        local DOOR_CN = {
            ["Seed Vault"] = "种子金库", ["Cola Lab"] = "可乐实验室", ["Sector A"] = "A区",
            ["Sector B"] = "B区", ["Sector C"] = "C区", ["Book Lab"] = "图书实验室",
            ["Cake Lab"] = "蛋糕实验室", ["Rose Lab"] = "玫瑰实验室", ["Armory"] = "军械库",
            ["Cryo Archive"] = "冷冻档案库", ["Containment"] = "收容室", ["Reservation"] = "保护区",
            ["Teleport Crystal Lab"] = "传送水晶实验室", ["Disintegrator Lab"] = "分解实验室",
            ["Skywatch"] = "瞭望台", ["Power Lab"] = "电力实验室", ["Generator"] = "发电机房",
            ["Super Virus Lab"] = "超级病毒实验室", ["Virus Lab"] = "病毒实验室",
            ["Still One Lab"] = "静一实验室", ["Faceless Man Lab"] = "无面人实验室",
            ["Faceless Dimension"] = "无面维度", ["Reserve Vault"] = "储备金库",
        }
        local WORD_CN = {
            ["Reservation"] = "保护区", ["Containment"] = "收容室", ["Disintegrator"] = "分解",
            ["Teleport"] = "传送", ["Generator"] = "发电机", ["Faceless"] = "无面",
            ["Archive"] = "档案库", ["Armory"] = "军械库", ["Reserve"] = "储备",
            ["Crystal"] = "水晶", ["Skywatch"] = "瞭望台", ["Security"] = "安保",
            ["Laboratory"] = "实验室", ["Vault"] = "金库", ["Sector"] = "区",
            ["Virus"] = "病毒", ["Super"] = "超级", ["Still"] = "静", ["One"] = "一",
            ["Man"] = "人", ["Lab"] = "实验室", ["Cryo"] = "冷冻", ["Power"] = "电力",
            ["Seed"] = "种子", ["Cola"] = "可乐", ["Book"] = "图书", ["Cake"] = "蛋糕",
            ["Rose"] = "玫瑰", ["Control"] = "控制室", ["Storage"] = "仓库",
            ["Research"] = "研究", ["Weapon"] = "武器", ["Medical"] = "医疗",
            ["Server"] = "服务器", ["Data"] = "数据", ["Reactor"] = "反应堆",
            ["Nuclear"] = "核", ["Chemical"] = "化学", ["Bio"] = "生物", ["Laser"] = "激光",
            ["Robot"] = "机器人", ["Hydro"] = "水力", ["Electric"] = "电力", ["Gas"] = "气体",
            ["Water"] = "水", ["Waste"] = "废料", ["Observation"] = "观察",
            ["Simulation"] = "模拟", ["Dimension"] = "维度", ["Portal"] = "传送门",
            ["Gravity"] = "重力", ["Quantum"] = "量子", ["Cloning"] = "克隆",
            ["Alien"] = "外星", ["Mutation"] = "变异", ["Toxic"] = "毒素",
            ["Acid"] = "酸", ["Tower"] = "塔", ["Gate"] = "大门", ["Door"] = "门",
            ["Room"] = "室", ["Hall"] = "厅", ["Depot"] = "仓库", ["Factory"] = "工厂",
            ["Mystery"] = "神秘", ["Gold"] = "黄金", ["Silver"] = "白银", ["Diamond"] = "钻石",
            ["Emerald"] = "翡翠", ["Ruby"] = "红玉", ["Plasma"] = "等离子", ["Plutonium"] = "钚",
            ["Uranium"] = "铀", ["Antimatter"] = "反物质", ["Dark"] = "黑暗", ["Light"] = "光",
            ["Energy"] = "能量", ["Time"] = "时间", ["Space"] = "太空", ["Machine"] = "机器",
            ["Mind"] = "心灵", ["Dream"] = "梦", ["Star"] = "星", ["Moon"] = "月",
            ["Sun"] = "日", ["Neon"] = "霓虹", ["Alpha"] = "阿尔法", ["Beta"] = "贝塔",
            ["Gamma"] = "伽马", ["Delta"] = "德尔塔",
        }

        local WORD_KEYS = {}
        for en in pairs(WORD_CN) do WORD_KEYS[#WORD_KEYS + 1] = en end
        table.sort(WORD_KEYS, function(a, b) return #a > #b end)
        local function cnName(name)
            local s = tostring(name)
            if DOOR_CN[s] then return DOOR_CN[s] end
            local out = s
            for _, en in ipairs(WORD_KEYS) do out = out:gsub(en, WORD_CN[en]) end
            out = out:gsub("%s+", "")
            if out:match("[%a]") then

                return s
            end
            return out
        end

        local function parseCodes()
            local out = {}
            local raw = LP:GetAttribute("bunkerCodes")
            if typeof(raw) == "string" then
                for part in string.gmatch(raw, "[^,]+") do
                    local name, val = string.match(part, "^%s*(.-)%s*:%s*(.-)%s*$")
                    if name and name ~= "" and val and val ~= "" then out[name] = val end
                end
            end
            local lf = workspace:FindFirstChild("Local")
            local gz = lf and lf:FindFirstChild("Gizmos")
            if gz then
                for _, m in ipairs(gz:GetChildren()) do
                    local note = m:FindFirstChild("CodeNote")
                    local sg = note and note:FindFirstChild("SurfaceGui")
                    local lbl = sg and sg:FindFirstChild("TextLabel")
                    if lbl and type(lbl.Text) == "string" then
                        local name, val = lbl.Text:match("^(.-)%s+CODE:%s*([%w%-_]+)")
                        if name and name ~= "" and out[name] == nil then out[name] = val end
                    end
                end
            end
            return out
        end

        local function scanDoors()
            local now = os.clock()
            local descendants = workspace:GetDescendants()
            for _, d in ipairs(descendants) do
                if d:IsA("Model") or d:IsA("BasePart") then
                    local name = d:GetAttribute("codeName")
                    if type(name) == "string" then
                        local target = topModelOf(d)
                        local part = d:IsA("BasePart") and d
                            or (target.PrimaryPart or target:FindFirstChildWhichIsA("BasePart", true))
                        local pos
                        if target:IsA("Model") then
                            local ok2, p = pcall(function() return target:GetPivot().Position end)
                            if ok2 then pos = p end
                        elseif target.Position then
                            pos = target.Position
                        end
                        pos = pos or (part and part.Position)
                        if pos then
                            local id = doorId(name, pos)
                            local rec = doorStore[id]
                            if not rec then rec = {}; doorStore[id] = rec end
                            rec.name = name
                            rec.pos = pos
                            rec.part = part
                            rec.model = target
                            rec.seen = now
                        end
                    end
                end
            end

            for id, rec in pairs(doorStore) do
                if now - (rec.seen or 0) > GRACE then
                    if rec.hl then pcall(function() rec.hl:Destroy() end) end
                    doorStore[id] = nil
                end
            end
        end

        local function ensureHL(rec, color)
            local h = rec.hl

            if h and h.Parent and h.Adornee == rec.model then
                h.FillColor = color
                return
            end
            if h then pcall(function() h:Destroy() end) end
            h = Instance.new("Highlight")
            h.Name = "PDoorHL"
            h.Adornee = rec.model
            h.FillColor = color
            h.FillTransparency = DCFG.Fill
            h.OutlineColor = Color3.fromRGB(255, 255, 255)
            h.OutlineTransparency = 0.2
            h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            h.Parent = rec.model
            rec.hl = h
        end

        local function clearHighlights()
            for _, rec in pairs(doorStore) do
                if rec.hl then pcall(function() rec.hl:Destroy() end); rec.hl = nil end
            end
        end

        local function anyHL()
            for _, rec in pairs(doorStore) do
                if rec.hl then return true end
            end
            return false
        end

        local pg = LP:FindFirstChild("PlayerGui") or LP:WaitForChild("PlayerGui")
        local tsg = pg:FindFirstChild("PDoorText")
        if tsg then tsg:Destroy() end
        tsg = Instance.new("ScreenGui")
        tsg.Name = "PDoorText"
        tsg.ResetOnSpawn = false
        tsg.IgnoreGuiInset = true
        tsg.DisplayOrder = 997
        local okh, hui = pcall(function() return gethui() end)
        tsg.Parent = (okh and hui) or pg
        local pool = {}
        local function slot(i)
            local s = pool[i]
            if s then return s end
            local lbl = Instance.new("TextLabel")
            lbl.AnchorPoint = Vector2.new(0.5, 1)
            lbl.BackgroundTransparency = 1
            lbl.Font = Enum.Font.GothamBold
            lbl.TextSize = 14
            lbl.TextColor3 = Color3.new(1, 1, 1)
            lbl.TextStrokeColor3 = Color3.new(0, 0, 0)
            lbl.TextStrokeTransparency = 0.2
            lbl.TextWrapped = false
            lbl.Visible = false
            lbl.Parent = tsg
            s = { lb = lbl }
            pool[i] = s
            return s
        end
        local function hideText()
            for i = 1, #pool do pool[i].lb.Visible = false end
        end

        local function render()
            if not (DCFG.Color or DCFG.Text) then
                if anyHL() then clearHighlights() end
                hideText()
                return
            end
            local codes = parseCodes()

            for k, v in pairs(codes) do
                if type(v) == "string" and v ~= "" then codeLock[k] = v end
            end
            local cam = workspace.CurrentCamera
            local now = os.clock()

            if DCFG.Color then
                for _, rec in pairs(doorStore) do
                    local alive = rec.model and rec.model.Parent
                        and (now - (rec.seen or 0) <= GRACE)
                    if alive then
                        local code = codeLock[rec.name]
                        ensureHL(rec, code and Color3.fromRGB(70, 255, 120) or Color3.fromRGB(255, 120, 80))
                    end

                end
            else
                if anyHL() then clearHighlights() end
            end

            if DCFG.Text and cam then
                local camPos = cam.CFrame.Position
                local arr = {}
                for _, rec in pairs(doorStore) do
                    if rec.pos and (now - (rec.seen or 0) <= GRACE) then
                        local d = (rec.pos - camPos).Magnitude
                        if d <= DCFG.MaxDist then
                            local sp = cam:WorldToViewportPoint(rec.pos)
                            if sp.Z > 0 then arr[#arr + 1] = { rec = rec, sx = sp.X, sy = sp.Y, d = d } end
                        end
                    end
                end
                table.sort(arr, function(a, b) return a.d < b.d end)
                local cap = math.min(#arr, 60)
                for i = 1, cap do
                    local s = slot(i)
                    local e = arr[i]
                    local code = codeLock[e.rec.name]
                    s.lb.Text = code and (cnName(e.rec.name) .. "  密码:" .. code) or (cnName(e.rec.name) .. "  未获得")
                    s.lb.TextColor3 = code and Color3.fromRGB(120, 255, 150) or Color3.fromRGB(210, 210, 220)
                    s.lb.Position = UDim2.fromOffset(math.floor(e.sx), math.floor(e.sy - 10))
                    s.lb.Visible = true
                end
                for i = cap + 1, #pool do pool[i].lb.Visible = false end
            else
                hideText()
            end
        end

        task.spawn(function()
            while true do
                task.wait(DCFG.Refresh)
                if DCFG.Color or DCFG.Text then pcall(scanDoors) end
            end
        end)
        RunService.RenderStepped:Connect(function()
            if DCFG.Color or DCFG.Text or anyHL() then pcall(render) end
        end)

        gItem:CreateToggle({ Name = "建筑内透上色(无文字)", CurrentValue = false, Flag = "PDOOR_COLOR", Callback = function(v)
            DCFG.Color = v
            if v then pcall(scanDoors) else clearHighlights() end
        end })
        gItem:CreateToggle({ Name = "门名密码文字", CurrentValue = false, Flag = "PDOOR_TEXT", Callback = function(v)
            DCFG.Text = v
            if v then pcall(scanDoors) else hideText() end
        end })
        gItem:CreateSlider({ Name = "上色填充透明", Range = { 0, 100 }, Increment = 5, CurrentValue = 50, Flag = "PDOOR_FILL", Callback = function(v)
            DCFG.Fill = v / 100
            for _, rec in pairs(doorStore) do
                if rec.hl then pcall(function() rec.hl.FillTransparency = DCFG.Fill end) end
            end
        end })
        gItem:CreateSlider({ Name = "密码门距离", Range = { 50, 2000 }, Increment = 50, CurrentValue = 1000, Flag = "PDOOR_RANGE", Callback = function(v) DCFG.MaxDist = v end })
    end)

    local DEL = { "BunkerButtonDoor", "BunkerVaultDoor", "BunkerDoor", "Light", "BunkerKeycardDoor" }
    local function delProps() return workspace:FindFirstChild("Props") end
    local function delOne(name)
        local p = delProps()
        if not p then N("删除", "没有 workspace.Props", 3) return false end
        local obj = p:FindFirstChild(name)
        if not obj then N("删除", "不存在 " .. name, 3) return false end
        obj:Destroy()
        N("删除", "已删除 " .. name, 2)
        return true
    end
    local gDel = tankeTab:AddRightGroupbox({ Name = "地堡删除", Icon = "trash-2" })
    for _, name in ipairs(DEL) do
        gDel:CreateButton({ Name = "删除 " .. name, Callback = function() delOne(name) end })
    end
end)
if not okIP then
    pcall(function() Library:Notify({ Title = "物品ESP", Content = "加载报错: " .. tostring(errIP), Type = "Error", Duration = 12 }) end)
end

local okNV, errNV = pcall(function()
    local Lighting = game:GetService("Lighting")
    local NV = { On = false }
    local orig = nil

    local function remember()
        orig = {
            Ambient = Lighting.Ambient,
            OutdoorAmbient = Lighting.OutdoorAmbient,
            Brightness = Lighting.Brightness,
            FogEnd = Lighting.FogEnd,
            GlobalShadows = Lighting.GlobalShadows,
        }
    end

    local function restore()
        if not orig then return end
        pcall(function()
            Lighting.Ambient = orig.Ambient
            Lighting.OutdoorAmbient = orig.OutdoorAmbient
            Lighting.Brightness = orig.Brightness
            Lighting.FogEnd = orig.FogEnd
            Lighting.GlobalShadows = orig.GlobalShadows
        end)
        orig = nil
    end

    RunService.RenderStepped:Connect(function()
        if not NV.On then return end
        if not orig then remember() end
        Lighting.Ambient = Color3.fromRGB(255, 255, 255)
        Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
        Lighting.Brightness = 3
        Lighting.FogEnd = 1000000
        Lighting.GlobalShadows = false
    end)

    local gNV = tankeTab:AddLeftGroupbox({ Name = "夜视", Icon = "sun" })
    gNV:CreateToggle({
        Name = "强制夜视",
        CurrentValue = false,
        Flag = "NV_ON",
        Callback = function(v)
            NV.On = v
            if v then
                if not orig then remember() end
                N("夜视", "已开启,")
            else
                restore()
                N("夜视", "已关闭")
            end
        end,
    })
end)
if not okNV then
    pcall(function() Library:Notify({ Title = "夜视", Content = "加载报错: " .. tostring(errNV), Type = "Error", Duration = 8 }) end)
end

SettingsTab:CreateConfigManager({ Name = "配置管理", Side = "Left" })
SettingsTab:CreateThemeManager({ Name = "主题管理", Side = "Right" })

Window:LoadAutoload()
Library:Notify({ Title = SCRIPT_NAME, Content = "加载完成 "..SCRIPT_VERSION, Type = "Success", Duration = 5 })

task.spawn(function()
    local TransMap = {

        ["Search"] = "搜索",
        ["Home"] = "主页",
        ["Players"] = "在线人数",
        ["Session"] = "会话时长",
        ["Rejoin"] = "重新加入",
        ["Hop"] = "切换服务器",
        ["Lowest"] = "最低延迟",
        ["Job ID"] = "服务器ID",
        ["Place"] = "地点ID",
        ["LINKS"] = "相关链接",
        ["Community"] = "社区/交流群",
        ["Website"] = "官方网站",
        ["Feature list"] = "功能列表",
        ["features"] = "个功能",
        ["more"] = "更多",
        ["Set"] = "设置",

        ["no configs yet"] = "暂无配置",
        ["Config Name:"] = "配置名称：",
        ["Type config name here..."] = "在此输入配置名称...",
        ["Save"] = "保存",
        ["Load"] = "加载",
        ["Delete"] = "删除",
        ["Refresh"] = "刷新",
        ["Auto Load Config"] = "自动加载配置",
        ["Loads the selected config on launch"] = "启动时加载选中的配置",
        ["Rename"] = "重命名",
        ["Reset"] = "重置",
        ["Autoload mode"] = "自动加载模式",
        ["All accounts"] = "所有账号",
        ["This account"] = "当前账号",
        ["share"] = "分享",
        ["Copy code"] = "复制代码",
        ["paste a config code..."] = "粘贴配置代码...",
        ["Import code"] = "导入代码",

        ["Preset"] = "预设",
        ["theme name"] = "主题名称",
        ["Create"] = "创建",
        ["Theme"] = "主题",
        ["no themes"] = "暂无主题",
        ["Set Default"] = "设为默认",
        ["Default theme: none"] = "默认主题：无",
        ["Accent"] = "强调色",
        ["Background"] = "背景色",
        ["Surface"] = "表面色",
        ["Text"] = "文本",
        ["Muted text"] = "暗色文本",

        ["Rose"] = "玫瑰",
        ["Midnight"] = "午夜",
        ["Crimson"] = "绯红",
        ["Sunset"] = "日落",
        ["Amber"] = "琥珀",
        ["Gold"] = "黄金",
        ["Cyber"] = "赛博",
        ["Toxic"] = "剧毒",
        ["Christmas"] = "圣诞",
        ["Valentine"] = "情人节",
        ["Lunar"] = "新春",
        ["Tropical"] = "热带",
        ["Dracula"] = "吸血鬼",
        ["Coffee"] = "咖啡",
        ["Aurora"] = "极光",
        ["Ocean"] = "海洋",
        ["Frost"] = "冰霜",
        ["Abyss"] = "深渊",
        ["Mono"] = "单色",
        ["Halloween"] = "万圣节",

        ["Menu"] = "菜单",
        ["Dim"] = "暗化",
        ["Transparent"] = "透明",
        ["Adaptive Size"] = "自适应大小",
        ["UI Scale"] = "界面缩放",
        ["Density"] = "密度",
        ["Default"] = "默认",
        ["Corner Radius"] = "圆角半径",
        ["None"] = "无",
        ["image id or url"] = "图片链接或ID",
        ["Background Opacity"] = "背景不透明度",
        ["Minimize UI on Start"] = "启动时最小化界面",

        ["Weather"] = "天气",
        ["Weather Mode"] = "天气模式",
        ["Screen"] = "屏幕",
        ["Show"] = "显示",
        ["Rain"] = "雨",
        ["Snow"] = "雪",
        ["Hell Fire"] = "地狱火",
        ["Sakura"] = "樱花",
        ["Fireflies"] = "萤火虫",
        ["Matrix"] = "黑客帝国",

        ["Drag Style"] = "拖拽样式",
        ["Outline"] = "轮廓",
        ["Brackets"] = "括号",
        ["Ghost"] = "幽灵",
        ["Frame"] = "边框",
        ["Off"] = "关闭",

        ["Dynamic Island"] = "灵动岛",
        ["Show on Hover"] = "悬停显示",
        ["Always Show"] = "始终显示",
        ["Compact"] = "紧凑",
        ["Comfortable"] = "舒适"
    }

    local function TranslateObj(obj)
        if not (obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox")) then return end

        local function apply()
            local t = obj.Text
            if not t or t == "" then return end

            if TransMap[t] then
                obj.Text = TransMap[t]
                return
            end

            if t:match("^Search %d+ options$") then
                obj.Text = string.gsub(t, "Search", "搜索"):gsub("options", "个选项")
                return
            end

            if t:match("^%d+ saved") then
                obj.Text = string.gsub(t, "saved", "已保存")
                obj.Text = string.gsub(obj.Text, "loaded: none", "已加载: 无")
                obj.Text = string.gsub(obj.Text, "auto: none", "自动: 无")
                obj.Text = string.gsub(obj.Text, "auto: hone", "自动: 无")
                return
            end

            if t:match("Delta") and t:match("executor is supported") then
                obj.Text = "Delta 执行器已完全兼容。"
                return
            end
        end

        apply()

        obj:GetPropertyChangedSignal("Text"):Connect(apply)
    end

    local function HookGui(gui)
        if not gui then return end
        for _, obj in ipairs(gui:GetDescendants()) do
            TranslateObj(obj)
        end
        gui.DescendantAdded:Connect(TranslateObj)
    end

    local CoreGui = game:GetService("CoreGui")
    local PlayerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

    HookGui(CoreGui)
    HookGui(PlayerGui)

    local ok, gethui = pcall(function() return gethui() end)
    if ok and gethui then
        HookGui(gethui())
    end
end)
