-- [[ A.E.C GUI - PRIVATE BUILD FOR JOAQUIN ]]
-- [[ DESIGNED BY CACAO DEV ]]

local P = game:GetService("Players")
local TS = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local RS = game:GetService("ReplicatedStorage")
local lp = P.LocalPlayer

-- LOGO DE A.E.C (Decal ID: 153026852)
local AEC_LOGO_ID = "rbxassetid://153026852"

-- 1. INTRO EXCLUSIVA (Texto Blanco, Joaquín)
local introGui = Instance.new("ScreenGui", lp.PlayerGui)
local introText = Instance.new("TextLabel", introGui)
introText.Size = UDim2.new(1, 0, 1, 0)
introText.BackgroundTransparency = 1
introText.Text = "A.E.C GUI | Joaquin"
introText.TextColor3 = Color3.new(1, 1, 1)
introText.Font = Enum.Font.Code
introText.TextSize = 35
introText.TextTransparency = 1

TweenService:Create(introText, TweenInfo.new(1.2), {TextTransparency = 0}):Play()
task.wait(2.2)
TweenService:Create(introText, TweenInfo.new(0.8), {TextTransparency = 1}):Play()
task.wait(0.5)
introGui:Destroy()

-- 2. GUI PRINCIPAL (Estilo Hesiz AEC)
local sg = Instance.new("ScreenGui", lp.PlayerGui)
sg.Name = "AEC_GUI_Joaquin"

local main = Instance.new("Frame", sg)
main.Size = UDim2.new(0, 300, 0, 260)
main.Position = UDim2.new(0.5, -150, 0.4, -130)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
main.BorderSizePixel = 0
main.ClipsDescendants = true
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 6)
local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(0, 255, 150)
stroke.Thickness = 1.2

-- BARRA DE TÍTULO (Arrastrable)
local topBar = Instance.new("Frame", main)
topBar.Size = UDim2.new(1, 0, 0, 28)
topBar.BackgroundColor3 = Color3.fromRGB(20, 20, 20)

local logoImage = Instance.new("ImageLabel", topBar)
logoImage.Size = UDim2.new(0, 20, 0, 20)
logoImage.Position = UDim2.new(0, 5, 0.5, -10)
logoImage.Image = AEC_LOGO_ID
logoImage.BackgroundTransparency = 1

local tLabel = Instance.new("TextLabel", topBar)
tLabel.Text = "  A.E.C GUI"
tLabel.TextColor3 = Color3.fromRGB(0, 255, 150)
tLabel.Size = UDim2.new(1, -60, 1, 0)
tLabel.Position = UDim2.new(0, 30, 0, 0)
tLabel.BackgroundTransparency = 1
tLabel.Font = Enum.Font.Code
tLabel.TextXAlignment = "Left"
tLabel.TextSize = 12

-- BOTÓN MINIMIZAR
local minBtn = Instance.new("TextButton", topBar)
minBtn.Size = UDim2.new(0, 25, 1, 0)
minBtn.Position = UDim2.new(1, -25, 0, 0)
minBtn.Text = "-"
minBtn.TextColor3 = Color3.new(1, 1, 1)
minBtn.BackgroundTransparency = 1
minBtn.TextSize = 20

-- CONTENEDOR DE FUNCIONES
local content = Instance.new("Frame", main)
content.Size = UDim2.new(1, -10, 1, -35)
content.Position = UDim2.new(0, 5, 0, 32)
content.BackgroundTransparency = 1

local layout = Instance.new("UIListLayout", content)
layout.Padding = UDim.new(0, 5)
layout.SortOrder = Enum.SortOrder.LayoutOrder

-- 3. FUNCIONES DE ELITE (Hacks)
local isFlingActive = false
local isGodActive = false
local isJumpActive = false
local isNoclipActive = false
local isAimActive = false

-- Función para agregar botones de hack
local function createHackBtn(txt, callback)
    local b = Instance.new("TextButton", content)
    b.Size = UDim2.new(1, 0, 0, 30)
    b.Text = txt
    b.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Font = Enum.Font.Code
    b.TextSize = 12
    Instance.new("UICorner", b)
    b.MouseButton1Click:Connect(function() callback(b) end)
    return b
end

