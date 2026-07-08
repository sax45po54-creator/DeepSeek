--[[
    ═══════════════════════════════════════════════
    🤖 ПОЛНЫЙ СКИН DEEPSEEK ДЛЯ DanykzZ
    ═══════════════════════════════════════════════
    
    🔥 Синяя кожа + логотип DeepSeek на одежде и голове
    💛 Сделано специально для твоего канала!
]]

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()

-- ============================================
-- 🎨 ЦВЕТА DEEPSEEK
-- ============================================
local DEEPSEEK_BLUE = Color3.fromRGB(0, 150, 255)   -- Основной синий
local DEEPSEEK_DARK = Color3.fromRGB(0, 80, 180)    -- Тёмно-синий
local GOLD = Color3.fromRGB(255, 215, 0)            -- Золотой для логотипа
local WHITE = Color3.fromRGB(255, 255, 255)         -- Белый

-- ============================================
-- 1️⃣ СИНЯЯ КОЖА (все части тела)
-- ============================================
local function setBlueSkin()
    local parts = {
        "Head", "Torso", "UpperTorso", "LowerTorso",
        "LeftArm", "RightArm", "LeftLeg", "RightLeg",
        "HumanoidRootPart"
    }
    
    for _, partName in ipairs(parts) do
        local part = character:FindFirstChild(partName)
        if part and part:IsA("BasePart") then
            part.Color = DEEPSEEK_BLUE
            part.Material = Enum.Material.SmoothPlastic
            part.BrickColor = BrickColor.new("Bright blue")
        end
    end
    print("💙 Синяя кожа DeepSeek активирована!")
end

-- ============================================
-- 2️⃣ РУБАШКА С ЛОГОТИПОМ DEEPSEEK
-- ============================================
local function createDeepSeekShirt()
    -- Создаём рубашку
    local shirt = Instance.new("Shirt")
    shirt.Name = "DeepSeekShirt"
    shirt.Parent = character
    
    -- Добавляем логотип на грудь (отдельная деталь)
    local logo = Instance.new("Part")
    logo.Name = "ChestLogo"
    logo.Size = Vector3.new(2.5, 1.2, 0.3)
    logo.Material = Enum.Material.Neon
    logo.Color = GOLD
    logo.Transparency = 0.1
    logo.CanCollide = false
    logo.Anchored = false
    logo.Parent = character
    
    -- Привязываем логотип к телу
    local torso = character:FindFirstChild("Torso") or character:FindFirstChild("UpperTorso")
    if torso then
        local weld = Instance.new("Weld")
        weld.Part0 = torso
        weld.Part1 = logo
        weld.C0 = CFrame.new(0, 0, -1.6)
        weld.Parent = logo
    end
    
    -- Добавляем текст на логотип (через Decal)
    local decal = Instance.new("Decal")
    decal.Name = "DeepSeekText"
    decal.Face = Enum.NormalId.Front
    decal.Texture = "rbxassetid://1234567890" -- Заглушка, пока нет картинки
    decal.Parent = logo
    
    print("👕 Рубашка DeepSeek создана!")
end

-- ============================================
-- 3️⃣ ШТАНЫ С ЛОГОТИПОМ DEEPSEEK
-- ============================================
local function createDeepSeekPants()
    local pants = Instance.new("Pants")
    pants.Name = "DeepSeekPants"
    pants.Parent = character
    
    -- Добавляем свечение на ноги
    for _, leg in ipairs({"LeftLeg", "RightLeg"}) do
        local part = character:FindFirstChild(leg)
        if part then
            part.Material = Enum.Material.Neon
            part.Color = DEEPSEEK_DARK
            part.Transparency = 0.2
        end
    end
    
    -- Логотип на штанах
    local logo = Instance.new("Part")
    logo.Name = "LegLogo"
    logo.Size = Vector3.new(0.8, 0.8, 0.2)
    logo.Material = Enum.Material.Neon
    logo.Color = GOLD
    logo.Transparency = 0.2
    logo.CanCollide = false
    logo.Anchored = false
    logo.Parent = character
    
    local leftLeg = character:FindFirstChild("LeftLeg")
    if leftLeg then
        local weld = Instance.new("Weld")
        weld.Part0 = leftLeg
        weld.Part1 = logo
        weld.C0 = CFrame.new(0, -0.5, -0.8)
        weld.Parent = logo
    end
    
    print("👖 Штаны DeepSeek готовы!")
