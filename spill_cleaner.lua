local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")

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
        humanoidRootPart.CFrame = spillPart.CFrame + Vector3.new(0, 3, 0)
        wait(0.5)
        pressE()
        print("✅ تم الضغط على E في " .. spillName)
        wait(1)
    else
        print("❌ لم أجد " .. spillName)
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
    end
end

-- البدء فوراً
task.spawn(startCleaning)

-- إيقاف بعد 5 ثواني (للاختبار)
wait(5)
isRunning = false
print("🔴 تم الإيقاف!")