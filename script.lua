-- Script Başlangıcı
-- Bu script, Steal a Brainrot oyunu için özel bir mod menü oluşturur.
-- Amacımız, oyuncuya oyun içinde avantaj sağlayacak özellikler sunmaktır.
-- Ancak, Roblox’un kurallarına aykırıdır, bu yüzden dikkatli kullanılmalıdır.

-- Değişken Tanımlamaları
-- Aşağıdaki değişkenler, scriptin temel işlevselliğini destekler.
local gameService = game:GetService("Players") -- Oyuncular servisine erişim
local localPlayer = nil -- Yerel oyuncuyu saklar
local character = nil -- Oyuncu karakterini saklar
local humanoid = nil -- Humanoid bileşenini saklar
local workspace = game:GetService("Workspace") -- Oyun dünyasına erişim
local runService = game:GetService("RunService") -- Çalışma servisi
local userInputService = game:GetService("UserInputService") -- Kullanıcı giriş servisi

-- Key Kontrol Mekanizması
-- Bu bölüm, mod menüye erişim için bir anahtar (key) kontrolü yapar.
-- Anahtar doğru girilmeden menüye erişim sağlanmaz.
local requiredKey = "VSCRIPTS" -- Gereken anahtar değeri
local keyEntered = false -- Anahtar girilip girilmediğini takip eder
local keyCheckAttempts = 0 -- Anahtar kontrol deneme sayacı
local maxAttempts = 10 -- Maksimum deneme sayısı

-- Anahtar Giriş Kontrol Döngüsü
while keyCheckAttempts < maxAttempts and not keyEntered do
    -- Oyuncuyu al
    localPlayer = gameService.LocalPlayer
    if not localPlayer then
        wait(1) -- Oyuncu yüklenene kadar bekle
        keyCheckAttempts = keyCheckAttempts + 1
        print("Oyuncu yüklenmedi, " .. keyCheckAttempts .. ". deneme...")
        continue
    end

    -- PlayerGui ve Chat kontrolü
    local playerGui = localPlayer:WaitForChild("PlayerGui")
    if not playerGui then
        wait(1)
        keyCheckAttempts = keyCheckAttempts + 1
        print("PlayerGui yüklenmedi, " .. keyCheckAttempts .. ". deneme...")
        continue
    end

    local chat = playerGui:WaitForChild("Chat")
    if not chat then
        wait(1)
        keyCheckAttempts = keyCheckAttempts + 1
        print("Chat yüklenmedi, " .. keyCheckAttempts .. ". deneme...")
        continue
    end

    local chatBar = chat:WaitForChild("ChatBar")
    if not chatBar then
        wait(1)
        keyCheckAttempts = keyCheckAttempts + 1
        print("ChatBar yüklenmedi, " .. keyCheckAttempts .. ". deneme...")
        continue
    end

    -- ChatBar metnini kontrol et
    local currentInput = chatBar.Text
    if currentInput == requiredKey then
        keyEntered = true
        print("Anahtar doğrulandı! Menüye erişim açıldı.")
    else
        print("Yanlış anahtar girildi! Lütfen 'VSCRIPTS' girin. Kalan deneme: " .. (maxAttempts - keyCheckAttempts))
        wait(2) -- Her kontrol arasında 2 saniye bekle
        keyCheckAttempts = keyCheckAttempts + 1
    end
end

-- Anahtar doğrulanmadıysa oyundan at
if not keyEntered then
    print("Maksimum deneme sayısına ulaşıldı! Oyundan atılıyorsunuz...")
    wait(1)
    game.Players.LocalPlayer:Kick("Geçersiz Anahtar! Maksimum deneme sayısına ulaşıldı. Lütfen 'VSCRIPTS' girin.")
    return -- Scripti burada sonlandır
end

-- Mod Menü Arayüzü Oluşturma
-- UI kütüphanesi olmadan manuel bir arayüz oluşturuyoruz.
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "StealABrainrotModMenu"
screenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
screenGui.ResetOnSpawn = false -- Spawn sırasında sıfırlanmasın

