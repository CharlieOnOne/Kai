-- KAI SHOP SCRIPT FOR MM2
-- Created for script runner environment

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

-- UI Variables
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local LoadingFrame = Instance.new("Frame")
local WarningFrame = Instance.new("Frame")
local GuideFrame = Instance.new("Frame")
local ShopFrame = Instance.new("Frame")

ScreenGui.Name = "KaiShopGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- Utility Functions
local function createRoundedFrame(parent, size, position, bgColor)
    local frame = Instance.new("Frame")
    frame.Size = size
    frame.Position = position
    frame.BackgroundColor3 = bgColor
    frame.BorderSizePixel = 0
    frame.Parent = parent
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = frame
    
    return frame
end

local function createButton(parent, text, size, position, callback)
    local button = Instance.new("TextButton")
    button.Size = size
    button.Position = position
    button.BackgroundColor3 = Color3.fromRGB(70, 130, 180)
    button.Text = text
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 16
    button.BorderSizePixel = 0
    button.Parent = parent
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = button
    
    button.MouseButton1Click:Connect(callback)
    
    -- Hover effect
    button.MouseEnter:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(90, 150, 200)}):Play()
    end)
    
    button.MouseLeave:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(70, 130, 180)}):Play()
    end)
    
    return button
end

local function createLabel(parent, text, size, position, textSize)
    local label = Instance.new("TextLabel")
    label.Size = size
    label.Position = position
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.Font = Enum.Font.GothamBold
    label.TextSize = textSize or 18
    label.TextWrapped = true
    label.Parent = parent
    
    return label
end

-- LOADING SCREEN
LoadingFrame = createRoundedFrame(ScreenGui, UDim2.new(0, 400, 0, 250), UDim2.new(0.5, -200, 0.5, -125), Color3.fromRGB(30, 30, 40))
LoadingFrame.Visible = true

local titleLabel = createLabel(LoadingFrame, "KAI SHOP", UDim2.new(1, 0, 0, 60), UDim2.new(0, 0, 0, 30), 36)
titleLabel.Font = Enum.Font.GothamBlack

local creditLabel = createLabel(LoadingFrame, "by Charlie on TT @charlielol46mm2", UDim2.new(1, 0, 0, 30), UDim2.new(0, 0, 0, 90), 14)
creditLabel.TextColor3 = Color3.fromRGB(180, 180, 180)

local loadingLabel = createLabel(LoadingFrame, "Loading...", UDim2.new(1, 0, 0, 30), UDim2.new(0, 0, 0, 150), 16)

-- Loading bar
local loadingBarBg = createRoundedFrame(LoadingFrame, UDim2.new(0.8, 0, 0, 8), UDim2.new(0.1, 0, 0, 190), Color3.fromRGB(50, 50, 60))
local loadingBar = createRoundedFrame(loadingBarBg, UDim2.new(0, 0, 1, 0), UDim2.new(0, 0, 0, 0), Color3.fromRGB(70, 130, 180))

-- WARNING FRAME
WarningFrame = createRoundedFrame(ScreenGui, UDim2.new(0, 450, 0, 350), UDim2.new(0.5, -225, 0.5, -175), Color3.fromRGB(30, 30, 40))
WarningFrame.Visible = false

local warningTitle = createLabel(WarningFrame, "HOLD ON!", UDim2.new(1, 0, 0, 40), UDim2.new(0, 0, 0, 10), 28)
warningTitle.TextColor3 = Color3.fromRGB(255, 100, 100)

local warningScrollFrame = Instance.new("ScrollingFrame")
warningScrollFrame.Size = UDim2.new(0.9, 0, 0, 180)
warningScrollFrame.Position = UDim2.new(0.05, 0, 0, 60)
warningScrollFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
warningScrollFrame.BorderSizePixel = 0
warningScrollFrame.ScrollBarThickness = 6
warningScrollFrame.Parent = WarningFrame

