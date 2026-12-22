"""Run actual rotation validation, pickup selection and phase checks with a mock world."""
from pathlib import Path
import subprocess
import sys
import tempfile

src = (Path(__file__).resolve().parents[1] / "nexora.lua").read_text()


def section(start, end, after=""):
    pos = src.index(start, src.index(after))
    return src[pos:src.index(end, pos)]


test = """
local run, reports = {}, {A={harvested=19}}
local n = {worlds={"A","B"}, saveWorld="STORE", count=2, phase="pnb", index=2, round=4, worldReports=reports}
local state = {rotation=run, pnbStoreContains=function(d) return d.storage end}
local alerts, writes, stops = 0,0,0
local function QE() stops+=1 end
local function K() writes+=1 end
local license={rotation=function() return true end}
local hubUI={ShowAlert=function(_,owner,text) assert(owner=="rotation" and text) alerts+=1 end}
local features={explain=function(s) return s end}
""" + section("        local function p(L)", "        local function a(y)", "local I = { harvest = true, pnb = true") + section(
    "        function features.rotationConfigure", "        -- Numbers for the Rotasi"
) + section("        function features.rotationAddWorld", "        function features.rotationRemoveWorld") + """
local function unchanged()
    assert(stops==0 and writes==0 and state.rotation==run)
    assert(n.worldReports==reports and n.round==4 and n.index==2 and n.phase=="pnb" and not n.paused)
    assert(#n.worlds==2 and n.worlds[1]=="A" and n.worlds[2]=="B" and n.saveWorld=="STORE")
end
for _,name in {"", " ", "A!", "a b", string.rep("X",25), "  a ", "B", "store"} do
    local before=alerts
    assert(not features.tryInput(features.rotationAddWorld,name))
    assert(alerts==before+1)
    unchanged()
end
for _,name in {"a", " B ", "x!", "", "x y"} do
    local box={Text=name}
    assert(not features.rotationSaveInput(box,false))
    assert(not features.rotationSaveInput(box,true) and box.Text==name)
    unchanged()
end
assert(not features.tryInput(features.rotationConfigure,2," a "))
assert(features.rotationSaveInput({Text=" store "},false))
unchanged()
assert(features.tryInput(features.rotationAddWorld," c1 "))
assert(stops==1 and writes==1 and n.worlds[3]=="C1")

local drops, phase={},nil
local world={w=50,h=30,dropList=function() return drops end,combinerShut=function() return false end}
local inventory={room=function(_,id) return id==99 and 0 or 200 end,count=function() return 0 end}
local bag = {}
local inventoryUI={addGems=function(n) bag[112]=(bag[112] or 0)+n end}
function inventory:add(id,n) bag[id]=(bag[id] or 0)+n end
function world.takeDrop(uid,count) return count end
function state.boxStored() return false end
local function setthreadidentity() end
local function setDropCount(drop,count) drop.n=count end
local function playerPosition() return 5.5,6 end
local function rE() return true end
local function cE(d) return d.storage end
local function releaseControls() end
local function Z(p) phase=p end
local remaining
local function tileAt(_,x) return x==remaining and 2 or 0 end
local itemDefinitions={[2]={name="Block"}}
local function So() return true end
local function inWorld() return true end
features.pnbPrepareStep=function() return false end
features.pnbRecoverRow=function() return false end
features.dropSealed=function(d) return d.sealed end
features.pnbDeferred=function(_,d) return d.deferred end
""" + section("    local function Io(L)", "    local function Eo()") + section(
    "        function features.rotationLooseDrop", "        local function a(L, I)") + section(
    "    function features.rotationPnbTargets", "    local function jo(L, y, I)"
) + section("            local function Y(L, y)", "            local function W(L, y)", "function features.worldPnbInitialPhase") + section(
    "        local function h(L, y, I)", "        local function P(L)", "function features.startRotation"
) + section("        function features.rotationPnbIdle", "        local function J(L, y, I)") + section(
    "    local function qo(L)", "    local Oo, Ho, uo, L0"
) + """
local function drop(id,x,y) return {id=id,uid=id,n=1,x=x+.5,y=y+.5} end
for _,layout in {"left2","right2","up2","world"} do
    local x,y=5,5
    if layout=="up2" then y=3 elseif layout=="left2" then x=3 else x=7 end
    local job={layout=layout,id=2,seed=3,x=5,y=5,tiles={{x=x,y=y}},skip={}}
    local block,seed,gem,bonus=drop(2,x,y),drop(3,x,y),drop(112,5,5),drop(77,x,y)
    local function scan(items)
        drops=items
        job.pickupTargets=nil
        return features.rotationPnbTargets(job)
    end
    assert(scan({block})[2] and Do(job)==block)
    assert(scan({seed})[3] and Do(job)==seed)
    if layout~="world" then assert(not next(scan({drop(112,20,20)}))) end
    for _,flag in {"pending","display","storage","sealed","deferred"} do
        bonus[flag]=true
        assert(not scan({block,seed,bonus})[77])
        bonus[flag]=nil
    end
    assert(not scan({drop(99,x,y),seed})[99])
    local group=scan({gem,block,seed})
    assert(group[2] and group[3] and group[112] and Do(job)==gem)
    assert(scan({block,seed})[2] and Y(job,seed))
    assert(not next(scan({})))
    assert(scan({block,seed})[3] and Do(job))
    assert(scan({bonus,seed})[77] and Y(job,bonus))
    assert(scan({seed})[3])
    scan({})
    scan({seed})
    phase=nil
    features.rotationPnbIdle(job,10)
    features.rotationPnbIdle(job,12)
    assert(not phase)
    scan({})
    features.rotationPnbIdle(job,13)
    features.rotationPnbIdle(job,14.5)
    assert(phase=="plant")
    phase=nil
    scan({bonus})
    features.rotationPnbIdle(job,15)
    features.rotationPnbIdle(job,17)
    assert(not phase)
    state.mode,state.auto,bag="autofarm",job,{}
    for _,ids in {{2},{3},{2,3},{112},{77},{2,3,112,77}} do
        bag,drops,job.pickupTargets={},{},nil
        for _,id in ids do table.insert(drops,drop(id,x,y)) end
        for i=1,#ids do
            local target=assert(Do(job))
            assert(Y(job,target) and Io(target)==1)
        end
        assert(not Do(job))
        for _,id in ids do assert(bag[id]==1) end
    end
end
-- Run the actual fixed-layout Break -> Collect -> Return path, including delayed drops.
for _,id in {2,3,112,77} do
    for _,second in {false,true} do
        remaining=second and 7 or nil
        local job={layout="right2",phase="break",role="collect",id=2,seed=3,x=5,y=5,
            tiles={{x=6,y=5},{x=7,y=5}},cycles=0}
        state.auto,bag,drops=job,{},{}
        if second then drops={drop(id,5,5)} end
        qo(1)
        assert(job.phase=="collect")
        if not second then drops={drop(id,5,5)} end
        qo(1.1)
        assert(bag[id]==1)
        qo(1.3)
        qo(1.6)
        assert(job.phase=="return" and job.cycles==(second and 0 or 1))
        if second then qo(1.7) assert(job.phase=="break") end
    end
end
print("PASS rotation validation, individual and mixed drops, delayed drops, Break/Collect, 4 layouts")
"""
with tempfile.TemporaryDirectory() as tmp:
    path = Path(tmp) / "rotation.luau"
    path.write_text(test)
    subprocess.run([sys.argv[1] if len(sys.argv) > 1 else "luau", str(path)], check=True)
