-- PROGG HUB v1.0
-- Функції: SpeedHack, Fly, Invisible
-- Керування: GUI + гарячі клавіші

local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local humanoid = char:WaitForChild("Humanoid")
local root = char:WaitForChild("HumanoidRootPart")

-- === ЗМІННІ ===
local speedEnabled = false
local flyEnabled = false
local invisEnabled = false
local flySpeed = 50
local defaultSpeed = 16

-- === GUI ===
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = player.PlayerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 250, 0, 300)
frame.Position = UDim2.new(0.5, -125, 0.5, -150)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
frame.BackgroundTransparency = 0.15
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = screenGui

-- Заголовок
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
title.Text = "PROGG HUB"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = frame

-- Функція створення кнопок
local function createButton(text, yPos, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.8, 0, 0, 40)
    btn.Position = UDim2.new(0.1, 0, 0, yPos)
    btn.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextScaled = true
    btn.Font = Enum.Font.Gotham
    btn.Parent = frame
    btn.MouseButton1Click:Connect(callback)
    return btn
end

-- === SPEEDHACK ===
local speedBtn = createButton("СПІДХАК: ВИКЛ", 50, function()
    speedEnabled = not speedEnabled
    if speedEnabled then
        humanoid.WalkSpeed = 50
        speedBtn.Text = "СПІДХАК: ВКЛ"
        speedBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
    else
        humanoid.WalkSpeed = defaultSpeed
        speedBtn.Text = "СПІДХАК: ВИКЛ"
        speedBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
    end
end)

-- === FLY ===
local flyBtn = createButton("ФЛАЙ: ВИКЛ", 110, function()
    flyEnabled = not flyEnabled
    if flyEnabled then
        flyBtn.Text = "ФЛАЙ: ВКЛ"
        flyBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        -- Створюємо BodyVelocity
        local bv = Instance.new("BodyVelocity")
        bv.MaxForce = Vector3.new(1e6, 1e6, 1e6)
        bv.Velocity = Vector3.new(0, 0, 0)
        bv.Parent = root
        root.Anchored = false
        
        -- Цикл польоту
        game:GetService("RunService").RenderStepped:Connect(function()
            if flyEnabled then
                local move = Vector3.new(0, 0, 0)
                if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.W) then move = move + root.CFrame.LookVector * flySpeed end
                if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.S) then move = move - root.CFrame.LookVector * flySpeed end
                if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.A) then move = move - root.CFrame.RightVector * flySpeed end
                if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.D) then move = move + root.CFrame.RightVector * flySpeed end
                if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.E) then move = move + Vector3.new(0, flySpeed, 0) end
                if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.Q) then move = move - Vector3.new(0, flySpeed, 0) end
                bv.Velocity = move
                root.Anchored = false
            else
                bv.Velocity = Vector3.new(0, 0, 0)
            end
        end)
    else
        flyBtn.Text = "ФЛАЙ: ВИКЛ"
        flyBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
        if root:FindFirstChild("BodyVelocity") then root.BodyVelocity:Destroy() end
    end
end)

-- === ІНВІЗ ===
local invisBtn = createButton("ІНВІЗ: ВИКЛ", 170, function()
    invisEnabled = not invisEnabled
    if invisEnabled then
        char:WaitForChild("Head").Transparency = 1
        for _, part in pairs(char:GetChildren()) do
            if part:IsA("BasePart") then
                part.Transparency = 1
            end
        end
        invisBtn.Text = "ІНВІЗ: ВКЛ"
        invisBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
    else
        char:WaitForChild("Head").Transparency = 0
        for _, part in pairs(char:GetChildren()) do
            if part:IsA("BasePart") then
                part.Transparency = 0
            end
        end
        invisBtn.Text = "ІНВІЗ: ВИКЛ"
        invisBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
    end
end)

-- === ГАРЯЧІ КЛАВІШІ ===
game:GetService("UserInputService").InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.F then
        flyBtn.MouseButton1Click:Fire()
    end
    if input.KeyCode == Enum.KeyCode.R then
        speedBtn.MouseButton1Click:Fire()
    end
    if input.KeyCode == Enum.KeyCode.I then
        invisBtn.MouseButton1Click:Fire()
    end
end)

print("PROGG HUB завантажено! Гарячі клавіші: F - флай, R - спідхак, I - інвіз")
