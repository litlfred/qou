#!/usr/bin/env python3
"""D21: pooled within-isobar (N-Z)^2/A slope, all vs far vs near. Preregistration: PREREGISTRATION_ISOBAR.md."""
from qou_substrate.witness import q0_stamped
import sys
from pathlib import Path
import os
sys.path.insert(0, str(Path(__file__).resolve().parent))
# Registered on this commit's inputs (owner ruling 2026-12-27); set before D reads them.
os.environ.setdefault("LIGHT_BAND_INPUT_SHA", "a6d45354f0f451a55f1b5fce96302d91b692b632")
import smooth_curvature_oes_probe as D  # noqa: E402
from mpmath import mp, mpf
from qou_substrate.precision import fmt
from qou_substrate.witness import WitnessBuilder

def slope(B, keys):
    iso = {}
    for k in keys:
        iso.setdefault(k[0]+k[1], []).append(k)
    sxy = sxx = mpf(0); n = 0
    for A, ks in iso.items():
        if len(ks) < 3: continue
        xs = [mpf((k[1]-k[0])**2)/A for k in ks]; ys = [B[k] for k in ks]
        xb = sum(xs)/len(xs); yb = sum(ys)/len(ys)
        sxy += sum((x-xb)*(y-yb) for x, y in zip(xs, ys)); sxx += sum((x-xb)**2 for x in xs); n += 1
    return -sxy/sxx, n

def main():
    both = {k for k in D.ame if k in D.strong}
    cen = [k for k in both if 17 <= k[0]+k[1] <= 56]
    arms = {"all": cen, "far": [k for k in cen if abs(k[1]-k[0]) >= 4], "near": [k for k in cen if abs(k[1]-k[0]) <= 4]}
    r = {}
    for nm, B in (("model", D.strong), ("ame", D.ame)):
        for a, ks in arms.items():
            r[f"{nm}_{a}"], r[f"n_isobars_{nm}_{a}"] = slope(B, ks)
    chk = {"P39": r["model_far"] < mpf("0.3")*r["model_all"], "P40": r["ame_far"] >= mpf("0.7")*r["ame_all"],
           "P41": r["model_near"] >= mpf("0.8")*r["model_all"]}
    for k, v in r.items(): print(k, mp.nstr(v, 5))
    print(chk)
    w = WitnessBuilder("light-band-oes-isobar-slope-split", engine="mpmath")
    w.set_description("D21: pooled within-isobar (N-Z)^2/A slope all/far/near, A 17-56; nothing wired.")
    w.add_data("slopes", {k: (v if isinstance(v, int) else fmt(v, 12)) for k, v in r.items()})
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    from preregistered_outcome import record_predictions  # noqa: E402
    record_predictions(w, chk, Path(__file__).resolve().parent / "PREREGISTRATION_ISOBAR.md", source="PREREGISTRATION_ISOBAR.md")
    w.save(q0_stamped({}, "proton"))

if __name__ == "__main__":
    main()
