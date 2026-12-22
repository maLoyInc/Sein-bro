-- Used by tests/ui_contract.py --luau. Simulates events and UI structure only.
-- No network, game bindings, or executor are used. This does not render Roblox pixels.
local function noop() end
local function signal()
    local callbacks = {}
    return {
        Connect = function(_, fn)
            callbacks[fn] = true
            return {Disconnect = function() callbacks[fn] = nil end}
        end,
        Active = function() return next(callbacks) ~= nil end,
        Fire = function(_, ...)
            for fn in pairs(callbacks) do fn(...) end
        end,
    }
end
local Enum = setmetatable({}, {__index = function(_, kind)
    return setmetatable({}, {__index = function(_, key) return kind .. "." .. key end})
end})
local Vector2 = {new = function(x, y) return {X=x or 0,Y=y or 0} end}
local UDim = {new = function(x,y) return {Scale=x or 0,Offset=y or 0} end}
local UDim2 = {
    new = function(x,a,y,b) return {X=UDim.new(x,a),Y=UDim.new(y,b)} end,
    fromScale = function(x,y) return {X=UDim.new(x,0),Y=UDim.new(y,0)} end,
    fromOffset = function(x,y) return {X=UDim.new(0,x),Y=UDim.new(0,y)} end,
}
local Color3 = {fromRGB = function(r,g,b) return {R=r/255,G=g/255,B=b/255} end,
                new = function(r,g,b) return {R=r,G=g,B=b} end}
local ColorSequence = {new = function(a,b) return {a,b} end}
local NumberSequence = {new = function(points) return points end}
local NumberSequenceKeypoint = {new = function(time,value) return {Time=time,Value=value} end}
local pending = {}
local timers = {}
local task = {spawn=function(f) f() end,delay=function(seconds,fn)
    table.insert(timers, {seconds=seconds, fn=fn})
    if seconds==2 then table.insert(pending,fn) end
end}
local signals = {}
for name in string.gmatch('Activated InputBegan InputEnded InputChanged MouseEnter MouseLeave Destroying FocusLost Focused RenderStepped MouseButton1Click Changed', '%S+') do signals[name]=true end
local methods = {}
function methods:FindFirstChild(name, recurse)
    for _,child in ipairs(self.children) do
        if child.Name==name then return child end
        if recurse then
            local result = child:FindFirstChild(name, true)
            if result then return result end
        end
    end
end
function methods:IsA(kind)
    return self.ClassName==kind or (kind=='GuiObject' and not self.ClassName:match('^UI') and self.ClassName~='ScreenGui')
end
function methods:FindFirstChildOfClass(kind)
    for _,child in ipairs(self.children) do if child.ClassName==kind then return child end end
end
function methods:IsDescendantOf(root)
    local parent = self.Parent
    while parent do
        if parent == root then return true end
        parent = parent.Parent
    end
    return false
end
function methods:GetAttributes() return self.attributes or {} end
function methods:GetAttribute(name) return self:GetAttributes()[name] end
function methods:GetAttributeChangedSignal(name) return self:GetPropertyChangedSignal("@" .. name) end
function methods:SetAttribute(name,value)
    self.attributes = self.attributes or {}
    self.attributes[name] = value
    self:GetAttributeChangedSignal(name):Fire()
end
function methods:GetPropertyChangedSignal(name)
    self.events[name]=self.events[name] or signal()
    return self.events[name]
end
function methods:GetChildren() return table.clone(self.children) end
function methods:GetDescendants()
    local t={}
    for _,child in ipairs(self.children) do
        table.insert(t,child)
        for _,desc in ipairs(child:GetDescendants()) do table.insert(t,desc) end
    end
    return t
end
function methods:ClearAllChildren()
    for _,c in ipairs(self:GetChildren()) do c:Destroy() end
end
function methods:Destroy() self.Destroying:Fire() self.Parent=nil self:ClearAllChildren() end
local Instance = {}
function Instance.new(kind)
    local props = {ClassName=kind, Name=kind, Position=UDim2.new(),Size=UDim2.new(), AnchorPoint=Vector2.new(),
        TextBounds=Vector2.new(55,17),AbsolutePosition=Vector2.new(),AbsoluteSize=Vector2.new(),Text="",Image="",TextSize=14,
        LayoutOrder=0,Visible=true,Rotation=0,BackgroundTransparency=0,TextTransparency=0,Scale=1}
    local obj = {children={},events={},props=props}
    return setmetatable(obj, {
        __index=function(self,key)
            if methods[key] then return methods[key] end
            if props[key]~=nil then return props[key] end
            if signals[key] then return self:GetPropertyChangedSignal(key) end
            return self:FindFirstChild(key)
        end,
        __newindex=function(self,key,value)
            if props[key]==value then return end
            if key=='Parent' then
                local old=props.Parent
                if old then table.remove(old.children,table.find(old.children,self)) end
                if value then table.insert(value.children,self) end
            end
            props[key]=value
            if key == "Value" then self.Changed:Fire(value) end
            if self.events[key] then self.events[key]:Fire() end
        end,
    })
end
local gui=Instance.new('PlayerGui')
local camera=Instance.new('Camera')
camera.ViewportSize=Vector2.new(1366,768)
local workspace = {CurrentCamera=camera}
local player=Instance.new("Player")
player.Name, player.UserId, player.attributes = "TestUser", 4567, {GameName="PlayerOne"}
player.WaitForChild=function() return gui end
gui.Parent=player
local services={
    Players={LocalPlayer=player,GetPlayers=function()return {player}end},
    TextService={GetTextSize=function(_,v,size,font,bounds)
        local width = #v*size*.53
        local limit = math.max(1,bounds.X)
        return Vector2.new(math.min(width,limit),size*1.15*math.max(1,math.ceil(width/limit)))
    end},
    UserInputService=Instance.new('UserInputService'),TweenService={},RunService=Instance.new('RunService')
}
local game={GetService=function(_,name) return assert(services[name], name) end}
local clock, tickSize=0, 1
local os={clock=function() clock+=tickSize return clock end}
local getcustomasset, writefile, isfile
local function build(...)
-- INSERT_UI_MODULE
end
-- Use the launcher's built-in preview entry. Stub the URL and return the
-- locally compiled UI above instead of downloading code during the test.
game.GameId = 10773501077
task.wait = noop
local getthreadidentity, setthreadidentity = noop, noop
local uiURL = "https://raw.githubusercontent.com/maLoyInc/Sein-bro/main/ui.lua"
local requests = {}
function game:HttpGet(url)
    table.insert(requests, url)
    if #requests == 1 then return "unavailable" end
    return "-- Nexora UI v4.77"
end
local function loadstring(source, name)
    assert(source == "-- Nexora UI v4.77" and name == "@ui.lua")
    return build
