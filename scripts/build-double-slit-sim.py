#!/usr/bin/env python3
"""build-double-slit-sim.py — the double-slit simulation page, from the KG.

    python3 -I scripts/build-double-slit-sim.py --out <dir>

Writes <dir>/index.html (the simulation, copied from
simulators/bach2013-double-slit-sim/index.html) and <dir>/facts.json, the
values the simulation needs, read from the ingested library entry
library/arxiv-1210.6243v1/ (Bach et al. 2013) and nothing else.

The page is a simulation, not a rendering of the paper (owner, 2026-11-28:
"i only want simulation ... we should not represent the paper - only what we
need from the KG of ingested paper"). So the facts file carries only:

  - the apparatus numbers the model uses (table 1): energy, slit width,
    slit separation, mask width, mask distance;
  - the mask positions of Fig. 2 (table 2), as presets;
  - the electron counts of Fig. 3a-e (table 3), as presets;
  - the digitised Fig. 3e profile (table 4), as the comparison overlay.

Each value keeps the address of the row it came from, so the page can say
where every number is from. Values are copied as the strings the tables hold;
nothing is converted to a float here (the page parses them for display only).
"""
from __future__ import annotations

import argparse
import csv
import json
import shutil
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
ENTRY = "library/arxiv-1210.6243v1"
TABLES = ROOT / ENTRY / "tables"
PAGE = ROOT / "simulators" / "bach2013-double-slit-sim" / "index.html"

# table-1 parameter name -> key in facts.json
APPARATUS = {
    "electron beam energy": "energy",
    "slit width": "slit_width",
    "slit separation (centre to centre)": "slit_separation",
    "mask width": "mask_width",
    "mask distance from double-slit": "mask_distance",
}


def rows(name: str) -> list[dict[str, str]]:
    with open(TABLES / name, newline="", encoding="utf-8") as fh:
        return list(csv.DictReader(fh))


def build() -> dict:
    t1 = "table-1-apparatus-and-geometry.csv"
    apparatus: dict[str, dict] = {}
    for i, r in enumerate(rows(t1), start=1):
        key = APPARATUS.get(r["parameter"])
        if key and key not in apparatus:
            apparatus[key] = {
                "value": r["value"], "unit": r["unit"],
                "source": f"{ENTRY}/tables/{t1}#row={i}",
            }
    missing = sorted(set(APPARATUS.values()) - set(apparatus))
    if missing:
        raise SystemExit(f"build-double-slit-sim: {t1} has no row for {missing}")

    t2 = "table-2-fig2-mask-positions.csv"
    masks = [{
        "panel": r["panel (top to bottom)"],
        "position_nm": r["mask centre position (nm)"],
        "label": r["distribution label"],
        "source": f"{ENTRY}/tables/{t2}#row={i}",
    } for i, r in enumerate(rows(t2), start=1)]

    t3 = "table-3-fig3-buildup.csv"
    buildup = [{
        "panel": r["panel"], "electrons": r["electrons detected"],
        "source": f"{ENTRY}/tables/{t3}#row={i}",
    } for i, r in enumerate(rows(t3), start=1)]

    t4 = "table-4-fig3e-profile-digitised.csv"
    prof = rows(t4)
    profile = {
        "theta_sim_mrad": [r["theta_sim (mrad)"] for r in prof],
        "intensity": [r["normalised intensity"] for r in prof],
        "source": f"{ENTRY}/tables/{t4}",
        "axis_note": "the digitised axis is the paper's figure axis; the page "
                     "plots it at theta = theta_sim / 5, the scale the corpus's "
                     "crosscheck uses (computations/observations/"
                     "bach2013_double_slit_profile_crosscheck.py)",
    }
    return {
        "$schema": "qou-double-slit-sim-facts/v1",
        "entry": ENTRY,
        "cite": "bach2013",
        "apparatus": apparatus,
        "mask_positions": masks,
        "buildup": buildup,
        "profile": profile,
    }


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--out", type=Path, required=True)
    a = ap.parse_args()
    a.out.mkdir(parents=True, exist_ok=True)
    facts = build()
    (a.out / "facts.json").write_text(json.dumps(facts, indent=1) + "\n", encoding="utf-8")
    shutil.copyfile(PAGE, a.out / "index.html")
    print(f"build-double-slit-sim: {a.out}/index.html + facts.json "
          f"({len(facts['apparatus'])} apparatus values, {len(facts['mask_positions'])} mask "
          f"positions, {len(facts['buildup'])} build-up counts, "
          f"{len(facts['profile']['intensity'])} profile bins, all from {ENTRY})")
    return 0


if __name__ == "__main__":
    sys.exit(main())
