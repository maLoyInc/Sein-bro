-- Nexora Studio-only UI smoke test. No live game feature engine is loaded.
-- Install ui.lua as ReplicatedStorage.NexoraUI (ModuleScript), then place this
-- LocalScript in StarterPlayer > StarterPlayerScripts in a private test place.

local RunService = game:GetService("RunService")
assert(RunService:IsStudio(), "Nexora smoke test is restricted to Roblox Studio.")

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local uiModule = ReplicatedStorage:WaitForChild("NexoraUI", 15)
assert(uiModule and uiModule:IsA("ModuleScript"), "Missing NexoraUI ModuleScript in ReplicatedStorage")
local createInterface = require(uiModule)
assert(type(createInterface) == "function", "NexoraUI must return createInterface")

local player = Players.LocalPlayer
assert(player, "Start the test with Play, not Run.")
local playerGui = player:WaitForChild("PlayerGui", 15)
assert(playerGui, "PlayerGui unavailable")
assert(not playerGui:FindFirstChild("NexoraUI"), "Close the existing Nexora preview first.")
local cameraDeadline = os.clock() + 15
while not workspace.CurrentCamera and os.clock() < cameraDeadline do
    task.wait()
end
assert(workspace.CurrentCamera, "CurrentCamera unavailable")

local tabs = {
    { "Dashboard", "dashboard", "DashboardPage" },
    { "Auto Rotasi", "rotation", "RotationPage" },
    { "Build Dirt Farm", "build", "BuildPage" },
    { "Auto PnB", "autofarm", "AutoFarmPage" },
    { "Auto Plant/Harvest", "plant", "AutoPlantPage" },
    { "Clear World", "clear", "ClearWorldPage" },
    { "Auto Kerja", "kerja", "AutoKerjaPage" },
    { "Auto Buy Pack", "pack", "BuyPackPage" },
    { "Auto Move", "move", "AutoMovePage" },
    { "Auto Fishing", "fishing", "AutoFishingPage" },
    { "Auto Surg", "surg", "AutoSurgPage" },
    { "Growscan", "growscan", "GrowscanPage" },
    { "Auto Spam", "spam", "AutoSpamPage" },
    { "Misc", "misc", "MiscPage" },
}

local methods = {
    "Appearance", "BindDashboard", "Button", "Buttons", "Card", "CardHeader",
    "Destroy", "Dropdown", "FarmTable", "GetLanguage", "IndentRow", "Info",
    "Input", "IsR3", "ItemRow", "Literal", "MultiItemPicker", "Notepad",
    "Notify", "OnDestroy", "OnLayout", "Pair", "Profile", "Reveal", "Section",
    "SelectTab", "SetBuildProgress", "SetClearProgress", "SetHidden",
    "SetLanguage", "SetLayout", "SetProblem", "SetSlotSprite", "SetStatus",
    "SetVisible", "ShowPnBPosition", "SidebarButton", "SidebarToggle",
    "Slider", "StorageCard", "StyleTilePicker", "TabName", "Toggle",
    "ToolsCard", "UpdateHome",
}

