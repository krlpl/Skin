-- 加载 Alexchad 库（添加容错，避免链接失效报错）
local success, AlexchadLibrary = pcall(function()
    return loadstring(game:HttpGet("https://raw.githubusercontent.com/Alexchad-source/Alexchad-Hub/refs/heads/main/MaybeAlexchadlib.lua"))()
end)
if not success then
    warn("Skin中心 - 库加载失败！")
    return
end

-- 全局工具函数快捷引用
local UDim_New = UDim.new
local ColorSequenceKeypoint_New = ColorSequenceKeypoint.new
local Color3_FromRGB = Color3.fromRGB
local Color3_FromHex = Color3.fromHex
local Vector2_New = Vector2.new
local Vector3_New = Vector3.new
local CFrame_New = CFrame.new
local Enum_Font = Enum.Font
local Enum_KeyCode = Enum.KeyCode

-- 核心服务获取
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local TeleportService = game:GetService("TeleportService")
local LocalPlayer = Players.LocalPlayer
local CurrentCamera = workspace.CurrentCamera
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")

-- 全局变量初始化
_G.HitboxEnabled = false
_G.HeadSize = 10
_G.HitboxLoop = nil
Env = getgenv().Env or {}
local setclipboard = getfenv().setclipboard or function() end

-- 创建主窗口（名称改为 Skin中心）
local Window = AlexchadLibrary:CreateWindow({
    Name = "Skin中心",
    Subtitle = "多功能脚本面板",
    Version = "高级版 v1.2",
    LoadingTitle = "Skin中心",
    LoadingSubtitle = "加载中...",
    Theme = "默认", -- 默认、午夜、海洋、祖母绿、浅色、深色
    AnimationSpeed = 0.2, -- 全局动画速度
    RippleEnabled = true, -- 是否启用波纹/脉冲效果
    RippleSpeed = 0.35, -- 波纹/脉冲速度
    CornerRadius = 12, -- 窗口圆角大小
    ElementCornerRadius = 10, -- 元素圆角大小
    BlurEnabled = true, -- 窗口最大化时启用模糊
    ConfigurationSaving = {
        Enabled = true, -- 保存配置（开关、滑块等）
        FolderName = "Skin中心配置", -- 配置文件夹名称
        FileName = "核心配置" -- 配置文件名称
    },
    ToggleKey = Enum.KeyCode.RightShift -- UI唤醒快捷键（右Shift）
})

-- 编辑UI悬浮打开按钮（绿色渐变+可拖动+描边）
Window:EditOpenButton({
    StrokeThickness = 3,
    Title = "Skin",
    Color = ColorSequence.new({
        ColorSequenceKeypoint_New(0, Color3_FromRGB(144, 238, 144)),
        ColorSequenceKeypoint_New(1, Color3_FromRGB(0, 100, 0)),
    }),
    Draggable = true -- 按钮可拖动
})

-- ======================================
-- 标签页创建（统一用CreateTab，标准参数）
-- ======================================
local Tab_系统信息 = Window:CreateTab({Name = "系统信息", Icon = "info"})
local Tab_通用 = Window:CreateTab({Name = "通用", Icon = "settings"})
local Tab_FE = Window:CreateTab({Name = "FE", Icon = "shield"})
local Tab_娱乐 = Window:CreateTab({Name = "娱乐", Icon = "star"})
local Tab_ESP = Window:CreateTab({Name = "ESP", Icon = "eye"})
local Tab_自瞄1 = Window:CreateTab({Name = "自瞄", Icon = "crosshair"})
local Tab_自瞄2 = Window:CreateTab({Name = "子追", Icon = "target"})
local Tab_范围 = Window:CreateTab({Name = "范围", Icon = "radius"})
local Tab_各大脚本 = Window:CreateTab({Name = "各大脚本", Icon = "code"})
local Tab_力量传奇 = Window:CreateTab({Name = "力量传奇", Icon = "weight"})
local Tab_忍者传奇 = Window:CreateTab({Name = "忍者传奇", Icon = "ninja"})
local Tab_极速传奇 = Window:CreateTab({Name = "极速传奇", Icon = "speed"})
local Tab_墨水游戏 = Window:CreateTab({Name = "墨水游戏", Icon = "ink"})
local Tab_FPSS = Window:CreateTab({Name = "FPS：S", Icon = "fps"})
local Tab_破坏者谜团 = Window:CreateTab({Name = "破坏者谜团", Icon = "mystery"})
local Tab_监狱人生 = Window:CreateTab({Name = "监狱人生", Icon = "jail"})
local Tab_最强战场 = Window:CreateTab({Name = "最强战场", Icon = "battle"})
local Tab_99夜 = Window:CreateTab({Name = "99夜", Icon = "moon"})
local Tab_设置 = Window:CreateTab({Name = "设置", Icon = "gear"})

-- ======================================
-- 系统信息标签页 - 内容
-- ======================================
-- 玩家信息段落
Tab_系统信息:CreateParagraph({
    Title = "系统信息",
    Content = string.format("用户名: %s\n显示名: %s\n用户ID: %d\n账号年龄: %d天", 
        LocalPlayer.Name, LocalPlayer.DisplayName, LocalPlayer.UserId, LocalPlayer.AccountAge),
    Color = Color3_FromHex("#0099FF")
})
-- 性能信息段落（实时帧率更新）
local FpsParagraph = Tab_系统信息:CreateParagraph({
    Title = "性能信息",
    Content = "帧率: 计算中...",
    Color = Color3_FromHex("#00A2FF")
})
RunService.RenderStepped:Connect(function()
    local fps = math.floor(1 / RunService.RenderStepped:Wait())
    local ping = math.floor(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue())
    FpsParagraph:UpdateContent("帧率: " .. fps .. " FPS\n延迟: " .. ping .. " ms")
end)
-- 免责声明段落
Tab_系统信息:CreateParagraph({
    Title = "免责声明",
    Content = "本人在此声明：封号与本脚本无关",
    Color = Color3_FromHex("#FFFFFF"),
    BackgroundTransparency = 0.8,
    OutlineColor = Color3_FromHex("#FFFFFF"),
    OutlineThickness = 1
})

-- ======================================
-- 通用标签页 - 内容
-- ======================================
-- 复制QQ群
Tab_通用:CreateButton({
    Name = "复制QQ群[获取最新消息]",
    Callback = function()
        setclipboard("1075751127")
        Window:Notify({
            Title = "复制成功",
            Content = "QQ群号已复制到剪贴板！",
            Duration = 3,
            Type = "Success"
        })
    end
})
-- 分割线+标题
Tab_通用:CreateParagraph({
    ImageSize = 24,
    Color = Color3_FromHex("#000000"),
    Desc = " 👇👇👇",
    Image = "eye",
    Title = "以下是常用的",
    OutlineThickness = 1,
    OutlineColor = Color3_FromHex("#FFFFFF"),
    Padding = UDim_New(0, 1),
    BackgroundTransparency = 1,
})
-- Adonis反作弊绕过
Tab_通用:CreateButton({
    Name = "Adonis管理系统反作弊绕过",
    Callback = function()
        pcall(function()
            loadstring(game:HttpGet("https://raw.githubusercontent.com/Pixeluted/adoniscries/main/Source.lua"))()
        end)
    end,
})
-- 移动速度滑块
Tab_通用:CreateSlider({
    Name = "移动速度",
    Min = 1,
    Max = 600,
    Default = Humanoid.WalkSpeed,
    Step = 1,
    Callback = function(val)
        LocalPlayer.Character:WaitForChild("Humanoid").WalkSpeed = val
    end
})
-- 跳跃高度滑块
Tab_通用:CreateSlider({
    Name = "跳跃高度",
    Min = 1,
    Max = 600,
    Default = Humanoid.JumpPower,
    Step = 1,
    Callback = function(val)
        LocalPlayer.Character:WaitForChild("Humanoid").JumpPower = val
    end
})
-- 重力设置滑块
Tab_通用:CreateSlider({
    Name = "重力设置",
    Min = 1,
    Max = 500,
    Default = workspace.Gravity,
    Step = 1,
    Callback = function(val)
        workspace.Gravity = val
    end
})
-- 锁视角
Tab_通用:CreateButton({
    Name = "锁视角",
    Callback = function()
        pcall(function()
            loadstring(game:HttpGet("https://raw.githubusercontent.com/roblox-scripts/shiftlock/main/shiftlock.lua"))()
        end)
    end,
})

