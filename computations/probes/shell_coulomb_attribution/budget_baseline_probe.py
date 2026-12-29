#!/usr/bin/env python3
"""D16 (preregistered addendum 2026-12-05): shell term on the contact-dependent bond budget.

Budget from PR #11764 (main at 9e8b0c702 via #11792), radial and layered placements, column
B_Rb_half - C_corpus. D12a shell energy; D1 smooth basis refit with and without it.
Level positions are float64 (diagnostic); statistics are mpmath. AME2020 is the comparison
boundary only. No scale is adopted; s* is a labelled diagnostic. Nothing is wired.
"""
from __future__ import annotations

from collections import defaultdict
import json
from pathlib import Path
import subprocess
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
import shell_coulomb_attribution_probe as P  # noqa: E402
import folded_yukawa_probe as F  # noqa: E402
import kruppa_radius_probe as K  # noqa: E402
import shell_energy_scale_probe as S  # noqa: E402
import frdm_refit_probe as R  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

set_compute_dps(30)
BUDGET_SHA = "9e8b0c702"  # main (PR #11792); rows identical to d05fbc7c6, checked
BUDGET = "computations/probes/contact_dependent_budget/contact-dependent-budget.witness.json"


def budget_rows(key, base):
    w = json.loads(subprocess.run(["git", "show", f"{BUDGET_SHA}:{BUDGET}"], cwd=P.COMP.parent,
                                  capture_output=True, text=True, check=True).stdout, parse_float=str)
    b = {(int(r[0]), int(r[1])): mp.mpf(r[2]) for r in w[key]["rows"]}
    return [dict(r, Bp=b[(r["Z"], r["N"])]) for r in base if (r["Z"], r["N"]) in b]


def raw(rows, dB):
    hv = [i for i, r in enumerate(rows) if r["A"] > 40]
    res = [r["Bp"] - r["Ba"] for r in rows]
    return dict(rms_heavy_raw=P.rms([res[i] for i in hv]),
                rms_heavy_raw_plus_dB=P.rms([res[i] + dB[i] for i in hv]),
                mean_signed_heavy_raw=P.mean([res[i] for i in hv]))


def main():
    rng = F.LAM / 2
    f1 = S.rows_at(S.F1_SHA)
    acc = defaultdict(list)
    for r in f1:
        acc[r["A"]].append(float(r["Bp"]) / r["A"])
    K.SBAR.update({A: sum(v) / len(v) for A, v in acc.items()})  # depth rule as D12
    dB_f1, _ = S.shell_dB(f1, 1.2, rng)
    dBk = {(r["Z"], r["N"]): d for r, d in zip(f1, dB_f1)}
    out = {}
    for name, key in (("radial", "per_nucleus_Rb_half_radial"), ("layered", "per_nucleus_Rb_half")):
        rows = budget_rows(key, f1)
        dB = [dBk[(r["Z"], r["N"])] for r in rows]
        hi = [i for i, r in enumerate(rows) if r["A"] >= 69]
        out[name] = dict(n=len(rows), D16a=R.arm(rows, dB), raw=raw(rows, dB),
                         D16b_A_ge_69=R.arm([rows[i] for i in hi], [dB[i] for i in hi]))
    for k, v in out.items():
        print(k, P._fmt(v))
    ra, la = out["radial"], out["layered"]
    preds = {
        "P25": mp.mpf("0.75") <= ra["D16a"]["s_star_joint_DIAGNOSTIC"] <= mp.mpf("1.3")
        and ra["D16a"]["rms_heavy_D1"] - ra["D16a"]["rms_heavy_D15a"] >= mp.mpf("0.5"),
        "P26": ra["D16b_A_ge_69"]["s_star_joint_DIAGNOSTIC"] - la["D16b_A_ge_69"]["s_star_joint_DIAGNOSTIC"]
        >= mp.mpf("0.3"),
    }
    print("predictions", preds)
    w = WitnessBuilder("shell-coulomb-attribution-budget-baseline", engine="mpmath")
    w.set_description("D16: D12a shell energy on the contact-dependent bond budget (PR #11764, main 9e8b0c702), "
                      "radial and layered placements, D1 refit with and without it; nothing wired.")
    for k, v in P._fmt(out).items():
        w.add_data(k, v)
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    from preregistered_outcome import record_predictions  # noqa: E402
    record_predictions(w, preds, Path(__file__).resolve().parent / "PREREGISTRATION.md", source="PREREGISTRATION.md addendum D16")
    w.save()


if __name__ == "__main__":
    main()
