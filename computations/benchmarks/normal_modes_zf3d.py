#!/usr/bin/env python3
"""Harmonic normal-mode ratios from the mass-weighted network Laplacian (bean qou-zf3d, milestone qou-zfm0).
Route fixed in computations/benchmarks/PREREGISTRATION_normal_modes_zf3d.md (committed before this script).
Predictions use QOU inputs only; targets (NIST, cited) are comparison values listed in TARGETS.
Exact arithmetic: masses and the angle are read as exact rationals from the witness strings; the only
transcendental step (cos of the angle) is a rational cut with a proved remainder (exact_cuts.py); squared
frequency ratios are exact rational functions of the masses and cos, and each ratio is an outward interval.
"""
from __future__ import annotations
import json
import sys
from fractions import Fraction as F
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from exact_cuts import cos_deg_cut, dec, div, hull, sqrt_cut  # noqa: E402
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # q0Anchor stamp (qou-rlqb)

W = json.loads((HERE.parent / "master-atlas-80dps.witness.json").read_text())["data"]
nuc = {(r["Z"], r["A"]): F(str(r["M_constituent_MeV"])) for r in W["nuclide_summary"]}
m_e = F(str(W["anchors"]["m_e_MeV"])); m_p = F(str(W["observables"]["m_p_MeV"]["pred"])); m_n = F(str(W["observables"]["m_n_MeV"]["pred"]))
theta_deg = F(str(W["observables"]["theta_h2o_deg"]["pred"]))
COS = cos_deg_cut(theta_deg)
mH, mD, mC12, mO = nuc[(1, 1)], nuc[(1, 2)], nuc[(6, 12)], nuc[(8, 16)]
mC13 = 6 * m_p + 7 * m_n + 6 * m_e


def bent_sq(mY, mX, c):
    """nu1^2, nu3^2 up to the common force constant (central-force valence model)."""
    return (1 + (mY / mX) * (1 + c)) / mY, (1 + (mY / mX) * (1 - c)) / mY


def linear_sq(mY, mX):
    return 1 / mY, (1 + 2 * mY / mX) / mY


def bent_ratio_sq(f):
    """Squared ratio f(c) is a Moebius function of c, hence monotone: evaluate at both ends of the cut."""
    return hull(f(COS[0]), f(COS[1]))


def r_A1(c):
    s, a = bent_sq(mH, mO, c); return a / s
def r_B1(c):
    return bent_sq(mD, mO, c)[1] / bent_sq(mH, mO, c)[1]
def r_B2(c):
    return bent_sq(mD, mO, c)[0] / bent_sq(mH, mO, c)[0]


c1, c3 = linear_sq(mO, mC12); _, c3_13 = linear_sq(mO, mC13)
PRED = {"A1_H2O_nu3_over_nu1": sqrt_cut(bent_ratio_sq(r_A1)),
        "A2_CO2_nu3_over_nu1": sqrt_cut((c3 / c1, c3 / c1)),
        "B1_nu3_D2O_over_H2O": sqrt_cut(bent_ratio_sq(r_B1)),
        "B2_nu1_D2O_over_H2O": sqrt_cut(bent_ratio_sq(r_B2)),
        "B3_nu3_13CO2_over_12CO2": sqrt_cut((c3_13 / c3, c3_13 / c3))}

# Comparison targets (cm^-1), gas-phase fundamentals; source recorded in RESULT_normal_modes_zf3d.md.
# H2O, D2O: NIST Chemistry WebBook (SRD 69), Shimanouchi 1972, gas IR values. CO2: NIST CCCBDB (SRD 101, Release 22),
# Herzberg 1945; nu1 = 1333 is CCCBDB's "unperturbed value" (Fermi-resonance corrected), used in place of the dyad centroid
# (no NIST source lists the dyad; recorded as a deviation in the result file). 13CO2: no NIST target found, B3 not scored.
T = dict(H2O_nu1="3656.65", H2O_nu3="3755.79", D2O_nu1="2671.46", D2O_nu3="2788.05", CO2_nu1="1333", CO2_nu3="2349")
T = {k: F(v) for k, v in T.items()}
co2_nu1 = T["CO2_nu1"]
OBS = {"A1_H2O_nu3_over_nu1": T["H2O_nu3"] / T["H2O_nu1"],
       "A2_CO2_nu3_over_nu1": T["CO2_nu3"] / co2_nu1,
       "B1_nu3_D2O_over_H2O": T["D2O_nu3"] / T["H2O_nu3"],
       "B2_nu1_D2O_over_H2O": T["D2O_nu1"] / T["H2O_nu1"],
       "B3_nu3_13CO2_over_12CO2": None}
TOL = F(3, 100)
rows = []
for k, p in PRED.items():
    blind = k.startswith("B")
    if OBS[k] is None:
        rows.append(dict(obs=k, blind=blind, pred=dec(p), target=None, rel=None, passed=None)); continue
    o = OBS[k]
    r = (p[0] / o - 1, p[1] / o - 1)
    rows.append(dict(obs=k, blind=blind, pred=dec(p), target=dec((o, o)), rel=dec(r, 4),
                     passed=(-TOL <= r[0] and r[1] <= TOL) if blind else None))
extra = dict(theta_h2o_deg=dec((theta_deg, theta_deg)), cos_theta=dec(COS, 12))
out = dict(bean="qou-zf3d", preregistration="computations/benchmarks/PREREGISTRATION_normal_modes_zf3d.md", rows=rows, extra=extra,
           blind_all_pass=all(r["passed"] for r in rows if r["blind"] and r["passed"] is not None))
(HERE / "normal-modes-zf3d.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine=None, q0_anchor="proton"), indent=2) + "\n")
for r in rows: print(r)
print(extra, "BLIND PASS" if out["blind_all_pass"] else "BLIND FAIL")
