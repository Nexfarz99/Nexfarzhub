-- ==========================================
-- NEXFARZ HUB v3.1 (THE EXPLOIT & ANTI-CLIP UPDATE)
-- ==========================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()
local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui")

-- 1. INSTANCE UTAMA UI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NexfarzHubUI_V3"
ScreenGui.Parent = PlayerGui
ScreenGui.ResetOnSpawn = false

local isMinimized = false
local isFullScreen = false
local originalSize = UDim2.new(0.5, 0, 0.6, 0)
local originalPosition = UDim2.new(0.5, 0, 0.5, 0)

-- Variabel Fitur (States)
local EspHighlightEnabled = false
local EspNameEnabled = false
local NoclipEnabled = false
local FlyEnabled = false
local FlySpeed = 50
local SelectedPlayerToTeleport = ""

-- Helper UI Corner
local function addCorner(parent, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, radius or 8)
    corner.Parent = parent
    return corner
end

-- ==========================================
-- 2. SCREEN LOADING (NEXFARZ HUB)
-- ==========================================
local LoadingFrame = Instance.new("Frame")
LoadingFrame.Parent = ScreenGui
LoadingFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
LoadingFrame.Size = UDim2.new(1, 0, 1, 0)
LoadingFrame.ZIndex = 10

local LoadingText = Instance.new("TextLabel")
LoadingText.Parent = LoadingFrame
LoadingText.BackgroundTransparency = 1
LoadingText.Position = UDim2.new(0.5, 0, 0.45, 0)
LoadingText.AnchorPoint = Vector2.new(0.5, 0.5)
LoadingText.Font = Enum.Font.SourceSansBold
LoadingText.Text = "Nexfarz Hub"
LoadingText.TextColor3 = Color3.fromRGB(255, 255, 255)
LoadingText.TextSize = 45

local ProgressBarBg = Instance.new("Frame")
ProgressBarBg.Parent = LoadingFrame
ProgressBarBg.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
ProgressBarBg.Position = UDim2.new(0.5, 0, 0.55, 0)
ProgressBarBg.AnchorPoint = Vector2.new(0.5, 0.5)
ProgressBarBg.Size = UDim2.new(0.4, 0, 0.02, 0)
addCorner(ProgressBarBg, 4)

local ProgressBar = Instance.new("Frame")
ProgressBar.Parent = ProgressBarBg
ProgressBar.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
ProgressBar.Size = UDim2.new(0, 0, 1, 0)
addCorner(ProgressBar, 4)

-- ==========================================
-- 3. MENU UTAMA (MAIN FRAME)
-- ==========================================
local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.Position = originalPosition
MainFrame.Size = originalSize
MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true
addCorner(MainFrame, 10)

-- Title Bar
local TitleBar = Instance.new("Frame")
TitleBar.Parent = MainFrame
TitleBar.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
TitleBar.Size = UDim2.new(1, 0, 0, 35)
addCorner(TitleBar, 10)

local TitleFix = Instance.new("Frame")
TitleFix.Parent = TitleBar
TitleFix.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
TitleFix.BorderSizePixel = 0
TitleFix.Position = UDim2.new(0, 0, 0.5, 0)
TitleFix.Size = UDim2.new(1, 0, 0.5, 0)

local TitleText = Instance.new("TextLabel")
TitleText.Parent = TitleBar
TitleText.BackgroundTransparency = 1
TitleText.Position = UDim2.new(0, 12, 0, 0)
TitleText.Size = UDim2.new(0.5, 0, 1, 0)
TitleText.Font = Enum.Font.SourceSansBold
TitleText.Text = "Nexfarz Hub v3.1"
TitleText.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleText.TextSize = 16
TitleText.TextXAlignment = Enum.TextXAlignment.Left

-- Top Bar Buttons Container
local ButtonContainer = Instance.new("Frame")
ButtonContainer.Parent = TitleBar
ButtonContainer.BackgroundTransparency = 1
ButtonContainer.Position = UDim2.new(1, -105, 0, 0)
ButtonContainer.Size = UDim2.new(0, 100, 1, 0)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = ButtonContainer
CloseBtn.BackgroundTransparency = 1
CloseBtn.Position = UDim2.new(0.66, 0, 0, 0)
CloseBtn.Size = UDim2.new(0.33, 0, 1, 0)
CloseBtn.Font = Enum.Font.SourceSansBold
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 75, 75)
CloseBtn.TextSize = 16