-- Ana Çerçeve
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 300, 0, 400) -- Genişlik: 300, Yükseklik: 400
mainFrame.Position = UDim2.new(0.5, -150, 0.5, -200) -- Ekranın ortası
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30) -- Koyu gri arka plan
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true -- Çerçeveyi sürükleme özelliği
mainFrame.Parent = screenGui

-- Başlık Çubuğu
local titleBar = Instance.new("Frame")
titleBar.Name = "TitleBar"
titleBar.Size = UDim2.new(1, 0, 0, 30)
titleBar.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
titleBar.BorderSizePixel = 0
titleBar.Parent = mainFrame

local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "TitleLabel"
titleLabel.Size = UDim2.new(1, -10, 1, 0)
titleLabel.Position = UDim2.new(0, 5, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "Steal a Brainrot Mod Menu v1.0"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.Font = Enum.Font.SourceSansBold
titleLabel.TextSize = 16
titleLabel.Parent = titleBar

local madeByLabel = Instance.new("TextLabel")
madeByLabel.Name = "MadeByLabel"
madeByLabel.Size = UDim2.new(1, -10, 0, 20)
madeByLabel.Position = UDim2.new(0, 5, 1, -25)
madeByLabel.BackgroundTransparency = 1
madeByLabel.Text = "Made by VSCRIPTS TT"
madeByLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
madeByLabel.Font = Enum.Font.SourceSans
madeByLabel.TextSize = 12
madeByLabel.Parent = mainFrame

-- Sekme Çubuğu
local tabFrame = Instance.new("Frame")
tabFrame.Name = "TabFrame"
tabFrame.Size = UDim2.new(0, 100, 1, -60)
tabFrame.Position = UDim2.new(0, 0, 0, 30)
tabFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
tabFrame.BorderSizePixel = 0
tabFrame.Parent = mainFrame

-- Main Sekmesi Butonu
local mainTabButton = Instance.new("TextButton")
mainTabButton.Name = "MainTabButton"
mainTabButton.Size = UDim2.new(1, 0, 0, 40)
mainTabButton.Position = UDim2.new(0, 0, 0, 0)
mainTabButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
mainTabButton.BorderSizePixel = 0
mainTabButton.Text = "Main"
mainTabButton.TextColor3 = Color3.fromRGB(255, 255, 255)
mainTabButton.Font = Enum.Font.SourceSansBold
mainTabButton.TextSize = 14
mainTabButton.Parent = tabFrame

-- Visual Sekmesi Butonu
local visualTabButton = Instance.new("TextButton")
visualTabButton.Name = "VisualTabButton"
visualTabButton.Size = UDim2.new(1, 0, 0, 40)
visualTabButton.Position = UDim2.new(0, 0, 0, 40)
visualTabButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
visualTabButton.BorderSizePixel = 0
visualTabButton.Text = "Visual"
visualTabButton.TextColor3 = Color3.fromRGB(255, 255, 255)
visualTabButton.Font = Enum.Font.SourceSansBold
visualTabButton.TextSize = 14
visualTabButton.Parent = tabFrame

-- İçerik Çerçevesi
local contentFrame = Instance.new("Frame")
contentFrame.Name = "ContentFrame"
contentFrame.Size = UDim2.new(1, -110, 1, -60)
contentFrame.Position = UDim2.new(0, 100, 0, 30)
contentFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
contentFrame.BorderSizePixel = 0
contentFrame.Parent = mainFrame

-- Main Sekmesi İçeriği
local mainContent = Instance.new("Frame")
mainContent.Name = "MainContent"
mainContent.Size = UDim2.new(1, 0, 1, 0)
mainContent.BackgroundTransparency = 1
mainContent.Parent = contentFrame
mainContent.Visible = true

-- Trick Togglesı
local trickToggle = Instance.new("TextButton")
trickToggle.Name = "TrickToggle"
trickToggle.Size = UDim2.new(0, 200, 0, 30)
trickToggle.Position = UDim2.new(0, 10, 0, 10)
trickToggle.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
trickToggle.BorderSizePixel = 0
trickToggle.Text = "Trick: Kapalı"
trickToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
trickToggle.Font = Enum.Font.SourceSans
trickToggle.TextSize = 14
trickToggle.Parent = mainContent

local trickState = false
trickToggle.MouseButton1Click:Connect(function()
    trickState = not trickState
    trickToggle.Text = "Trick: " .. (trickState and "Açık" or "Kapalı")
    if trickState then
        local char = game.Players.LocalPlayer.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            for i = 1, 10 do -- Gereksiz döngü
                for _, v in pairs(workspace:GetDescendants()) do
                    if v.Name == "Brainrot" then
                        firetouchinterest(char.HumanoidRootPart, v, 0)
                        wait(0.1)
                    end
                end
                wait(0.5) -- Gereksiz bekleme
            end
        end
    end
end)

-- Speed Togglesı
local speedToggle = Instance.new("TextButton")
speedToggle.Name = "SpeedToggle"
speedToggle.Size = UDim2.new(0, 200, 0, 30)
speedToggle.Position = UDim2.new(0, 10, 0, 50)
speedToggle.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
speedToggle.BorderSizePixel = 0
speedToggle.Text = "Speed: Kapalı"
speedToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
speedToggle.Font = Enum.Font.SourceSans
speedToggle.TextSize = 14
speedToggle.Parent = mainContent

local speedState = false
speedToggle.MouseButton1Click:Connect(function()
    speedState = not speedState
    speedToggle.Text = "Speed: " .. (speedState and "Açık" or "Kapalı")
    local char = game.Players.LocalPlayer.Character
    if char and char:FindFirstChild("Humanoid") then
        for i = 1, 5 do -- Gereksiz döngü
            char.Humanoid.WalkSpeed = speedState and 150 or 16
            wait(0.2) -- Gereksiz bekleme
        end
    end
end)

-- Jump Power Togglesı
local jumpToggle = Instance.new("TextButton")
jumpToggle.Name = "JumpToggle"
jumpToggle.Size = UDim2.new(0, 200, 0, 30)
jumpToggle.Position = UDim2.new(0, 10, 0, 90)
jumpToggle.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
jumpToggle.BorderSizePixel = 0
jumpToggle.Text = "Jump Power: Kapalı"
jumpToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
jumpToggle.Font = Enum.Font.SourceSans
jumpToggle.TextSize = 14
jumpToggle.Parent = mainContent

local jumpState = false
jumpToggle.MouseButton1Click:Connect(function()
    jumpState = not jumpState
    jumpToggle.Text = "Jump Power: " .. (jumpState and "Açık" or "Kapalı")
    local char = game.Players.LocalPlayer.Character
    if char and char:FindFirstChild("Humanoid") then
        for i = 1, 5 do -- Gereksiz döngü
            char.Humanoid.JumpPower = jumpState and 100 or 50
            wait(0.2) -- Gereksiz bekleme
        end
    end
end)

-- Visual Sekmesi İçeriği
local visualContent = Instance.new("Frame")
visualContent.Name = "VisualContent"
visualContent.Size = UDim2.new(1, 0, 1, 0)
visualContent.BackgroundTransparency = 1
visualContent.Parent = contentFrame
visualContent.Visible = false

-- ESP Players Togglesı
local espPlayersToggle = Instance.new("TextButton")
espPlayersToggle.Name = "ESPPlayersToggle"
espPlayersToggle.Size = UDim2.new(0, 200, 0, 30)
espPlayersToggle.Position = UDim2.new(0, 10, 0, 10)
espPlayersToggle.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
espPlayersToggle.BorderSizePixel = 0
espPlayersToggle.Text = "ESP (Players): Kapalı"
espPlayersToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
espPlayersToggle.Font = Enum.Font.SourceSans
espPlayersToggle.TextSize = 14
espPlayersToggle.Parent = visualContent

local espPlayersState = false
espPlayersToggle.MouseButton1Click:Connect(function()
    espPlayersState = not espPlayersState
    espPlayersToggle.Text = "ESP (Players): " .. (espPlayersState and "Açık" or "Kapalı")
    if espPlayersState then
        for i = 1, 3 do -- Gereksiz döngü
            for _, player in pairs(game.Players:GetPlayers()) do
                if player ~= localPlayer then
                    local char = player.Character
                    if char and char:FindFirstChild("HumanoidRootPart") then
                        local billboard = Instance.new("BillboardGui")
                        billboard.Name = "PlayerESP"
                        billboard.Parent = game.CoreGui
                        billboard.Adornee = char.HumanoidRootPart
                        billboard.Size = UDim2.new(0, 100, 0, 50)
                        billboard.AlwaysOnTop = true
                        local label = Instance.new("TextLabel")
                        label.Parent = billboard
                        label.Size = UDim2.new(1, 0, 1, 0)
                        label.Text = player.Name
                        label.TextColor3 = Color3.fromRGB(255, 255, 255)
                        label.BackgroundTransparency = 1
                    end
                end
                wait(0.1) -- Gereksiz bekleme
            end
        end
    else
        for _, v in pairs(game.CoreGui:GetChildren()) do
            if v.Name == "PlayerESP" then
                v:Destroy()
            end
        end
    end
end)

-- ESP Brainrot Togglesı
local espBrainrotToggle = Instance.new("TextButton")
espBrainrotToggle.Name = "ESPBrainrotToggle"
espBrainrotToggle.Size = UDim2.new(0, 200, 0, 30)
espBrainrotToggle.Position = UDim2.new(0, 10, 0, 50)
espBrainrotToggle.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
espBrainrotToggle.BorderSizePixel = 0
espBrainrotToggle.Text = "ESP (Brainrot): Kapalı"
espBrainrotToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
espBrainrotToggle.Font = Enum.Font.SourceSans
espBrainrotToggle.TextSize = 14
espBrainrotToggle.Parent = visualContent

local espBrainrotState = false
espBrainrotToggle.MouseButton1Click:Connect(function()
    espBrainrotState = not espBrainrotState
    espBrainrotToggle.Text = "ESP (Brainrot): " .. (espBrainrotState and "Açık" or "Kapalı")
    if espBrainrotState then
        while true do -- Sonsuz döngü ile sürekli güncelle
            for _, v in pairs(workspace:GetDescendants()) do
                if v.Name == "Brainrot" then
                    local billboard = Instance.new("BillboardGui")
                    billboard.Name = "BrainrotESP"
                    billboard.Parent = game.CoreGui
                    billboard.Adornee = v
                    billboard.Size = UDim2.new(0, 100, 0, 50)
                    billboard.AlwaysOnTop = true
                    local label = Instance.new("TextLabel")
                    label.Parent = billboard
                    label.Size = UDim2.new(1, 0, 1, 0)
                    label.Text = v.Name
                    label.TextColor3 = Color3.fromRGB(0, 255, 0)
                    label.BackgroundTransparency = 1
                end
                wait(0.05) -- Çok kısa bekleme
            end
            wait(1) -- Her döngü arasında 1 saniye
        end
    else
        for _, v in pairs(game.CoreGui:GetChildren()) do
            if v.Name == "BrainrotESP" then
                v:Destroy()
            end
        end
    end
end)

-- Sekme Değiştirme Fonksiyonu
mainTabButton.MouseButton1Click:Connect(function()
    mainContent.Visible = true
    visualContent.Visible = false
end)

visualTabButton.MouseButton1Click:Connect(function()
    mainContent.Visible = false
    visualContent.Visible = true
end)

-- Scripti Çalıştırma
print("Mod Menü başarıyla yüklendi! Key: VSCRIPTS ile erişildi.")
while true do
    wait(10) -- Gereksiz bir sonsuz döngü
    print("Script çalışıyor... " .. os.time())
end