local warningCorner = Instance.new("UICorner")
warningCorner.CornerRadius = UDim.new(0, 8)
warningCorner.Parent = warningScrollFrame

local warningText = createLabel(warningScrollFrame, "This script supports accounts which have not reached over level 100. If you have, this script will not work for you for safety reasons. Please use an alt if you are over level 100!", 
    UDim2.new(0.95, 0, 0, 150), UDim2.new(0.025, 0, 0, 10), 15)
warningText.TextWrapped = true
warningText.TextYAlignment = Enum.TextYAlignment.Top
warningScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 160)

local warningOkButton = createButton(WarningFrame, "OK", UDim2.new(0, 120, 0, 40), UDim2.new(0.5, -60, 0, 270), function() end)

-- GUIDE FRAMES
GuideFrame = createRoundedFrame(ScreenGui, UDim2.new(0, 400, 0, 200), UDim2.new(0.5, -200, 0.5, -100), Color3.fromRGB(30, 30, 40))
GuideFrame.Visible = false

local guideText = createLabel(GuideFrame, "", UDim2.new(0.9, 0, 0, 100), UDim2.new(0.05, 0, 0, 20), 16)
guideText.TextWrapped = true
guideText.TextYAlignment = Enum.TextYAlignment.Top

local guideButton = createButton(GuideFrame, "OK", UDim2.new(0, 120, 0, 40), UDim2.new(0.5, -60, 0, 140), function() end)

-- SHOP FRAME
ShopFrame = createRoundedFrame(ScreenGui, UDim2.new(0, 600, 0, 450), UDim2.new(0.5, -300, 0.5, -225), Color3.fromRGB(30, 30, 40))
ShopFrame.Visible = false

local shopTitle = createLabel(ShopFrame, "KAI SHOP", UDim2.new(1, 0, 0, 40), UDim2.new(0, 0, 0, 10), 28)

local closeButton = createButton(ShopFrame, "X", UDim2.new(0, 35, 0, 35), UDim2.new(1, -45, 0, 10), function()
    ScreenGui:Destroy()
end)
closeButton.BackgroundColor3 = Color3.fromRGB(180, 50, 50)

-- Shop buttons container
local buttonContainer = Instance.new("ScrollingFrame")
buttonContainer.Size = UDim2.new(0.9, 0, 0, 350)
buttonContainer.Position = UDim2.new(0.05, 0, 0, 70)
buttonContainer.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
buttonContainer.BorderSizePixel = 0
buttonContainer.ScrollBarThickness = 8
buttonContainer.Parent = ShopFrame

local containerCorner = Instance.new("UICorner")
containerCorner.CornerRadius = UDim.new(0, 8)
containerCorner.Parent = buttonContainer

local buttonLayout = Instance.new("UIListLayout")
buttonLayout.Padding = UDim.new(0, 10)
buttonLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
buttonLayout.Parent = buttonContainer

