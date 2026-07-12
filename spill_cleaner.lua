local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")

-- متغير للتحكم بالتشغيل والإيقاف
local isRunning = false

-- الدالة اللي تضغط E
local function pressE()
    keypress(69) -- 69 = حرف E
    wait(0.2)
    keyrelease(69)
end

-- الدالة اللي توديك عند البقعة
local function goToSpill(spillNumber)
    if not isRunning then return end
    
    local spillName = "spill" .. spillNumber
    local spill = workspace:FindFirstChild(spillName)
    
    if spill then
        local spillPosition = spill:FindFirstChild("HumanoidRootPart") or spill
        if spillPosition then
            humanoidRootPart.CFrame = spillPosition.CFrame + Vector3.new(0, 3, 0)
            wait(0.3)
            pressE()
            wait(1) -- وقت كافي للتنظيف
        end
    end
end

-- الحلقة اللي تقعد تروح كل البقع
local function startCleaning()
    isRunning = true
    print("🟢 بدأ التنظيف...")
    
    while isRunning do
        for i = 1, 10 do
            if not isRunning then break end
            goToSpill(i)
        end
        wait(0.5)
    end
    
    print("🔴 انتهى التنظيف!")
end

-- زر بالشاشة للتحكم
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = player:WaitForChild("PlayerGui")

local startButton = Instance.new("TextButton")
startButton.Name = "StartButton"
startButton.Size = UDim2.new(0, 150, 0, 50)
startButton.Position = UDim2.new(0.5, -75, 0, 20)
startButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
startButton.TextColor3 = Color3.fromRGB(255, 255, 255)
startButton.TextSize = 18
startButton.Font = Enum.Font.GothamBold
startButton.Text = "🟢 ابدأ"
startButton.Parent = screenGui

local stopButton = Instance.new("TextButton")
stopButton.Name = "StopButton"
stopButton.Size = UDim2.new(0, 150, 0, 50)
stopButton.Position = UDim2.new(0.5, -75, 0, 80)
stopButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
stopButton.TextColor3 = Color3.fromRGB(255, 255, 255)
stopButton.TextSize = 18
stopButton.Font = Enum.Font.GothamBold
stopButton.Text = "🔴 توقف"
stopButton.Parent = screenGui

-- الأزرار
startButton.MouseButton1Click:Connect(function()
    if not isRunning then
        startCleaning()
    end
end)

stopButton.MouseButton1Click:Connect(function()
    isRunning = false
end)

print("✅ السكريبت جاهز! اضغط 🟢 ابدأ")