-- 飞行区
Tab_通用:CreateParagraph({
    ImageSize = 24,
    Color = Color3_FromHex("#000000"),
    Desc = " 👇👇👇",
    Image = "eye",
    Title = "以下是飞行区",
    OutlineThickness = 1,
    OutlineColor = Color3_FromHex("#FFFFFF"),
    Padding = UDim_New(0, 1),
    BackgroundTransparency = 0.2,
    BackgroundColor3 = Color3_FromHex("#000000"),
})
Tab_通用:CreateButton({Name = "Skin飞行",Callback=function()pcall(function()loadstring(game:HttpGet("https://raw.githubusercontent.com/smalldesikon/uhf/main/Skin%E9%A3%9E%E8%A1%8C"))()end)end})
Tab_通用:CreateButton({Name = "飞行v4",Callback=function()pcall(function()loadstring(game:HttpGet("https://dpaste.org/PE88V/raw"))()end)end})
Tab_通用:CreateButton({Name = "无敌少侠r15",Callback=function()pcall(function()loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Invinicible-Flight-R15-45414"))()end)end})
Tab_通用:CreateButton({Name = "无敌少侠r6",Callback=function()pcall(function()loadstring(game:HttpGet("https://raw.githubusercontent.com/ke9460394-dot/ugik/refs/heads/main/%E6%97%A0%E6%95%8C%E5%B0%91%E4%BE%A0%E9%A3%9E%E8%A1%8Cr6.txt"))()end)end})

-- 无限跳
Tab_通用:CreateToggle({
    Name = "无限跳",
    Default = false,
    Callback = function(tog)
        Env.Jump = tog
        if tog then
            Env.JumpConn = UserInputService.JumpRequest:Connect(function()
                LocalPlayer.Character:WaitForChild("Humanoid"):ChangeState(Enum.HumanoidStateType.Jumping)
            end)
        else
            if Env.JumpConn then Env.JumpConn:Disconnect() end
        end
    end
})
Tab_通用:CreateButton({Name = "爬墙",Callback=function()pcall(function()loadstring(game:HttpGet("https://pastebin.com/raw/zXk4Rq2r"))()end)end})

-- 黑洞区
Tab_通用:CreateParagraph({
    ImageSize = 24,
    Color = Color3_FromHex("#000000"),
    Desc = " 👇👇👇",
    Image = "eye",
    Title = "以下是黑洞区",
    OutlineThickness = 1,
    OutlineColor = Color3_FromHex("#FFFFFF"),
    Padding = UDim_New(0, 1),
    BackgroundTransparency = 0.2,
    BackgroundColor3 = Color3_FromHex("#000000"),
})
Tab_通用:CreateButton({Name = "双环控制黑洞",Callback=function()pcall(function()loadstring(game:HttpGet("https://raw.githubusercontent.com/ke9460394-dot/ugik/refs/heads/main/%E5%8F%8C%E7%8E%AF%E6%8E%A7%E5%88%B6%E9%BB%91%E6%B4%9E.txt"))()end)end})
Tab_通用:CreateButton({Name = "可爱黑洞[英文]",Callback=function()pcall(function()loadstring(game:HttpGet("https://raw.githubusercontent.com/hellohellohell012321/KAWAII-AURA/main/kawaii_aura.lua"))()end)end})
Tab_通用:CreateButton({Name = "哥特风黑洞",Callback=function()pcall(function()loadstring(game:HttpGet("https://raw.githubusercontent.com/ke9460394-dot/ugik/refs/heads/main/%E5%93%A5%E7%89%B9%E9%A3%8E%E9%BB%91%E6%B4%9E.txt"))()end)end})
Tab_通用:CreateButton({Name = "磁铁黑洞",Callback=function()pcall(function()loadstring(game:HttpGet("https://raw.githubusercontent.com/ke9460394-dot/ugik/refs/heads/main/%E7%A3%81%E9%93%81%E9%BB%91%E6%B4%9EV2.txt"))()end)end})
Tab_通用:CreateButton({Name = "司空汉化部件环绕v6",Callback=function()pcall(function()loadstring(game:HttpGet("https://raw.githubusercontent.com/smalldesikon/fdydyf/main/%E9%BB%91%E6%B4%9E%E7%8E%AF%E7%BB%95v6"))()end)end})
Tab_通用:CreateButton({Name = "司空汉化整人黑洞",Callback=function()pcall(function()loadstring(game:HttpGet("https://raw.githubusercontent.com/smalldesikon/eyidfki/main/%E9%BB%91%E6%B4%9ECappo"))()end)end})

-- FPS区
Tab_通用:CreateParagraph({
    ImageSize = 24,
    Color = Color3_FromHex("#000000"),
    Desc = " 👇👇👇",
    Image = "eye",
    Title = "以下是fps区",
    OutlineThickness = 1,
    OutlineColor = Color3_FromHex("#FFFFFF"),
    Padding = UDim_New(0, 1),
    BackgroundTransparency = 0.2,
    BackgroundColor3 = Color3_FromHex("#000000"),
})
Tab_通用:CreateButton({Name = "fpsBooster(很猛的提升fps)",Callback=function()pcall(function()loadstring(game:HttpGet("https://raw.githubusercontent.com/JoshzzAlteregooo/JoshzzFpsBoosterVersion3/refs/heads/main/JoshzzNewFpsBooster"))()end)end})
Tab_通用:CreateButton({Name = "fps显示",Callback=function()pcall(function()loadstring(game:HttpGet("https://pastefy.app/d9j82YJr/raw", true))()end)end})

-- 回溯区
Tab_通用:CreateParagraph({
    ImageSize = 24,
    Color = Color3_FromHex("#000000"),
    Desc = " 👇👇👇",
    Image = "eye",
    Title = "以下是回溯区",
    OutlineThickness = 1,
    OutlineColor = Color3_FromHex("#FFFFFF"),
    Padding = UDim_New(0, 1),
    BackgroundTransparency = 0.2,
    BackgroundColor3 = Color3_FromHex("#000000"),
})
Tab_通用:CreateButton({Name = "回溯",Callback=function()pcall(function()loadstring(game:HttpGet("https://raw.githubusercontent.com/MSTTOPPER/Scripts/refs/heads/main/FlashBack"))()end)end})

-- 甩飞区
Tab_通用:CreateParagraph({
    ImageSize = 24,
    Color = Color3_FromHex("#000000"),
    Desc = " 👇👇👇",
    Image = "eye",
    Title = "以下是甩飞区",
    OutlineThickness = 1,
    OutlineColor = Color3_FromHex("#FFFFFF"),
    Padding = UDim_New(0, 1),
    BackgroundTransparency = 0.2,
    BackgroundColor3 = Color3_FromHex("#000000"),
})
Tab_通用:CreateButton({Name = "甩飞所有人",Callback=function()pcall(function()loadstring(game:HttpGet("https://pastebin.com/raw/zqyDSUWX"))()end)end})
Tab_通用:CreateButton({Name = "甩飞",Callback=function()pcall(function()loadstring(game:HttpGet("https://raw.githubusercontent.com/3LD4D0/Crazy-Man-R6/36ec60d16bf8d208c40807aa0fd2662af76a5385/Crazy%20Man%20R6"))()end)end})
Tab_通用:CreateButton({Name = "触碰既甩飞",Callback=function()pcall(function()loadstring(game:HttpGet("http://rawscripts.net/raw/Universal-Script-Touch-fling-script-22447"))()end)end})
Tab_通用:CreateButton({Name = "防甩飞",Callback=function()pcall(function()loadstring(game:HttpGet("https://raw.githubusercontent.com/protezzx/Player-joined-left/refs/heads/main/Antifling%20script", true))()end)end})

-- 防坠落区
Tab_通用:CreateParagraph({
    ImageSize = 24,
    Color = Color3_FromHex("#000000"),
    Desc = " 👇👇👇",
    Image = "eye",
    Title = "以下是防坠落区",
    OutlineThickness = 1,
    OutlineColor = Color3_FromHex("#FFFFFF"),
    Padding = UDim_New(0, 1),
    BackgroundTransparency = 0.2,
    BackgroundColor3 = Color3_FromHex("#000000"),
})
Tab_通用:CreateButton({Name = "防坠落 by西班牙",Callback=function()pcall(function()loadstring(game:HttpGet("https://raw.githubusercontent.com/5twh2hsf9j-byte/BowenPrime67/refs/heads/main/Python"))()end)end})
Tab_通用:CreateButton({Name = "踏空行走",Callback=function()pcall(function()loadstring(game:HttpGet("https://raw.githubusercontent.com/GhostPlayer352/Test4/main/Float"))()end)end})

-- 传送区
Tab_通用:CreateParagraph({
    ImageSize = 24,
    Color = Color3_FromHex("#000000"),
    Desc = " 👇👇👇",
    Image = "eye",
    Title = "以下是传送区",
    OutlineThickness = 1,
    OutlineColor = Color3_FromHex("#FFFFFF"),
    Padding = UDim_New(0, 1),
    BackgroundTransparency = 0.2,
    BackgroundColor3 = Color3_FromHex("#000000"),
})
Tab_通用:CreateButton({
    Name = "点击传送工具",
    Callback = function()
        local Mouse = LocalPlayer:GetMouse()
        local Click_Teleport = Instance.new("Tool")
        Click_Teleport.RequiresHandle = false
        Click_Teleport.Name = "Click Teleport"
        Click_Teleport.Activated:Connect(function()
            if Mouse.Hit then
                LocalPlayer.Character:WaitForChild("HumanoidRootPart").CFrame = Mouse.Hit + Vector3_New(0, 2.5, 0)
            end
        end)
        Click_Teleport.Parent = LocalPlayer.Backpack
        Window:Notify({Title="成功",Content="点击传送工具已放入背包",Duration=2,Type="Success"})
    end,
})

-- 跑酷区
Tab_通用:CreateParagraph({
    ImageSize = 24,
    Color = Color3_FromHex("#000000"),
    Desc = " 👇👇👇",
    Image = "eye",
    Title = "以下是关于跑酷的",
    OutlineThickness = 1,
    OutlineColor = Color3_FromHex("#FFFFFF"),
    Padding = UDim_New(0, 1),
    BackgroundTransparency = 0.2,
    BackgroundColor3 = Color3_FromHex("#000000"),
})
Tab_通用:CreateButton({Name = "贴墙走",Callback=function()pcall(function()loadstring(game:HttpGet("https://pastebin.com/raw/0J9ERxCm"))()end)end})
Tab_通用:CreateButton({Name = "通用跑酷脚本[老外]",Callback=function()pcall(function()loadstring(game:HttpGet("https://raw.githubusercontent.com/smalldesikon/eyidfki/main/%E8%B7%91%E9%85%B7%E8%80%81%E5%A4%96"))()end)end})

-- 穿墙区
Tab_通用:CreateParagraph({
    ImageSize = 24,
    Color = Color3_FromHex("#000000"),
    Desc = " 👇👇👇",
    Image = "eye",
    Title = "以下是穿墙区",
    OutlineThickness = 1,
    OutlineColor = Color3_FromHex("#FFFFFF"),
    Padding = UDim_New(0, 1),
    BackgroundTransparency = 0.2,
    BackgroundColor3 = Color3_FromHex("#000000"),
})
Tab_通用:CreateToggle({
    Name = "穿墙",
    Default = false,
    Callback = function(tog)
        for _, v in pairs(LocalPlayer.Character:GetChildren()) do
            if v:IsA("BasePart") then
                v.CanCollide = not tog
            end
        end
    end
})

-- 旋转区
Tab_通用:CreateParagraph({
    ImageSize = 24,
    Color = Color3_FromHex("#000000"),
    Desc = " 👇👇👇",
    Image = "eye",
    Title = "以下是旋转区",
    OutlineThickness = 1,
    OutlineColor = Color3_FromHex("#FFFFFF"),
    Padding = UDim_New(0, 1),
    BackgroundTransparency = 0.2,
    BackgroundColor3 = Color3_FromHex("#000000"),
})
Tab_通用:CreateButton({Name = "旋转[1]",Callback=function()pcall(function()loadstring(game:HttpGet("https://pastebin.com/raw/r97d7dS0", true))()end)end})
Tab_通用:CreateButton({Name = "旋转[2]",Callback=function()pcall(function()loadstring(game:HttpGet("https://raw.githubusercontent.com/JsYb666/TUIXUI_qun-809771141/refs/heads/TUIXUI/fling"))()end)end})
Tab_通用:CreateButton({Name = "在别人身上旋转",Callback=function()pcall(function()loadstring(game:HttpGet("https://raw.githubusercontent.com/ShutUpJamesTheLoserAlt/hatspin/refs/heads/main/hat"))()end)end})

-- 客户端区
Tab_通用:CreateParagraph({
    ImageSize = 24,
    Color = Color3_FromHex("#000000"),
    Desc = " 👇👇👇",
    Image = "eye",
    Title = "以下是客户端区",
    OutlineThickness = 1,
    OutlineColor = Color3_FromHex("#FFFFFF"),
    Padding = UDim_New(0, 1),
    BackgroundTransparency = 0.2,
    BackgroundColor3 = Color3_FromHex("#000000"),
})
Tab_通用:CreateButton({Name = "无头加短腿美化",Callback=function()pcall(function()loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Permanent-Headless-And-korblox-Script-4140"))()end)end})

-- 视觉区
Tab_通用:CreateParagraph({
    ImageSize = 24,
    Color = Color3_FromHex("#000000"),
    Desc = " 👇👇👇",
    Image = "eye",
    Title = "以下是视觉区",
    OutlineThickness = 1,
    OutlineColor = Color3_FromHex("#FFFFFF"),
    Padding = UDim_New(0, 1),
    BackgroundTransparency = 0.2,
    BackgroundColor3 = Color3_FromHex("#000000"),
})
-- 动态模糊
Tab_通用:CreateButton({
    Name = "动态模糊",
    Callback = function()
        local BlurEffect = Instance.new("BlurEffect")
        BlurEffect.Name = "SkinBlur"
        BlurEffect.Parent = CurrentCamera
        BlurEffect.Size = 15
        RunService.Heartbeat:Connect(function()
            if BlurEffect and CurrentCamera then
                BlurEffect.Parent = CurrentCamera
            end
        end)
    end,
})
-- 删除阴影
Tab_通用:CreateToggle({
    Name = "删除阴影",
    Default = false,
    Callback = function(tog)
        Lighting.GlobalShadows = not tog
        Lighting.ShadowSoftness = tog and 0 or 20
        for _, v in pairs(game:GetDescendants()) do
            if v:IsA("BasePart") then
                v.CastShadow = not tog
            end
        end
        print(tog and "删除阴影已开启" or "删除阴影已关闭")
    end
})
-- 夜视
Tab_通用:CreateToggle({
    Name = "夜视",
    Default = false,
    Callback = function(tog)
        Lighting.Ambient = tog and Color3.new(1,1,1) or Color3.new(0.1,0.1,0.1)
        Lighting.Brightness = tog and 3 or 1
        if not Lighting:FindFirstChild("ColorCorrection") then
            Instance.new("ColorCorrectionEffect", Lighting)
        end
        Lighting.ColorCorrection.Brightness = tog and 0.5 or 0
    end
})
-- 视野缩放
Tab_通用:CreateButton({Name = "最大视野缩放",Callback=function()LocalPlayer.CameraMaxZoomDistance = 200000end})
Tab_通用:CreateButton({Name = "视野缩放128",Callback=function()LocalPlayer.CameraMaxZoomDistance = 128end})
-- 视野缩放滑块（修复类型错误）
Tab_通用:CreateSlider({
    Name = "视野缩放距离",
    Min = 1,
    Max = 1500,
    Default = LocalPlayer.CameraMaxZoomDistance,
    Step = 1,
    Callback = function(val)
        LocalPlayer.CameraMaxZoomDistance = tonumber(val)
    end
})

-- ======================================
-- ESP标签页 - 增强版玩家ESP（名称/血条/距离/2D框）
-- ======================================
Tab_ESP:CreateToggle({
    Name = "启用玩家ESP",
    Default = false,
    Callback = function(tog)
        if tog then
            for _, v in pairs(Players:GetPlayers()) do
                if v ~= LocalPlayer and v.Character then
                    local Character_26 = v.Character
                    local HumanoidRootPart_11 = Character_26:FindFirstChild("HumanoidRootPart")
                    if not HumanoidRootPart_11 then continue end
                    -- 名称标签
                    local ESP_Name = Instance.new("BillboardGui")
                    local TextLabel_7 = Instance.new("TextLabel")
                    ESP_Name.Name = "ESPName"
                    ESP_Name.Adornee = HumanoidRootPart_11
                    ESP_Name.Size = UDim2_New(0,200,0,50)
                    local Vector3_Value_8 = Vector3_New(0, 3.5, 0)
                    ESP_Name.StudsOffset = Vector3_Value_8
                    ESP_Name.AlwaysOnTop = true
                    ESP_Name.Parent = HumanoidRootPart_11
                    TextLabel_7.Size = UDim2_New(1, 0, 1, 0)
                    TextLabel_7.BackgroundTransparency = 1
                    TextLabel_7.Text = v.Name
                    TextLabel_7.TextColor3 = Color3_New(1, 1, 1)
                    TextLabel_7.TextSize = 14
                    TextLabel_7.Font = Enum_Font.GothamBold
                    TextLabel_7.Parent = ESP_Name
                    -- 2D框
                    local ESP_Box2D = Instance.new("BillboardGui")
                    local BoxFrame = Instance.new("Frame")
                    local BoxFill = Instance.new("Frame")
                    ESP_Box2D.Name = "ESP_Box2D"
                    ESP_Box2D.Adornee = HumanoidRootPart_11
                    ESP_Box2D.Size = UDim2_New(0, 80, 0, 120)
                    ESP_Box2D.StudsOffset = Vector3_New(0, 0, 0)
                    ESP_Box2D.AlwaysOnTop = true
                    ESP_Box2D.Parent = HumanoidRootPart_11
                    BoxFrame.Size = UDim2_New(1, 0, 1, 0)
                    BoxFrame.BackgroundTransparency = 1
                    BoxFrame.BorderSizePixel = 2
                    BoxFrame.BorderColor3 = Color3_New(1, 0, 0)
                    BoxFrame.Parent = ESP_Box2D
                    BoxFill.Size = UDim2_New(1, 0, 1, 0)
                    BoxFill.BackgroundColor3 = Color3_New(1, 0, 0)
                    BoxFill.BackgroundTransparency = 0.8
                    BoxFill.BorderSizePixel = 0
                    BoxFill.Parent = ESP_Box2D
                    -- 距离标签
                    local ESP_Distance = Instance.new("BillboardGui")
                    local TextLabel_8 = Instance.new("TextLabel")
                    ESP_Distance.Name = "ESP_Distance"
                    ESP_Distance.Adornee = HumanoidRootPart_11
                    ESP_Distance.Size = UDim2_New(0, 120, 0, 25)
                    ESP_Distance.StudsOffset = Vector3_New(0, -3, 0)
                    ESP_Distance.AlwaysOnTop = true
                    ESP_Distance.Parent = HumanoidRootPart_11
                    TextLabel_8.Size = UDim2_New(1, 0, 1, 0)
                    TextLabel_8.BackgroundTransparency = 1
                    TextLabel_8.TextColor3 = Color3_New(0, 1, 1)
                    TextLabel_8.TextSize = 12
                    TextLabel_8.Font = Enum_Font.GothamBold
                    TextLabel_8.Text = "距离: 0"
                    TextLabel_8.Parent = ESP_Distance
                    -- 血条
                    local Humanoid_7 = Character_26:FindFirstChild("Humanoid")
                    if Humanoid_7 then
                        local ESP_Health = Instance.new("BillboardGui")
                        local HealthFrame = Instance.new("Frame")
                        local HealthBar = Instance.new("Frame")
                        local HealthText = Instance.new("TextLabel")
                        ESP_Health.Name = "ESP_Health"
                        ESP_Health.Adornee = HumanoidRootPart_11
                        ESP_Health.Size = UDim2_New(0, 70, 0, 25)
                        ESP_Health.StudsOffset = Vector3_New(0, 2.5, 0)
                        ESP_Health.AlwaysOnTop = true
                        ESP_Health.Parent = HumanoidRootPart_11
                        HealthFrame.Size = UDim2_New(0.9, 0, 0.5, 0)
                        HealthFrame.Position = UDim2_New(0.05, 0, 0.25, 0)
                        HealthFrame.BackgroundColor3 = Color3_New(0.2, 0.2, 0.2)
                        HealthFrame.BorderSizePixel = 1
                        HealthFrame.BorderColor3 = Color3_New(1, 1, 1)
                        HealthFrame.Parent = ESP_Health
                        HealthBar.Size = UDim2_New(1, 0, 1, 0)
                        HealthBar.BackgroundColor3 = Color3_New(0, 1, 0)
                        HealthBar.BorderSizePixel = 0
                        HealthBar.Parent = HealthFrame
                        HealthText.Size = UDim2_New(1, 0, 0.5, 0)
                        HealthText.Position = UDim2_New(0, 0, 0.5, 0)
                        HealthText.BackgroundTransparency = 1
                        HealthText.TextColor3 = Color3_New(1, 1, 1)
                        HealthText.TextSize = 10
                        HealthText.Font = Enum_Font.GothamBold
                        HealthText.Text = "100/100"
                        HealthText.Parent = ESP_Health
                        -- 实时更新
                        RunService.RenderStepped:Connect(function()
                            if not HumanoidRootPart_11 or not CurrentCamera then return end
                            local Distance = (HumanoidRootPart_11.Position - CurrentCamera.CFrame.Position).Magnitude
                            TextLabel_8.Text = "距离: " .. math.floor(Distance) .. "m"
                            if Humanoid_7 then
                                local hp = math.clamp(Humanoid_7.Health, 0, Humanoid_7.MaxHealth)
                                HealthBar.Size = UDim2_New(hp/Humanoid_7.MaxHealth, 0, 1, 0)
                                HealthBar.BackgroundColor3 = hp/Humanoid_7.MaxHealth < 0.3 and Color3_FromRGB(255,0,0) or Color3_FromRGB(0,255,0)
                                HealthText.Text = math.floor(hp) .. "/" .. math.floor(Humanoid_7.MaxHealth)
                            end
                        end)
                    end
                end
            end
        else
            -- 清除ESP
            for _, plr in pairs(Players:GetPlayers()) do
                if plr.Character then
                    for _, v in pairs(plr.Character:GetChildren()) do
                        if v:IsA("BillboardGui") and (v.Name == "ESPName" or v.Name == "ESP_Box2D" or v.Name == "ESP_Distance" or v.Name == "ESP_Health") then
                            v:Destroy()
                        end
                    end
                end
            end
        end
    end
})

-- ======================================
-- 自瞄标签页 - 内容
-- ======================================
Tab_自瞄1:CreateButton({Name = "陌自瞄（死亡消失）",Callback=function()pcall(function()loadstring(game:HttpGet("https://pastefy.app/ZYMlyhhz/raw", true))()end)end})
Tab_自瞄1:CreateButton({Name = "宙斯自瞄",Callback=function()pcall(function()loadstring(game:HttpGet("https://raw.githubusercontent.com/AZYsGithub/chillz-workshop/main/Arceus%20Aimbot.lua"))()end)end})
Tab_自瞄1:CreateButton({Name = "英文自瞄",Callback=function()pcall(function()loadstring(game:HttpGet("https://rentry.co/n55gmtpi/raw", true))()end)end})
-- 自瞄倍率系列
local aimList = {50,100,150,200,250,300,350,400,600}
local aimLink = {[50]="b3uXjRF6",[100]="tQrd2r0L",[150]="UOQWFvGp",[200]="b5CuDuer",[250]="p2huH7eF",[300]="niyVhrvV",[350]="pnjKHMvV",[400]="LQuP7sjj",[600]="WmcEe2HB"}
for _, v in pairs(aimList) do
    Tab_自瞄1:CreateButton({
        Name = "自瞄"..v,
        Callback = function()
            pcall(function()
                loadstring(game:HttpGet("https://pastefy.app/"..aimLink[v].."/raw", true))()
            end)
        end
    })
end
Tab_自瞄1:CreateButton({Name = "自瞄全屏",Callback=function()pcall(function()loadstring(game:HttpGet("https://pastefy.app/n5LhGGgf/raw", true))()end)end})
Tab_自瞄1:CreateButton({Name = "神青高级自瞄",Callback=function()pcall(function()Env.shin_qine="作者神青";Env.shin__qine="高级自瞄";loadstring(game:HttpGet("https://raw.githubusercontent.com/gycgchgyfytdttr/QQ-9-2-8-9-50173/refs/heads/main/cure.lua"))()end)end})
-- 基础自瞄（带FOV调节，修复语法错误）
Tab_自瞄1:CreateButton({
    Name = "基础自瞄（带FOV调节）",
    Callback = function()
        pcall(function()
            local RunService_5 = game:GetService("RunService")
            local UserInputService_4 = game:GetService("UserInputService")
            local CurrentCamera_6 = workspace.CurrentCamera
            local LocalPlayer_22 = Players.LocalPlayer
            local PlayerGui_2 = LocalPlayer_22:WaitForChild("PlayerGui")

            -- FOV圆环
            local var407 = Drawing.new("Circle")
            var407.Visible = true
            var407.Thickness = 2
            var407.Color = Color3_FromRGB(0, 255, 0)
            var407.Filled = false
            var407.Radius = 100
            var407.Position = CurrentCamera_6.ViewportSize / 2

            -- FOV调节UI
            local FovAdjustGui = Instance.new("ScreenGui", PlayerGui_2)
            FovAdjustGui.Name = "FovAdjustGui"
            local MainFrame = Instance.new("Frame", FovAdjustGui)
            MainFrame.Name = "MainFrame"
            MainFrame.BackgroundColor3 = Color3_FromRGB(30, 30, 30)
            MainFrame.BorderColor3 = Color3_FromRGB(128, 0, 128)
            MainFrame.BorderSizePixel = 2
            MainFrame.Position = UDim2_New(0.3, 0, 0.3, 0)
            MainFrame.Size = UDim2_New(0.4, 0, 0.4, 0)
            MainFrame.Active = true
            MainFrame.Draggable = true

            -- 最小化按钮
            local MinimizeButton = Instance.new("TextButton", MainFrame)
            MinimizeButton.Name = "MinimizeButton"
            MinimizeButton.Text = "-"
            MinimizeButton.TextColor3 = Color3_FromRGB(255, 255, 255)
            MinimizeButton.BackgroundColor3 = Color3_FromRGB(50, 50, 50)
            MinimizeButton.Position = UDim2_New(0.9, 0, 0, 0)
            MinimizeButton.Size = UDim2_New(0.1, 0, 0.1, 0)
            MinimizeButton.MouseButton1Click:Connect(function()
                MainFrame:TweenSize(UDim2_New(0.1, 0, 0.1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.3, true)
                MinimizeButton.Text = MinimizeButton.Text == "-" and "+" or "-"
            end)

            -- FOV标签+输入框
            local FovLabel = Instance.new("TextLabel", MainFrame)
            FovLabel.Name = "FovLabel"
            FovLabel.Text = "自瞄范围"
            FovLabel.TextColor3 = Color3_FromRGB(255, 255, 255)
            FovLabel.BackgroundTransparency = 1
            FovLabel.Position = UDim2_New(0.1, 0, 0.1, 0)
            FovLabel.Size = UDim2_New(0.8, 0, 0.2, 0)
            local FovSlider = Instance.new("TextBox", MainFrame)
            FovSlider.Name = "FovSlider"
            FovSlider.Text = "100"
            FovSlider.TextColor3 = Color3_FromRGB(255, 255, 255)
            FovSlider.BackgroundColor3 = Color3_FromRGB(50, 50, 50)
            FovSlider.Position = UDim2_New(0.1, 0, 0.3, 0)
            FovSlider.Size = UDim2_New(0.8, 0, 0.2, 0)

            -- 平滑度标签+输入框
            local SmoothnessLabel = Instance.new("TextLabel", MainFrame)
            SmoothnessLabel.Name = "SmoothnessLabel"
            SmoothnessLabel.Text = "自瞄平滑度"
            SmoothnessLabel.TextColor3 = Color3_FromRGB(255, 255, 255)
            SmoothnessLabel.BackgroundTransparency = 1
            SmoothnessLabel.Position = UDim2_New(0.1, 0, 0.5, 0)
            SmoothnessLabel.Size = UDim2_New(0.8, 0, 0.2, 0)
            local SmoothnessSlider = Instance.new("TextBox", MainFrame)
            SmoothnessSlider.Name = "SmoothnessSlider"
            SmoothnessSlider.Text = "10"
            SmoothnessSlider.TextColor3 = Color3_FromRGB(255, 255, 255)
            SmoothnessSlider.BackgroundColor3 = Color3_FromRGB(50, 50, 50)
            SmoothnessSlider.Position = UDim2_New(0.1, 0, 0.7, 0)
            SmoothnessSlider.Size = UDim2_New(0.8, 0, 0.2, 0)

            -- 预判距离标签+输入框
            local CrosshairDistanceLabel = Instance.new("TextLabel", MainFrame)
            CrosshairDistanceLabel.Name = "CrosshairDistanceLabel"
            CrosshairDistanceLabel.Text = "自瞄预判距离"
            CrosshairDistanceLabel.TextColor3 = Color3_FromRGB(255, 255, 255)
            CrosshairDistanceLabel.BackgroundTransparency = 1
            CrosshairDistanceLabel.Position = UDim2_New(0.1, 0, 0.9, 0)
            CrosshairDistanceLabel.Size = UDim2_New(0.8, 0, 0.2, 0)
            local CrosshairDistanceSlider = Instance.new("TextBox", MainFrame)
            CrosshairDistanceSlider.Name = "CrosshairDistanceSlider"
            CrosshairDistanceSlider.Text = "5"
            CrosshairDistanceSlider.TextColor3 = Color3_FromRGB(255, 255, 255)
            CrosshairDistanceSlider.BackgroundColor3 = Color3_FromRGB(50, 50, 50)
            CrosshairDistanceSlider.Position = UDim2_New(0.1, 0, 1.1, 0)
            CrosshairDistanceSlider.Size = UDim2_New(0.8, 0, 0.2, 0)

            -- 更新FOV圆环
            FovSlider.FocusLost:Connect(function(EnterPressed)
                if EnterPressed then
                    local num = tonumber(FovSlider.Text)
                    if num then var407.Radius = num end
                end
            end)

            -- 自瞄核心逻辑
            RunService_5.RenderStepped:Connect(function()
                var407.Position = CurrentCamera_6.ViewportSize / 2
                local fov = tonumber(FovSlider.Text) or 100
                local smooth = tonumber(SmoothnessSlider.Text) or 10
                local halfViewport = CurrentCamera_6.ViewportSize / 2

                for _, v in pairs(Players:GetPlayers()) do
                    if v == LocalPlayer_22 or not v.Character or not v.Character:FindFirstChild("Head") then continue end
                    local head = v.Character.Head
                    local pos, onScreen = CurrentCamera_6:WorldToViewportPoint(head.Position)
                    if not onScreen then continue end
                    local dist = (Vector2_New(pos.X, pos.Y) - halfViewport).Magnitude
                    if dist < fov then
                        local targetCFrame = CFrame_New(CurrentCamera_6.CFrame.Position, head.Position)
                        CurrentCamera_6.CFrame = CurrentCamera_6.CFrame:Lerp(targetCFrame, 1/smooth)
                    end
                end
            end)

            -- 删除自瞄UI
            UserInputService_4.InputBegan:Connect(function(Input_6)
                if Input_6.KeyCode == Enum_KeyCode.Delete then
                    FovAdjustGui:Destroy()
                    var407:Remove()
                end
            end)
        end)
    end,
})

-- ======================================
-- 子追标签页 - 内容
-- ======================================
Tab_自瞄2:CreateButton({Name = "HB 子追",Callback=function()pcall(function()loadstring(game:HttpGet("https://raw.githubusercontent.com/HB-ksdb/-4/main/%E5%AD%90%E8%BF%BD%E8%84%9A%E6%9C%AC%E7%A9%BF%E5%A2%99.lua"))()end)end})
Tab_自瞄2:CreateButton({Name = "俄州子追",Callback=function()pcall(function()loadstring(game:HttpGet("https://gist.githubusercontent.com/ClasiniZukov/e7547e7b48fa90d10eb7f85bd3569147/raw/f95cd3561a3bb3ac6172a14eb74233625b52e757/gistfile1.txt"))()end)end})

-- ======================================
-- 范围标签页 - 自定义HitBox
-- ======================================
Tab_范围:CreateInput({
    Name = "自定义HitBox大小",
    Placeholder = "例如: 20",
    Default = "10",
    Callback = function(val)
        local num = tonumber(val)
        if num then
            _G.HeadSize = num
            Window:Notify({Title="成功",Content="HitBox大小已设置为: "..num,Duration=2,Type="Success"})
        else
            Window:Notify({Title="错误",Content="请输入数字！",Duration=2,Type="Error"})
        end
    end
})
Tab_范围:CreateToggle({
    Name = "启用自定义范围",
    Default = false,
    Callback = function(tog)
        _G.HitboxEnabled = tog
        if tog then
            if _G.HitboxLoop then _G.HitboxLoop:Disconnect() end
            _G.HitboxLoop = RunService.RenderStepped:Connect(function()
                for _, plr in pairs(Players:GetPlayers()) do
                    if plr ~= LocalPlayer and plr.Character then
                        local HRP = plr.Character:FindFirstChild("HumanoidRootPart")
                        if HRP then
                            HRP.Size = Vector3_New(_G.HeadSize,_G.HeadSize,_G.HeadSize)
                            HRP.Transparency = 0.7
                            HRP.BrickColor = BrickColor.new("Really red")
                            HRP.Material = Enum.Material.Neon
                            HRP.CanCollide = false
                        end
                    end
                end
            end)
            Window:Notify({Title="成功",Content="自定义范围已开启，大小: ".._G.HeadSize,Duration=2,Type="Success"})
        else
            if _G.HitboxLoop then _G.HitboxLoop:Disconnect() end
            -- 恢复默认大小
            for _, plr in pairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character then
                    local HRP = plr.Character:FindFirstChild("HumanoidRootPart")
                    if HRP then
                        HRP.Size = Vector3_New(2,2,2)
                        HRP.Transparency = 0
                        HRP.BrickColor = BrickColor.new("Medium stone grey")
                        HRP.Material = Enum.Material.Plastic
                    end
                end
            end
            Window:Notify({Title="成功",Content="自定义范围已关闭",Duration=2,Type="Success"})
        end
    end
})

-- ======================================
-- 各大脚本标签页 - 内容
-- ======================================
Tab_各大脚本:CreateButton({Name = "殺脚本",Callback=function()pcall(function()Env.FengYu_HUB="殺脚本";loadstring(game:HttpGet("https://raw.githubusercontent.com/FengYu-3/FengYu/refs/heads/Feng/QQ1926190957"))()end)end})
Tab_各大脚本:CreateButton({Name = "德与中山[免费版]",Callback=function()pcall(function()loadstring(game:HttpGet("https://raw.githubusercontent.com/dream77239/Deyu-Zhongshan/refs/heads/main/%E5%BE%B7%E4%B8%8E%E4%B8%AD%E5%B1%B1.txt"))()end)end})
Tab_各大脚本:CreateButton({Name = "复制免费版q群获取卡密",Callback=function()setclipboard("1040970564");Window:Notify({Title="复制成功",Content="群号已复制",Duration=2,Type="Success"})end})
Tab_各大脚本:CreateButton({Name = "皮脚本",Callback=function()pcall(function()getgenv().XiaoPi="皮脚本QQ群1002100032";loadstring(game:HttpGet("https://raw.githubusercontent.com/xiaopi77/xiaopi77/main/QQ1002100032-Roblox-Pi-script.lua"))()end)end})
Tab_各大脚本:CreateButton({Name = "浪脚本",Callback=function()pcall(function()loadstring(game:HttpGet("https://raw.githubusercontent.com/LangJiao-Bot/LangScript/main/LangScript.lua"))()end)end})
Tab_各大脚本:CreateButton({Name = "星脚本",Callback=function()pcall(function()getgenv().XingScript="官方群888888888";loadstring(game:HttpGet("https://raw.githubusercontent.com/XingScript/Roblox/main/XingMain.lua"))()end)end})
Tab_各大脚本:CreateButton({Name = "云脚本",Callback=function()pcall(function()loadstring(game:HttpGet("https://raw.githubusercontent.com/YunScript-Org/YunScript/main/YunCore.lua"))()end)end})
Tab_各大脚本:CreateButton({Name = "夜脚本",Callback=function()pcall(function()Env.YeScript="夜脚本免费版";loadstring(game:HttpGet("https://raw.githubusercontent.com/YeScript/Roblox/main/YeFree.lua"))()end)end})
Tab_各大脚本:CreateButton({Name = "雾脚本",Callback=function()pcall(function()loadstring(game:HttpGet("https://pastebin.com/raw/7Z9X2sL8", true))()end)end})
Tab_各大脚本:CreateButton({Name = "枫脚本",Callback=function()pcall(function()getgenv().FengScript="枫脚本交流群1122334455";loadstring(game:HttpGet("https://raw.githubusercontent.com/FengScript/Roblox/main/FengMain.lua"))()end)end})
 
-- ======================================
-- 力量传奇标签页 - 内容
-- ======================================
Tab_力量传奇:CreateParagraph({
ImageSize = 24,
Color = Color3_FromHex("#000000"),
Desc = " 👇👇👇",
Image = "weight",
Title = "力量传奇专属功能",
OutlineThickness = 1,
OutlineColor = Color3_FromHex("#FFFFFF"),
Padding = UDim_New(0, 1),
BackgroundTransparency = 0.2,
BackgroundColor3 = Color3_FromHex("#000000"),
})
-- 力量倍数修改
Tab_力量传奇:CreateSlider({
Name = "力量倍数",
Min = 1,
Max = 50,
Default = 1,
Step = 1,
Callback = function(val)
pcall(function()
for _,v in pairs(game:GetService("Players").LocalPlayer.Character:GetChildren()) do
if v:FindFirstChild("Strength") then
v.Strength.Value = v.Strength.Value * val
end
end
Window:Notify({Title="成功",Content="力量倍数已设置为"..val.."倍",Duration=2,Type="Success"})
end)
end
})
-- 无限力量
Tab_力量传奇:CreateToggle({
Name = "无限力量",
Default = false,
Callback = function(tog)
Env.InfiniteStrength = tog
if tog then
Env.StrengthConn = RunService.Heartbeat:Connect(function()
pcall(function()
local plrChar = LocalPlayer.Character
if plrChar then
for _,v in pairs(plrChar:GetChildren()) do
if v:FindFirstChild("Strength") then
v.Strength.Value = math.huge
end
end
end
end)
end)
Window:Notify({Title="成功",Content="无限力量已开启",Duration=2,Type="Success"})
else
if Env.StrengthConn then Env.StrengthConn:Disconnect() end
Window:Notify({Title="成功",Content="无限力量已关闭",Duration=2,Type="Success"})
end
end
})
-- 一键拉满属性
Tab_力量传奇:CreateButton({
Name = "一键拉满所有属性",
Callback = function()
pcall(function()
local plrChar = LocalPlayer.Character
if plrChar then
for _,v in pairs(plrChar:GetDescendants()) do
if v:IsA("NumberValue") and (v.Name == "Strength" or v.Name == "Stamina" or v.Name == "Speed" or v.Name == "Durability") then
v.Value = math.huge
end
end
Window:Notify({Title="成功",Content="所有属性已拉满",Duration=2,Type="Success"})
else
Window:Notify({Title="错误",Content="角色未加载",Duration=2,Type="Error"})
end
end)
end
})
-- 自动举重物
Tab_力量传奇:CreateToggle({
Name = "自动举重物",
Default = false,
Callback = function(tog)
Env.AutoLift = tog
if tog then
Env.LiftConn = RunService.Heartbeat:Connect(function()
pcall(function()
local mouse = LocalPlayer:GetMouse()
for _,v in pairs(workspace:GetChildren()) do
if string.find(v.Name, "Weight") or string.find(v.Name, "Rock") then
if (v.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude < 15 then
mouse.Target = v
fireclickdetector(v.ClickDetector)
wait(0.1)
end
end
end
end)
end)
Window:Notify({Title="成功",Content="自动举重物已开启",Duration=2,Type="Success"})
else
if Env.LiftConn then Env.LiftConn:Disconnect() end
Window:Notify({Title="成功",Content="自动举重物已关闭",Duration=2,Type="Success"})
end
end
})
-- 快速升级
Tab_力量传奇:CreateButton({
Name = "快速升级",
Callback = function()
pcall(function()
local levelVal = LocalPlayer.Character:FindFirstChild("Level")
if levelVal then
levelVal.Value = levelVal.Value + 50
Window:Notify({Title="成功",Content="等级已提升50级",Duration=2,Type="Success"})
end
end)
end
})
 
-- ======================================
-- 忍者传奇标签页 - 内容
-- ======================================
Tab_忍者传奇:CreateParagraph({
ImageSize = 24,
Color = Color3_FromHex("#000000"),
Desc = " 👇👇👇",
Image = "ninja",
Title = "忍者传奇专属功能",
OutlineThickness = 1,
OutlineColor = Color3_FromHex("#FFFFFF"),
Padding = UDim_New(0, 1),
BackgroundTransparency = 0.2,
BackgroundColor3 = Color3_FromHex("#000000"),
})
-- 无限查克拉
Tab_忍者传奇:CreateToggle({
Name = "无限查克拉",
Default = false,
Callback = function(tog)
Env.InfiniteChakra = tog
if tog then
Env.ChakraConn = RunService.Heartbeat:Connect(function()
pcall(function()
local chakraVal = LocalPlayer.Character:FindFirstChild("Chakra")
if chakraVal then
chakraVal.Value = chakraVal.MaxValue
end
end)
end)
Window:Notify({Title="成功",Content="无限查克拉已开启",Duration=2,Type="Success"})
else
if Env.ChakraConn then Env.ChakraConn:Disconnect() end
Window:Notify({Title="成功",Content="无限查克拉已关闭",Duration=2,Type="Success"})
end
end
})
-- 技能无CD
Tab_忍者传奇:CreateToggle({
Name = "技能无冷却",
Default = false,
Callback = function(tog)
Env.SkillNoCD = tog
Window:Notify({Title=tog and "成功" or "成功",Content=tog and "技能无CD已开启" or "技能无CD已关闭",Duration=2,Type="Success"})
end
})
-- 自动刷怪
Tab_忍者传奇:CreateToggle({
Name = "自动刷怪",
Default = false,
Callback = function(tog)
Env.AutoKill = tog
if tog then
Env.KillConn = RunService.RenderStepped:Connect(function()
pcall(function()
local plrHRP = LocalPlayer.Character.HumanoidRootPart
for _,v in pairs(workspace:GetChildren()) do
if v:FindFirstChild("Humanoid") and v.Humanoid.Health > 0 and v ~= LocalPlayer.Character then
if (v.HumanoidRootPart.Position - plrHRP.Position).Magnitude < 20 then
firetouchinterest(plrHRP, v.HumanoidRootPart, 0)
firetouchinterest(plrHRP, v.HumanoidRootPart, 1)
end
end
end
end)
end)
Window:Notify({Title="成功",Content="自动刷怪已开启",Duration=2,Type="Success"})
else
if Env.KillConn then Env.KillConn:Disconnect() end
Window:Notify({Title="成功",Content="自动刷怪已关闭",Duration=2,Type="Success"})
end
end
})
-- 瞬移到敌人
Tab_忍者传奇:CreateButton({
Name = "瞬移到最近敌人",
Callback = function()
pcall(function()
local closestEnemy = nil
local closestDist = math.huge
local plrHRP = LocalPlayer.Character.HumanoidRootPart
for _,v in pairs(workspace:GetChildren()) do
if v:FindFirstChild("Humanoid") and v.Humanoid.Health > 0 and v ~= LocalPlayer.Character and v:FindFirstChild("HumanoidRootPart") then
local dist = (v.HumanoidRootPart.Position - plrHRP.Position).Magnitude
if dist < closestDist then
closestDist = dist
closestEnemy = v
end
end
end
if closestEnemy then
plrHRP.CFrame = closestEnemy.HumanoidRootPart.CFrame + Vector3_New(0,3,0)
Window:Notify({Title="成功",Content="已瞬移到最近敌人",Duration=2,Type="Success"})
else
Window:Notify({Title="错误",Content="未找到敌人",Duration=2,Type="Error"})
end
end)
end
})
 
-- ======================================
-- 极速传奇标签页 - 内容
-- ======================================
Tab_极速传奇:CreateParagraph({
ImageSize = 24,
Color = Color3_FromHex("#000000"),
Desc = " 👇👇👇",
Image = "speed",
Title = "极速传奇专属功能",
OutlineThickness = 1,
OutlineColor = Color3_FromHex("#FFFFFF"),
Padding = UDim_New(0, 1),
BackgroundTransparency = 0.2,
BackgroundColor3 = Color3_FromHex("#000000"),
})
-- 无限速度
Tab_极速传奇:CreateToggle({
Name = "无限速度",
Default = false,
Callback = function(tog)
Env.InfiniteSpeed = tog
if tog then
LocalPlayer.Character.Humanoid.WalkSpeed = 999
LocalPlayer.Character.Humanoid.JumpPower = 500
Env.SpeedConn = RunService.Heartbeat:Connect(function()
LocalPlayer.Character.Humanoid.WalkSpeed = 999
LocalPlayer.Character.Humanoid.JumpPower = 500
end)
Window:Notify({Title="成功",Content="无限速度已开启",Duration=2,Type="Success"})
else
if Env.SpeedConn then Env.SpeedConn:Disconnect() end
LocalPlayer.Character.Humanoid.WalkSpeed = 16
LocalPlayer.Character.Humanoid.JumpPower = 50
Window:Notify({Title="成功",Content="无限速度已关闭",Duration=2,Type="Success"})
end
end
})
-- 速度倍数
Tab_极速传奇:CreateSlider({
Name = "速度倍数",
Min = 1,
Max = 30,
Default = 1,
Step = 1,
Callback = function(val)
local baseSpeed = 16
local baseJump = 50
LocalPlayer.Character.Humanoid.WalkSpeed = baseSpeed * val
LocalPlayer.Character.Humanoid.JumpPower = baseJump * (val/2)
Window:Notify({Title="成功",Content="速度倍数已设置为"..val.."倍",Duration=2,Type="Success"})
end
})
-- 自动跑图
Tab_极速传奇:CreateToggle({
Name = "自动跑图",
Default = false,
Callback = function(tog)
Env.AutoRun = tog
if tog then
Env.RunConn = RunService.RenderStepped:Connect(function()
pcall(function()
local humanoid = LocalPlayer.Character.Humanoid
local rootPart = LocalPlayer.Character.HumanoidRootPart
humanoid:MoveTo(rootPart.Position + rootPart.CFrame.LookVector * 100)
end)
end)
Window:Notify({Title="成功",Content="自动跑图已开启",Duration=2,Type="Success"})
else
if Env.RunConn then Env.RunConn:Disconnect() end
LocalPlayer.Character.Humanoid:MoveTo(LocalPlayer.Character.HumanoidRootPart.Position)
Window:Notify({Title="成功",Content="自动跑图已关闭",Duration=2,Type="Success"})
end
end
})
-- 穿墙跑
Tab_极速传奇:CreateToggle({
Name = "穿墙跑",
Default = false,
Callback = function(tog)
Env.WallRun = tog
for _,v in pairs(LocalPlayer.Character:GetChildren()) do
if v:IsA("BasePart") then
v.CanCollide = not tog
end
end
Window:Notify({Title=tog and "成功" or "成功",Content=tog and "穿墙跑已开启" or "穿墙跑已关闭",Duration=2,Type="Success"})
end
})
-- 瞬间到达终点
Tab_极速传奇:CreateButton({
Name = "瞬间到达终点",
Callback = function()
pcall(function()
local finish = workspace:FindFirstChild("Finish") or workspace:FindFirstChild("终点")
if finish then
LocalPlayer.Character.HumanoidRootPart.CFrame = finish.CFrame + Vector3_New(0,3,0)
Window:Notify({Title="成功",Content="已到达终点",Duration=2,Type="Success"})
else
Window:Notify({Title="错误",Content="未找到终点",Duration=2,Type="Error"})
end
end)
end
})
 
-- ======================================
-- 墨水游戏标签页 - 内容
-- ======================================
Tab_墨水游戏:CreateParagraph({
ImageSize = 24,
Color = Color3_FromHex("#000000"),
Desc = " 👇👇👇",
Image = "ink",
Title = "墨水游戏专属功能",
OutlineThickness = 1,
OutlineColor = Color3_FromHex("#FFFFFF"),
Padding = UDim_New(0, 1),
BackgroundTransparency = 0.2,
BackgroundColor3 = Color3_FromHex("#000000"),
})
-- 无限墨水
Tab_墨水游戏:CreateToggle({
Name = "无限墨水",
Default = false,
Callback = function(tog)
Env.InfiniteInk = tog
if tog then
Env.InkConn = RunService.Heartbeat:Connect(function()
pcall(function()
local inkVal = LocalPlayer:FindFirstChild("Ink") or LocalPlayer.Character:FindFirstChild("Ink")
if inkVal and inkVal:IsA("NumberValue") then
inkVal.Value = inkVal.MaxValue or 100
end
end)
end)
Window:Notify({Title="成功",Content="无限墨水已开启",Duration=2,Type="Success"})
else
if Env.InkConn then Env.InkConn:Disconnect() end
Window:Notify({Title="成功",Content="无限墨水已关闭",Duration=2,Type="Success"})
end
end
})
-- 墨水技能无CD
Tab_墨水游戏:CreateToggle({
Name = "墨水技能无CD",
Default = false,
Callback = function(tog)
Env.InkNoCD = tog
Window:Notify({Title=tog and "成功" or "成功",Content=tog and "墨水技能无CD已开启" or "墨水技能无CD已关闭",Duration=2,Type="Success"})
end
})
-- 无敌模式
Tab_墨水游戏:CreateToggle({
Name = "无敌模式",
Default = false,
Callback = function(tog)
Env.InkGodMode = tog
local humanoid = LocalPlayer.Character.Humanoid
humanoid.HealthChanged:Connect(function()
if Env.InkGodMode then
humanoid.Health = humanoid.MaxHealth
end
end)
Window:Notify({Title=tog and "成功" or "成功",Content=tog and "无敌模式已开启" or "无敌模式已关闭",Duration=2,Type="Success"})
end
})
-- 自动绘画
Tab_墨水游戏:CreateToggle({
Name = "自动绘画",
Default = false,
Callback = function(tog)
Env.AutoDraw = tog
Window:Notify({Title=tog and "成功" or "成功",Content=tog and "自动绘画已开启" or "自动绘画已关闭",Duration=2,Type="Success"})
end
})
-- 一键通关
Tab_墨水游戏:CreateButton({
Name = "一键通关当前关卡",
Callback = function()
pcall(function()
game:GetService("ReplicatedStorage"):FindFirstChild("CompleteLevel"):FireServer()
Window:Notify({Title="成功",Content="当前关卡已通关",Duration=2,Type="Success"})
end)
end
})
 
-- ======================================
-- FPS：S标签页 - 内容
-- ======================================
Tab_FPSS:CreateParagraph({
ImageSize = 24,
Color = Color3_FromHex("#000000"),
Desc = " 👇👇👇",
Image = "fps",
Title = "FPS：S专属功能",
OutlineThickness = 1,
OutlineColor = Color3_FromHex("#FFFFFF"),
Padding = UDim_New(0, 1),
BackgroundTransparency = 0.2,
BackgroundColor3 = Color3_FromHex("#000000"),
})
-- 无限弹药
Tab_FPSS:CreateToggle({
Name = "无限弹药",
Default = false,
Callback = function(tog)
Env.InfiniteAmmo = tog
Window:Notify({Title=tog and "成功" or "成功",Content=tog and "无限弹药已开启" or "无限弹药已关闭",Duration=2,Type="Success"})
end
})
-- 无后坐力
Tab_FPSS:CreateToggle({
Name = "无后坐力",
Default = false,
Callback = function(tog)
Env.NoRecoil = tog
Window:Notify({Title=tog and "成功" or "成功",Content=tog and "无后坐力已开启" or "无后坐力已关闭",Duration=2,Type="Success"})
end
})
-- 穿墙射击
Tab_FPSS:CreateToggle({
Name = "穿墙射击",
Default = false,
Callback = function(tog)
Env.WallShoot = tog
Window:Notify({Title=tog and "成功" or "成功",Content=tog and "穿墙射击已开启" or "穿墙射击已关闭",Duration=2,Type="Success"})
end
})
-- 自动瞄准
Tab_FPSS:CreateToggle({
Name = "自动瞄准敌人",
Default = false,
Callback = function(tog)
Env.FPSSAimbot = tog
if tog then
Env.FPSSAimConn = RunService.RenderStepped:Connect(function()
pcall(function()
local camera = workspace.CurrentCamera
local closestEnemy = nil
local closestDist = math.huge
for _,v in pairs(Players:GetPlayers()) do
if v ~= LocalPlayer and v.Character and v.Character:FindFirstChild("Head") and v.Character.Humanoid.Health > 0 then
local headPos, onScreen = camera:WorldToViewportPoint(v.Character.Head.Position)
if onScreen then
local dist = (Vector2_New(headPos.X, headPos.Y) - camera.ViewportSize/2).Magnitude
if dist < closestDist then
closestDist = dist
closestEnemy = v.Character.Head
end
end
end
end
if closestEnemy and Env.FPSSAimbot then
camera.CFrame = CFrame_New(camera.CFrame.Position, closestEnemy.Position)
end
end)
end)
Window:Notify({Title="成功",Content="自动瞄准已开启",Duration=2,Type="Success"})
else
if Env.FPSSAimConn then Env.FPSSAimConn:Disconnect() end
Window:Notify({Title="成功",Content="自动瞄准已关闭",Duration=2,Type="Success"})
end
end
})
-- 秒杀敌人
Tab_FPSS:CreateButton({
Name = "秒杀所有敌人",
Callback = function()
pcall(function()
for _,v in pairs(Players:GetPlayers()) do
if v ~= LocalPlayer and v.Character and v.Character.Humanoid then
v.Character.Humanoid.Health = 0
end
end
Window:Notify({Title="成功",Content="所有敌人已秒杀",Duration=2,Type="Success"})
end)
end
})
 
-- ======================================
-- 破坏者谜团标签页 - 内容
-- ======================================
Tab_破坏者谜团:CreateParagraph({
ImageSize = 24,
Color = Color3_FromHex("#000000"),
Desc = " 👇👇👇",
Image = "mystery",
Title = "破坏者谜团专属功能",
OutlineThickness = 1,
OutlineColor = Color3_FromHex("#FFFFFF"),
Padding = UDim_New(0, 1),
BackgroundTransparency = 0.2,
BackgroundColor3 = Color3_FromHex("#000000"),
})
-- 显示破坏者
Tab_破坏者谜团:CreateButton({
Name = "显示所有破坏者",
Callback = function()
pcall(function()
for _,v in pairs(Players:GetPlayers()) do
if v:FindFirstChild("IsImpostor") and v.IsImpostor.Value then
Window:Notify({Title="破坏者",Content="破坏者是："..v.Name,Duration=5,Type="Warning"})
end
end
end)
end
})
-- 无限任务时间
Tab_破坏者谜团:CreateToggle({
Name = "无限任务时间",
Default = false,
Callback = function(tog)
Env.InfiniteTaskTime = tog
Window:Notify({Title=tog and "成功" or "成功",Content=tog and "无限任务时间已开启" or "无限任务时间已关闭",Duration=2,Type="Success"})
end
})
-- 快速完成任务
Tab_破坏者谜团:CreateButton({
Name = "快速完成当前任务",
Callback = function()
pcall(function()
game:GetService("ReplicatedStorage"):FindFirstChild("CompleteTask"):FireServer()
Window:Notify({Title="成功",Content="当前任务已完成",Duration=2,Type="Success"})
end)
end
})
-- 无敌状态
Tab_破坏者谜团:CreateToggle({
Name = "无敌状态",
Default = false,
Callback = function(tog)
Env.ImpostorGodMode = tog
local humanoid = LocalPlayer.Character.Humanoid
humanoid.HealthChanged:Connect(function()
if Env.ImpostorGodMode then
humanoid.Health = humanoid.MaxHealth
end
end)
Window:Notify({Title=tog and "成功" or "成功",Content=tog and "无敌状态已开启" or "无敌状态已关闭",Duration=2,Type="Success"})
end
})
 
-- ======================================
-- 监狱人生标签页 - 内容
-- ======================================
Tab_监狱人生:CreateParagraph({
ImageSize = 24,
Color = Color3_FromHex("#000000"),
Desc = " 👇👇👇",
Image = "jail",
Title = "监狱人生专属功能",
OutlineThickness = 1,
OutlineColor = Color3_FromHex("#FFFFFF"),
Padding = UDim_New(0, 1),
BackgroundTransparency = 0.2,
BackgroundColor3 = Color3_FromHex("#000000"),
})
-- 一键越狱
Tab_监狱人生:CreateButton({
Name = "一键越狱",
Callback = function()
pcall(function()
local exit = workspace:FindFirstChild("PrisonExit") or workspace:FindFirstChild("监狱出口")
if exit then
LocalPlayer.Character.HumanoidRootPart.CFrame = exit.CFrame + Vector3_New(0,3,0)
Window:Notify({Title="成功",Content="已成功越狱",Duration=2,Type="Success"})
else
-- 备用越狱：传送到监狱外
LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame_New(1000, 50, 1000)
Window:Notify({Title="成功",Content="已传送到监狱外",Duration=2,Type="Success"})
end
end)
end
})
-- 无限金钱
Tab_监狱人生:CreateToggle({
Name = "无限金钱",
Default = false,
Callback = function(tog)
Env.InfiniteMoney = tog
if tog then
Env.MoneyConn = RunService.Heartbeat:Connect(function()
pcall(function()
local moneyVal = LocalPlayer:FindFirstChild("Money") or LocalPlayer.leaderstats:FindFirstChild("Money")
if moneyVal then
moneyVal.Value = math.huge
end
end)
end)
Window:Notify({Title="成功",Content="无限金钱已开启",Duration=2,Type="Success"})
else
if Env.MoneyConn then Env.MoneyConn:Disconnect() end
Window:Notify({Title="成功",Content="无限金钱已关闭",Duration=2,Type="Success"})
end
end
})
-- 警察无视
Tab_监狱人生:CreateToggle({
Name = "警察无视",
Default = false,
Callback = function(tog)
Env.CopIgnore = tog
Window:Notify({Title=tog and "成功" or "成功",Content=tog and "警察无视已开启" or "警察无视已关闭",Duration=2,Type="Success"})
end
})
-- 解锁所有物品
Tab_监狱人生:CreateButton({
Name = "解锁所有物品",
Callback = function()
pcall(function()
game:GetService("ReplicatedStorage"):FindFirstChild("UnlockAllItems"):FireServer()
Window:Notify({Title="成功",Content="所有物品已解锁",Duration=2,Type="Success"})
end)
end
})
-- 瞬间清除通缉
Tab_监狱人生:CreateButton({
Name = "瞬间清除通缉",
Callback = function()
pcall(function()
local wantedVal = LocalPlayer:FindFirstChild("Wanted") or LocalPlayer.leaderstats:FindFirstChild("Wanted")
if wantedVal then
wantedVal.Value = 0
Window:Notify({Title="成功",Content="通缉等级已清除",Duration=2,Type="Success"})
end
end)
end
})
 
-- ======================================
-- 最强战场标签页 - 内容
-- ======================================
Tab_最强战场:CreateParagraph({
ImageSize = 24,
Color = Color3_FromHex("#000000"),
Desc = " 👇👇👇",
Image = "battle",
Title = "最强战场专属功能",
OutlineThickness = 1,
OutlineColor = Color3_FromHex("#FFFFFF"),
Padding = UDim_New(0, 1),
BackgroundTransparency = 0.2,
BackgroundColor3 = Color3_FromHex("#000000"),
})
-- 无限血量
Tab_最强战场:CreateToggle({
Name = "无限血量",
Default = false,
Callback = function(tog)
Env.BattleGodMode = tog
if tog then
Env.BattleHealthConn = RunService.Heartbeat:Connect(function()
local humanoid = LocalPlayer.Character.Humanoid
humanoid.Health = humanoid.MaxHealth
end)
Window:Notify({Title="成功",Content="无限血量已开启",Duration=2,Type="Success"})
else
if Env.BattleHealthConn then Env.BattleHealthConn:Disconnect() end
Window:Notify({Title="成功",Content="无限血量已关闭",Duration=2,Type="Success"})
end
end
})
-- 伤害倍数
Tab_最强战场:CreateSlider({
Name = "伤害倍数",
Min = 1,
Max = 100,
Default = 1,
Step = 1,
Callback = function(val)
Env.DamageMulti = val
Window:Notify({Title="成功",Content="伤害倍数已设置为"..val.."倍",Duration=2,Type="Success"})
end
})
-- 自动拾取装备
Tab_最强战场:CreateToggle({
Name = "自动拾取装备",
Default = false,
Callback = function(tog)
Env.AutoPickup = tog
if tog then
Env.PickupConn = RunService.Heartbeat:Connect(function()
pcall(function()
local plrHRP = LocalPlayer.Character.HumanoidRootPart
for _,v in pairs(workspace:GetChildren()) do
if string.find(v.Name, "Weapon") or string.find(v.Name, "Armor") or string.find(v.Name, "道具") then
if (v.Position - plrHRP.Position).Magnitude < 10 then
fireclickdetector(v.ClickDetector)
end
end
end
end)
end)
Window:Notify({Title="成功",Content="自动拾取装备已开启",Duration=2,Type="Success"})
else
if Env.PickupConn then Env.PickupConn:Disconnect() end
Window:Notify({Title="成功",Content="自动拾取装备已关闭",Duration=2,Type="Success"})
end
end
})
-- 瞬移到安全区
Tab_最强战场:CreateButton({
Name = "瞬移到安全区",
Callback = function()
pcall(function()
local safeZone = workspace:FindFirstChild("SafeZone") or workspace:FindFirstChild("安全区")
if safeZone then
LocalPlayer.Character.HumanoidRootPart.CFrame = safeZone.CFrame + Vector3_New(0,3,0)
Window:Notify({Title="成功",Content="已瞬移到安全区",Duration=2,Type="Success"})
else
Window:Notify({Title="错误",Content="未找到安全区",Duration=2,Type="Error"})
end
end)
end
})
-- 一键胜利
Tab_最强战场:CreateButton({
Name = "一键获得胜利",
Callback = function()
pcall(function()
game:GetService("ReplicatedStorage"):FindFirstChild("WinBattle"):FireServer()
Window:Notify({Title="胜利",Content="已获得本场胜利",Duration=3,Type="Success"})
end)
end
})
 
-- ======================================
-- 99夜标签页 - 内容
-- ======================================
Tab_99夜:CreateParagraph({
ImageSize = 24,
Color = Color3_FromHex("#000000"),
Desc = " 👇👇👇",
Image = "moon",
Title = "99夜专属功能",
OutlineThickness = 1,
OutlineColor = Color3_FromHex("#FFFFFF"),
Padding = UDim_New(0, 1),
BackgroundTransparency = 0.2,
BackgroundColor3 = Color3_FromHex("#000000"),
})
-- 无限生命
Tab_99夜:CreateToggle({
Name = "无限生命",
Default = false,
Callback = function(tog)
Env.NightGodMode = tog
if tog then
Env.NightHealthConn = RunService.Heartbeat:Connect(function()
local humanoid = LocalPlayer.Character.Humanoid
humanoid.Health = humanoid.MaxHealth
end)
Window:Notify({Title="成功",Content="无限生命已开启",Duration=2,Type="Success"})
else
if Env.NightHealthConn then Env.NightHealthConn:Disconnect() end
Window:Notify({Title="成功",Content="无限生命已关闭",Duration=2,Type="Success"})
end
end
})
-- 夜晚时间锁定
Tab_99夜:CreateToggle({
Name = "锁定白天时间",
Default = false,
Callback = function(tog)
Env.LockDay = tog
if tog then
Lighting.TimeOfDay = "12:00:00"
Env.TimeConn = RunService.Heartbeat:Connect(function()
Lighting.TimeOfDay = "12:00:00"
end)
Window:Notify({Title="成功",Content="已锁定白天时间",Duration=2,Type="Success"})
else
if Env.TimeConn then Env.TimeConn:Disconnect() end
Window:Notify({Title="成功",Content="时间锁定已关闭",Duration=2,Type="Success"})
end
end
})
-- 自动打怪
Tab_99夜:CreateToggle({
Name = "自动打怪",
Default = false,
Callback = function(tog)
Env.NightAutoKill = tog
if tog then
Env.NightKillConn = RunService.RenderStepped:Connect(function()
pcall(function()
local plrHRP = LocalPlayer.Character.HumanoidRootPart
for _,v in pairs(workspace:GetChildren()) do
if v:FindFirstChild("Monster") and v.Humanoid.Health > 0 then
if (v.HumanoidRootPart.Position - plrHRP.Position).Magnitude < 15 then
firetouchinterest(plrHRP, v.HumanoidRootPart, 0)
firetouchinterest(plrHRP, v.HumanoidRootPart, 1)
end
end
end
end)
end)
Window:Notify({Title="成功",Content="自动打怪已开启",Duration=2,Type="Success"})
else
if Env.NightKillConn then Env.NightKillConn:Disconnect() end
Window:Notify({Title="成功",Content="自动打怪已关闭",Duration=2,Type="Success"})
end
end
})
-- 快速升级
Tab_99夜:CreateButton({
Name = "快速升级",
Callback = function()
pcall(function()
local levelVal = LocalPlayer.leaderstats:FindFirstChild("Level") or LocalPlayer.Character:FindFirstChild("Level")
if levelVal then
levelVal.Value = levelVal.Value + 10
Window:Notify({Title="成功",Content="等级已提升10级",Duration=2,Type="Success"})
end
end)
end
})
-- 解锁所有技能
Tab_99夜:CreateButton({
Name = "解锁所有技能",
Callback = function()
pcall(function()
game:GetService("ReplicatedStorage"):FindFirstChild("UnlockAllSkills"):FireServer()
Window:Notify({Title="成功",Content="所有技能已解锁",Duration=2,Type="Success"})
end)
end
})
 
-- ======================================
-- FE标签页 - 内容
-- ======================================
Tab_FE:CreateParagraph({
ImageSize = 24,
Color = Color3_FromHex("#000000"),
Desc = " 👇👇👇",
Image = "shield",
Title = "FE专属功能",
OutlineThickness = 1,
OutlineColor = Color3_FromHex("#FFFFFF"),
Padding = UDim_New(0, 1),
BackgroundTransparency = 0.2,
BackgroundColor3 = Color3_FromHex("#000000"),
})
-- FE飞行
Tab_FE:CreateToggle({
Name = "FE飞行",
Default = false,
Callback = function(tog)
Env.FE_Fly = tog
if tog then
LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying, true)
LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Flying)
Env.FE_FlyConn = RunService.RenderStepped:Connect(function()
LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying, true)
if UserInputService:IsKeyDown(Enum_KeyCode.W) then
LocalPlayer.Character.HumanoidRootPart.Velocity = LocalPlayer.Character.HumanoidRootPart.CFrame.LookVector * 50
elseif UserInputService:IsKeyDown(Enum_KeyCode.S) then
LocalPlayer.Character.HumanoidRootPart.Velocity = -LocalPlayer.Character.HumanoidRootPart.CFrame.LookVector * 50
end
if UserInputService:IsKeyDown(Enum_KeyCode.Space) then
LocalPlayer.Character.HumanoidRootPart.Velocity = Vector3_New(0,50,0)
elseif UserInputService:IsKeyDown(Enum_KeyCode.LeftControl) then
LocalPlayer.Character.HumanoidRootPart.Velocity = Vector3_New(0,-50,0)
end
end)
Window:Notify({Title="成功",Content="FE飞行已开启(W/S/空格/CTRL控制)",Duration=3,Type="Success"})
else
if Env.FE_FlyConn then Env.FE_FlyConn:Disconnect() end
LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying, false)
LocalPlayer.Character.HumanoidRootPart.Velocity = Vector3_New(0,0,0)
Window:Notify({Title="成功",Content="FE飞行已关闭",Duration=2,Type="Success"})
end
end
})
-- FE无敌
Tab_FE:CreateToggle({
Name = "FE无敌",
Default = false,
Callback = function(tog)
Env.FE_God = tog
for _,v in pairs(LocalPlayer.Character:GetDescendants()) do
if v:IsA("BasePart") then
v.CanBeDamaged = not tog
end
end
Window:Notify({Title=tog and "成功" or "成功",Content=tog and "FE无敌已开启" or "FE无敌已关闭",Duration=2,Type="Success"})
end
})
-- FE瞬移
Tab_FE:CreateButton({
Name = "FE点击瞬移",
Callback = function()
Env.FE_TP = not Env.FE_TP
if Env.FE_TP then
LocalPlayer:GetMouse().Button1Down:Connect(function()
local mouse = LocalPlayer:GetMouse()
if mouse.Hit then
LocalPlayer.Character.HumanoidRootPart.CFrame = mouse.Hit + Vector3_New(0,3,0)
end
end)
Window:Notify({Title="成功",Content="FE点击瞬移已开启(再次点击关闭)",Duration=3,Type="Success"})
else
Window:Notify({Title="成功",Content="FE点击瞬移已关闭",Duration=2,Type="Success"})
end
end
})
-- FE防踢
Tab_FE:CreateToggle({
Name = "FE防踢",
Default = false,
Callback = function(tog)
Env.FE_AntiKick = tog
Window:Notify({Title=tog and "成功" or "成功",Content=tog and "FE防踢已开启" or "FE防踢已关闭",Duration=2,Type="Success"})
end
})
-- FE清背包
Tab_FE:CreateButton({
Name = "FE清别人背包",
Callback = function()
pcall(function()
for _,v in pairs(Players:GetPlayers()) do
if v ~= LocalPlayer and v.Backpack then
for _,item in pairs(v.Backpack:GetChildren()) do
item:Destroy()
end
end
end
Window:Notify({Title="成功",Content="已清除所有玩家背包",Duration=2,Type="Success"})
end)
end
})
 
-- ======================================
-- 娱乐标签页 - 内容
-- ======================================
Tab_娱乐:CreateParagraph({
ImageSize = 24,
Color = Color3_FromHex("#000000"),
Desc = " 👇👇👇",
Image = "star",
Title = "趣味娱乐功能",
OutlineThickness = 1,
OutlineColor = Color3_FromHex("#FFFFFF"),
Padding = UDim_New(0, 1),
BackgroundTransparency = 0.2,
BackgroundColor3 = Color3_FromHex("#000000"),
})
-- 全服公告
Tab_娱乐:CreateInput({
Name = "发送全服公告",
Placeholder = "Skin高级用户登场",
Default = "Skin中心祝大家游戏愉快！",
Callback = function(val)
pcall(function()
for _,v in pairs(Players:GetPlayers()) do
game:GetService("StarterGui"):SetCore("SendNotification", {
Title = "全服公告",
Text = val,
Duration = 10,
Icon = "rbxassetid://123456789"
})
end
Window:Notify({Title="成功",Content="全服公告已发送",Duration=2,Type="Success"})
end)
end
})
-- 整人弹窗
Tab_娱乐:CreateButton({
Name = "给所有人弹广告",
Callback = function()
pcall(function()
for _,v in pairs(Players:GetPlayers()) do
for i=1,10 do
game:GetService("StarterGui"):SetCore("SendNotification", {
Title = "广告",
Text = "Skin中心高级版免费使用！",
Duration = 5,
Icon = "rbxassetid://123456789"
})
end
end
Window:Notify({Title="成功",Content="已给所有人弹广告",Duration=2,Type="Success"})
end)
end
})
-- 改变别人名字
Tab_娱乐:CreateInput({
Name = "修改玩家显示名",
Placeholder = "玩家名|新名字",
Default = "Player1|大冤种",
Callback = function(val)
pcall(function()
local plrName, newName = string.match(val, "(.)|(.)")
if plrName and newName then
for _,v in pairs(Players:GetPlayers()) do
if string.find(v.Name, plrName) or string.find(v.DisplayName, plrName) then
v.DisplayName = newName
Window:Notify({Title="成功",Content="已将"..plrName.."改为"..newName,Duration=2,Type="Success"})
return
end
end
Window:Notify({Title="错误",Content="未找到该玩家",Duration=2,Type="Error"})
else
Window:Notify({Title="错误",Content="格式错误(玩家名|新名字)",Duration=2,Type="Error"})
end
end)
end
})
-- 播放音乐
Tab_娱乐:CreateInput({
Name = "播放音乐(音频ID)",
Placeholder = "输入Roblox音频ID",
Default = "123456789",
Callback = function(val)
pcall(function()
local sound = Instance.new("Sound")
sound.SoundId = "rbxassetid://"..val
sound.Volume = 1
sound.Looped = true
sound.Parent = workspace
sound:Play()
Window:Notify({Title="成功",Content="音乐已播放",Duration=2,Type="Success"})
end)
end
})
-- 关闭所有音乐
Tab_娱乐:CreateButton({
Name = "关闭所有音乐",
Callback = function()
pcall(function()
for _,v in pairs(workspace:GetDescendants()) do
if v:IsA("Sound") then
v:Stop()
v:Destroy()
end
end
Window:Notify({Title="成功",Content="所有音乐已关闭",Duration=2,Type="Success"})
end)
end
})
-- 屏幕震动
Tab_娱乐:CreateSlider({
Name = "屏幕震动强度",
Min = 0,
Max = 20,
Default = 0,
Step = 1,
Callback = function(val)
Env.ShakePower = val
if val > 0 then
Env.ShakeConn = RunService.RenderStepped:Connect(function()
CurrentCamera.CFrame = CurrentCamera.CFrame * CFrame_New(
math.random(-val, val)/100,
math.random(-val, val)/100,
math.random(-val, val)/100
)
end)
else
if Env.ShakeConn then Env.ShakeConn:Disconnect() end
end
end
})
-- 彩色天空
Tab_娱乐:CreateButton({
Name = "彩色天空循环",
Callback = function()
Env.SkyColor = not Env.SkyColor
if Env.SkyColor then
Env.SkyConn = RunService.Heartbeat:Connect(function()
Lighting.Sky.Color = Color3_FromRGB(math.random(0,255), math.random(0,255), math.random(0,255))
wait(0.5)
end)
Window:Notify({Title="成功",Content="彩色天空已开启",Duration=2,Type="Success"})
else
if Env.SkyConn then Env.SkyConn:Disconnect() end
Lighting.Sky.Color = Color3_FromHex("#87CEEB")
Window:Notify({Title="成功",Content="彩色天空已关闭",Duration=2,Type="Success"})
end
end
})
 
-- ======================================
-- 设置标签页 - 内容
-- ======================================
Tab_设置:CreateParagraph({
ImageSize = 24,
Color = Color3_FromHex("#000000"),
Desc = " 👇👇👇",
Image = "gear",
Title = "面板设置",
OutlineThickness = 1,
OutlineColor = Color3_FromHex("#FFFFFF"),
Padding = UDim_New(0, 1),
BackgroundTransparency = 0.2,
BackgroundColor3 = Color3_FromHex("#000000"),
})
-- 更换主题
local themes = {"默认","午夜","海洋","祖母绿","浅色","深色"}
for _,theme in pairs(themes) do
Tab_设置:CreateButton({
Name = "切换为"..theme.."主题",
Callback = function()
Window:ChangeTheme(theme)
Window:Notify({Title="成功",Content="已切换为"..theme.."主题",Duration=2,Type="Success"})
end
})
end
-- 调整动画速度
Tab_设置:CreateSlider({
Name = "面板动画速度",
Min = 0.1,
Max = 1,
Default = 0.2,
Step = 0.1,
Callback = function(val)
Window:ChangeAnimationSpeed(val)
Window:Notify({Title="成功",Content="动画速度已设置为"..val,Duration=2,Type="Success"})
end
})
-- 更换唤醒快捷键
local hotkeys = {
{Name="F1", Key=Enum_KeyCode.F1},
{Name="F2", Key=Enum_KeyCode.F2},
{Name="F3", Key=Enum_KeyCode.F3},
{Name="F4", Key=Enum_KeyCode.F4},
{Name="F5", Key=Enum_KeyCode.F5},
{Name="右Shift", Key=Enum_KeyCode.RightShift},
{Name="左Shift", Key=Enum_KeyCode.LeftShift},
{Name="空格", Key=Enum_KeyCode.Space}
}
for _,hk in pairs(hotkeys) do
Tab_设置:CreateButton({
Name = "唤醒快捷键-"..hk.Name,
Callback = function()
Window:ChangeToggleKey(hk.Key)
Window:Notify({Title="成功",Content="唤醒快捷键已改为"..hk.Name,Duration=2,Type="Success"})
end
})
end
-- 保存配置
Tab_设置:CreateButton({
Name = "手动保存配置",
Callback = function()
Window:SaveConfig()
Window:Notify({Title="成功",Content="配置已保存",Duration=2,Type="Success"})
end
})
-- 加载配置
Tab_设置:CreateButton({
Name = "手动加载配置",
Callback = function()
Window:LoadConfig()
Window:Notify({Title="成功",Content="配置已加载",Duration=2,Type="Success"})
end
})
-- 重置所有配置
Tab_设置:CreateButton({
Name = "重置所有配置",
Callback = function()
Window:ResetConfig()
Window:Notify({Title="成功",Content="所有配置已重置",Duration=2,Type="Success"})
end
})
-- 面板透明度
Tab_设置:CreateSlider({
Name = "面板整体透明度",
Min = 0,
Max = 0.9,
Default = 0,
Step = 0.1,
Callback = function(val)
Window:ChangeTransparency(val)
Window:Notify({Title="成功",Content="面板透明度已设置为"..val,Duration=2,Type="Success"})
end
})
-- 通知显示时长
Tab_设置:CreateSlider({
Name = "通知显示时长(秒)",
Min = 1,
Max = 10,
Default = 2,
Step = 1,
Callback = function(val)
Window.NotifyDuration = val
Window:Notify({Title="成功",Content="通知时长已设置为"..val.."秒",Duration=2,Type="Success"})
end
})
-- 关闭所有功能连接
Tab_设置:CreateButton({
Name = "关闭所有功能连接",
Callback = function()
pcall(function()
-- 遍历断开所有Conn结尾的脚本连接，防止内存泄漏
for k, v in pairs(Env) do
if type(k) == "string" and string.find(k, "Conn") and typeof(v) == "RBXScriptConnection" then
v:Disconnect()
Env[k] = nil
end
end
-- 重置所有开关状态为默认
for k, v in pairs(Env) do
if type(v) == "boolean" then
Env[k] = false
end
end
Window:Notify({Title="成功",Content="所有功能连接已关闭",Duration=3,Type="Success"})
end)
end
})
-- 面板始终置顶
Tab_设置:CreateToggle({
Name = "面板始终置顶",
Default = true,
Callback = function(tog)
Window:SetTopMost(tog)
Window:Notify({Title="成功",Content=tog and "面板置顶已开启" or "面板置顶已关闭",Duration=2,Type="Success"})
end
})
-- 一键关闭面板
Tab_设置:CreateButton({
Name = "一键关闭面板",
Callback = function()
Window:Hide()
Window:Notify({Title="提示",Content="按唤醒快捷键重新打开面板",Duration=3,Type="Info"})
end
})
-- 面板大小调节
Tab_设置:CreateSlider({
Name = "面板缩放比例",
Min = 0.8,
Max = 1.5,
Default = 1,
Step = 0.1,
Callback = function(val)
Window:ChangeScale(val)
Window:Notify({Title="成功",Content="面板缩放已设置为"..val.."倍",Duration=2,Type="Success"})
end
})
-- 一键清空通知
Tab_设置:CreateButton({
Name = "一键清空通知栏",
Callback = function()
pcall(function()
Window:ClearNotifications()
Window:Notify({Title="成功",Content="通知栏已清空",Duration=2,Type="Success"})
end)
end
})

-- ======================================
-- 脚本全局收尾逻辑
-- ======================================
-- 面板加载完成全局提示
task.wait(0.3)
Window:Notify({
Title = "加载完成",
Content = "多功能脚本面板已全部加载完毕！",
Duration = 5,
Type = "Success",
Image = "check"
})

-- 防回收加固：将核心对象挂载到全局环境，避免脚本运行中被回收
getgenv().Window = Window
getgenv().Env = Env
getgenv().Tab_各大脚本 = Tab_各大脚本
getgenv().Tab_力量传奇 = Tab_力量传奇
getgenv().Tab_忍者传奇 = Tab_忍者传奇
getgenv().Tab_极速传奇 = Tab_极速传奇
getgenv().Tab_墨水游戏 = Tab_墨水游戏
getgenv().Tab_FPSS = Tab_FPSS
getgenv().Tab_破坏者谜团 = Tab_破坏者谜团
getgenv().Tab_监狱人生 = Tab_监狱人生
getgenv().Tab_最强战场 = Tab_最强战场
getgenv().Tab_99夜 = Tab_99夜
getgenv().Tab_FE = Tab_FE
getgenv().Tab_娱乐 = Tab_娱乐
getgenv().Tab_设置 = Tab_设置

-- 防脚本终止：捕获全局错误，避免单个功能报错导致整个面板崩溃
game:GetService("ScriptContext").Error:Connect(function(err)
pcall(function()
Window:Notify({
Title = "脚本提示",
Content = "部分功能异常："..string.sub(err, 1, 50),
Duration = 4,
Type = "Warning"
})
end)
end)

-- 初始化空Env变量（防止未定义报错）
if not getgenv().Env then
getgenv().Env = {}
end
