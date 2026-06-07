local WindUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua"))()

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local discordLink = "https://discord.gg/95MJ2aWNG"
local tiktokLink  = "https://www.tiktok.com/@valerioeditz"

local cryingId = 0
local moazamId = 0
pcall(function()
    cryingId = Players:GetUserIdFromNameAsync("cryingforgrace")
end)
pcall(function()
    moazamId = Players:GetUserIdFromNameAsync("moazamsw")
end)

local Window = WindUI:CreateWindow({
    Title = "RuzHub",
    Icon = "zap",
    Author = "by cryingforgrace",
    Folder = "RuzHub",
    Size = UDim2.fromOffset(620, 520),
    Transparent = true,
    Theme = "Midnight",
    Resizable = true,
    SideBarWidth = 160,
    NewElements = true,
    User = { Enabled = true, Anonymous = false },
    OpenButton = {
        Title = "RuzHub",
        CornerRadius = UDim.new(1, 0),
        StrokeThickness = 3,
        Enabled = true,
        Draggable = true,
        OnlyMobile = false,
        Color = ColorSequence.new(
            Color3.fromHex("#5B4FCF"),
            Color3.fromHex("#3B2FA0")
        ),
    },
})

local HomeTab     = Window:Tab({ Title = "Home",      Icon = "house",        Border = true })
local AvatarTab   = Window:Tab({ Title = "Avatar",    Icon = "shirt",        Border = true })
local MoveTab     = Window:Tab({ Title = "Move",      Icon = "footprints",   Border = true })
local CombatTab   = Window:Tab({ Title = "Combat",    Icon = "swords",       Border = true })
local TargetTab   = Window:Tab({ Title = "Target",    Icon = "crosshair",    Border = true })
local UtilTab     = Window:Tab({ Title = "Utility",   Icon = "wrench",       Border = true })
local VisualTab   = Window:Tab({ Title = "Visual",    Icon = "eye",          Border = true })
local SkyTab      = Window:Tab({ Title = "Skybox",    Icon = "cloud-sun",    Border = true })
local CrossTab    = Window:Tab({ Title = "Crosshair", Icon = "target",       Border = true })
local ConfigTab   = Window:Tab({ Title = "Config",    Icon = "settings",     Border = true })
local SettingsTab = Window:Tab({ Title = "Settings",  Icon = "sliders",      Border = true })

Window:Tag({
    Title  = "v2.0",
    Icon   = "tag",
    Color  = Color3.fromHex("#30ff6a"),
    Radius = 4,
})

-- =====================
--          HOME TAB
-- =====================
task.spawn(function()
    local accountAge = LocalPlayer.AccountAge
    local years  = math.floor(accountAge / 365)
    local months = math.floor((accountAge % 365) / 30)
    local days   = accountAge % 30
    local ageStr = ""
    if years > 0  then ageStr = years .. " year(s) " end
    if months > 0 then ageStr = ageStr .. months .. " month(s) " end
    ageStr = ageStr .. days .. " day(s)"

    local HomeProfileSection = HomeTab:Section({ Title = "Profile", Box = true, BoxBorder = true, Opened = true })
    HomeProfileSection:Paragraph({
        Title = "Hello, " .. LocalPlayer.DisplayName .. "!",
        Desc  = "Account Age: " .. ageStr .. "\nUser ID: " .. tostring(LocalPlayer.UserId),
        Image = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. tostring(LocalPlayer.UserId) .. "&width=150&height=150&format=png",
        ImageSize = 48,
    })

    HomeTab:Space()

    local HomeCommunitySection = HomeTab:Section({ Title = "Our Community", Box = true, BoxBorder = true, Opened = true })
    HomeCommunitySection:Paragraph({
        Title = "Our Community!",
        Desc  = "Join our Discord for support, updates, and more.",
        Image = "users",
        ImageSize = 36,
        Buttons = {
            {
                Title = "Copy Discord Invite",
                Icon  = "copy",
                Callback = function()
                    setclipboard(discordLink)
                    WindUI:Notify({ Title = "Discord", Content = "Invite link copied!", Icon = "check", Duration = 3 })
                end,
            },
            {
                Title = "Copy TikTok Link",
                Icon  = "video",
                Callback = function()
                    setclipboard(tiktokLink)
                    WindUI:Notify({ Title = "TikTok", Content = "TikTok link copied!", Icon = "check", Duration = 3 })
                end,
            },
        },
    })

    HomeTab:Space()

    local HomeDevSection = HomeTab:Section({ Title = "Development Team", Box = true, BoxBorder = true, Opened = true })
    local DevGroup = HomeDevSection:Group({})
    DevGroup:Paragraph({
        Title = "cryingforgrace",
        Desc  = "Founder & Developer",
        Image = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. tostring(cryingId) .. "&width=150&height=150&format=png",
        ImageSize = 48,
    })
    DevGroup:Space()
    DevGroup:Paragraph({
        Title = "57x",
        Desc  = "Content Creator & Tester",
        Image = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. tostring(moazamId) .. "&width=150&height=150&format=png",
        ImageSize = 48,
    })
end)