-- ANTI-FLING PRO
createHackBtn("ANTI-FLING: OFF", function(b)
    isFlingActive = not isFlingActive
    b.Text = isFlingActive and "ANTI-FLING: ON ✅" or "ANTI-FLING: OFF"
    b.TextColor3 = isFlingActive and Color3.fromRGB(0, 255, 150) or Color3.new(1, 1, 1)
    if isFlingActive then
        lp.Character.HumanoidRootPart.CustomPhysicalProperties = PhysicalProperties.new(0, 0, 0, 0, 0)
    else
        lp.Character.HumanoidRootPart.CustomPhysicalProperties = nil
    end
end)

-- GODMODE (Inmortalidad)
createHackBtn("GODMODE: OFF", function(b)
    isGodActive = not isGodActive
    b.Text = isGodActive and "GODMODE: ON ✅" or "GODMODE: OFF"
    b.TextColor3 = isGodActive and Color3.fromRGB(0, 255, 150) or Color3.new(1, 1, 1)
    if isGodActive then
        local currentHealth = lp.Character.Humanoid.Health
        lp.Character.Humanoid.MaxHealth = math.huge
        lp.Character.Humanoid.Health = math.huge
    else
        lp.Character.Humanoid.MaxHealth = 100
        lp.Character.Humanoid.Health = 100
    end
end)

-- INFINITE JUMP
createHackBtn("INFINITE JUMP: OFF", function(b)
    isJumpActive = not isJumpActive
    b.Text = isJumpActive and "INF JUMP: ON ✅" or "INF JUMP: OFF"
    b.TextColor3 = isJumpActive and Color3.fromRGB(0, 255, 150) or Color3.new(1, 1, 1)
end)
UIS.JumpRequest:Connect(function()
    if isJumpActive then lp.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping) end
end)

-- NOCLIP
createHackBtn("NOCLIP: OFF", function(b)
    isNoclipActive = not isNoclipActive
    b.Text = isNoclipActive and "NOCLIP: ON ✅" or "NOCLIP: OFF"
    b.TextColor3 = isNoclipActive and Color3.fromRGB(0, 255, 150) or Color3.new(1, 1, 1)
end)
game:GetService("RunService").Stepped:Connect(function()
    if isNoclipActive and lp.Character then
        for _, v in pairs(lp.Character:GetDescendants()) do
            if v:IsA("BasePart") then v.CanCollide = false end
        end
    end
end)

-- LEGIT AIMBOT (Imán de mira discreto)
createHackBtn("AIMBOT (LEGIT): OFF", function(b)
    isAimActive = not isAimActive
    b.Text = isAimActive and "AIMBOT: ON ✅" or "AIMBOT: OFF"
    b.TextColor3 = isAimActive and Color3.fromRGB(0, 255, 150) or Color3.new(1, 1, 1)
end)
game:GetService("RunService").RenderStepped:Connect(function()
    if isAimActive and UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        local nearest = nil
        local minDist = math.huge
        for _, p in pairs(P:GetPlayers()) do
            if p ~= lp and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p.Character.Humanoid.Health > 0 then
                local dist = (lp.Character.HumanoidRootPart.Position - p.Character.HumanoidRootPart.Position).Magnitude
                if dist < 200 and dist < minDist then
                    minDist = dist
                    nearest = p
                end
            end
        end
        if nearest then
            local camera = workspace.CurrentCamera
            camera.CFrame = camera.CFrame:Lerp(CFrame.new(camera.CFrame.Position, nearest.Character.HumanoidRootPart.Position), 0.1)
        end
    end
end)

-- 4. MINIMIZAR Y DRAG LOGIC
local isMin = false
local function toggleMin()
    isMin = not isMin
    content.Visible = not isMin
    main:TweenSize(isMin and UDim2.new(0, 300, 0, 35) or UDim2.new(0, 300, 0, 260), "Out", "Quart", 0.3, true)
end

minBtn.MouseButton1Click:Connect(toggleMin)
UIS.InputBegan:Connect(function(i) if i.KeyCode == Enum.KeyCode.M then toggleMin() end end)

-- DRAG SYSTEM (Mover GUI)
local dragging, dStart, sPos
topBar.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = true dStart = i.Position sPos = main.Position end
end)
UIS.InputChanged:Connect(function(i)
    if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then
        local del = i.Position - dStart
        main.Position = UDim2.new(sPos.X.Scale, sPos.X.Offset + del.X, sPos.Y.Scale, sPos.Y.Offset + delta.Y)
    end
end)
UIS.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end end)