local window
local ok, result = xpcall(function()
    window = createInterface({
        version = "v4.54",
        language = "id",
        r3 = true,
    })
    for _, method in ipairs(methods) do
        assert(type(window[method]) == "function", "Missing UI method: " .. method)
    end

    -- Synthetic dashboard only. No account data or game bindings are required.
    local dashboard = {
        card = window:Card("Profil", "Dashboard", "left"),
        session = window:Card("Sesi", "Dashboard", "left"),
        read = function()
            return nil, 0
        end,
    }
    window:Profile(dashboard.card, "", "Studio preview", "preview", "Mock data")
    dashboard.language = window:Dropdown(
        "Bahasa / Language",
        {
            { value = "id", label = "Bahasa Indonesia" },
            { value = "en", label = "English" },
        },
        window:GetLanguage(),
        function(language)
            window:SetLanguage(language)
        end,
        "Dashboard",
        dashboard.session
    )
    dashboard.feature, dashboard.uptime = window:Pair(
        dashboard.session, "Fitur aktif", "Tidak ada", "Lama sesi", "00:00:00"
    )
    dashboard.device, dashboard.world = window:Pair(
        dashboard.session, "Perangkat", "Studio", "World", "Mock world"
    )
    window:Literal(dashboard.world)
    window:BindDashboard(dashboard)
    window:Appearance("r3")
    window:SidebarToggle("Privasi", function() end)
    window:SidebarButton("Tutup Nexora", function()
        window:Destroy()
    end)

    -- Exercise every tab with an isolated UI callback; these are not game actions.
    local controls = {}
    for _, tab in ipairs(tabs) do
        local name = tab[1]
        local card = window:Card("Preview UI (dummy)", name, "left")
        local record = { calls = 0, value = false }
        record.control = window:Toggle("Uji tombol (dummy)", function(value)
            record.calls += 1
            record.value = value
        end, name, card)
        controls[name] = record
    end

    window:Reveal()
    task.wait(0.4)
    local gui = playerGui:FindFirstChild("NexoraUI")
    assert(gui, "Nexora ScreenGui was not created")
    local root = gui:FindFirstChild("Window")
    assert(root, "Window missing")
    local nav = root:FindFirstChild("TopFeatureNavigation")
    assert(nav and nav:IsA("ScrollingFrame"), "Top navigation missing")

    local function checkTabs()
        assert(nav.Visible, "Top navigation is hidden")
        assert(nav.ScrollingDirection == Enum.ScrollingDirection.X, "Navigation is not horizontal")
        assert(nav.Size.X.Scale == 1 and nav.Position.Y.Offset > 0, "Navigation is not at the top")
        assert(nav.CanvasSize.X.Offset > 0, "Navigation canvas is empty")
        for _, tab in ipairs(tabs) do
            local name, owner, pageName = table.unpack(tab)
            local button = nav:FindFirstChild("FeatureTab_" .. owner)
            assert(button and button:IsA("TextButton") and button.Visible, "Missing capsule: " .. name)
            local corner = button:FindFirstChildOfClass("UICorner")
            local title = button:FindFirstChild("FeatureTitle")
            local icon = button:FindFirstChild("FeatureIcon")
            assert(corner and corner.CornerRadius.Scale == 0.5, "Capsule corner missing: " .. name)
            assert(title and title.Text == name, "Feature title changed: " .. name)
            assert(icon and icon.Image ~= "", "Feature icon missing: " .. name)

            window:SelectTab(name)
            assert(window.activeTab == name, "Tab selection failed: " .. name)
            local page = root:FindFirstChild(pageName)
            assert(page and page.Visible, "Page did not open: " .. name)
        end
        window:SelectTab("Dashboard")
    end

    assert(window:IsR3(), "R3 mode did not activate")
    checkTabs()
    for name, record in pairs(controls) do
        record.control:Set(true)
        assert(record.value == true and record.calls == 1, "Toggle on callback failed: " .. name)
        record.control:Set(false)
        assert(record.value == false and record.calls == 2, "Toggle off callback failed: " .. name)
    end
    window:SetLanguage("en")
    checkTabs()
    window:SetLanguage("id")

    window:SetLayout(false)
    task.wait()
    assert(not window:IsR3(), "Legacy mode did not activate")
    checkTabs()
    window:SetLayout(true)
    task.wait()
    assert(window:IsR3(), "R3 mode did not restore")
    checkTabs()

    return "PASS: 45 UI methods, 14 tabs, mock callbacks, language and R3/legacy switching."
end, debug.traceback)

if not ok then
    if window then
        pcall(function()
            window:Destroy()
        end)
    end
    error("[Nexora Studio test] " .. tostring(result), 0)
end

print("[Nexora Studio test] " .. result)
-- Leave the mock UI open for manual inspection of scrolling and resizing.