-- =====================
--  AVATAR TAB (TOOL KAYBOLMAZ - FULL ÇALIŞIR)
-- =====================
task.spawn(function()
    -- Headless
    local headlessState = false
    local function setHeadless(state)
        headlessState = state
        local char = LocalPlayer.Character
        if char and char.Head then
            char.Head.Transparency = state and 1 or 0
            for _, v in pairs(char.Head:GetChildren()) do
                if v:IsA("Decal") then v.Transparency = state and 1 or 0 end
            end
        end
    end
    
    -- Korblox
    local korbloxState = false
    local function setKorblox(state)
        korbloxState = state
        local char = LocalPlayer.Character
        if not char then return end
        if state then
            pcall(function()
                if char.RightLowerLeg then
                    char.RightLowerLeg.MeshId = "902942093"
                    char.RightLowerLeg.Transparency = 1
                end
                if char.RightUpperLeg then
                    char.RightUpperLeg.MeshId = "http://www.roblox.com/asset/?id=902942096"
                    char.RightUpperLeg.TextureID = "http://roblox.com/asset/?id=902843398"
                end
                if char.RightFoot then
                    char.RightFoot.MeshId = "902942089"
                    char.RightFoot.Transparency = 1
                end
            end)
        end
    end
    
    local AvatarCosmeticsSection = AvatarTab:Section({ Title = "Cosmetics", Box = true, BoxBorder = true, Opened = true })
    AvatarCosmeticsSection:Toggle({ Title = "Free Headless", Icon = "eye-off", Value = false, Callback = setHeadless })
    AvatarCosmeticsSection:Space()
    AvatarCosmeticsSection:Toggle({ Title = "Free Korblox", Icon = "bone", Value = false, Callback = setKorblox })
    
    LocalPlayer.CharacterAdded:Connect(function()
        task.wait(0.5)
        if headlessState then setHeadless(true) end
        if korbloxState then setKorblox(true) end
    end)

    AvatarTab:Space()

    -- ========== AVATAR DEĞİŞTİRİCİ (TOOL'LAR ASLA KAYBOLMAZ) ==========
    local AvatarCharSection = AvatarTab:Section({ Title = "Avatar Changer", Box = true, BoxBorder = true, Opened = true })
    
    local BoyAvatars = {
        { Name = "BxssedVoid", ID = 1961346830 },
        { Name = "57x", ID = 986953246 },
        { Name = "9beu", ID = 1239144514 },
        { Name = "uhzacc", ID = 581634575 },
        { Name = "FearWS10", ID = 192649900 },
    }
    
    local GirlAvatars = {
        { Name = "Emily_168944", ID = 8421659451 },
        { Name = "gb2013q8", ID = 2409295145 },
        { Name = "d9rings", ID = 3298898550 },
    }
    
    local dropdownItems = {
        "--- BOYS ---",
        "BxssedVoid", "57x", "9beu", "uhzacc", "FearWS10",
        "--- GIRLS ---",
        "Emily_168944", "gb2013q8", "d9rings",
    }
    
    local currentAvatarId = ""
    local isApplying = false
    local lastAppliedId = nil
    
    -- SADECE GÖRÜNÜM DEĞİŞTİR - TOOL'LARA ASLA DOKUNMA
    local function applyAvatarVisualOnly(userId)
        local numId = tonumber(userId)
        if not numId then return false end
        
        local success, desc = pcall(Players.GetHumanoidDescriptionFromUserId, Players, numId)
        if not success or not desc then return false end
        
        local char = LocalPlayer.Character
        if not char then return false end
        
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum then return false end
        
        -- TOOL'LARI KAYDET (geçici olarak)
        local savedTools = {}
        for _, child in ipairs(char:GetChildren()) do
            if child:IsA("Tool") then
                table.insert(savedTools, child)
                child.Parent = nil
            end
        end
        
        -- Backpack'teki tool'ları da kaydet
        local backpack = LocalPlayer:FindFirstChild("Backpack")
        local backpackTools = {}
        if backpack then
            for _, tool in ipairs(backpack:GetChildren()) do
                if tool:IsA("Tool") then
                    table.insert(backpackTools, tool)
                    tool.Parent = nil
                end
            end
        end
        
        -- SADECE GÖRÜNÜM PARÇALARINI TEMİZLE
        for _, child in ipairs(char:GetChildren()) do
            if child:IsA("Accessory") or child:IsA("Hat") or 
               child:IsA("Shirt") or child:IsA("Pants") or 
               child:IsA("ShirtGraphic") or child:IsA("BodyColors") or
               child:IsA("CharacterMesh") or child:IsA("Clothing") then
                child:Destroy()
            end
        end
        
        -- YENİ AVATARI UYGULA
        pcall(function()
            if hum.ApplyDescriptionClientServer then
                hum:ApplyDescriptionClientServer(desc)
            else
                hum:ApplyDescription(desc)
            end
        end)
        
        -- BodyColors'u güncelle
        local bc = char:FindFirstChildOfClass("BodyColors")
        if not bc then
            bc = Instance.new("BodyColors")
            bc.Parent = char
        end
        bc.HeadColor3 = desc.HeadColor
        bc.TorsoColor3 = desc.TorsoColor
        bc.LeftArmColor3 = desc.LeftArmColor
        bc.RightArmColor3 = desc.RightArmColor
        bc.LeftLegColor3 = desc.LeftLegColor
        bc.RightLegColor3 = desc.RightLegColor
        
        -- TOOL'LARI GERİ VER (karaktere)
        for _, tool in ipairs(savedTools) do
            if tool and tool.Parent == nil then
                tool.Parent = char
            end
        end
        
        -- Backpack tool'larını geri ver
        for _, tool in ipairs(backpackTools) do
            if tool and tool.Parent == nil then
                if backpack then
                    tool.Parent = backpack
                else
                    tool.Parent = char
                end
            end
        end
        
        return true
    end
    
    -- Apply fonksiyonu
    local function applyAvatar(userId)
        if isApplying then
            WindUI:Notify({ Title = "Busy", Content = "Already applying!", Icon = "loader", Duration = 2 })
            return
        end
        
        local numId = tonumber(userId)
        if not numId then
            WindUI:Notify({ Title = "Error", Content = "Invalid ID!", Icon = "alert-triangle", Duration = 3 })
            return
        end
        
        isApplying = true
        WindUI:Notify({ Title = "Loading", Content = "Loading avatar (ID: " .. numId .. ")", Icon = "loader", Duration = 2 })
        
        task.spawn(function()
            local success = applyAvatarVisualOnly(numId)
            
            if success then
                lastAppliedId = numId
                WindUI:Notify({ Title = "Success", Content = "Avatar applied! (ID: " .. numId .. ")", Icon = "check", Duration = 3 })
            else
                WindUI:Notify({ Title = "Error", Content = "Failed to load ID: " .. numId, Icon = "alert-triangle", Duration = 3 })
            end
            
            isApplying = false
        end)
    end
    
    -- Player ID Input
    local playerIdInput = AvatarCharSection:Input({ 
        Title = "Player ID", 
        Desc = "Enter a Roblox user ID",
        Icon = "id-card",
        Placeholder = "Enter ID (e.g., 1961346830)", 
        Callback = function(text) 
            currentAvatarId = text
        end 
    })
    
    AvatarCharSection:Space()
    
    -- Hazır Avatarlar Dropdown
    local avatarDropdown = AvatarCharSection:Dropdown({
        Title = "Ready Avatars",
        Desc = "Select a preset avatar",
        Icon = "users",
        Values = dropdownItems,
        Value = "--- BOYS ---",
        Callback = function(selected)
            for _, avatar in ipairs(BoyAvatars) do
                if avatar.Name == selected then
                    playerIdInput:Set(tostring(avatar.ID))
                    currentAvatarId = tostring(avatar.ID)
                    return
                end
            end
            for _, avatar in ipairs(GirlAvatars) do
                if avatar.Name == selected then
                    playerIdInput:Set(tostring(avatar.ID))
                    currentAvatarId = tostring(avatar.ID)
                    return
                end
            end
        end
    })
    
    AvatarCharSection:Space()
    
    -- Apply Button
    AvatarCharSection:Button({ 
        Title = "Apply Avatar", 
        Desc = "Apply the avatar by ID (Tools NEVER disappear!)",
        Icon = "check",
        Justify = "Center",
        Callback = function()
            if currentAvatarId == "" then
                WindUI:Notify({ Title = "Error", Content = "Please enter a Player ID or select a preset!", Icon = "alert-triangle", Duration = 3 })
                return
            end
            applyAvatar(currentAvatarId)
        end 
    })
    
    AvatarCharSection:Space()
    
    -- Reset Button
    AvatarCharSection:Button({ 
        Title = "Reset My Avatar", 
        Desc = "Reset to your original avatar",
        Icon = "rotate-ccw",
        Justify = "Center",
        Callback = function()
            LocalPlayer.Character = nil
            LocalPlayer.CharacterAdded:Wait()
            lastAppliedId = nil
            WindUI:Notify({ Title = "Reset", Content = "Avatar reset to original!", Icon = "check", Duration = 3 })
        end 
    })
    
    -- Karakter yenilenince (ölünce) son avatarı otomatik uygula - TOOL'LAR KAYBOLMAZ!
    LocalPlayer.CharacterAdded:Connect(function(character)
        task.wait(1) -- Karakter tam yüklensin
        if lastAppliedId then
            task.spawn(function()
                applyAvatarVisualOnly(lastAppliedId)
            end)
        end
        if headlessState then setHeadless(true) end
        if korbloxState then setKorblox(true) end
    end)
end)

-- =====================
--        MOVE TAB (BOŞ)
-- =====================
task.spawn(function()
    local MoveSection = MoveTab:Section({ Title = "Movement Settings", Box = true, BoxBorder = true, Opened = true })
    MoveSection:Label({ Title = "Coming Soon...", Icon = "clock" })
end)

-- =====================
--       COMBAT TAB (BOŞ)
-- =====================
task.spawn(function()
    local CombatSection = CombatTab:Section({ Title = "Combat Settings", Box = true, BoxBorder = true, Opened = true })
    CombatSection:Label({ Title = "Coming Soon...", Icon = "clock" })
end)

-- =====================
--       TARGET TAB (BOŞ)
-- =====================
task.spawn(function()
    local TargetSection = TargetTab:Section({ Title = "Target Settings", Box = true, BoxBorder = true, Opened = true })
    TargetSection:Label({ Title = "Coming Soon...", Icon = "clock" })
end)

-- =====================
--      UTILITY TAB (BOŞ)
-- =====================
task.spawn(function()
    local UtilSection = UtilTab:Section({ Title = "Utility Settings", Box = true, BoxBorder = true, Opened = true })
    UtilSection:Label({ Title = "Coming Soon...", Icon = "clock" })
end)

-- =====================
--       VISUAL TAB (BOŞ)
-- =====================
task.spawn(function()
    local VisualSection = VisualTab:Section({ Title = "Visual Settings", Box = true, BoxBorder = true, Opened = true })
    VisualSection:Label({ Title = "Coming Soon...", Icon = "clock" })
end)

-- =====================
--       SKYBOX TAB (BOŞ)
-- =====================
task.spawn(function()
    local SkySection = SkyTab:Section({ Title = "Skybox Settings", Box = true, BoxBorder = true, Opened = true })
    SkySection:Label({ Title = "Coming Soon...", Icon = "clock" })
end)

-- =====================
--     CROSSHAIR TAB (BOŞ)
-- =====================
task.spawn(function()
    local CrossSection = CrossTab:Section({ Title = "Crosshair Settings", Box = true, BoxBorder = true, Opened = true })
    CrossSection:Label({ Title = "Coming Soon...", Icon = "clock" })
end)

-- =====================
--       CONFIG TAB (BOŞ)
-- =====================
task.spawn(function()
    local ConfigSection = ConfigTab:Section({ Title = "Configuration", Box = true, BoxBorder = true, Opened = true })
    ConfigSection:Label({ Title = "Coming Soon...", Icon = "clock" })
end)

-- =====================
--     SETTINGS TAB (BOŞ)
-- =====================
task.spawn(function()
    local SettingsSection = SettingsTab:Section({ Title = "Settings", Box = true, BoxBorder = true, Opened = true })
    SettingsSection:Label({ Title = "Coming Soon...", Icon = "clock" })
end)

HomeTab:Select()

WindUI:Notify({
    Title   = "RuzHub",
    Content = "Successfully loaded! Welcome, " .. LocalPlayer.DisplayName .. " (Tools NEVER disappear!)",
    Icon    = "zap",
    Duration = 4,
})