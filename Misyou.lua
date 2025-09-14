--[[
   Fish It Roblox Script by ikivansz
   Fitur: Auto Fish, Instant Fish, Auto Sell, Waterpark Teleport, Anti AFK, Custom Background
   Untuk Delta Executor
]]

local player = game.Players.LocalPlayer
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local fishEvent = ReplicatedStorage:FindFirstChild("Events") and ReplicatedStorage.Events:FindFirstChild("Fish")
local sellEvent = ReplicatedStorage:FindFirstChild("Events") and ReplicatedStorage.Events:FindFirstChild("Sell")
local teleportEvent = ReplicatedStorage:FindFirstChild("Events") and ReplicatedStorage.Events:FindFirstChild("Teleport")

-- === Custom Background GUI ===
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ikivanszFishItGui"
screenGui.Parent = game.CoreGui

-- Background Frame
local bgFrame = Instance.new("Frame")
bgFrame.Size = UDim2.new(0.4,0,0.37,0)
bgFrame.Position = UDim2.new(0.3,0,0.05,0)
bgFrame.BackgroundColor3 = Color3.fromRGB(80,170,255)
bgFrame.BorderSizePixel = 0
bgFrame.BackgroundTransparency = 0.2
bgFrame.Parent = screenGui

-- Title
local title = Instance.new("TextLabel")
title.Text = "Fish It Script by ikivansz 🐟"
title.Size = UDim2.new(1,0,0.13,0)
title.Position = UDim2.new(0,0,0,0)
title.Font = Enum.Font.GothamBold
title.TextSize = 26
title.TextColor3 = Color3.fromRGB(255,255,255)
title.BackgroundTransparency = 1
title.Parent = bgFrame

-- Waterpark Button
local waterparkBtn = Instance.new("TextButton")
waterparkBtn.Text = "Teleport ke Waterpark 🌊"
waterparkBtn.Size = UDim2.new(0.8,0,0.16,0)
waterparkBtn.Position = UDim2.new(0.1,0,0.14,0)
waterparkBtn.Font = Enum.Font.Gotham
waterparkBtn.TextSize = 20
waterparkBtn.BackgroundColor3 = Color3.fromRGB(0,170,255)
waterparkBtn.TextColor3 = Color3.fromRGB(255,255,255)
waterparkBtn.Parent = bgFrame

waterparkBtn.MouseButton1Click:Connect(function()
    if teleportEvent then
        teleportEvent:FireServer("Waterpark")
    else
        player.Character.HumanoidRootPart.CFrame = CFrame.new(100,10,100) -- Ganti dengan posisi waterpark jika tahu
    end
end)

-- Auto Fish Toggle
local autoFishBtn = Instance.new("TextButton")
autoFishBtn.Text = "Auto Fish: OFF 🎣"
autoFishBtn.Size = UDim2.new(0.8,0,0.14,0)
autoFishBtn.Position = UDim2.new(0.1,0,0.31,0)
autoFishBtn.Font = Enum.Font.Gotham
autoFishBtn.TextSize = 18
autoFishBtn.BackgroundColor3 = Color3.fromRGB(0,200,160)
autoFishBtn.TextColor3 = Color3.fromRGB(255,255,255)
autoFishBtn.Parent = bgFrame

local autoFish = false
autoFishBtn.MouseButton1Click:Connect(function()
    autoFish = not autoFish
    autoFishBtn.Text = "Auto Fish: " .. (autoFish and "ON 🎣" or "OFF 🎣")
end)

-- Instant Fish Button
local instantFishBtn = Instance.new("TextButton")
instantFishBtn.Text = "Instant Mancing (1x Klik) ⚡"
instantFishBtn.Size = UDim2.new(0.8,0,0.14,0)
instantFishBtn.Position = UDim2.new(0.1,0,0.46,0)
instantFishBtn.Font = Enum.Font.Gotham
instantFishBtn.TextSize = 18
instantFishBtn.BackgroundColor3 = Color3.fromRGB(255,200,40)
instantFishBtn.TextColor3 = Color3.fromRGB(0,0,0)
instantFishBtn.Parent = bgFrame

instantFishBtn.MouseButton1Click:Connect(function()
    if fishEvent then
        local spots = workspace:FindFirstChild("FishingSpots")
        if spots and #spots:GetChildren() > 0 then
            fishEvent:FireServer(spots:GetChildren()[1])
        end
    end
end)

-- Auto Sell Toggle
local autoSellBtn = Instance.new("TextButton")
autoSellBtn.Text = "Auto Sell: OFF 💰"
autoSellBtn.Size = UDim2.new(0.8,0,0.14,0)
autoSellBtn.Position = UDim2.new(0.1,0,0.61,0)
autoSellBtn.Font = Enum.Font.Gotham
autoSellBtn.TextSize = 18
autoSellBtn.BackgroundColor3 = Color3.fromRGB(0,160,200)
autoSellBtn.TextColor3 = Color3.fromRGB(255,255,255)
autoSellBtn.Parent = bgFrame

local autoSell = false
autoSellBtn.MouseButton1Click:Connect(function()
    autoSell = not autoSell
    autoSellBtn.Text = "Auto Sell: " .. (autoSell and "ON 💰" or "OFF 💰")
end)

-- Anti AFK Toggle
local antiAfkBtn = Instance.new("TextButton")
antiAfkBtn.Text = "Anti AFK: OFF 💤"
antiAfkBtn.Size = UDim2.new(0.8,0,0.14,0)
antiAfkBtn.Position = UDim2.new(0.1,0,0.76,0)
antiAfkBtn.Font = Enum.Font.Gotham
antiAfkBtn.TextSize = 18
antiAfkBtn.BackgroundColor3 = Color3.fromRGB(180,140,255)
antiAfkBtn.TextColor3 = Color3.fromRGB(255,255,255)
antiAfkBtn.Parent = bgFrame

local antiAfk = false
antiAfkBtn.MouseButton1Click:Connect(function()
    antiAfk = not antiAfk
    antiAfkBtn.Text = "Anti AFK: " .. (antiAfk and "ON 💤" or "OFF 💤")
end)

-- Background Decoration
local logo = Instance.new("ImageLabel")
logo.Image = "rbxassetid://14285712932" -- Ganti dengan asset gambar custom jika punya
logo.Size = UDim2.new(0.14,0,0.4,0)
logo.Position = UDim2.new(0.83,0,0.1,0)
logo.BackgroundTransparency = 1
logo.Parent = bgFrame

-- === Main Script Loop ===
spawn(function()
    -- Anti AFK
    while true do
        if antiAfk then
            -- Simulasi aktivitas setiap 50 detik
            game:GetService("VirtualUser"):CaptureController()
            game:GetService("VirtualUser"):ClickButton2(Vector2.new())
        end
        wait(50)
    end
end)

spawn(function()
    while true do
        if autoFish and fishEvent then
            local spots = workspace:FindFirstChild("FishingSpots")
            if spots and #spots:GetChildren() > 0 then
                fishEvent:FireServer(spots:GetChildren()[1])
            end
        end
        if autoSell and sellEvent then
            sellEvent:FireServer()
        end
        wait(1)
    end
end)

print("Fish It Script by ikivansz aktif! All features loaded.")