end

-- ============================================
-- 4️⃣ ГОЛОВА С ЛОГОТИПОМ DEEPSEEK
-- ============================================
local function createDeepSeekHead()
    local head = character:FindFirstChild("Head")
    if not head then return end
    
    -- Голова становится синей и светящейся
    head.Material = Enum.Material.Neon
    head.Color = DEEPSEEK_BLUE
    head.Transparency = 0.1
    
    -- Золотые "очки" (эффект робота)
    for _, pos in ipairs({{-0.5, 0.3, -0.7}, {0.5, 0.3, -0.7}}) do
        local eye = Instance.new("Part")
        eye.Size = Vector3.new(0.3, 0.15, 0.15)
        eye.Material = Enum.Material.Neon
        eye.Color = GOLD
        eye.CanCollide = false
        eye.Anchored = false
        eye.Parent = head
        
        local weld = Instance.new("Weld")
        weld.Part0 = head
        weld.Part1 = eye
        weld.C0 = CFrame.new(pos[1], pos[2], pos[3])
        weld.Parent = eye
    end
    
    -- Логотип DeepSeek на лбу
    local foreheadLogo = Instance.new("Part")
    foreheadLogo.Name = "ForeheadLogo"
    foreheadLogo.Size = Vector3.new(1, 0.4, 0.2)
    foreheadLogo.Material = Enum.Material.Neon
    foreheadLogo.Color = WHITE
    foreheadLogo.Transparency = 0.2
    foreheadLogo.CanCollide = false
    foreheadLogo.Anchored = false
    foreheadLogo.Parent = head
    
    local weld = Instance.new("Weld")
    weld.Part0 = head
    weld.Part1 = foreheadLogo
    weld.C0 = CFrame.new(0, 0.5, -0.9)
    weld.Parent = foreheadLogo
    
    print("🤖 Голова DeepSeek готова!")
end

-- ============================================
-- 🚀 ЗАПУСК ВСЕХ ФУНКЦИЙ
-- ============================================
task.wait(0.5)  -- Даём персонажу загрузиться

setBlueSkin()
createDeepSeekShirt()
createDeepSeekPants()
createDeepSeekHead()

-- ============================================
-- 💬 ФИНАЛЬНОЕ СООБЩЕНИЕ
-- ============================================
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "🤖 Скин DeepSeek",
    Text = "Ты теперь живой логотип DeepSeek! Снимай видео! 🔥",
    Duration = 4
})

print("⭐ Скин DeepSeek полностью активирован!")
print("💙 Ты теперь выглядишь как настоящий маскот DeepSeek!")
-- ============================================
-- 🔄 АВТО-СКИН ПОСЛЕ СМЕРТИ
-- ============================================
local function reapplySkin()
    print("🔄 Воскресли! Снова надену скин DeepSeek...")
    
    -- Ждём, пока новый персонаж полностью загрузится
    local newCharacter = player.Character
    if not newCharacter then return end
    
    -- Обновляем глобальную переменную персонажа
    character = newCharacter
    
    -- Повторно применяем все функции скина
    setBlueSkin()
    createDeepSeekShirt()
    createDeepSeekPants()
    createDeepSeekHead()
    
    print("🤖 Скин DeepSeek снова активирован!")
end

-- Подписываемся на событие воскрешения
player.CharacterAdded:Connect(reapplySkin)
