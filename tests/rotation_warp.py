"""Exercise actual account writes and rotation across simulated server restarts."""
from pathlib import Path
import subprocess
import sys
import tempfile

src = (Path(__file__).resolve().parents[1] / "nexora.lua").read_text()


def section(start, end):
    pos = src.index(start)
    return src[pos:src.index(end, pos)]


test = """
local function noop() end
local function yes() return true end
local function copy(t)
    if type(t)~="table" then return t end
    local v={}
    for k,x in pairs(t) do v[k]=copy(x) end
    return v
end
local files, snapshots, writes, fail = {}, {}, 0, false
local io={
    time=os.time,
    isfile=function(path) return files[path]~=nil end,
    read=function(path) return files[path] end,
    write=function(path, data)
        if path:match("7.json$") then
            if fail then error("disk full") end
            writes+=1
        end
        files[path]=data
    end,
    encode=function(root)
        table.insert(snapshots,copy(root))
        return tostring(#snapshots)
    end,
    decode=function(data) return copy(snapshots[tonumber(data)]) end
}
""" + section('        local function L(L, y)\n            local I = "SeinHub Growblox"',
              '        local y = game:GetService("HttpService")') + """
local account=L(7, io)
local initial={version=1,worlds={"A","B"},count=2,round=4,index=1,phase="harvest",
    paused=false,seed=3,saveWorld="STORE",saveSeed=true,buyPack=true,packKey="P",packPending={}}
account.set("settings",{Rotation=initial,other=42})
local world,warps={name="A"},{}
local gameGui={Parent=true}
local gameBindings={trees={},chat={onCommand=function(cmd) table.insert(warps,cmd) return true end}}
local inventory,inventoryUI={count=function() return 0 end},{blocked=noop}
local userInputService,localPlayer={GetFocusedTextBox=noop},{UserId=7,GetAttribute=noop}
local inWorld,Oo,Qo,releaseControls,setthreadidentity=yes,yes,yes,noop,noop
local license,itemDefinitions={rotation=yes},{[3]={name="Seed"}}
local function boot()
    local state={account=account,storageTilesFor=function() return {{}} end,queueTeleport=noop}
    local features={pnbSpot=yes,packGems=function() return 125 end}
    local function Uo() state.auto={cycles=0} state.mode="autofarm" end
    local function uo() state.plant={planted=0} state.mode="plant" end
""" + section('    local function QE(L, y, I, E, p)', '    -- Inisialisasi antarmuka') + section(
    '        state.rotationResume = function', '        state.moveResume = function') + section(
    '        local L = { harvest = true, pnb = true, plant = true, ["seed-take"] = true, ["seed-drop"] = true }',
    '    end\n    do\n        local function L()\n            local function L(L, y)\n                if L < 0 or L >= world.w'
) + """
    local Enum={TeleportState={Failed="failed"}}
    local hubUI={connections={}}
    state.alive=true
    state.vault={}
    function hubUI:OnDestroy(fn) features.teardown=fn end
    localPlayer.OnTeleport={Connect=function(_,fn) features.teleport=fn return fn end}
""" + section("        if localPlayer.OnTeleport then", "        task.spawn(function()") + section(
    "    hubUI:OnDestroy(function()", '    hubUI:SidebarButton("Unload skrip"'
) + """
    assert(not state.rotationLoadError,state.rotationLoadError)
    features.startRotation()
    return state,features,Z
end
local st,f,advance=boot()
local function check(phase,index,round,target)
    local data=account.get("settings")
    local saved,record=data.Rotation,account.get("resume")
    assert(data.other==42 and not saved.paused and not record.stopped)
    assert(saved.phase==phase and saved.index==index and saved.round==round)
    assert(record.phase==phase and record.index==index and record.round==round)
    assert(record.world==target and f.rotationTargetWorld()==target)
end
local function arrive(phase,index,round,target)
    check(phase,index,round,target)
    local t=os.clock()
    if world.name~=target then
        local count=#warps
        f.rotationStep(t)
        assert(#warps==count+1 and warps[#warps]=="/warp "..target)
        f.rotationStep(t+1)
        assert(#warps==count+1 and not st.rotation.started)
    end
    world.name=target
    f.rotationStep(t+2)
    assert(not st.rotation.started)
    f.rotationStep(t+4)
    assert(st.rotation.started and not st.rotation.nextWarp and not st.rotation.warpTries)
    check(phase,index,round,target)
end
arrive("harvest",1,4,"A")
st.rotationHarvestReport(8,12)
f.rotationCheckpoint()
st,f,advance=boot()
arrive("harvest",1,4,"A")
assert(st.rotationData.worldReports.A.harvested==8)
local before=writes
advance("pnb")
assert(writes==before+1)
arrive("pnb",1,4,"A")
st.auto.cycles=7
f.rotationCheckpoint()
f.rotationCheckpoint()
world.name="WRONG"
st.rotation.warpTries,st.rotation.nextWarp,st.rotation.quietSince=3,math.huge,1
arrive("pnb",1,4,"A")
assert(not st.rotation.quietSince)
st.auto.cycles=3
st.rotationData.packReturnPhase="pnb"
advance("pack-drop")
st,f,advance=boot()
arrive("pack-drop",1,4,"STORE")
f.rotationStep(os.clock()+5)
arrive("pnb",1,4,"A")
assert(st.rotationData.worldReports.A.cycles==10)
advance("plant")
arrive("plant",1,4,"A")
st.plant.planted=14
f.teleport("started")
assert(st.rotationTeleport==st.rotation)
f.teleport("failed")
assert(not st.rotationTeleport)
f.teleport("started")
f.teardown()
check("plant",1,4,"A")
st,f,advance=boot()
arrive("plant",1,4,"A")
st.plant.planted=2
advance("seed-take")
st,f,advance=boot()
arrive("seed-take",1,4,"A")
st.rotationData.saveMore=true
advance("seed-drop")
st,f,advance=boot()
arrive("seed-drop",1,4,"STORE")
f.rotationStep(os.clock()+5)
arrive("seed-take",1,4,"A")
advance("seed-drop")
arrive("seed-drop",1,4,"STORE")
f.rotationStep(os.clock()+5)
st,f,advance=boot()
arrive("harvest",2,4,"B")
local stats=f.rotationRunStats(st.rotationData)
assert(stats:find("Plant: 16") and stats:find("Siklus: 10") and stats:find("Harvest: 8/20"),stats)
st.rotationData.packReturnPhase="next"
advance("pack-drop")
st,f,advance=boot()
arrive("pack-drop",2,4,"STORE")
f.rotationStep(os.clock()+5)
arrive("harvest",1,5,"A")
assert(st.rotationData.worldReports.A.harvested==0)
world.name="WRONG"
fail=true
local count=#warps
assert(not pcall(f.rotationStep,os.clock()+6))
assert(#warps==count)
fail=false
check("harvest",1,5,"A")
f.teleport("started")
st.manualStop("Stop")
f.teardown()
assert(account.get("settings").Rotation.paused and account.get("resume").stopped)
print("PASS: 6 phases, server restart, warp retry, progress, save/return, round wrap, write failure")
"""
with tempfile.TemporaryDirectory() as tmp:
    path = Path(tmp) / "warp.luau"
    path.write_text(test)
    subprocess.run([sys.argv[1] if len(sys.argv) > 1 else "luau", str(path)], check=True)