local FullBtn = Instance.new("TextButton")
FullBtn.Parent = ButtonContainer
FullBtn.BackgroundTransparency = 1
FullBtn.Position = UDim2.new(0.33, 0, 0, 0)
FullBtn.Size = UDim2.new(0.33, 0, 1, 0)
FullBtn.Font = Enum.Font.SourceSans
FullBtn.Text = "⬜"
FullBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
FullBtn.TextSize = 12

local MiniBtn = Instance.new("TextButton")
MiniBtn.Parent = ButtonContainer
MiniBtn.BackgroundTransparency = 1
MiniBtn.Position = UDim2.new(0, 0, 0, 0)
MiniBtn.Size = UDim2.new(0.33, 0, 1, 0)
MiniBtn.Font = Enum.Font.SourceSansBold
MiniBtn.Text = "—"
MiniBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
MiniBtn.TextSize = 12

-- ==========================================
-- 4. SISTEM TAB SIDEBAR (Kiri) & KONTEN (Kanan)
-- ==========================================
local Sidebar = Instance.new("Frame")
Sidebar.Parent = MainFrame
Sidebar.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Sidebar.Position = UDim2.new(0, 0, 0, 35)
Sidebar.Size = UDim2.new(0.2, 0, 1, -35)

local ContentContainer = Instance.new("Frame")
ContentContainer.Parent = MainFrame
ContentContainer.BackgroundTransparency = 1
ContentContainer.Position = UDim2.new(0.2, 0, 0, 35)
ContentContainer.Size = UDim2.new(0.8, 0, 1, -35)

local MainTabFrame = Instance.new("ScrollingFrame")
MainTabFrame.Parent = ContentContainer
MainTabFrame.BackgroundTransparency = 1
MainTabFrame.Size = UDim2.new(1, 0, 1, 0)
MainTabFrame.CanvasSize = UDim2.new(0, 0, 1.2, 0)
MainTabFrame.ScrollBarThickness = 4
MainTabFrame.Visible = true

local EspTabFrame = Instance.new("Frame")
EspTabFrame.Parent = ContentContainer
EspTabFrame.BackgroundTransparency = 1
EspTabFrame.Size = UDim2.new(1, 0, 1, 0)
EspTabFrame.Visible = false

local MainLayout = Instance.new("UIListLayout")
MainLayout.Parent = MainTabFrame
MainLayout.SortOrder = Enum.SortOrder.LayoutOrder
MainLayout.Padding = UDim.new(0, 10)

local Padding = Instance.new("UIPadding")
Padding.Parent = MainTabFrame
Padding.PaddingTop = UDim.new(0, 10)
Padding.PaddingLeft = UDim.new(0, 15)
Padding.PaddingRight = UDim.new(0, 15)

-- Tombol Navigasi Sidebar
local MainTabBtn = Instance.new("TextButton")
MainTabBtn.Parent = Sidebar
MainTabBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
MainTabBtn.Size = UDim2.new(0.9, 0, 0, 35)
MainTabBtn.Position = UDim2.new(0.05, 0, 0.05, 0)
MainTabBtn.Font = Enum.Font.SourceSansBold
MainTabBtn.Text = "Main"
MainTabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MainTabBtn.TextSize = 14
addCorner(MainTabBtn, 5)

local EspTabBtn = Instance.new("TextButton")
EspTabBtn.Parent = Sidebar
EspTabBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
EspTabBtn.Size = UDim2.new(0.9, 0, 0, 35)
EspTabBtn.Position = UDim2.new(0.05, 0, 0.18, 0)
EspTabBtn.Font = Enum.Font.SourceSansBold
EspTabBtn.Text = "ESP"
EspTabBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
EspTabBtn.TextSize = 14
addCorner(EspTabBtn, 5)