end
local function launch(...)
-- INSERT_LAUNCHER
end
local factory = assert(launch("ui-preview"))
local readPlayerXP = assert(launch("test-player-xp"))
local function test(locked, censor)
    -- Exercise both image and offline paths without file or network I/O.
    getcustomasset = locked and function(path) return "mock://"..path end or nil
    isfile, writefile = function()return true end, noop
    camera.ViewportSize = locked and Vector2.new(390,844) or Vector2.new(1366,768)
    local saved, checkWorld = {}, true
    local hub=factory({rotationLocked=locked,version="v4.77",language="id",hudState={lastActivity="move",censorNames=censor},
        save=function(key,value)saved[key]=value end,canCheck=function()return checkWorld end})
    assert(requests[1] == uiURL .. "?v=4.77" and requests[2] == uiURL)
    if locked then assert(#requests == 3 and requests[3] == requests[1]) end
    local root=assert(gui:FindFirstChild('SeinUI'))
    local frame=assert(root.Window)
    local profile={card=hub:Card("Profil","Dashboard","left"),session=hub:Card("Sesi","Dashboard","left"),stop=noop}
    profile.profile=hub:Profile(profile.card,"mock-avatar","Player","User","account")
    profile.language=hub:Dropdown("Bahasa / Language",{{value='id',label="Indonesia"},{value='en',label="English"}},'id',function(v) hub:SetLanguage(v) end,"Dashboard",profile.session)
    profile.feature,profile.uptime=hub:Pair(profile.session,"Fitur aktif","Tidak ada","Lama sesi","01:02:03")
    profile.device,profile.world=hub:Pair(profile.session,"Perangkat","PC","World","SUNRISE")
    profile.read=function()return 1123,.041 end
    local bindings = {others={level=50, xp=3, xpMax=4}}
    local storage=Instance.new("ReplicatedStorage")
    local function object(parent, kind, name)
        local node = Instance.new(kind)
        node.Name, node.Parent = name, parent
        return node
    end
    -- Execute with no game profile, hidden or otherwise. Select only our own
    -- row, even when another user's record is first in the store.
    local store = object(storage, "Folder", "PlayerData")
    local other = object(store, "Folder", "123")
    other.attributes = {Level=33, XP=100, XPMax=300}
    local own = object(store, "Folder", tostring(player.UserId))
    local record = object(own, "Folder", "AccountState")
    local points = object(record, "IntValue", "XP")
    points.Value = 4960
    record.attributes = {Level=8, XPMax=6600}
    profile.readXP=function(watch,trace) return readPlayerXP(bindings, player, storage, watch, trace) end
    hub:BindDashboard(profile)
    assert(profile.level==8 and profile.xp==4960 and profile.xpTarget==6600)
    assert(points.Changed:Active())
    hub:Appearance()
    local privacy=hub:SidebarToggle("Sensor nama",function(on) profile.profile.avatar.Image=on and "" or "mock-avatar" end)
    privacy:Set(true)
    assert(privacy.Value == censor)
    hub:SidebarButton("Unload skrip",noop)
    for idx,name in ipairs({"Perlindungan","Performa","Webhook Discord","Pemain lain","Berhenti otomatis","Penyimpanan akun"}) do
        local card=hub:Card(name,"Misc",idx<=3 and "left" or "right")
        hub:Toggle("Test",noop,"Misc",card,"Test note")
        hub:Slider("Timer berhenti (menit, 0 = mati)",0,100,1,10,noop,"Misc",card)
    end
    local build = "Build Dirt Farm"
    local layout = hub:Dropdown("Desain farm", {{label="Satu baris",value=1}},1,noop,build)
    local material = hub:Dropdown("Block bangunan", {{label="Dirt · 18",value=1},{label="Rock",value=2}},1,noop,build)
    hub:Dropdown("Jenis platform", {},nil,noop,build)
    hub:Slider("Seed per tanam",0,100,1,100,noop,build)
    hub:Button("Lihat rute Dirt Farm",noop,false,build)
    local recycle = hub:Card("Auto Recycle / Trash","Auto Rotasi","right")
    hub:CardHeader(recycle,nil,"OFF · 0 item · 200")
    hub:Toggle("Auto recycle/trash",noop,"Auto Rotasi",recycle,"Otomatis recycle item terpilih saat mencapai batas max.")
    hub:Slider("Recycle saat jumlah",1,200,1,200,noop,"Auto Rotasi",recycle,"item")
    hub:Dropdown("Mode galian",{{label="Dirt + Cave Background",value=1}},1,noop,build)
    hub:Dropdown("Mulai dari",{{label="Bawah",value="bottom"}},"bottom",noop,build)
    for _,key in ipairs({"Build Dirt Farm","Auto Rotasi"}) do
        local storage = hub:StorageCard(key)
        for _,item in ipairs({"Seed","Block"}) do
            hub:Info(storage,item,"Belum dipilih",{icon=hub.icons.box},{{"Pilih petak",noop,hub.icons.locate}})
        end
        hub:Dropdown("Gerakan penyimpanan",{{label="Otomatis (jarak terdekat)",value=1}},1,noop,key,storage)
    end
    local worlds = hub:Card("Daftar world farm","Auto Rotasi","right")
    local data = {worlds={"MCXK"},count=1,index=1}
    local warp, auto = 0, false
    local redraw = hub:FarmTable(worlds,data,{
        world=function()return "MCXK" end,
        setup=function()return true,"64,36 +1","65,36 +1",auto and "Auto" or "97,52" end,
        warp=function(i)warp=i end, remove=noop, up=noop, count=noop,
        seed=noop, block=noop, pnb=noop, clear=noop, add=noop, all=noop,
    })
    hub:OnLayout(redraw)
    local pnbCard = hub:Card("Pengaturan PnB","Auto Rotasi","right")
    hub:Info(pnbCard,"Peran akun","PnB + Collect")
    local batchCard = hub:Card("Siklus PnB World","Auto PnB","left")
    hub:Info(batchCard,"Batas per siklus","Tanpa batas")
    hub:Card("Penyimpanan","Auto PnB","left")
    local from=hub:Card("Daftar world","Auto Move","right")
    local loop=hub:Card("Batas loop","Auto Move","right")
    hub:Input("Loop","0",noop,"Auto Move",loop)
    local infoRow, doors = nil, {}
    for _,key in ipairs({"Asal","Tujuan"}) do
        hub:Input(key,"WORLD",noop,"Auto Move",from,{{"Warp",noop,hub.icons.send}})
        local _, _, _, row = hub:Info(from,"Petak "..key:lower(),"ready",{icon=hub.icons.locate},{{"Pilih petak",noop,hub.icons.locate}})
        infoRow = row
        local _,_,_,door = hub:Info(from,"Door "..key:lower(),"ready",{icon=hub.icons.flag},{{"Pilih door",noop,hub.icons.locate}})
        table.insert(doors,door)
    end
    local doorMode = hub:Toggle("Door to door",noop,"Auto Move",from,"Door setting")
    local tabs={"Profile","Auto Rotasi","Build Dirt Farm","Auto PnB","Auto Plant/Harvest","Clear World","Auto Kerja","Auto Buy Pack","Auto Drop","Auto Fishing","Auto Surg","Growscan","Auto Spam","Config"}
    local starts, stops, scans, puts = 0, 0, 0, 0
    local state = {actions=9, buildName="Dirt", buildBlock=2, buildSeed=3, spamEvery=2, spamSent=7}
    local hubUI, phaseLabels = hub, {upper="Bangun lantai atas"}
    local inventory, itemDefinitions = {count=function(_,id) return id+10 end}, {[2]={name="Dirt"}}
    local function QE() state.visitorPaused = nil end
    do
        local L = profile
        -- INSERT_HUD
    end
    -- INSERT_SPAM
    -- INSERT_SESSION
    -- INSERT_KERJA
    local putCard = hub:Card("Auto Put Block","Auto Kerja","right")
    state.kerjaPutToggle = hub:Toggle("Auto Put Block",function() puts += 1 end,"Auto Kerja",putCard)
    local cost = hub:Card("Biaya pembelian","Auto Buy Pack","right")
    local price = hub:Info(cost,"Total gems","200")
    hub:Dropdown("Pilih bait",{},nil,noop,"Auto Fishing")
    hub:Toggle("Auto pasang robot",noop,"Auto Surg")
    hub:Button("Cek world (tanpa mulai)",function() checkWorld=false end,false,"Clear World")
    hub:Card("Next World","Clear World","right")
    local results, status
    for _,tab in ipairs(tabs) do
        if tab~="Profile" and tab~="Config" and tab~="Growscan" and tab~="Auto Spam" then
            local key = tab == "Auto Drop" and "Auto Move" or tab
            if tab ~= "Auto Buy Pack" then hub:Button("Stop", function() stops += 1 end, true, key) end
            local control = hub:Toggle(key, function(on)
                if on then starts += 1 else stops += 1 end
            end, key)
            if tab == "Auto Kerja" then state.kerjaToggle = control end
        end
    end
    for _,name in ipairs({"Pilih Block / Seed","Mode panen","Mode PnB"}) do
        local caption = ({["Pilih Block / Seed"]="Dirt / Dirt Seed",["Mode panen"]="Normal (pukul)",["Mode PnB"]="2 di atas"})[name]
        hub:Dropdown(name,{{value=1,label=caption}},1,noop,"Auto Rotasi")
    end
    for _,name in ipairs({"Mode PnB","Peran akun","Pilih block"}) do
        hub:Dropdown(name,{{value=1,label="Dirt"}},1,noop,"Auto PnB")
    end
    for _,pair in ipairs({{"Auto Kerja","HL pengecualian"},{"Auto Fishing","Tempat memancing"},{"Growscan","Scan world"},{"Growscan","Hasil scan"},{"Auto Surg","Petak & stok"},{"Auto Spam","Auto Spam"},{"Auto Spam","Daftar pesan"},{"Auto Spam","Status"},{"Auto Spam","Auto Colour"},{"Auto Spam","Template pesan"}}) do
        local card = hub:Card(pair[2],pair[1],"left")
        if pair[2]=="Auto Spam" then
            state.spamToggle = hub:Toggle("Auto Spam",noop,"Auto Spam",card)
        elseif pair[2]=="Daftar pesan" then
            hub:Info(card,"Pratinjau berikutnya","Test")
        elseif pair[2]=="Status" then
            status = card
            hub:Info(card,"Status","OFF",nil,{{"Kirim sekali",noop}})
            hub:Info(card,"Terkirim","0")
            hub:Info(card,"Terakhir","-")
        elseif pair[2]=="Scan world" then
            hub:Info(card,"Terakhir scan","Belum scan",nil,{{"Scan",function()
                scans += 1
                hub.scanReport = {world="SCAN1",rows=3,total=11,stats={tree=6,treeRipe=4,treeGrowing=2,
                    treeUnknown=0,floating=1,display=2,fg=13,bg=10}}
            end},{"Lihat list",noop}})
        elseif pair[2]=="Hasil scan" then
            results = card
        end
    end
    hub:Reveal()
    assert(hub.selectedTab=="Profile" and frame.Visible)
    local nav=assert(frame.TopFeatureNavigation)
    local function find(name) return assert(frame:FindFirstChild(name,true),name) end
    local home = find("NexoraProfile")
    do
        local ring = find("ExperienceRing")
        local level, amount, percent = find("PlayerLevel"), find("XPAmount"), find("XPPercent")
        assert(level.Position.X.Offset == ring.Position.X.Offset and level.Position.Y.Offset < 0)
        assert(percent.Position.X.Offset == ring.Position.X.Offset and percent.Position.Y.Offset > 0)
        local halves = {}
        for _, child in ipairs(ring:GetChildren()) do
            if child.ClipsDescendants then
                halves[child.Position.X.Scale == .5 and 1 or 2] = child
            end
        end
        local function check(lv, xp, pct, angle)
            services.RunService.RenderStepped:Fire()
            assert(level.Text == "LV. " .. lv, level.Text)
            assert(amount.Text == "XP  " .. xp, amount.Text)
            assert(percent.Text == pct, percent.Text)
            assert(halves[1].Visible == (angle > 0) and halves[2].Visible == (angle > 180))
            local right = halves[1]:FindFirstChild("UIGradient",true)
            local left = halves[2]:FindFirstChild("UIGradient",true)
            assert(math.abs(right.Rotation - math.min(angle,180)) < 1e-6)
            assert(math.abs(left.Rotation - math.max(angle,180)) < 1e-6)
        end

        assert(level.Text=="LV. 8" and percent.Text=="75,15%" and amount.Text=="XP  4.960 / 6.600")
        check("8", "4.960 / 6.600", "75,15%", 4960/6600*360)
        -- A signal must refresh on the next frame, even inside the polling window.
        tickSize = 0
        points.Value = 5280
        check("8", "5.280 / 6.600", "80%", 288)
        record:SetAttribute("Level", 9)
        record:SetAttribute("XPMax", 7200)
        points.Value = 0
        check("9", "0 / 7.200", "0%", 0)
        record:SetAttribute("XPMax", 7500)
        check("9", "0 / 7.500", "0%", 0)
        tickSize = 1
        own:Destroy()
        check("—", "— / —", "—%", 0)
        assert(not points.Changed:Active() and not record:GetAttributeChangedSignal("Level"):Active())
        bindings.playerData = {[123]={level=40,xp=1,xpNext=400},[player.UserId]={Level=9,XP=10,XPMax=40}}
        check("9", "10 / 40", "25%", 90)
        bindings.playerData = {[tostring(player.UserId)]={level="9",xp="20",xpNext="40"}}
        check("9", "20 / 40", "50%", 180)
        bindings.playerData = nil
        bindings.world = {players={[player]={level=10, xp=64, maxXP=80},[123]={level=13,xp=15,maxXP=100}}}
        check("10", "64 / 80", "80%", 288)
        bindings.world.players[player] = nil
        check("—", "— / —", "—%", 0)
        bindings.world = nil
        local folder = object(player, "Folder", "SaveSlot")
        local values = object(folder, "Folder", "AccountProgress")
        values.attributes = {Level=10, XP=50, XPMax=100}
        check("10", "50 / 100", "50%", 180)
        folder:Destroy()
        local unrelated = object(player, "Folder", "Surgeon")
        unrelated.attributes = {Level=10, XP=20, XPMax=100}
        check("—", "— / —", "—%", 0)
        unrelated:Destroy()
        local report, original = nil, hub.Notepad
        hub.Notepad = function(_,title,body) report=body end
        bindings.someXP = 99123
        find("SessionInfo").Activated:Fire()
        assert(report:find("Belum terbaca",1,true) and report:find("somexp (number)",1,true))
        assert(not report:find("99123",1,true))
        hub.Notepad, bindings.someXP = original, nil

        -- A quest or another profile can show plausible numbers. Ignore text.
        local gameGui, label = Instance.new("ScreenGui"), Instance.new("TextLabel")
        gameGui.Name, gameGui.Parent = "GameGui", gui
        label.Name, label.Text, label.Parent = "XPText", "Level 99 XP 8/10", gameGui
        check("—", "— / —", "—%", 0)
        bindings.profile = {level=8, xp={current=250, required=1000}}
        check("8", "250 / 1.000", "25%", 90)
        bindings.profile.xp.current = 500
        check("8", "500 / 1.000", "50%", 180)
        bindings.profile.xp.current = 751
        check("8", "751 / 1.000", "75,10%", 270.36)
        hub:SetLanguage("en")
        hub:UpdateHome()
        assert(amount.Text == "XP  751 / 1,000" and percent.Text == "75.10%")
        hub:SetLanguage("id")
        bindings.profile.xp.current = 1000
        check("8", "1.000 / 1.000", "100%", 360)
        bindings.profile = {level=9, xp=0, xpNext=1200}
        check("9", "0 / 1.200", "0%", 0)
        bindings.profile = {level=9, xp=24, xpRemaining=1176}
        check("9", "24 / 1.200", "2%", 7.2)
        bindings.profile = {level=10, xp=5, maxXP=0}
        check("10", "5 / —", "—%", 0)
        bindings.profile = nil

        bindings.level, bindings.invUI = 11, {xp=300}
        player.attributes.XP_Max = 1500
        check("11", "300 / 1.500", "20%", 72)
        player.attributes.Level = 10
        check("11", "300 / —", "—%", 0)
        bindings.level, bindings.invUI = nil, nil
        player.attributes.Level, player.attributes.XP_Max = nil, nil
        bindings.playerData = {stats={Level=11, CurrentXP=150, XPRequired=1500}}
        check("11", "150 / 1.500", "10%", 36)
        bindings.playerData = {level=-2, xp="150 / 1500", xpNext=math.huge}
        check("—", "— / —", "—%", 0)
        bindings.playerData = nil

        local stats, xp = Instance.new("Folder"), Instance.new("IntValue")
        stats.Name, stats.Parent = "leaderstats", player
        stats.attributes = {Level=12, RequiredXP=2000}
        xp.Name, xp.Value, xp.Parent = "XP", 800, stats
        check("12", "800 / 2.000", "40%", 144)
        xp.Value = 1600
        check("12", "1.600 / 2.000", "80%", 288)
        stats:Destroy()
        player.Character = Instance.new("Model")
        player.Character.attributes = {Level=8, XP=4960, XPMax=6600, SurgeonLevel=0}
        check("8", "4.960 / 6.600", "75,15%", 4960/6600*360)
        player.Character = nil
        local panel, bar, fill = Instance.new("Frame"), Instance.new("Frame"), Instance.new("Frame")
        panel.Name, panel.Parent = "PlayerInfo", gameGui
        panel.attributes = {Level=8, SurgeonLevel=0}
        bar.Name, bar.Parent = "XPBar", panel
        fill.Name, fill.Parent, fill.Size = "Fill", bar, UDim2.fromScale(.75, 1)
        check("8", "— / —", "75%", 270)
        bar.attributes = {Current=4960, Max=6600}
        check("8", "4.960 / 6.600", "75,15%", 4960/6600*360)
        bar.attributes.Current = 5280
        check("8", "5.280 / 6.600", "80%", 288)
        panel.Parent = nil
        check("—", "— / —", "—%", 0)
        assert(profile.xpSource == nil)
        bindings.level = 9
        check("9", "— / —", "—%", 0)
        bindings.level = nil
        panel.Parent, panel.attributes.UserId = gameGui, 123456
        check("—", "— / —", "—%", 0)
        gameGui:Destroy()
        check("—", "— / —", "—%", 0)
    end
    local function buttonText(parent, text)
        for _, child in ipairs(parent:GetDescendants()) do
            if child:IsA("TextButton") and child.Text == text then return child end
        end
        error("Missing action " .. text)
    end
    local farmRow=assert(worlds.FarmRow1)
    local inner = frame.Size.X.Offset - (camera.ViewportSize.X > camera.ViewportSize.Y and 176 or 0)
    assert(farmRow.Visible and worlds.WorldLegend.Visible == (inner>=720))
    buttonText(farmRow,"Warp").Activated:Fire()
    assert(warp==1)
    buttonText(farmRow,"(97,52)").Activated:Fire()
    assert(worlds.EditFarm.Visible)
    buttonText(farmRow,"(97,52)").Activated:Fire()
    assert(not worlds.EditFarm.Visible)
    auto = true
    redraw()
    assert(not buttonText(farmRow,"(Auto)").Visible)
    auto = false
    redraw()
    local stock = assert(material.row.PickerField.StockCount)
    assert(stock.Visible and stock.Text=="18")
    material:Set(2,false)
    assert(not stock.Visible)
    material:Set(1,false)
    assert(stock.Visible and stock.Text=="18")
    local icon = find("Profile").FeatureIcon
    if locked then
        icon.IsLoaded = true
        assert(not icon.Outline)
    end
    for _,fn in ipairs(pending) do fn() end
    table.clear(pending)
    if locked then
        assert(not icon.Outline)
        local delayed = find("Config").FeatureIcon
        assert(delayed.Outline)
        delayed.IsLoaded=true
        assert(not delayed.Outline)
    end
    recycle.SliderRow.AbsoluteSize=Vector2.new(312,50)
    assert(recycle.SliderRow.Size.Y.Offset==64, "Narrow slider needs its own line")
    recycle.ToggleRow.AbsoluteSize=Vector2.new(312,55)
    assert(recycle.ToggleRow.Size.Y.Offset>=74, "Keep long toggle notes inside the row")
    recycle.Heading.AbsoluteSize=Vector2.new(312,40)
    assert(recycle.Heading.Size.Y.Offset==54)
    recycle.Heading.AbsoluteSize=Vector2.new(640,40)
    assert(recycle.Heading.Size.Y.Offset==40)
    assert(starts == 0 and stops == 0)
    buttonText(home, "Mulai").Activated:Fire()
    assert(starts == 1)
    local actions = assert(infoRow.RowActions)
    actions.AbsoluteSize = Vector2.new(190, 30)
    infoRow.AbsoluteSize = Vector2.new(305, 68)
    assert(actions.Position.Y.Scale == 1, "Stack long actions on small cards")
    infoRow.AbsoluteSize = Vector2.new(605, 68)
    assert(actions.Position.Y.Scale == 0.5, "Align actions to the right on wide cards")
    local fold = assert(from:FindFirstChild("Fold", true))
    fold.Activated:Fire()
    assert(from.ClipsDescendants and from.Size.Y.Offset > 0)
    fold.Activated:Fire()
    assert(not from.ClipsDescendants)
    hub:SetLayout(true)
    assert(hub:IsR3())
    for old, current in pairs({Dashboard="Profile", Misc="Config", ["Auto Move"]="Auto Drop"}) do
        hub:SelectTab(old)
        assert(hub.selectedTab == current and hub.activeTab == old)
        assert(hub:Translate(old) == current)
    end
    hub:SelectTab("Auto Drop")
    local page = find("AutoDropPage")
    local startButton = buttonText(page, "Mulai")
    local startIcon = startButton.Icon.ImageRectOffset
    startButton.Activated:Fire()
    assert(starts == 2)
    hub:SetStatus("Test", "World", "run", "move", "00:00:10")
    local stopIcon = startButton.Icon.ImageRectOffset
    assert(startIcon.X~=stopIcon.X or startIcon.Y~=stopIcon.Y)
    buttonText(page, "Stop").Activated:Fire()
    assert(stops == 1)
    hub:SetStatus("Siap","","off",nil)
    hub:SetProblem("move",{level="error",title="Test",reason="World",solution="Select"})
    do
        local toast = assert(root:FindFirstChild("AlertToast", true))
        assert(not toast:FindFirstChild("AlertTitle") and not toast:FindFirstChild("AlertSolution"))
        assert(toast.AlertReason.Text=="World" and toast.AlertTask.Text=="Auto Drop")
        local accent, background = toast.AlertAccent, toast.BackgroundColor3
        assert(accent.Size.Y.Scale==1 and accent.Size.X.Offset==4 and accent.Position.X.Offset==7)
        local expected = {error={255,45,45},warn={255,150,40},success={39,220,113},info={243,243,243}}
        for level,rgb in pairs(expected) do
            hub:SetProblem("move",{level=level,owner="rotation",title=level,reason="R"})
            assert(toast.BackgroundColor3 == background and toast.AlertTask.Text=="Rotasi")
            assert(toast.AlertReason.Text=="R" and toast.AlertTask.TextColor3.R==toast.AlertTask.TextColor3.G)
            local color = accent.BackgroundColor3
            assert(color.R==rgb[1]/255 and color.G==rgb[2]/255 and color.B==rgb[3]/255)
        end
        for level, seconds in pairs({error=8, warn=6, success=4}) do
            local problem = {level=level, title="Timer " .. level, reason="R", serial=1}
            hub:SetProblem("move", problem)
            local timer = timers[#timers]
            assert(toast.Visible and timer.seconds == seconds, level)
            timer.fn()
            assert(not toast.Visible, "Alert hides by itself")
            hub:SetProblem("move", problem)
            assert(not toast.Visible, "Same occurrence stays hidden")
            problem.serial = 2
            hub:SetProblem("move", problem)
            assert(toast.Visible, "A repeat of the problem shows again")
            local old = timers[#timers]
            hub:SetProblem("move", {level=level, title="Newer " .. level, reason="R"})
            old.fn()
            assert(toast.Visible, "An old timer must not hide a newer alert")
        end
    end
    hub:SetProblem("move",nil)
    hub:SetBuildProgress({lower=2,lowerTotal=5,upper=3,upperTotal=5,ratio=.5,remaining=5,dirt=48})
    hub:SetClearProgress(.25, "Progres 25% · 2/8 · 6 tersisa")
    local function hasLabel(panel,text)
        for _,control in ipairs(panel:GetDescendants()) do
            if control:IsA("TextLabel") and control.Text:find(text,1,true) then return true end
        end
        return false
    end
    assert(hasLabel(find("BuildPage"),"50%"))
    assert(hasLabel(find("ClearWorldPage"),"25%"))
    assert(profile.profile.avatar.Visible==not censor)
    assert(hub:TabName("move")=="Auto Move" and hub:TabName("misc")=="Misc")
    assert(hub:TabName("dashboard")=="Dashboard")

    for _,size in ipairs({{1366,768},{375,812},{320,568},{844,390},{740,740},{640,360},{1024,768}}) do
        services.UserInputService.TouchEnabled = size[1] < 900
        camera.ViewportSize = Vector2.new(size[1], size[2])
        local scale = frame:FindFirstChildOfClass("UIScale").Scale
        assert(frame.Size.X.Offset * scale <= size[1])
        assert(frame.Size.Y.Offset * scale <= size[2])
        local cfg = find("ConfigPage")
        assert(cfg.FeatureContent.Visible and page.FeatureContent.Session:FindFirstChild("SessionState", true))
        local inner = frame.Size.X.Offset - (size[1] > size[2] and 176 or 0)
        assert(worlds.WorldLegend.Visible == (inner>=720))
        assert(farmRow.Size.Y.Offset == (inner>=720 and 46 or 86))
        assert(page.FeatureContent.Size.X.Offset <= frame.Size.X.Offset)
        for _,lang in ipairs({"id","en"}) do
            hub:SetLanguage(lang)
            for _,tab in ipairs(tabs) do
                local title = ({["Build Dirt Farm"]="Dirt Farm", ["Auto PnB"]="P&B"})[tab] or tab
                local button=find(title)
                if locked then
                    assert(button.FeatureIcon.Image:match("mock://Nexora%-icons"),tab)
                else
                    assert(button.FeatureIcon.Outline and #button.FeatureIcon.Outline:GetChildren()>0,tab)
                end
                local prev=hub.selectedTab
                button.Activated:Fire()
                if locked and (tab=="Auto Rotasi" or tab=="Auto Buy Pack") then
                    assert(hub.selectedTab==prev)
                else
                    assert(hub.selectedTab==title,tab)
                    assert(button.Parent == nav.Tabs, tab)
                    assert(button.Position.X.Offset + button.Size.X.Offset <= frame.Size.X.Offset, tab)
                    local pages=0
                    for _,p in ipairs(frame:GetChildren()) do
                        if p.Name:match("Page$") and p.Visible then pages+=1 end
                    end
                    assert(pages==1,tab)
                    if tab=="Profile" or tab=="Auto Drop" or tab=="Config" then
                        assert(button.FeatureTitle.Text==tab,button.FeatureTitle.Text)
                    end
                end
            end
            assert(recycle.Parent == find("RotationPage").FeatureContent)
            assert(profile.language.row.Parent.Parent==find("ConfigPage").FeatureContent)
            if size[1] > size[2] then
                assert(not nav.MoreTabs.Visible)
            else
                nav.MoreTabs.Activated:Fire()
                assert(frame.MoreTabsMenu.Visible)
                frame.DismissMoreTabs.Activated:Fire()
                assert(not frame.MoreTabsMenu.Visible)
            end
        end
    end
    find("OpenSettings").Activated:Fire()
    assert(hub.selectedTab=="Config")
    hub:SetStatus("Auto Drop aktif","World","run","move","00:00:10")
    hub:UpdateHome()
    assert(root.Restore.HudBrand.Text=="Nexora" and root.Restore.HudDetails.HudSession.HudActivity.Text=="Auto Drop")
    for _, obj in ipairs(frame:GetDescendants()) do
        if obj:IsA("TextLabel") or obj:IsA("TextButton") then
            assert(not obj.Text:find("Auto Move", 1, true), obj.Text)
        end
    end
    hub:SetStatus("Siap","","off",nil)
    hub:UpdateHome()
    privacy:Set(not censor)
    assert(saved.MiniHudState.censorNames==not censor)
    assert(profile.profile.avatar.Visible==censor)
    hub:SetVisible(false)
    assert(root.Restore.Visible and not frame.Visible)
    hub:SetVisible(true)
    hub:SetLanguage("id")
    hub:SelectTab("Profile")
    hub:SelectTab("Auto Drop")
    find("Help").Activated:Fire()
    assert(find("SeinHelp"))
    assert(starts == 2 and stops == 1)
    -- Mini HUD: the two reference layouts, live values, responsive folding and controls.
    do
        local hud = root.Restore
        local details = hud.HudDetails
        local stats, session = details.HudStats, details.HudSession
        local function idle()
            hub:SetStatus("Siap","","off",nil)
            hub:UpdateHome()
            assert(hud.Size.Y.Offset==198 and hud.HudStatus.Text=="Siap")
            assert(not session.Visible and not details.HudStop.Visible)
            assert(details.HudOpen.Size.X.Offset==308 and details.HudOpen.BackgroundColor3.R==1)
            assert(stats.HudStat1.Caption.Text=="World" and stats.HudStat1.Value.Text==profile.world.Text)
            assert(stats.HudStat2.Caption.Text=="Gems" and stats.HudStat3.Value.Text==profile.uptime.Text)
        end
        local stopCount, read = 0, profile.read
        profile.stop = function() stopCount+=1 end
        hub:SetVisible(false)
        idle()
        profile.world.Text="MKXC"
        profile.read=function()return 2373,.041,{harvested=32,harvestTarget=32} end
        state.rotationData = {phase="pnb",index=1,count=1,round=2,seed=38}
        state.auto = {cycles=12,phase="world-break",batch={unit="blocks",limit=100,broken=64,placed=100}}
        hub:SetStatus("Test","","run","rotation","00:17:42")
        hub:UpdateHome()
        assert(hud.Size.Y.Offset==283 and hud.HudStatus.Text=="Berjalan")
        assert(session.Visible and session.HudActivity.Text=="Rotasi · PnB",session.HudActivity.Text)
        assert(session.HudContext.Text=="MKXC · World 1/1 · Putaran 2",session.HudContext.Text)
        assert(session.HudPercent.Text=="64%" and session.HudTrack.HudFill.Size.X.Scale==.64)
        assert(stats.HudStat1.Value.Text=="+1.250",stats.HudStat1.Value.Text)
        assert(stats.HudStat2.Caption.Text=="Seed" and stats.HudStat2.Value.Text=="48/200")
        assert(stats.HudStat3.Value.Text=="00:17:42")
        assert(details.HudOpen.Size.X.Offset==150 and details.HudStop.Visible and details.HudStop.BackgroundColor3.G==0)
        for _,size in ipairs({{320,568},{390,844},{568,320},{740,740},{1366,768}}) do
            camera.ViewportSize=Vector2.new(size[1],size[2])
            local scale=hud:FindFirstChildOfClass("UIScale").Scale
            assert(hud.Size.X.Offset*scale<=size[1] and hud.Size.Y.Offset*scale<=size[2])
        end
        hud.HudFold.Activated:Fire()
        assert(hud.Size.Y.Offset==68 and not details.Visible and saved.MiniHudState.folded)
        hud.HudFold.Activated:Fire()
        assert(details.Visible and hud.Size.Y.Offset==283 and not saved.MiniHudState.folded)
        hub:SetLanguage("en")
        assert(session.HudContext.Text=="MKXC · World 1/1 · Round 2" and hud.HudStatus.Text=="Running")
        hub:SetLanguage("id")
        state.auto.batch=nil
        hub:UpdateHome()
        assert(not session.HudTrack.Visible and session.HudNote.Text=="Siklus · 12")
        profile.read=function()return 2373,.041,{harvested=32,harvestTarget=32,cycles=20} end
        state.auto.reportedProgress=11
        hub:UpdateHome()
        assert(session.HudNote.Text=="Siklus · 21")
        state.auto={cycles=0,phase="world-place"}
        hub:UpdateHome()
        assert(session.HudNote.Text=="Siklus · 20")
        state.auto.batch={unit="rows",limit=4,rowCount=3,brokenRowCount=1}
        hub:UpdateHome()
        assert(session.HudPercent.Text=="75%")
        state.auto.phase="world-break"
        hub:UpdateHome()
        assert(session.HudPercent.Text=="25%")
        state.rotationData.phase="plant"
        hub:UpdateHome()
        assert(not session.HudTrack.Visible and session.HudActivity.Text=="Rotasi · Plant")
        state.rotationData.phase="harvest"
        hub:UpdateHome()
        assert(session.HudTrack.Visible and session.HudPercent.Text=="100%")
        hub:SetStatus("Menunggu","","wait","rotation","00:17:43")
        assert(hud.HudStatus.Text=="Menunggu" and details.HudStop.Visible)
        details.HudStop.Activated:Fire()
        assert(stopCount==1)
        profile.stop,profile.read=noop,read
        state.rotationData,state.auto=nil,nil
        profile.world.Text="SUNRISE"
        idle()
        state.spamToggle:Set(true)
        assert(details.HudStop.Visible and session.HudActivity.Text=="Spam")
        state.spamToggle:Set(false)
        idle()
        details.HudOpen.Activated:Fire()
        assert(not hud.Visible and frame.Visible)
        hub:SetVisible(false)
        hud.HudExpand.Activated:Fire()
        assert(not hud.Visible and frame.Visible)
        print("PASS: Mini HUD idle, active, waiting, phase progress, Spam, fold, Stop, expand and screen sizes.")
    end
    -- Rotation: running stats as boxes in both languages, optional save boxes.
    do
        local session = find("RotationPage").FeatureContent.Session
        local real, clock = os.clock, os.clock()
        os.clock = function() clock += 1 return clock end
        for _, lang in ipairs({"id","en"}) do
            hub:SetLanguage(lang)
            local function run(detail)
                hub:SetStatus("Rotasi jalan", detail, "run", "rotation", "00:01:05")
                local grid = assert(session:FindFirstChild("RunStats", true))
                local out = {}
                for _, cell in ipairs(grid:GetChildren()) do
                    if cell.Name:match("^Stat%d") and cell.Visible then
                        table.insert(out, cell:FindFirstChild("StatValue").Text)
                    end
                end
                return grid.Visible, table.concat(out, ",")
            end
            local shown, text = run("World 1/2: MCXK\nTahap: harvest | Putaran: 3\nSave seed: SAVE1 · tersimpan: 40")
            assert(shown and text == "1/2,MCXK,Harvest,3,SAVE1,40,00:01:05", text)
            shown, text = run("World 2/2: ABC\nTahap: plant | Putaran: 1")
            assert(shown and text == "2/2,ABC,Plant,1,00:01:05", text)
            shown, text = run("World 1/1: MKXC\nTahap: pnb | Putaran: 2\nGems: 1.250 · Saldo: 9.800 · Harvest: 30/32 · Plant: 12 · Block: 40 · Seed: 48/200 · Siklus: 3 · Pack: 1")
            assert(shown and text == "1/1,MKXC,PnB,2,1.250,9.800,30/32,12,40,48/200,3,1,00:01:05", text)
            shown = run("World 2/2: ABC\nTahap: plant | Putaran: 1\nPeringatan: progres gagal disimpan ke disk")
            assert(not shown, "Keep the save warning readable")
        end
        hub:SetStatus("Siap","","off",nil)
        os.clock = real
        hub:SetLanguage("id")
    end
    -- Rotation starts only from Mulai; its own switch and the old PnB card stay hidden.
    do
        hub:SelectTab("Auto Rotasi")
        local content = find("RotationPage").FeatureContent
        assert(not pnbCard.Visible)
        for _, obj in ipairs(content:GetDescendants()) do
            if obj:IsA("TextLabel") and obj.Text == "Auto Rotasi" and obj.Parent.Name == "ToggleRow" then
                assert(not obj.Parent.Visible)
            end
        end
        local before = starts
        buttonText(content.Session, "Mulai").Activated:Fire()
        assert(starts == before + 1)
    end
    -- P&B: one farm card (limit nested), Storage, stat boxes, start only from Mulai.
    do
        hub:SelectTab("Auto PnB")
        local content = find("AutoFarmPage").FeatureContent
        assert(batchCard.Parent ~= content and batchCard.Parent.Parent == content, "limit card must be nested")
        assert(not batchCard.Heading.Visible)
        batchCard.Visible = false
        assert(not batchCard.Visible)
        batchCard.Visible = true
        local names = {}
        for _, card in ipairs(content:GetChildren()) do
            local head = card:IsA("Frame") and card.Visible and card:FindFirstChild("Heading")
            if head then
                for _, label in ipairs(head:GetChildren()) do
                    if label:IsA("TextLabel") and label.Visible and label.Name ~= "NexoraNote" and label.Name ~= "HeaderNote" then
                        table.insert(names, label.Text)
                        break
                    end
                end
            end
        end
        assert(table.concat(names, " / ") == "P&B / Storage", table.concat(names, " / "))
        local before = starts
        buttonText(content.Session, "Mulai").Activated:Fire()
        assert(starts == before + 1)
        local session = content.Session
        local real, clock = os.clock, os.clock() + 1000
        os.clock = function() clock += 1 return clock end
        local reports = {
            "Tahap: Memasang block\nMode: 2 di atas · posisi (10,20) · patokan (10,20)\nBlock: Dirt · stok 150 · Seed 12/200\nSiklus selesai: 3 · Seed disimpan 1 stack",
            "Tahap: Mengambil sisa drop\nMode: Seluruh world · 100 block\nBlock: Dirt · MAGPLANT Remote · Seed 0/200\nTerpasang: 40 · Dipecah: 38 · Disimpan 2 stack",
            "Peran: Put & Break · Memasang block\nMode: Seluruh world\nBlock: Dirt · stok 9\nTerpasang: 4 · Dipecah: 2",
            "Peran: Put & Break · Memecahkan block\nMode: 2 di kiri\nBlock: Dirt · stok 9\nSiklus selesai: 7",
            "Peran: Break only · memecahkan block\nMode: 2 di kiri · posisi (1,2)\nBlock: Dirt · dipecah 5",
        }
        for _, lang in ipairs({"id","en"}) do
            hub:SetLanguage(lang)
            for _, report in ipairs(reports) do
                hub:SetStatus("Auto PnB aktif", report, "run", "autofarm", "00:01:05")
                local grid = assert(session:FindFirstChild("RunStats", true))
                assert(grid.Visible, report)
                local out = {}
                for _, cell in ipairs(grid:GetChildren()) do
                    if cell.Name:match("^Stat%d") and cell.Visible then
                        local value = cell:FindFirstChild("StatValue")
                        local label
                        for _, child in ipairs(cell:GetChildren()) do
                            if child ~= value and child:IsA("TextLabel") then label = child.Text end
                        end
                        assert(value.Text ~= "-", lang .. " " .. label .. " | " .. report)
                        table.insert(out, label .. "=" .. value.Text)
                    end
                end
                local text = table.concat(out, "; ")
                for count in report:gmatch("Dipecah: (%d+)") do assert(text:find("=" .. count, 1, true), text) end
                if report:find("Disimpan 2", 1, true) then assert(#out == 11, text) end
            end
            hub:SetStatus("Auto PnB aktif", reports[4] .. "\nPeringatan: cek", "run", "autofarm", "00:01:05")
            assert(not session:FindFirstChild("RunStats", true).Visible)
        end
        hub:SetStatus("Siap","","off",nil)
        os.clock = real
        hub:SetLanguage("id")
    end
    -- Shared headers, page-specific data and independent Spam/Scan actions.
    do
        local real, clock = os.clock, os.clock() + 2000
        os.clock = function() clock += 1 return clock end
        local function session(page)
            local card = find(page .. "Page").FeatureContent.Session
            assert(card.Visible and card:FindFirstChild("SessionIcon",true) and card:FindFirstChild("SessionState",true),page)
            return card
        end
        local function values(card)
            local grid, out = card.RunStats, {}
            if not grid.Visible then return "" end
            for _,cell in ipairs(grid:GetChildren()) do
                if cell.Visible then table.insert(out, cell.StatValue.Text) end
            end
            return table.concat(out,",")
        end
        hub:SetStatus("Siap","","off",nil)
        assert(not cost.Visible and price:IsDescendantOf(find("BuyPackPage")) and not price:IsDescendantOf(cost))
        assert(not putCard.Visible and not state.kerjaPutToggle.row.Visible and not state.kerjaToggle.row.Visible)
        local work = session("AutoKerja")
        local before = starts
        assert(not doors[1].Visible and not doors[2].Visible)
        doorMode:Set(true)
        assert(doors[1].Visible and doors[2].Visible and doors[1].Parent ~= doors[2].Parent)
        doorMode:Set(false)
        buttonText(action.row,"Put Block").Activated:Fire()
        assert(putCard.Visible and puts==0 and starts==before)
        buttonText(work,"Mulai").Activated:Fire()
        assert(puts==0 and starts==before, "Missing block must not start Break")
        state.kerjaPutBlock = 2
        buttonText(work,"Mulai").Activated:Fire()
        assert(puts==1 and starts==before)
        state.kerja = {put=2}
        buttonText(action.row,"Break").Activated:Fire()
        assert(putCard.Visible and action.Value == "put")
        state.kerja = nil
        buttonText(action.row,"Break").Activated:Fire()
        assert(not putCard.Visible)
        local clear = session("ClearWorld")
        for _,child in ipairs(clear:GetDescendants()) do
            if child:IsA("TextButton") and child.Text:find("Cek") then child.Activated:Fire() end
        end
        assert(not checkWorld and starts==before)
        state.workflow = {phase="upper",level=2}
        state.clear = {stats={fg=10,bg=8,protected=1,denied=2},cleared=20,collected=7,stashed=5,lootRemaining=0}
        state.kerja = {remaining=12,broken=30}
        state.packRun = {saveWorld="SAVE",packTotalBought=2,limit=4,savedPackItems=6,price=200}
        state.move, state.moveData = true,{source="A",dest="B",phase="drop",trips=2,loops=0,moved=100}
        state.fishing, state.fishingData = {bait=2,spot={x=1,y=3}},{casts=8,full=5}
        state.surg, state.surgData = {done=3,wins=2,losses=1},{loops=10}
        for _,lang in ipairs({"id","en"}) do
            hub:SetLanguage(lang)
            local start = lang=="id" and "Mulai" or "Start"
            for _,case in ipairs({
                {"Build","build","9,00:01,12,13"}, {"ClearWorld","clear","10,8,1,2,20,7,5,0,12,9,00:01"},
                {"AutoKerja","kerja","12,30,9,00:01"}, {"BuyPack","pack","SAVE,2/4,6,400,2,00:01"},
                {"AutoDrop","move","A,B,Drop,2/∞,100,00:01"}, {"AutoFishing","fishing","Dirt,12,1, 3,8,5,00:01"},
                {"AutoSurg","surg","3/10,2,1,00:01"},
            }) do
                local card = session(case[1])
                hub:SetStatus("Siap","","off",nil)
                assert(values(card)=="",case[1])
                local n, m = starts, stops
                local button = buttonText(card,start)
                assert(button.Visible,case[1])
                button.Activated:Fire()
                assert(starts==n+1,case[1])
                state.mode = case[2]
                hub:SetStatus("Test", "Aksi: X | Selesai: 3/10\nServer: OK","run",case[2],"00:01")
                assert(values(card):find(case[3],1,true),case[1].." "..values(card))
                if case[2]=="surg" then
                    local _,note=hub.ReadSession("surg","","Aksi: X | Selesai: 3/10\nServer: OK")
                    assert(note=="Aksi: X\nServer: OK",note)
                end
                buttonText(card,"Stop").Activated:Fire()
                assert(stops==m+1,case[1])
                state.mode = nil
            end
            hub:SetStatus("Siap","","off",nil)
            local spam, scan = session("AutoSpam"), session("Growscan")
            assert(not status.Visible and not state.spamToggle.row.Visible)
            local oldStops = stops
            buttonText(spam,start).Activated:Fire()
            hub:SetStatus("Test","World","run","move","00:01")
            assert(values(spam)=="7,2 s,OFF" and values(session("AutoDrop"))~="")
            buttonText(spam,"Stop").Activated:Fire()
            assert(not state.spamToggle.Value and stops==oldStops)
            if scans==0 then assert(not results.Visible) end
            buttonText(scan,"Scan").Activated:Fire()
            hub:SetStatus("Test","World","run","move","00:01")
            assert(results.Visible and values(scan)=="SCAN1,3,11,6,4,2,0,1,2,13,10",values(scan))
            assert(values(spam)=="" and values(session("AutoDrop"))~="")
            hub:SetStatus("Test","Peringatan: progres gagal disimpan ke disk","run","move","00:01")
            assert(values(session("AutoDrop"))=="")
        end
        assert(scans==2)
        state.visitorPaused = {kind="move", label="Auto Drop + Auto Spam", spam=true}
        hub:SetStatus("Paused","Waiting","wait","move")
        buttonText(session("AutoSpam"),"Stop").Activated:Fire()
        assert(state.visitorPaused.kind=="move" and not state.visitorPaused.spam)
        state.visitorPaused = {label="Auto Spam", spam=true}
        hub:SetStatus("Paused","Waiting","wait","spam")
        buttonText(session("AutoSpam"),"Stop").Activated:Fire()
        assert(state.visitorPaused==nil)
        hub:SetLanguage("id")
        hub:SetStatus("Siap","","off",nil)
        os.clock = real
        local grid = session("Growscan").RunStats
        camera.ViewportSize=Vector2.new(375,812)
        assert(grid.Stat4.Size.X.Scale==0.5 and grid.Stat1.Size.X.Scale==1)
        camera.ViewportSize=Vector2.new(1366,768)
        assert(grid.Stat4.Size.X.Scale==0.25 and grid.Stat1.Size.X.Scale==0.5)
        print("PASS: nine session headers, stats, Kerja selection, Spam alongside Auto Drop and Growscan.")
    end
    -- Exercise the launcher's actual classifier and the UI for every owner.
    do
        local features = {}
        local function playerPosition() return 10,10 end
        -- INSERT_ALERTS
        local toast = root:FindFirstChild("AlertToast",true)
        for _,case in ipairs({
            {"dashboard","Profile","Masuk world dahulu","Masuk world dulu."},
            {"rotation","Rotasi","World duplikat: FARM1","World duplikat: FARM1"},
            {"plant","Plant/Harvest","Aktifkan Auto Plant atau Auto Harvest dulu","Pilih Plant atau Harvest."},
            {"autofarm","P&B","Pilih block untuk Auto PnB","Pilih block dulu."},
            {"build","Dirt Farm","Menunggu Dirt untuk pijakan","Dirt habis. Tambah Dirt di tas."},
            {"clear","Clear World","Jalur tertutup","Buka jalannya, lalu tekan Mulai."},
            {"kerja","Kerja","Isi nama world dahulu (pisah spasi atau koma)","Isi nama world."},
            {"pack","Auto Buy Pack","Pilih pack","Pilih pack dulu."},
            {"move","Auto Drop","Petak asal di FARM1 belum dipilih","Petak asal di FARM1 belum dipilih"},
            {"fishing","Fishing","Pilih pijakan di darat dulu.","Pilih pijakan di darat."},
            {"surg","Surgery","Tidak ada operasi aktif.","Tidak ada operasi aktif."},
            {"spam","Spam","Channel chat world belum siap","Channel chat world belum siap"},
            {"growscan","Growscan","Masuk world dahulu","Masuk world dulu."},
            {"misc","Config","File akun rusak","File akun rusak. Buka menu Config."},
        }) do
            state.owner = case[1]
            local problem = assert(features.explain("Gagal: "..case[3],true,true))
            hub:SetProblem(case[1],problem)
            assert(toast.Visible and toast.AlertTask.Text==case[2],toast.AlertTask.Text)
            assert(toast.AlertReason.Text==case[4],toast.AlertReason.Text)
            hub:SetProblem(case[1],nil)
        end
        for _,rule in ipairs(features.rules) do
            assert(rule.short and #rule.short<=65, rule.short)
        end
        for _,rule in ipairs(features.shortRules) do assert(#rule[5]<=65, rule[5]) end
        local full = features.explain("Daftar world sudah penuh (10)",true,true,"rotation")
        assert(full.reason=="Maksimal 10 world.")
        local tile = features.explain("World ABC: petak Seed belum diatur di tab Auto Rotasi",true,true,"rotation")
        assert(tile.reason=="ABC: petak Seed belum diatur",tile.reason)
        local issue = features.explain("Nama world: 1-24 huruf/angka, tanpa spasi",true,true,"rotation")
        hub:ShowAlert("rotation",issue)
        assert(toast.AlertTask.Text=="Rotasi" and toast.AlertReason.Text:find("1–24",1,true))
        hub:SetLanguage("en")
        assert(toast.AlertReason.Text=="World name must be 1–24 letters or digits.",toast.AlertReason.Text)
        hub:SetLanguage("id")
        local oldTimer=timers[#timers]
        hub:Notify("Cek stok","build")
        assert(toast.AlertMark.Text=="»" and toast.AlertTask.Text=="Dirt Farm")
        local newerTimer=timers[#timers]
        oldTimer.fn()
        assert(toast.Visible and toast.AlertReason.Text=="Cek stok")
        hub:Notify("Cek stok","build")
        newerTimer.fn()
        assert(toast.Visible and not root:FindFirstChild("AlertPrevious",true).Visible)
        hub:Notify("12 bawah · 15 atas | butuh 1775 Dirt | punya 115","build")
        local previous = root:FindFirstChild("AlertPrevious",true)
        for _,screen in ipairs({{320,568},{390,844},{568,320},{844,390},{768,1024},{1366,768},{1920,1080},{3840,2160}}) do
            camera.ViewportSize=Vector2.new(screen[1],screen[2])
            local width = screen[1]==320 and 240 or 264
            assert(toast.Visible and previous.Visible)
            assert(toast.Size.X.Offset==width and previous.Size.X.Offset==width)
            assert(previous.Size.Y.Offset==50 and toast.Size.Y.Offset>50 and toast.Size.Y.Offset<=82)
            assert(toast.AlertReason.TextSize==13 and toast.AlertTask.TextSize==14)
            assert(toast.AlertReason.Size.X.Offset==width-41)
            assert(previous.Position.Y.Offset==toast.Position.Y.Offset-toast.Size.Y.Offset-6)
            assert(-previous.Position.Y.Offset+previous.Size.Y.Offset<=screen[2])
        end
        root.AbsoluteSize=Vector2.new(320,120)
        assert(toast.Size.X.Offset==240 and toast.Visible and not previous.Visible)
        root.AbsoluteSize=Vector2.new()
        assert(previous.Visible and toast.Size.X.Offset==264)
        hub:Notify("","build")
        assert(not toast.Visible)
        hub:SelectTab("Growscan")
        hub:Notify("Tekan Scan dahulu")
        assert(toast.AlertTask.Text=="Growscan")
        hub:Notify("")
        assert(not toast.Visible)
        state.owner = nil
        print("PASS: compact alerts for 14 menus, colours, stacking, dismiss, timers and language change.")
    end
    -- A failure shows only in the corner alert: no red header, chip, text box or sidebar dot.
    do
        local message = "Gagal: Nama world: 1-24 huruf/angka, tanpa spasi"
        local real, clock = os.clock, os.clock() + 3000
        os.clock = function() clock += 1 return clock end
        hub:SetStatus(message, "detail", "error", "autofarm")
        hub:Notify(message, "autofarm")
        local toast = root:FindFirstChild("AlertToast", true)
        assert(toast.Visible and toast:FindFirstChild("AlertReason").Text:find("1-24", 1, true))
        local bg = toast.BackgroundColor3
        assert(bg.R < 0.1 and bg.G < 0.1 and bg.B < 0.1)
        for _, obj in ipairs(frame:GetDescendants()) do
            if obj:IsA("TextLabel") and obj.Visible then
                assert(not obj.Text:find("Gagal", 1, true) and obj.Text ~= "ERROR", obj.Text)
            end
        end
        hub:ShowAlert("rotation", {level="warn", title="Nama world salah", reason="R"})
        assert(toast.AlertMark.Text=="!" and toast.AlertAccent.BackgroundColor3.G==150/255)
        local previous = root:FindFirstChild("AlertPrevious",true)
        assert(previous.Visible and previous.AlertTask.Text=="P&B")
        assert(previous.Position.Y.Offset < toast.Position.Y.Offset - toast.Size.Y.Offset)
        assert(previous.AlertReason.Text:find("1-24",1,true))
        hub:SetProblem("rotation",nil)
        assert(toast.Visible, "Clearing a session problem must not clear one-off notices")
        toast.AlertClose.Activated:Fire()
        assert(toast.AlertTask.Text=="P&B" and not previous.Visible)
        toast.AlertClose.Activated:Fire()
        assert(not toast.Visible)
        hub:SetStatus("Siap","","off",nil)
        os.clock = real
    end
    print("PASS launcher preview, numeric XP and ring, farm rows, stock, icons, 14 tabs, two languages, responsive viewports, status, search, privacy, HUD. locked",locked)
    player:SetAttribute("XP", 5)
    hub:UpdateHome()
    local active = player:GetAttributeChangedSignal("XP")
    assert(active:Active())
    hub:Destroy()
    assert(not hub.alive and not active:Active())
    player:SetAttribute("XP", nil)
end
test(false, true)
test(true, false)
