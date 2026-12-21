-- Nexora | Entry point for executor/loadstring use.
-- Keep ui.lua separate; this loader downloads and initializes it at runtime.

local players = game:GetService("Players")
local input = game:GetService("UserInputService")

local UI_URL = "https://raw.githubusercontent.com/maLoyInc/Sein-bro/main/ui.lua?v=4c87f711b5a8833907d546bfc18c54646f3b96c5"

local function loadInterface(url)
    local requestOk, source = pcall(function()
        return game:HttpGet(url)
    end)

    if not requestOk then
        error("[Nexora] Gagal mengambil ui.lua: " .. tostring(source), 0)
    end

    if type(source) ~= "string" or source == "" then
        error("[Nexora] ui.lua kosong atau respons download tidak valid.", 0)
    end

    if type(loadstring) ~= "function" then
        error("[Nexora] Executor tidak menyediakan loadstring untuk memuat ui.lua.", 0)
    end

    local chunk, compileError = loadstring(source)
    if type(chunk) ~= "function" then
        error("[Nexora] Gagal compile ui.lua: " .. tostring(compileError), 0)
    end

    local runOk, createInterface = pcall(chunk)
    if not runOk then
        error("[Nexora] Gagal inisialisasi ui.lua: " .. tostring(createInterface), 0)
    end

    if type(createInterface) ~= "function" then
        error("[Nexora] ui.lua harus mengembalikan function createInterface.", 0)
    end

    return createInterface
end

local createInterface = loadInterface(UI_URL)
local player = players.LocalPlayer

if not player then
    error("[Nexora] LocalPlayer belum tersedia. Jalankan dari client.", 0)
end

local window = createInterface({
    version = "v4.54",
    language = "id",
    r3 = true,
})

local avatar = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", player.UserId)
local device = input.TouchEnabled and not input.KeyboardEnabled and "HP / tablet" or "PC"
local dashboard = {
    card = window:Card("Profil", "Dashboard", "left"),
    session = window:Card("Sesi", "Dashboard", "left"),
    read = function()
        return nil, player:GetNetworkPing()
    end,
}

local profile = window:Profile(
    dashboard.card,
    avatar,
    player.DisplayName,
    player.Name,
    string.format("akun %d hari", player.AccountAge)
)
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
dashboard.device, dashboard.world = window:Pair(dashboard.session, "Perangkat", device, "World", game.Name)
window:Literal(dashboard.world)
window:BindDashboard(dashboard)
window:Appearance("r3")

local displayName, handle = profile.name.Text, profile.handle.Text
window:SidebarToggle("Privasi", function(hidden)
    profile.avatar.Image = hidden and "" or avatar
    profile.name.Text = hidden and "******" or displayName
    profile.handle.Text = hidden and "@******" or handle
    window:UpdateHome()
end)
window:SidebarButton("Tutup Nexora", function()
    window:Destroy()
end)

window:Reveal()
local started = os.clock()
while window.alive do
    local seconds = math.floor(os.clock() - started)
    dashboard.uptime.Text = string.format(
        "%02d:%02d:%02d",
        math.floor(seconds / 3600),
        math.floor(seconds / 60) % 60,
        seconds % 60
    )
    window:UpdateHome()
    task.wait(1)
end