MainTabBtn.MouseButton1Click:Connect(function()
    MainTabFrame.Visible = true; EspTabFrame.Visible = false
    MainTabBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40); EspTabBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
end)
EspTabBtn.MouseButton1Click:Connect(function()
    MainTabFrame.Visible = false; EspTabFrame.Visible = true
    MainTabBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35); EspTabBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
end)

-- ==========================================
-- 5. ISI KONTEN TAB MAIN (COMPONENTS)
-- ==========================================

-- A. SPEED HACK
local SpeedContainer = Instance.new("Frame")
SpeedContainer.Size = UDim2.new(1, 0, 0, 40)
SpeedContainer.BackgroundTransparency = 1
SpeedContainer.Parent = MainTabFrame

local SpeedLabel = Instance.new("TextLabel")
SpeedLabel.Size = UDim2.new(0.4, 0, 1, 0)
SpeedLabel.BackgroundTransparency = 1
SpeedLabel.Font = Enum.Font.SourceSansBold
SpeedLabel.Text = "Speed Hack:"
SpeedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedLabel.TextSize = 16
SpeedLabel.TextXAlignment = Enum.TextXAlignment.Left
SpeedLabel.Parent = SpeedContainer

local SpeedInput = Instance.new("TextBox")
SpeedInput.Size = UDim2.new(0.55, 0, 1, 0)
SpeedInput.Position = UDim2.new(0.45, 0, 0, 0)
SpeedInput.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
SpeedInput.Font = Enum.Font.SourceSans
SpeedInput.Text = "16"
SpeedInput.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedInput.TextSize = 16
addCorner(SpeedInput, 5)
SpeedInput.Parent = SpeedContainer

-- B. JUMP POWER
local JumpContainer = Instance.new("Frame")
JumpContainer.Size = UDim2.new(1, 0, 0, 40)
JumpContainer.BackgroundTransparency = 1
JumpContainer.Parent = MainTabFrame

local JumpLabel = Instance.new("TextLabel")
JumpLabel.Size = UDim2.new(0.4, 0, 1, 0)
JumpLabel.BackgroundTransparency = 1
JumpLabel.Font = Enum.Font.SourceSansBold
JumpLabel.Text = "Jump Power:"
JumpLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
JumpLabel.TextSize = 16
JumpLabel.TextXAlignment = Enum.TextXAlignment.Left
JumpLabel.Parent = JumpContainer

local JumpInput = Instance.new("TextBox")
JumpInput.Size = UDim2.new(0.55, 0, 1, 0)
JumpInput.Position = UDim2.new(0.45, 0, 0, 0)
JumpInput.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
JumpInput.Font = Enum.Font.SourceSans
JumpInput.Text = "50"
JumpInput.TextColor3 = Color3.fromRGB(255, 255, 255)
JumpInput.TextSize = 16
addCorner(JumpInput, 5)
JumpInput.Parent = JumpContainer

-- C. NOCLIP TOGGLE
local NoclipBtn = Instance.new("TextButton")
NoclipBtn.Size = UDim2.new(1, 0, 0, 40)
NoclipBtn.BackgroundColor3 = Color3.fromRGB(255, 75, 75)
NoclipBtn.Font = Enum.Font.SourceSansBold
NoclipBtn.Text = "Noclip: OFF"
NoclipBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
NoclipBtn.TextSize = 16
addCorner(NoclipBtn, 6)
NoclipBtn.Parent = MainTabFrame

-- D. FLY TOGGLE
local FlyBtn = Instance.new("TextButton")
FlyBtn.Size = UDim2.new(1, 0, 0, 40)
FlyBtn.BackgroundColor3 = Color3.fromRGB(255, 75, 75)
FlyBtn.Font = Enum.Font.SourceSansBold
FlyBtn.Text = "Fly: OFF"
FlyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FlyBtn.TextSize = 16
addCorner(FlyBtn, 6)
FlyBtn.Parent = MainTabFrame

