#!/usr/bin/env python3
"""AXnEm bond angles of the CCCBDB list against the q-weighted VSEPR model (bean qou-zf4a, milestone qou-zfm0).
Route fixed in computations/benchmarks/PREREGISTRATION_vsepr_angles_zf4a.md (committed before this script).
Hyb reading: the row-2 exact stationary angles, read from the production witness `master-atlas-80dps.witness.json`
(theta_ch4_deg = arccos(-1/3), theta_nh3_deg = C3v Cardano root, theta_h2o_deg = C2v cubic root, all at the proton q0).
PureP reading (rows >= 3 only): 90 + f_s (theta_sp3 - 90) deg, f_s = (1/sqrt 5)/(n - 1)^2, as
crystal_lattice_geometry.BraidGeometry.predict_angle. Exact arithmetic; sqrt 5 bracketed by sqrt_cut.
Comparison targets: NIST CCCBDB (SRD 101, Release 22), experimental geometries, X-A-X angle (deg), accessed 2026-12-19,
cited, comparison only. GeH4: CCCBDB lists no angle, unscored.
"""
from __future__ import annotations
import json
import sys
from fractions import Fraction as F
from pathlib import Path
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # q0Anchor stamp (qou-3f7a)

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from exact_cuts import dec, sqrt_cut  # noqa: E402

W = json.loads((HERE.parent / "master-atlas-80dps.witness.json").read_text())["data"]["observables"]
HYB = {"AX4E0": F(str(W["theta_ch4_deg"]["pred"])), "AX3E1": F(str(W["theta_nh3_deg"]["pred"])),
       "AX2E2": F(str(W["theta_h2o_deg"]["pred"]))}
SP3 = HYB["AX4E0"]
S5 = sqrt_cut((F(5), F(5)))


def purep(n: int):
    k = (SP3 - 90) / (n - 1) ** 2
    return (90 + k / S5[1], 90 + k / S5[0])


# (molecule, class, row of the central atom, CCCBDB angle or None)
MOL = [("CH4", "AX4E0", 2, "109.471"), ("SiH4", "AX4E0", 3, "109.47122"), ("GeH4", "AX4E0", 4, None),
       ("NH3", "AX3E1", 2, "106.67"), ("PH3", "AX3E1", 3, "93.3"), ("AsH3", "AX3E1", 4, "92.083"),
       ("NF3", "AX3E1", 2, "102.37"), ("PF3", "AX3E1", 3, "97.7"), ("NCl3", "AX3E1", 2, "107.78"),
       ("PCl3", "AX3E1", 3, "100.1"),
       ("H2O", "AX2E2", 2, "104.4776"), ("H2S", "AX2E2", 3, "92.11"), ("H2Se", "AX2E2", 4, "90.9"),
       ("OF2", "AX2E2", 2, "103.1"), ("Cl2O", "AX2E2", 2, "110.88"), ("SCl2", "AX2E2", 3, "102.71")]
BAR = F(2)
rows = []
for mol, cls, n, obs in MOL:
    readings = {"Hyb": (HYB[cls], HYB[cls])}
    if n >= 3:
        readings["PureP"] = purep(n)
    for rd, p in readings.items():
        row = dict(molecule=mol, cls=cls, row=n, reading=rd, pred_deg=dec(p, 7), target_deg=obs)
        if obs is None:
            row.update(residual_deg=None, passed=None)
        else:
            o = F(obs)
            r = (p[0] - o, p[1] - o)
            row.update(residual_deg=dec(r, 4), passed=-BAR <= r[0] and r[1] <= BAR)
        rows.append(row)
summary = {}
for r in rows:
    if r["passed"] is None:
        continue
    key = f'{r["cls"]}/{r["reading"]}'
    s = summary.setdefault(key, [0, 0]); s[1] += 1; s[0] += bool(r["passed"])
out = dict(bean="qou-zf4a", preregistration="computations/benchmarks/PREREGISTRATION_vsepr_angles_zf4a.md",
           rows=rows, passes_per_class_reading={k: f"{a}/{b}" for k, (a, b) in summary.items()},
           note="theta_h2s_deg in the production witness is 90 (pure p, no residual mixing); PureP here follows predict_angle")
(HERE / "vsepr-angles-zf4a.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine=None, q0_anchor="proton"), indent=2) + "\n")
for r in rows: print(r)
print(out["passes_per_class_reading"])
