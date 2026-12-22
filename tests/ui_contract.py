"""Check Nexora's UI against the reference, launcher, and shipped assets.

Run from any directory with python3 tests/ui_contract.py.
The default checks inspect source and asset metadata. Pass --luau /path/to/luau to also simulate the UI.
"""

import argparse
import hashlib
import struct
from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
RENAMED = {"Dashboard": "Profile", "Auto Move": "Auto Drop", "Misc": "Config"}


def signatures(source: str) -> dict[str, str]:
    return {
        name: re.sub(r"\s+", "", args)
        for name, args in re.findall(
            r"(?m)^\s*function window[.:](\w+)\(([^)]*)\)", source
        )
    }


def tabs(source: str) -> list[str]:
    return re.findall(r'(?m)^\s+tab = "([^"]+)",$', source)


def check(reference: str, ui: str, launcher: str) -> None:
    start = reference.index("    local function createInterface(uiOptions)")
    end = reference.index("    -- Pilihan peluncuran dan pengujian perencana", start)
    original = reference[start:end]
    expected, actual = signatures(original), signatures(ui)
    assert expected.items() <= actual.items(), expected.items() - actual.items()

    # These options belonged to the retired layout and license panel.
    old_options = set(re.findall(r"\buiOptions\.(\w+)", original))
    active = set(re.findall(r"\buiOptions\.(\w+)", ui))
    assert old_options - {"r3", "advanced", "license", "tier"} <= active
    options = launcher.split("local hubUI = createInterface({", 1)[1].split("\n    })", 1)[0]
    provided = set(re.findall(r"(?m)^\s+(\w+) = ", options))
    assert active <= provided, active - provided
    assert ui.startswith("-- Nexora UI v") and "/main/ui.lua" in launcher
    assert 'return createInterface' in ui and 'chunk(farmConfig)' in launcher

    names = tabs(ui)
    assert names == tabs(original)
    assert len(names) == len(set(names)) == 14
    owners = re.findall(r'(?m)^\s+owner = "(\w+)",$', ui)
    assert owners == re.findall(r'(?m)^\s+owner = "(\w+)",$', original)
    assert "L.selectedTab = displayNames[y] or y" in ui
    for key, title in RENAMED.items():
        assert f'"{key}"' in launcher, f"Recheck launcher key {key}"
        assert key in names and f'"{title}"' in ui
    for key in ("AutoMove", "AutoMoveDoors", "MiniHudState"):
        assert f'loadSetting("{key}")' in launcher
    assert "censorNames" in ui and "lastActivity" in ui

    mapping = ui.split("local featureIcons = {", 1)[1].split("\n        }", 1)[0]
    icons = re.findall(r'\["([^"]+)"\] = uiResources.icons\.(\w+)', mapping)
    assert [title for title, _ in icons] == names
    assert len({icon for _, icon in icons}) == len(names)
    paths = ui.split("local paths = {", 1)[1].split("\n            }", 1)[0]
    ordered = re.findall(r'\{ "(\w+)", "M[^"]+" \}', paths)
    defined = set(ordered)
    assert len(ordered) == len(defined) > 0
    name = re.search(r"assets/(nexora-icons-([a-f0-9]+)\.png)", ui)
    data = (ROOT / "assets" / name[1]).read_bytes()
    assert hashlib.sha256(data).hexdigest().startswith(name[2])
    assert f"#bytes ~= {len(data)}" in ui
    assert struct.unpack(">II", data[16:24]) == (8*72, ((len(ordered)+7)//8)*72)
    used = set(re.findall(r"\b(?:uiResources|hubUI)\.icons\.(\w+)", ui + launcher))
    used.update(re.findall(r'\bH\([^,]+, "(\w+)",', ui))
    stats = re.search(r'local icons = \{ ([^}]+) \}', ui)
    assert stats
    used.update(re.findall(r'"(\w+)"', stats.group(1)))
    used.update(re.findall(r'L\("[^"]+", "[^"]+", "(\w+)", \d+\)', ui))
    assert used == defined, (used - defined, defined - used)
    assert "rbxassetid://" not in ui
    for name in ("TopFeatureNavigation", "FeatureTitle", "FeatureIcon", "MoreTabsMenu",
                 "SessionState", "FeatureContent", "NexoraProfile",
                 "ExperienceRing", "PlayerLevel", "XPAmount", "XPPercent"):
        assert f'"{name}"' in ui

    references = set(re.findall(r'/main/(assets/[\w.-]+)', ui + launcher + reference))
    shipped = {p.relative_to(ROOT).as_posix() for p in (ROOT / "assets").rglob("*") if p.is_file()}
    assert references == shipped, (references - shipped, shipped - references)
    print(f"PASS: {len(expected)} methods, {len(names)} tabs, {len(defined)} icons, "
          f"{len(shipped)} referenced assets.", flush=True)


def smoke(executable: str, source: str) -> None:
    harness = (ROOT / "tests/ui_smoke.luau").read_text(encoding="utf-8")
    assert harness.count("-- INSERT_UI_MODULE") == 1
    assert harness.count("-- INSERT_LAUNCHER") == 1
    launcher = (ROOT / "nexora.lua").read_text(encoding="utf-8")
    # Use the launcher's real session data and Kerja dispatch with the mocked widgets.
    for marker, start, end in [
        ("-- INSERT_HUD", "            L.readHud = function(owner, report)", "            local storage = game:GetService("),
        ("-- INSERT_ALERTS", "    features.rules = {", "    function features.clockText("),
        ("-- INSERT_SPAM", "                function hubUI.SpamPaused()", "                state.spamToggle = hubUI:Toggle("),
        ("-- INSERT_SESSION", "    function hubUI.ReadSession(", "    local function Y0()"),
        ("-- INSERT_KERJA", "            local action\n            action = hubUI:Dropdown(\"Aksi kerja\"", "            state.kerjaToggle = hubUI:Toggle("),
    ]:
        assert harness.count(marker) == 1
        offset = launcher.index(start)
        harness = harness.replace(marker, launcher[offset:launcher.index(end, offset)])
    harness = harness.replace("-- INSERT_LAUNCHER", launcher)
    with tempfile.TemporaryDirectory() as directory:
        path = Path(directory) / "ui.test.luau"
        path.write_text(harness.replace("-- INSERT_UI_MODULE", source), encoding="utf-8")
        subprocess.run([executable, str(path)], check=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--luau", help="Luau CLI for optional mock UI tests")
    args = parser.parse_args()
    ui = (ROOT / "ui.lua").read_text(encoding="utf-8")
    check((ROOT / "seinnub.lua").read_text(encoding="utf-8"), ui,
          (ROOT / "nexora.lua").read_text(encoding="utf-8"))
    if args.luau:
        smoke(args.luau, ui)