-- E. TELEPORT SECTION
local TpTitle = Instance.new("TextLabel")
TpTitle.Size = UDim2.new(1, 0, 0, 25)
TpTitle.BackgroundTransparency = 1
TpTitle.Font = Enum.Font.SourceSansBold
TpTitle.Text = "—— Teleport Player ——"
TpTitle.TextColor3 = Color3.fromRGB(150, 150, 150)
TpTitle.TextSize = 14
TpTitle.Parent = MainTabFrame

local PlayerListFrame = Instance.new("ScrollingFrame")
PlayerListFrame.Size = UDim2.new(1, 0, 0, 100)
PlayerListFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
PlayerListFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
PlayerListFrame.ScrollBarThickness = 4
addCorner(PlayerListFrame, 5)
PlayerListFrame.Parent = MainTabFrame

local ListLayout = Instance.new("UIListLayout")
ListLayout.Parent = PlayerListFrame

local TpActionContainer = Instance.new("Frame")
TpActionContainer.Size = UDim2.new(1, 0, 0, 35)
TpActionContainer.BackgroundTransparency = 1
TpActionContainer.Parent = MainTabFrame

local RefreshPlayerBtn = Instance.new("TextButton")
RefreshPlayerBtn.Size = UDim2.new(0.45, 0, 1, 0)
RefreshPlayerBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
RefreshPlayerBtn.Font = Enum.Font.SourceSansBold
RefreshPlayerBtn.Text = "Refresh List"
RefreshPlayerBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
RefreshPlayerBtn.TextSize = 14
addCorner(RefreshPlayerBtn, 5)
RefreshPlayerBtn.Parent = TpActionContainer

local TeleportBtn = Instance.new("TextButton")
TeleportBtn.Size = UDim2.new(0.5, 0, 1, 0)
TeleportBtn.Position = UDim2.new(0.5, 0, 0, 0)
TeleportBtn.BackgroundColor3 = Color3.fromRGB(255, 170, 0)
TeleportBtn.Font = Enum.Font.SourceSansBold
TeleportBtn.Text = "Teleport to Player"
TeleportBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
TeleportBtn.TextSize = 14
addCorner(TeleportBtn, 5)
TeleportBtn.Parent = TpActionContainer

-- ==========================================
-- 6. ISI TAB ESP
-- ==========================================
local ToggleHighlight = Instance.new("TextButton")
ToggleHighlight.Parent = EspTabFrame
ToggleHighlight.BackgroundColor3 = Color3.fromRGB(255, 75, 75)
ToggleHighlight.Size = UDim2.new(0.9, 0, 0, 40)
ToggleHighlight.Position = UDim2.new(0.05, 0, 0.1, 0)
ToggleHighlight.Font = Enum.Font.SourceSansBold
ToggleHighlight.Text = "ESP Highlight: OFF"
ToggleHighlight.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleHighlight.TextSize = 16
addCorner(ToggleHighlight, 6)

local ToggleName = Instance.new("TextButton")
ToggleName.Parent = EspTabFrame
ToggleName.BackgroundColor3 = Color3.fromRGB(255, 75, 75)
ToggleName.Size = UDim2.new(0.9, 0, 0, 40)
ToggleName.Position = UDim2.new(0.05, 0, 0.28, 0)
ToggleName.Font = Enum.Font.SourceSansBold
ToggleName.Text = "ESP Name: OFF"
ToggleName.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleName.TextSize = 16
addCorner(ToggleName, 6)