-- Shop Functions
local function claimCrates()
    local crateFrame = createRoundedFrame(ScreenGui, UDim2.new(0, 400, 0, 300), UDim2.new(0.5, -200, 0.5, -150), Color3.fromRGB(30, 30, 40))
    createLabel(crateFrame, "hold on a few robloxian!", UDim2.new(1, 0, 0, 40), UDim2.new(0, 0, 0, 20), 20)
    
    local crateScroll = Instance.new("ScrollingFrame")
    crateScroll.Size = UDim2.new(0.9, 0, 0, 180)
    crateScroll.Position = UDim2.new(0.05, 0, 0, 70)
    crateScroll.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    crateScroll.BorderSizePixel = 0
    crateScroll.ScrollBarThickness = 6
    crateScroll.Parent = crateFrame
    
    local crateLayout = Instance.new("UIListLayout")
    crateLayout.Padding = UDim.new(0, 5)
    crateLayout.Parent = crateScroll
    
    -- Simulated crate list
    local crates = {"Knife Box 1", "Knife Box 2", "Knife Box 3", "Gun Box 1", "Gun Box 2", "Halloween Box", "Christmas Box", "Season 1 Box"}
    
    for _, crateName in ipairs(crates) do
        local btn = createButton(crateScroll, "Open " .. crateName, UDim2.new(0.95, 0, 0, 35), UDim2.new(0, 0, 0, 0), function()
            print("Opening crate:", crateName)
            -- Here you would add actual crate opening logic
        end)
    end
    
    crateScroll.CanvasSize = UDim2.new(0, 0, 0, #crates * 40)
    
    createButton(crateFrame, "Close", UDim2.new(0, 100, 0, 35), UDim2.new(0.5, -50, 0, 260), function()
        crateFrame:Destroy()
    end)
end

local function claimAllEffects()
    print("Claiming all effects...")
    wait(1.5)
    print("All effects claimed!")
end

local function claimToysEmotes()
    print("Claiming all toys and emotes...")
    wait(1.5)
    print("All toys and emotes claimed!")
end

local function claimRadioSkins()
    print("Claiming all radio skins...")
    wait(1.5)
    print("All radio skins claimed!")
end

local function claimAllPowers()
    print("Claiming all powers (Ghost, Haste, Sprint, etc.)...")
    wait(1.5)
    print("All powers claimed!")
end

local function claimAllPets()
    print("Claiming all pets...")
    wait(1.5)
    print("All pets claimed!")
end

local function openTradeAlarm()
    local tradeFrame = createRoundedFrame(ScreenGui, UDim2.new(0, 450, 0, 400), UDim2.new(0.5, -225, 0.5, -200), Color3.fromRGB(30, 30, 40))
    createLabel(tradeFrame, "TRADE ALARM", UDim2.new(1, 0, 0, 40), UDim2.new(0, 0, 0, 10), 24)
    
    createLabel(tradeFrame, "Enter Username:", UDim2.new(0.9, 0, 0, 25), UDim2.new(0.05, 0, 0, 60), 14)
    
    local usernameBox = Instance.new("TextBox")
    usernameBox.Size = UDim2.new(0.9, 0, 0, 35)
    usernameBox.Position = UDim2.new(0.05, 0, 0, 90)
    usernameBox.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    usernameBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    usernameBox.Font = Enum.Font.Gotham
    usernameBox.TextSize = 14
    usernameBox.PlaceholderText = "Username..."
    usernameBox.Text = ""
    usernameBox.Parent = tradeFrame
    
    local boxCorner = Instance.new("UICorner")
    boxCorner.CornerRadius = UDim.new(0, 6)
    boxCorner.Parent = usernameBox
    
    createLabel(tradeFrame, "Enter Item Name:", UDim2.new(0.9, 0, 0, 25), UDim2.new(0.05, 0, 0, 140), 14)
    
    local itemBox = Instance.new("TextBox")
    itemBox.Size = UDim2.new(0.9, 0, 0, 35)
    itemBox.Position = UDim2.new(0.05, 0, 0, 170)
    itemBox.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    itemBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    itemBox.Font = Enum.Font.Gotham
    itemBox.TextSize = 14
    itemBox.PlaceholderText = "e.g., Gingerscope, Laser, Pet name..."
    itemBox.Text = ""
    itemBox.Parent = tradeFrame
    
    local itemCorner = Instance.new("UICorner")
    itemCorner.CornerRadius = UDim.new(0, 6)
    itemCorner.Parent = itemBox
    
    createButton(tradeFrame, "Start Trade", UDim2.new(0, 150, 0, 40), UDim2.new(0.5, -155, 0, 230), function()
        local username = usernameBox.Text
        local item = itemBox.Text
        if username ~= "" and item ~= "" then
            print("Starting trade with:", username, "for item:", item)
            wait(1)
            print("Trade request sent!")
        end
    end)
    
    createButton(tradeFrame, "Close", UDim2.new(0, 150, 0, 40), UDim2.new(0.5, 5, 0, 230), function()
        tradeFrame:Destroy()
    end)
end

-- Create shop buttons
local shopButtons = {
    {name = "Crates", func = claimCrates},
    {name = "Claim All Effects", func = claimAllEffects},
    {name = "Claim All Toys & Emotes", func = claimToysEmotes},
    {name = "Claim All Radio Skins", func = claimRadioSkins},
    {name = "Claim All Powers", func = claimAllPowers},
    {name = "Claim All Pets", func = claimAllPets},
    {name = "Trade Alarm", func = openTradeAlarm}
}

for i, buttonData in ipairs(shopButtons) do
    local btn = createButton(buttonContainer, buttonData.name, UDim2.new(0.95, 0, 0, 45), UDim2.new(0, 0, 0, 0), buttonData.func)
end

buttonContainer.CanvasSize = UDim2.new(0, 0, 0, #shopButtons * 55)

-- Animation and Flow Logic
local function animateLoading()
    TweenService:Create(loadingBar, TweenInfo.new(2), {Size = UDim2.new(1, 0, 1, 0)}):Play()
    wait(2.5)
    LoadingFrame.Visible = false
    WarningFrame.Visible = true
end

local function checkLevel()
    -- Simulated level check - replace with actual game level check
    local playerLevel = 50 -- Replace with actual level detection
    
    if playerLevel > 100 then
        LocalPlayer:Kick("You are over level 100. Please use an alt account for safety reasons.")
        return false
    end
    return true
end

local currentGuideStep = 1
local guideMessages = {
    "Everything is free! But this is in development so some items might not work as properly!",
    "Whatever you do is recorded for monitoring purposes and will be used for any act against the rules!"
}

local function showGuide()
    if currentGuideStep <= #guideMessages then
        GuideFrame.Visible = true
        guideText.Text = guideMessages[currentGuideStep]
    else
        GuideFrame.Visible = false
        ShopFrame.Visible = true
    end
end

-- Button callbacks
warningOkButton.MouseButton1Click:Connect(function()
    WarningFrame.Visible = false
    if checkLevel() then
        showGuide()
    end
end)

guideButton.MouseButton1Click:Connect(function()
    currentGuideStep = currentGuideStep + 1
    showGuide()
end)

-- Parent to game and start
ScreenGui.Parent = game:GetService("CoreGui")

-- Print discovered remotes to console for debugging
print("=== KAI SHOP REMOTE DISCOVERY ===")
print("RemoteEvents found:", #discoveredRemotes.events)
for i, remote in ipairs(discoveredRemotes.events) do
    print(i .. ". " .. remote.name .. " | Path: " .. remote.path)
end
print("\nRemoteFunctions found:", #discoveredRemotes.functions)
for i, remote in ipairs(discoveredRemotes.functions) do
    print(i .. ". " .. remote.name .. " | Path: " .. remote.path)
end
print("==================================")

animateLoading()

print("KAI SHOP loaded successfully!") But this is in development so some items might not work as properly!",
    "Whatever you do is recorded for monitoring purposes and will be used for any act against the rules!"
}

local function showGuide()
    if currentGuideStep <= #guideMessages then
        GuideFrame.Visible = true
        guideText.Text = guideMessages[currentGuideStep]
    else
        GuideFrame.Visible = false
        ShopFrame.Visible = true
    end
end

-- Button callbacks
warningOkButton.MouseButton1Click:Connect(function()
    WarningFrame.Visible = false
    if checkLevel() then
        showGuide()
    end
end)

guideButton.MouseButton1Click:Connect(function()
    currentGuideStep = currentGuideStep + 1
    showGuide()
end)

-- Parent to game and start
ScreenGui.Parent = game:GetService("CoreGui")
animateLoading()

print("KAI SHOP loaded successfully!")
