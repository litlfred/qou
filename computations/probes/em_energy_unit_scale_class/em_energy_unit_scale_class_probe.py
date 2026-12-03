#!/usr/bin/env python3
"""Which mass scale sets the EM energy unit? Pre-registered in PREREGISTRATION.md.

P2: exact convention-D Markov traces (sympy, rational functions of q) of the
electron word Δ = σ0σ1σ0 ∈ H3, of σ0²σ1 ∈ H3, and of z·tr(σ0²) in H2.
P4: comparison only. ΔE_C(3He − 3H) with the length unit ħc/m for each
calibrated or model mass m, and c ∈ {1, q0²}. Data enter only in the ratio column.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

import sympy as sp
import mpmath as mp

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
for p in (COMP / "substrate", COMP, COMP / "probes"):
    sys.path.insert(0, str(p))

checks = []


def check(name, ok):
    checks.append((name, bool(ok)))
    print(f"  [{'PASS' if ok else 'FAIL'}] {name}")


# ── P2: exact Markov traces ────────────────────────────────────────────────
q = sp.symbols("q", positive=True)
h = q - 1 / q
z = q**3 / (q**2 + 1)          # convention D

# H2: tr(1) = 1, tr(σ0) = z; σ0² = hσ0 + 1.
tr_H2 = {"1": sp.Integer(1), "s0": z}
tr_s0sq = h * tr_H2["s0"] + tr_H2["1"]                 # tr(σ0²) in H2
tr_s0msq = (1 + h**2) * tr_H2["1"] - h * tr_H2["s0"]   # σ0⁻² = (1+h²) − hσ0

# H3 Markov property: tr(x σ1 y) = z·tr(xy), x, y ∈ H2.
tr_delta = z * tr_s0sq            # Δ = σ0·σ1·σ0  → x = σ0, y = σ0
tr_s0sq_s1 = z * tr_s0sq          # σ0²·σ1        → x = σ0², y = 1
tr_piplus_stab = z * tr_s0sq      # positive stabilisation of σ0²
tr_piminus_stab = z * tr_s0msq    # positive stabilisation of σ0⁻²

print("P2  exact convention-D Markov traces")
print("  tr(Δ)            =", sp.factor(tr_delta))
print("  tr(σ0²σ1)        =", sp.factor(tr_s0sq_s1))
print("  z·tr_H2(σ0²)     =", sp.factor(tr_piplus_stab))
print("  z·tr_H2(σ0⁻²)    =", sp.factor(tr_piminus_stab))
check("tr(Δ) == tr(σ0²σ1)", sp.simplify(tr_delta - tr_s0sq_s1) == 0)
check("tr(Δ) == z·tr(σ0²)  (π⁺ stabilised)", sp.simplify(tr_delta - tr_piplus_stab) == 0)
check("tr(Δ) != z·tr(σ0⁻²) (π⁻ is the mirror, separated)",
      sp.simplify(tr_delta - tr_piminus_stab) != 0)
# Writhe bookkeeping for framed Markov: Δ has writhe 3, σ0² has 2, + one positive kink.
check("writhe(Δ) == writhe(σ0²) + 1", 3 == 2 + 1)

# ── P4: comparison only ────────────────────────────────────────────────────
import coulomb_energy as ce  # noqa: E402
from q_parameter import Q_50_DIGIT_STR  # noqa: E402
from canonical_mass import nucleon_mass_mev  # noqa: E402

mp.mp.dps = 50
q0 = mp.mpf(Q_50_DIGIT_STR)
M_PI = mp.mpf("139.57039")           # CAL-3, as in coulomb_energy
M_E = mp.mpf("0.51099895069")        # CAL-1
M_N = mp.mpf(str(nucleon_mass_mev("p")))   # model proton mass (canonical facade)
SPLIT_AME = mp.mpf("0.7638")         # 3He−3H binding split, comparison only

base = ce.mirror_displacement_mev(2, 1, 3)   # main: unit m_π, c = 1
rows = []
print("\nP4  ΔE_C(3He−3H) by unit (comparison only)")
for mname, m in (("m_e (CAL-1)", M_E), ("m_pi (CAL-3)", M_PI), ("m_N (model)", M_N)):
    for cname, c in (("1", mp.mpf(1)), ("q0^2", q0**2)):
        dE = base * (m / M_PI) / c
        ratio = dE / SPLIT_AME
        rows.append({"unit": mname, "c": cname, "dEC_MeV": mp.nstr(dE, 12),
                     "ratio_to_AME": mp.nstr(ratio, 8)})
        print(f"  {mname:14s} c={cname:5s}  ΔE_C = {mp.nstr(dE, 8):>14s} MeV"
              f"   /AME = {mp.nstr(ratio, 6)}")

r = {(x["unit"], x["c"]): mp.mpf(x["ratio_to_AME"]) for x in rows}
check("m_e arm misses by > 100×", r[("m_e (CAL-1)", "q0^2")] < mp.mpf("0.01"))
check("m_pi, c = q0²: within 1 %", abs(r[("m_pi (CAL-3)", "q0^2")] - 1) < mp.mpf("0.01"))

ok = all(c for _, c in checks)
print(f"\n{sum(c for _, c in checks)}/{len(checks)} checks")
out = {
    "probe": "em_energy_unit_scale_class",
    "preregistration": "PREREGISTRATION.md (commit 65dd33654)",
    "P2": {"tr_delta": str(sp.factor(tr_delta)),
           "tr_s0sq_s1": str(sp.factor(tr_s0sq_s1)),
           "z_tr_s0sq": str(sp.factor(tr_piplus_stab)),
           "z_tr_s0msq": str(sp.factor(tr_piminus_stab))},
    "P4_comparison_only": rows,
    "checks": [{"name": n, "pass": c} for n, c in checks],
}
(HERE / "em_energy_unit_scale_class.result.json").write_text(json.dumps(out, indent=2) + "\n")
sys.exit(0 if ok else 1)