-- ==========================================
-- 7. LOGIKA ENGINE CORE (FITUR EXPLOIT & FIXED NOCLIP)
-- ==========================================
RunService.Stepped:Connect(function()
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    
    if hum then
        local customSpeed = tonumber(SpeedInput.Text)
        local customJump = tonumber(JumpInput.Text)
        if customSpeed then hum.WalkSpeed = customSpeed end
        if customJump then 
            hum.JumpPower = customJump 
            hum.UseJumpPower = true
        end
    end
    
    -- LOGIKA PERBAIKAN NOCLIP AGRESIF UNTUK VIOLENCE DISTRICT
    if NoclipEnabled and char then
        for _, part in pairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

NoclipBtn.MouseButton1Click:Connect(function()
    NoclipEnabled = not NoclipEnabled
    NoclipBtn.BackgroundColor3 = NoclipEnabled and Color3.fromRGB(75, 255, 75) or Color3.fromRGB(255, 75, 75)
    NoclipBtn.Text = NoclipEnabled and "Noclip: ON" or "Noclip: OFF"
    if not NoclipEnabled and LocalPlayer.Character then
        for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = true end
        end
    end
end)

local BodyGyro, BodyVelocity
workspace.CurrentCamera:GetPropertyChangedSignal("CFrame"):Connect(function()
    if FlyEnabled and BodyGyro then BodyGyro.cframe = workspace.CurrentCamera.CFrame end
end)

task.spawn(function()
    while task.wait() do
        if FlyEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = LocalPlayer.Character.HumanoidRootPart
            local cam = workspace.CurrentCamera
            if not BodyGyro then
                BodyGyro = Instance.new("BodyGyro", hrp)
                BodyGyro.maxTorque = Vector3.new(9e9, 9e9, 9e9)
                BodyGyro.cframe = cam.CFrame
            end
            if not BodyVelocity then
                BodyVelocity = Instance.new("BodyVelocity", hrp)
                BodyVelocity.maxForce = Vector3.new(9e9, 9e9, 9e9)
                BodyVelocity.velocity = Vector3.new(0, 0.1, 0)
            end
            local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            local moveDir = hum and hum.MoveDirection or Vector3.new(0,0,0)
            if moveDir.Magnitude > 0 then
                BodyVelocity.velocity = cam.CFrame.LookVector * (moveDir.Magnitude * FlySpeed)
            else
                BodyVelocity.velocity = Vector3.new(0, 0.1, 0)
            end
        else
            if BodyGyro then BodyGyro:Destroy(); BodyGyro = nil end
            if BodyVelocity then BodyVelocity:Destroy(); BodyVelocity = nil end
        end
    end
end)

FlyBtn.MouseButton1Click:Connect(function()
    FlyEnabled = not FlyEnabled
    FlyBtn.BackgroundColor3 = FlyEnabled and Color3.fromRGB(75, 255, 75) or Color3.fromRGB(255, 75, 75)
    FlyBtn.Text = FlyEnabled and "Fly: ON" or "Fly: OFF"
end)

local function updatePlayerList()
    for _, child in pairs(PlayerListFrame:GetChildren()) do if child:IsA("TextButton") then child:Destroy() end end
    local count = 0
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            count = count + 1
            local pBtn = Instance.new("TextButton")
            pBtn.Size = UDim2.new(1, 0, 0, 25)
            pBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
            pBtn.Font = Enum.Font.SourceSans
            pBtn.Text = p.Name
            pBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
            pBtn.TextSize = 14
            pBtn.Parent = PlayerListFrame
            pBtn.MouseButton1Click:Connect(function()
                for _, b in pairs(PlayerListFrame:GetChildren()) do if b:IsA("TextButton") then b.BackgroundColor3 = Color3.fromRGB(50, 50, 50) end end
                pBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
                SelectedPlayerToTeleport = p.Name
            end)
        end
    end
    PlayerListFrame.CanvasSize = UDim2.new(0, 0, 0, count * 25)
end

RefreshPlayerBtn.MouseButton1Click:Connect(updatePlayerList)
TeleportBtn.MouseButton1Click:Connect(function()
    if SelectedPlayerToTeleport ~= "" then
        local targetPlayer = Players:FindFirstChild(SelectedPlayerToTeleport)
        if targetPlayer and targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart") and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            LocalPlayer.Character.HumanoidRootPart.CFrame = targetPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, -3)
        end
    end
end)

-- ==========================================
-- 8. ENGINE ESP & KONTROL WINDOWS
-- ==========================================
local function applyEsp(player)
    if player == LocalPlayer then return end
    player.CharacterAdded:Connect(function(char)
        task.wait(0.5)
        local teamColor = player.TeamColor and player.TeamColor.Color or Color3.fromRGB(255, 255, 255)
        local highlight = Instance.new("Highlight", char)
        highlight.Name = "TestHub_Highlight"; highlight.FillColor = teamColor; highlight.Enabled = EspHighlightEnabled
        local billboard = Instance.new("BillboardGui", char)
        billboard.Name = "TestHub_NameTag"; billboard.Adornee = char:FindFirstChild("Head"); billboard.Size = UDim2.new(0, 200, 0, 50); billboard.StudsOffset = Vector3.new(0, 2.5, 0); billboard.AlwaysOnTop = true; billboard.Enabled = EspNameEnabled
        local nameLabel = Instance.new("TextLabel", billboard)
        nameLabel.BackgroundTransparency = 1; nameLabel.Size = UDim2.new(1, 0, 1, 0); nameLabel.Font = Enum.Font.SourceSansBold; nameLabel.Text = player.Name; nameLabel.TextColor3 = teamColor; nameLabel.TextSize = 14; nameLabel.TextStrokeTransparency = 0
    end)
end
Players.PlayerAdded:Connect(applyEsp)
for _, p in pairs(Players:GetPlayers()) do applyEsp(p) end

ToggleHighlight.MouseButton1Click:Connect(function()
    EspHighlightEnabled = not EspHighlightEnabled
    ToggleHighlight.BackgroundColor3 = EspHighlightEnabled and Color3.fromRGB(75, 255, 75) or Color3.fromRGB(255, 75, 75)
    ToggleHighlight.Text = EspHighlightEnabled and "ESP Highlight: ON" or "ESP Highlight: OFF"
    for _, p in pairs(Players:GetPlayers()) do if p.Character and p.Character:FindFirstChild("TestHub_Highlight") then p.Character.TestHub_Highlight.Enabled = EspHighlightEnabled end end
end)

ToggleName.MouseButton1Click:Connect(function()
    EspNameEnabled = not EspNameEnabled
    ToggleName.BackgroundColor3 = EspNameEnabled and Color3.fromRGB(75, 255, 75) or Color3.fromRGB(255, 75, 75)
    ToggleName.Text = EspNameEnabled and "ESP Name: ON" or "ESP Name: OFF"
    for _, p in pairs(Players:GetPlayers()) do if p.Character and p.Character:FindFirstChild("TestHub_NameTag") then p.Character.TestHub_NameTag.Enabled = EspNameEnabled end end
end)

CloseBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)
MiniBtn.MouseButton1Click:Connect(function()
    if not isFullScreen then
        isMinimized = not isMinimized
        ContentContainer.Visible = not isMinimized; Sidebar.Visible = not isMinimized
        MainFrame:TweenSize(isMinimized and UDim2.new(originalSize.X.Scale, 0, 0, 35) or originalSize, "Out", "Quad", 0.2, true)
        MiniBtn.Text = isMinimized and "＋" or "—"
    end
end)
FullBtn.MouseButton1Click:Connect(function()
    if not isMinimized then
        isFullScreen = not isFullScreen
        MainFrame.Draggable = not isFullScreen
        if isFullScreen then originalPosition = MainFrame.Position end
        MainFrame:TweenPosition(isFullScreen and UDim2.new(0.5, 0, 0.5, 0) or originalPosition, "Out", "Quad", 0.2, true)
        MainFrame:TweenSize(isFullScreen and UDim2.new(1, 0, 1, 0) or originalSize, "Out", "Quad", 0.2, true)
        FullBtn.Text = isFullScreen and "❐" or "⬜"
    end
end)

-- JALANKAN LOADING SCREEN
task.spawn(function()
    local tween = TweenService:Create(ProgressBar, TweenInfo.new(3, Enum.EasingStyle.Linear), {Size = UDim2.new(1, 0, 1, 0)})
    tween:Play(); tween.Completed:Wait()
    local fade = TweenService:Create(LoadingFrame, TweenInfo.new(0.5), {BackgroundTransparency = 1})
    TweenService:Create(LoadingText, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
    TweenService:Create(ProgressBarBg, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
    TweenService:Create(ProgressBar, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
    fade:Play(); fade.Completed:Wait()
    LoadingFrame:Destroy(); MainFrame.Visible = true
    updatePlayerList()
end)
