"""Run the launcher's Stop and teleport paths with mocked world and storage."""
from pathlib import Path
import subprocess
import sys
import tempfile

root = Path(__file__).resolve().parents[1]
src = (root / "nexora.lua").read_text()
ui = (root / "ui.lua").read_text()
for key in ("Enum.KeyCode.F8", "RightControl", "PanicKey", "panicKey", "Right Ctrl", " F8"):
    assert key not in src + ui, key
for message in ("Auto Plant/Harvest dihentikan", "Auto Rotasi dihentikan", "Dihentikan dari Mini HUD"):
    assert f'state.manualStop("{message}' in src


def section(start, end):
    pos = src.index(start)
    return src[pos:src.index(end, pos)]


test = """
local function noop() end
local state, world, gameGui = {}, {name="A"}, {Parent=true}
local localPlayer, license = {UserId=1}, {rotation=function() return true end}
local setthreadidentity, releaseControls = noop, noop
local hubUI = {Notify=noop}
local _G, features, task = {}, {afterRejoin=noop}, {spawn=function(f) f() end}
local record, inside, n, starts
local function inWorld() return inside end
local function L() return table.clone(record) end
local function I(r) record=table.clone(r) return true end
local function b() return "A" end
local T, sampleProgress, p = noop, noop, function() return true end
features.rotationTargetWorld=b
state.account={saveRotation=function(data, resume)
    assert(data==n and resume.phase==n.phase and resume.index==n.index)
    I(resume)
end}
""" + section("    local function QE(L, y, I, E, p)", "    -- Inisialisasi antarmuka") + section(
    "        local function K(stopping)", "        function features.rotationConfigure"
) + section("        state.rotationResume = function", "        state.moveResume = function") + section(
    "        function state.cancelFarmResume()", "        local function p()"
) + """
local function teleport()
    _G.SeinTeleportResume=true
    do
""" + section("        if _G.SeinTeleportResume then", "    -- Tampilan awal dan status sesi") + """
end
local function reset(mode)
    n={paused=mode~="rotation", index=2, phase="plant"}
    state.rotationData=n
    state.mode, state.owner, state.alive = nil, mode, true
    state.rotation, state.boundWorld = nil, nil
    record={mode=mode,user=1,at=os.time(),world="A",plantOn=true}
    inside, starts=true,0
    task.wait=noop
    local function start() starts+=1 state.mode=mode end
    features.startRotation, features.plantRun=start,start
    assert(state.resumable(record))
end
for _,mode in {"plant","rotation"} do
    for _,where in {"active","outside","visitor","warp","settle","retry"} do
        reset(mode)
        if where=="warp" or where=="settle" or where=="retry" then
            inside=where~="warp"
            local delay=where=="warp" and 0.5 or where=="settle" and 2 or 3
            if where=="retry" then features.startRotation,features.plantRun=noop,noop end
            task.wait=function(t)
                assert(state.pendingFarmResume and state.owner==mode)
                if t==delay then
                    state.manualStop("Stop")
                    features.startRotation,features.plantRun=error,error
                end
            end
            teleport()
        else
            inside=where=="active"
            state.boundWorld="A"
            if where=="visitor" then
                state.mode=mode
                state.rotation=mode=="rotation" and {} or nil
                QE("visitor")
                state.visitorPaused={kind=mode}
            else
                state.mode=mode
                state.rotation=mode=="rotation" and {} or nil
            end
            state.manualStop("Stop")
        end
        assert(not state.mode and not state.pendingFarmResume and not state.visitorPaused,where)
        assert(record.stopped and not state.resumable(record),mode..where)
        assert(n.index==2 and n.phase=="plant" and n.paused)
        inside=true
        teleport()
        assert(starts==0 and not state.mode)
    end
    reset(mode)
    teleport()
    assert(starts==1 and state.mode==mode)
end
reset("rotation")
world.name="OTHER"
record.world="STALE"
teleport()
assert(starts==1 and record.world=="A")
reset("rotation")
n.paused=true
teleport()
assert(starts==0)
print("PASS: Stop during active farm, disconnect, visitor pause, warp, settle and retry. Uninterrupted resumes OK.")
"""
with tempfile.TemporaryDirectory() as tmp:
    script = Path(tmp) / "farm_stop.luau"
    script.write_text(test)
    subprocess.run([sys.argv[1] if len(sys.argv) > 1 else "luau", str(script)], check=True)
