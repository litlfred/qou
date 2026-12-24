#!/usr/bin/env python3
"""Isotopologue rotational-constant ratios under Born-Oppenheimer (bean qou-zf3b, milestone qou-zfm0).
Route fixed in computations/benchmarks/PREREGISTRATION_isotopologue_rot_zf3b.md (committed before this script).
Exact arithmetic: masses are exact rationals read from witness strings; the H2O angle enters only through
cos(theta), bracketed by a rational cut (exact_cuts.py). The bond length cancels in every ratio.

C2v moments with r = 1, H at (+-sin(t/2), -cos(t/2)), M = 2m + m_O:
  I_a = 2 m cos^2(t/2) m_O / M   (in-plane axis perpendicular to C2; smallest, gives A)
  I_b = 2 m sin^2(t/2)           (C2 axis, gives B)
  I_c = I_a + I_b                (out of plane, gives C)
Comparison targets (cited, comparison only, accessed 2026-12-19):
  NIST Chemistry WebBook (SRD 69) diatomic constants, X 1Sigma_g+, B_e (cm^-1): H2 60.8530, D2 30.4436.
  NIST CCCBDB (SRD 101, Release 22) experimental rotational constants (cm^-1): H2O A 27.87700 B 14.51200 C 9.28500;
  D2O A 15.41996 B 7.27296 C 4.84530.
"""
from __future__ import annotations
import json
import sys
from fractions import Fraction as F
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from exact_cuts import cos_deg_cut, dec, hull  # noqa: E402

W = json.loads((HERE.parent / "master-atlas-80dps.witness.json").read_text())["data"]
MT = json.loads((HERE.parent / "mass-table-comprehensive.witness.json").read_text())
MT = MT.get("data", MT)["rows"]
nuc = {(r["Z"], r["A"]): F(str(r["M_constituent_MeV"])) for r in W["nuclide_summary"]}
Bpred = {(r["Z"], r["A"]): F(str(r["B_pred_MeV"])) for r in MT if (r["Z"], r["A"]) in ((1, 2), (8, 16))}
me_over_mp = 1 / F(str(W["anchors"]["mass_ratio_p_e"]))
theta = F(str(W["observables"]["theta_h2o_deg"]["pred"]))
COS = cos_deg_cut(theta)

T = {k: F(v) for k, v in dict(H2="60.8530", D2="30.4436", H2O_A="27.87700", H2O_B="14.51200", H2O_C="9.28500",
                               D2O_A="15.41996", D2O_B="7.27296", D2O_C="4.84530").items()}


def moments(m, mO, c):
    M = 2 * m + mO
    ia = 2 * m * (1 + c) / 2 * mO / M
    ib = 2 * m * (1 - c) / 2
    return ia, ib, ia + ib


def route(name, mH, mD, mO):
    rows = []
    p = (mD / mH, mD / mH)
    o = T["H2"] / T["D2"]
    r = (p[0] / o - 1, p[1] / o - 1)
    rows.append(dict(route=name, obs="O1_B(H2)/B(D2)", pred=dec(p, 10), target=dec((o, o), 10), rel=dec(r, 4),
                     bar=dec((me_over_mp, me_over_mp), 4), passed=abs(r[0]) <= me_over_mp and abs(r[1]) <= me_over_mp))
    for i, ax in enumerate("ABC"):
        # rotational-constant ratio X(H2O)/X(D2O) = I(D2O)/I(H2O); a Moebius function of cos, so monotone on the cut
        p = hull(*(moments(mD, mO, c)[i] / moments(mH, mO, c)[i] for c in COS))
        o = T[f"H2O_{ax}"] / T[f"D2O_{ax}"]
        r = (p[0] / o - 1, p[1] / o - 1)
        rows.append(dict(route=name, obs=f"O2_{ax}(H2O)/{ax}(D2O)", pred=dec(p, 8), target=dec((o, o), 8), rel=dec(r, 4),
                         bar="0.03", passed=-F(3, 100) <= r[0] and r[1] <= F(3, 100)))
    return rows


mH, mD, mO = nuc[(1, 1)], nuc[(1, 2)], nuc[(8, 16)]
rows = route("R1_constituent", mH, mD, mO) + route("R2_production_binding", mH, mD - Bpred[(1, 2)], mO - Bpred[(8, 16)])
out = dict(bean="qou-zf3b", preregistration="computations/benchmarks/PREREGISTRATION_isotopologue_rot_zf3b.md",
           inputs=dict(theta_h2o_deg=dec((theta, theta), 12), B_pred_2H_MeV=str(Bpred[(1, 2)]), B_pred_16O_MeV=str(Bpred[(8, 16)])),
           rows=rows,
           R1_all_pass=all(r["passed"] for r in rows if r["route"].startswith("R1")),
           R2_all_pass=all(r["passed"] for r in rows if r["route"].startswith("R2")))
from qou_substrate.witness import q0_stamped
(HERE / "isotopologue-rot-zf3b.witness.json").write_text(json.dumps(q0_stamped(out, "proton"), indent=2, default=str) + "\n")
for r in rows: print(r)
print(out["R1_all_pass"], out["R2_all_pass"])
