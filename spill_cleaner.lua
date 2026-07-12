local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
local humanoid = character:WaitForChild("Humanoid")

local isRunning = false

-- الدالة اللي تضغط E
local function pressE()
    keypress(69)
    wait(0.1)
    keyrelease(69)
end

-- الدالة اللي تتحرك للبقعة
local function moveToSpill(spillNumber)
    if not isRunning then return end
    
    local spillName = "spill" .. spillNumber
    local spillPart = workspace:FindFirstChild(spillName)
    
    if spillPart then
        print("🧹 جاري الذهاب إلى: " .. spillName)
        
        -- التحرك للبقعة
        humanoidRootPart.CFrame = spillPart.CFrame + Vector3.new(0, 3, 0)
        wait(0.5)
        
        -- الضغط على E
        pressE()
        print("✅ تم الضغط على E في " .. spillName)
        wait(1)
        
        return true
    else
        print("❌ لم أجد " .. spillName .. " - جاري الانتقال للبقعة التالية")
        return false
    end
end

-- الحلقة الرئيسية
local function startCleaning()
    isRunning = true
    print("🟢 بدأ التنظيف...")
    
    while isRunning do
        for i = 1, 10 do
            if not isRunning then break end
            moveToSpill(i)
        end
        wait(1)
    end
    
    print("🔴 تم الإيقاف!")
end

-- إنشاء الواجهة
local screenGui = Instance.new("ScreenGui")
screenGui.ResetOnSpawn = false
screenGui.Draggable = false
screenGui.Parent = player:WaitForChild("PlayerGui")

-- Frame للأزرار (قابل للتحريك)
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 170, 0, 120)
mainFrame.Position = UDim2.new(0.5, -85, 0, 20)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
mainFrame.BorderSizePixel = 0
mainFrame.Draggable = true
mainFrame.Active = true
mainFrame.Parent = screenGui

-- زر البدء
local startButton = Instance.new("TextButton")
startButton.Name = "StartButton"
startButton.Size = UDim2.new(0, 150, 0, 45)
startButton.Position = UDim2.new(0.5, -75, 0, 10)
startButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
startButton.TextColor3 = Color3.fromRGB(255, 255, 255)
startButton.TextSize = 16
startButton.Font = Enum.Font.GothamBold
startButton.Text = "🟢 ابدأ"
startButton.Parent = mainFrame

-- زر الإيقاف
local stopButton = Instance.new("TextButton")
stopButton.Name = "StopButton"
stopButton.Size = UDim2.new(0, 150, 0, 45)
stopButton.Position = UDim2.new(0.5, -75, 0, 60)
stopButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
stopButton.TextColor3 = Color3.fromRGB(255, 255, 255)
stopButton.TextSize = 16
stopButton.Font = Enum.Font.GothamBold
stopButton.Text = "🔴 توقف"
stopButton.Parent = mainFrame

-- ربط الأزرار
startButton.MouseButton1Click:Connect(function()
    if not isRunning then
        task.spawn(startCleaning)
    end
end)

stopButton.MouseButton1Click:Connect(function()
    isRunning = false
end)

print("✅ السكريبت جاهز! يمديك تحرك الأزرار!")