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

Owner, 2026-11-28 (later): "Reference the buck paper and show the extracted
figures side by side with predicted figures both in table and visual format."
So v2 adds the citation (folio/references/bach2013.json), the entry's
extracted Figs. 2 and 3 with their captions, and the model's numbers from the
mpmath reproduction witness, for a measured-vs-predicted table.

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
REF = ROOT / "folio" / "references" / "bach2013.json"
WITNESS = (ROOT / "computations" / "observations"
           / "bach2013_double_slit_reproduction.witness.json")
# figure id -> (KG record file, figure number): the two figures the
# comparison shows. Captions are the entry's own narrative records.
FIGURES = {
    "fig2": ("vector-figures.json", "vfig-p007"),
    "fig3": ("images.json", "img-p008-1"),
}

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
        "$schema": "qou-double-slit-sim-facts/v2",
        "entry": ENTRY,
        "cite": "bach2013",
        "apparatus": apparatus,
        "mask_positions": masks,
        "buildup": buildup,
        "profile": profile,
        "paper": paper(),
        "figures": figures(),
        "predicted": predicted(),
        "claims": claims(),
    }


# The paper's own statements the comparison table checks. Each quote must
# occur verbatim in the named section file, or the build stops.
CLAIMS = {
    "mask_edge": ("sec-002-3-results.md",
                  "would only affect diffraction orders greater than the 60th"),
    "buildup_time": ("sec-002-3-results.md",
                     "The final build-up of the pattern took about 2 hours"),
    "spacing": ("sec-002-3-results.md",
                "the average distance between consecutive electrons was $2.3 \\, \\times \\, 10^{6}$"),
    "buildup_look": ("sec-002-3-results.md",
                     "the electron hits appear to be completely random and only after many electrons are accumulated can a pattern be discerned"),
    "p1_side": ("sec-002-3-results.md",
                "weak double-slit diffraction can be seen in the negative first order of the single-slit diffraction pattern"),
}


def claims() -> dict:
    out = {}
    for key, (sec, quote) in CLAIMS.items():
        text = (ROOT / ENTRY / "sections" / sec).read_text(encoding="utf-8")
        if quote not in text:
            raise SystemExit(f"build-double-slit-sim: {sec} no longer says {quote!r}")
        out[key] = {"quote": quote, "source": f"{ENTRY}/sections/{sec}"}
    return out


def paper() -> dict:
    """The citation, from the corpus's reference record."""
    r = json.loads(REF.read_text(encoding="utf-8"))
    lic = json.loads((ROOT / ENTRY / "licence.json").read_text(encoding="utf-8"))
    return {
        "title": r["title"],
        "authors": [f"{a['given']} {a['family']}" for a in r["author"]],
        "journal": r["container-title"], "volume": r["volume"],
        "page": r["page"], "year": r["issued"]["date-parts"][0][0],
        "doi": r["DOI"], "url": r["URL"],
        "arxiv": f"https://arxiv.org/abs/{ENTRY.split('arxiv-')[1]}",
        "source": "folio/references/bach2013.json",
        # The figures' licence is the one the entry records (owner, 2026-11-29:
        # record them under the arXiv licence only, unless CC BY is confirmed).
        "licence": lic["id"],
        "licence_source": f"{ENTRY}/licence.json",
    }


def figures() -> dict:
    """The extracted figures and their captions, from the entry's records."""
    out = {}
    for key, (record, fid) in FIGURES.items():
        rec = json.loads((ROOT / ENTRY / record).read_text(encoding="utf-8"))
        rows = rec.get("figures") or rec.get("images")
        fig = next(f for f in rows if f["id"] == fid)
        nar = fig["narrative"]
        nar = nar[0] if isinstance(nar, list) else nar
        out[key] = {"file": f"figures/{Path(fig['file']).name}",
                    "from": f"{ENTRY}/{fig['file']}",
                    "caption": nar.get("text"),
                    "source": f"{ENTRY}/{record}#{fid}"}
    return out


def predicted() -> dict:
    """The model's numbers, from the mpmath reproduction witness. Strings, as stored."""
    w = json.loads(WITNESS.read_text(encoding="utf-8"))
    d = w["data"]
    k, f = d["kinematics"], d["fig3e_profile"]
    return {
        "source": str(WITNESS.relative_to(ROOT)),
        "computedAt": w["computedAt"],
        "kinematics": {key: k[key] for key in (
            "lambda_m", "fringe_rad", "edge_order_from_centre",
            "edge_order_from_near_slit", "buildup_hours_at_1Hz",
            "electron_spacing_at_1Hz_m", "electron_spacing_paper_m")},
        "profile": {key: f[key] for key in (
            "peak_theta_sim", "envelope_ratio_observed", "envelope_ratio_model",
            "left_right_ratio_m1", "left_right_ratio_m2",
            "visibility_central_observed", "visibility_central_model",
            "blur_sigma_fringes_for_observed_visibility",
            "fringe_scale_implied_theta_sim_per_mrad", "pearson_r_ideal_model")},
        "mask_scan": [{"mask_centre_nm": r["mask_centre_nm"],
                       "paper_label": r["paper_label"],
                       "model_class": r["model_class"],
                       "other_slit_cut_angle_mrad": r["other_slit_cut_angle_mrad"]}
                      for r in d["fig2_mask_scan"]],
        "buildup_ideal": d["fig3_buildup_ideal_visibility"]["panels"],
        "buildup_observed_contrast": d["fig3_buildup_observed_visibility"]["panels"],
    }


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--out", type=Path, required=True)
    a = ap.parse_args()
    a.out.mkdir(parents=True, exist_ok=True)
    facts = build()
    (a.out / "facts.json").write_text(json.dumps(facts, indent=1) + "\n", encoding="utf-8")
    shutil.copyfile(PAGE, a.out / "index.html")
    (a.out / "figures").mkdir(exist_ok=True)
    for fig in facts["figures"].values():
        shutil.copyfile(ROOT / fig["from"], a.out / fig["file"])
    print(f"build-double-slit-sim: {a.out}/index.html + facts.json "
          f"({len(facts['apparatus'])} apparatus values, {len(facts['mask_positions'])} mask "
          f"positions, {len(facts['buildup'])} build-up counts, "
          f"{len(facts['profile']['intensity'])} profile bins, {len(facts['figures'])} figures, "
          f"{len(facts['claims'])} quoted claims from {ENTRY}; model numbers from "
          f"{facts['predicted']['source']})")
    return 0


if __name__ == "__main__":
    sys.exit(main())
