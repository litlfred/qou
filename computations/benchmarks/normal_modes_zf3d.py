#!/usr/bin/env python3
"""Harmonic normal-mode ratios from the mass-weighted network Laplacian (bean qou-zf3d, milestone qou-zfm0).
Route fixed in computations/benchmarks/PREREGISTRATION_normal_modes_zf3d.md (committed before this script).
Predictions use QOU inputs only; targets (NIST, cited) are comparison values listed in TARGETS.
"""
from __future__ import annotations
import json
from pathlib import Path
from mpmath import mp, mpf, cos, pi, sqrt

mp.dps = 50
HERE = Path(__file__).resolve().parent
W = json.loads((HERE.parent / "master-atlas-80dps.witness.json").read_text())["data"]
nuc = {(r["Z"], r["A"]): mpf(r["M_constituent_MeV"]) for r in W["nuclide_summary"]}
m_e = mpf(W["anchors"]["m_e_MeV"]); m_p = mpf(W["observables"]["m_p_MeV"]["pred"]); m_n = mpf(W["observables"]["m_n_MeV"]["pred"])
theta = mpf(W["observables"]["theta_h2o_deg"]["pred"]) * pi / 180
mH, mD, mC12, mO = nuc[(1, 1)], nuc[(1, 2)], nuc[(6, 12)], nuc[(8, 16)]
mC13 = 6 * m_p + 7 * m_n + 6 * m_e

def bent(mY, mX):
    s = (1 + (mY / mX) * (1 + cos(theta))) / mY
    a = (1 + (mY / mX) * (1 - cos(theta))) / mY
    return sqrt(s), sqrt(a)          # nu1, nu3 up to the common sqrt(k)

def linear(mY, mX):
    return sqrt(1 / mY), sqrt((1 + 2 * mY / mX) / mY)

h1, h3 = bent(mH, mO); d1, d3 = bent(mD, mO)
c1, c3 = linear(mO, mC12); _, c3_13 = linear(mO, mC13)
PRED = {"A1_H2O_nu3_over_nu1": h3 / h1, "A2_CO2_nu3_over_nu1": c3 / c1,
        "B1_nu3_D2O_over_H2O": d3 / h3, "B2_nu1_D2O_over_H2O": d1 / h1, "B3_nu3_13CO2_over_12CO2": c3_13 / c3}

# Comparison targets (cm^-1), gas-phase fundamentals; source recorded in RESULT_normal_modes_zf3d.md.
# H2O, D2O: NIST Chemistry WebBook (SRD 69), Shimanouchi 1972, gas IR values. CO2: NIST CCCBDB (SRD 101, Release 22),
# Herzberg 1945; nu1 = 1333 is CCCBDB's "unperturbed value" (Fermi-resonance corrected), used in place of the dyad centroid
# (no NIST source lists the dyad; recorded as a deviation in the result file). 13CO2: no NIST target found, B3 not scored.
T = dict(H2O_nu1="3656.65", H2O_nu3="3755.79", D2O_nu1="2671.46", D2O_nu3="2788.05", CO2_nu1="1333", CO2_nu3="2349")
T = {k: mpf(v) for k, v in T.items()}
co2_nu1 = T["CO2_nu1"]
OBS = {"A1_H2O_nu3_over_nu1": T["H2O_nu3"] / T["H2O_nu1"],
       "A2_CO2_nu3_over_nu1": T["CO2_nu3"] / co2_nu1,
       "B1_nu3_D2O_over_H2O": T["D2O_nu3"] / T["H2O_nu3"],
       "B2_nu1_D2O_over_H2O": T["D2O_nu1"] / T["H2O_nu1"],
       "B3_nu3_13CO2_over_12CO2": None}
rows = []
for k in PRED:
    blind = k.startswith("B")
    if OBS[k] is None:
        rows.append(dict(obs=k, blind=blind, pred=mp.nstr(PRED[k], 8), target=None, rel=None, passed=None)); continue
    r = PRED[k] / OBS[k] - 1
    rows.append(dict(obs=k, blind=blind, pred=mp.nstr(PRED[k], 8), target=mp.nstr(OBS[k], 8), rel=mp.nstr(r, 4),
                     passed=(abs(r) <= mpf("0.03")) if blind else None))
extra = dict(theta_h2o_deg=mp.nstr(theta * 180 / pi, 8))
out = dict(bean="qou-zf3d", preregistration="computations/benchmarks/PREREGISTRATION_normal_modes_zf3d.md", rows=rows, extra=extra,
           blind_all_pass=all(r["passed"] for r in rows if r["blind"] and r["passed"] is not None))
(HERE / "normal-modes-zf3d.witness.json").write_text(json.dumps(out, indent=2) + "\n")
for r in rows: print(r)
print(extra, "BLIND PASS" if out["blind_all_pass"] else "BLIND FAIL")
