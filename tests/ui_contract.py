"""Static compatibility checks for the Nexora UI split.

Run from any directory: python3 tests/ui_contract.py
This script reads source text only; it does not execute Roblox or game code.
"""

from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]
REFERENCE = ROOT / "seinnub.lua"
UI = ROOT / "ui.lua"


def interface_block(source: str) -> str:
    start = source.index("    local function createInterface(uiOptions)")
    end = source.index("    -- Pilihan peluncuran dan pengujian perencana", start)
    return source[start:end]


def signatures(source: str) -> dict[str, str]:
    return {
        name: re.sub(r"\s+", "", args)
        for name, args in re.findall(
            r"(?m)^\s*function window[.:](\w+)\(([^)]*)\)", source
        )
    }


def options(source: str) -> set[str]:
    return set(re.findall(r"\buiOptions\.(\w+)", source))


def tabs(source: str) -> list[str]:
    return re.findall(r'(?m)^\s+tab = "([^"]+)",$', source)


def check(reference: str, ui: str) -> None:
    original_ui = interface_block(reference)
    expected, actual = signatures(original_ui), signatures(ui)
    missing = expected.keys() - actual.keys()
    changed = {name for name in expected.keys() & actual.keys()
               if expected[name] != actual[name]}
    assert not missing, f"Missing UI methods: {sorted(missing)}"
    assert not changed, f"Changed UI signatures: {sorted(changed)}"
    assert options(original_ui) <= options(ui), "UI options removed"
    assert tabs(original_ui) == tabs(ui), "Feature titles/order changed"
    assert len(tabs(ui)) == len(set(tabs(ui))) == 14, "Expected 14 unique feature tabs"

    order = re.search(r"local featureOrder = \{(.*?)\n\s*\}", ui, re.S)
    assert order, "Top feature navigation order missing"
    ordered_names = re.findall(r'"([^"]+)"', order.group(1))
    assert len(ordered_names) == 14 and set(ordered_names) == set(tabs(ui))
    assert 'Name = "TopFeatureNavigation"' in ui
    assert 'Name = "FeatureIcon"' in ui
    assert 'title.Name = "FeatureTitle"' in ui
    assert 'CornerRadius = UDim.new(0.5, 0)' in ui
    assert 'pE.ScrollingDirection = Enum.ScrollingDirection.Y' not in ui
    assert 'restoreFeatureNav' not in ui
    print(f"PASS: {len(expected)} original UI methods, all {len(ordered_names)} feature tabs, "
          "and horizontal capsule navigation preserved.")


if __name__ == "__main__":
    check(REFERENCE.read_text(encoding="utf-8"), UI.read_text(encoding="utf-8"))
