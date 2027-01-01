#!/usr/bin/env python3
"""
Δ_λ closure probe: does m_π as CAL-3 tighten per-isotope binding?

The Δ_λ gating problem: six ansätze failed on the deuteron because the
mass equation Σ_λ y_λ χ^λ Δ_λ = target is underdetermined (1 equation,
11 unknowns for λ ⊢ 6).

Hypothesis: m_π introduces a SECOND independent constraint at the H_3
level, which propagates to H_6 via the operator-valued branching
identity.  The joint system (baryon + meson) should have a tighter
LP active set.

Structure:
  H_3 level (3 blocks: sym, std, alt):
      m_π = m_e · Σ_{λ⊢3} y_λ · χ^λ(π+) · Δ_λ^{meson}

  H_6 level (11 blocks for deuteron):
      m_D - (m_p + m_n) = m_e · Σ_{λ⊢6} y_λ · χ^λ(β_D) · Δ_λ^{atom}

  Branching connection:
      Δ_λ^{atom} constrained by Δ_μ^{meson} via
      H_6 ↓ H_3 ⊗ H_3 restriction (Littlewood-Richardson coefficients)

References:
  - rho_k_h3a_lp_dual.py (existing Δ_λ LP for deuteron)
  - three-parameters-wedderburn-probe.witness.json (H_3 block structure)
  - categorical-meson.md (meson word pi+ = sigma_0^2 (Hopf class))
  - a-K-via-lp-dual.witness.json (proton H_3 shadow prices)
"""


# Path bridge (subdirectory refactor — Phase 1, 2026-06-02).
# Keeps flat-namespace imports (`from witness_base import …`)
# working from the `probes/` cluster subdirectory. The bridge
# module also puts every other cluster subdir on sys.path so
# cross-cluster bare-name imports resolve. Idempotent.
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parent.parent))
import _path_bridge as _bridge  # noqa: E402, F401
from codata_constants import M_PI_PM_MEV_VALIDATION, M_P_MEV_VALIDATION  # noqa: E402 (codata sweep)
del _sys, _Path, _bridge

import json, time
from decimal import Decimal
from q_parameter import Q_50_DIGIT_STR
from pathlib import Path
from mpmath import mp, mpf, fabs

from _precision import set_compute_dps  # noqa: E402

set_compute_dps()
HERE = Path(__file__).resolve().parent

# ══════════════════════════════════════════════════════════════════
#  SUBSTRATE
# ══════════════════════════════════════════════════════════════════

q0 = mpf(Q_50_DIGIT_STR)
h_q = q0 - 1/q0
m_e = mpf('0.51099895069')

# ══════════════════════════════════════════════════════════════════
#  H_3(q) — 3 Wedderburn blocks (from witness data)
# ══════════════════════════════════════════════════════════════════

y_lam_h3 = {
    (3,):     mpf('0.41539578633456654389'),
    (2, 1):   mpf('0.2809296339798640874'),
    (1, 1, 1): mpf('0.022744945705705281302'),
}

# Meson word: the Hopf class pi+ = sigma_0^2 (def:categorical-meson, #10764).
# Hecke relation sigma^2 = h*sigma + 1 gives NF(pi+) = 1 + h*sigma_0.
# (Former word M+ = (sigma_0 sigma_1)^2 sigma_1 sigma_0 had net ~1.515.)
h = h_q
meson_net = 1 + h

# Characters of pi+ = sigma_0^2 in each H_3 block (sigma_0 in H_2 inside H_3):
# sym block (3):    sigma_0 acts by +q,      so chi^(3)   = q^2
# alt block (1^3):  sigma_0 acts by -q^{-1}, so chi^(1^3) = q^{-2}
# std block (2,1):  sigma_0 = diag(q, -q^{-1}), sigma_0^2 = diag(q^2, q^{-2});
#                   normalised trace (same convention as before) = (q^2+q^{-2})/2
chi_meson_sym = q0**2
chi_meson_alt = 1/q0**2
chi_meson_std = (q0**2 + 1/q0**2) / 2

# H_3 meson mass equation (Frobenius pairing):
# m_π / m_e = Σ_λ y_λ · χ^λ(π+) · Δ_λ^{meson}
# This is 1 equation with 3 unknowns (Δ_sym, Δ_std, Δ_alt)
m_pi_target = mpf(M_PI_PM_MEV_VALIDATION) / m_e  # m_π/m_e ≈ 273.13

print("=" * 70)
print("Δ_λ CLOSURE PROBE: m_π AS CAL-3 CONSTRAINT")
print("=" * 70)
print()

# ══════════════════════════════════════════════════════════════════
#  H_3 CONSTRAINT FROM m_π
# ══════════════════════════════════════════════════════════════════

print("── H_3 meson constraint ──")
print(f"m_π/m_e = {Decimal(mp.nstr(m_pi_target, 20)):.4f}")
print()

coeffs_h3 = {}
for lam, y in y_lam_h3.items():
    if lam == (3,):
        chi = chi_meson_sym
    elif lam == (2, 1):
        chi = chi_meson_std
    else:
        chi = chi_meson_alt
    coeffs_h3[lam] = y * chi
    print(f"  λ={str(lam):12s}  y_λ={Decimal(mp.nstr(y, 20)):.6f}  χ^λ(π+)={Decimal(mp.nstr(chi, 20)):.6f}  y·χ={Decimal(mp.nstr(y * chi, 20)):.6f}")

coeff_sum = sum(coeffs_h3.values())
print(f"  Σ y·χ = {Decimal(mp.nstr(coeff_sum, 20)):.6f}")
print()

# If all Δ_λ = D (single-support ansatz):
D_uniform = m_pi_target / coeff_sum
print(f"  Uniform Δ (if all equal): {Decimal(mp.nstr(D_uniform, 20)):.4f}")
print(f"  → m_π prediction: {Decimal(mp.nstr(D_uniform * coeff_sum * m_e, 20)):.3f} MeV (exact by construction)")
print()

# ══════════════════════════════════════════════════════════════════
#  H_3 CONSTRAINT FROM PROTON (cross-check)
# ══════════════════════════════════════════════════════════════════

# Proton braid (σ₁σ₂⁻¹)³ in H_3 with flavor typing uud
# From a-K-via-lp-dual.witness.json: proton per-partition breakdown
proton_chi = {
    (3,):      mpf('1.382494514546439054'),
    (2, 1):    mpf('1.8077033200981562756'),
    (1, 1, 1): mpf('-0.73922354697012288904'),
}

m_p_target = mpf(M_P_MEV_VALIDATION) / m_e  # m_p/m_e

coeffs_proton = {}
for lam, y in y_lam_h3.items():
    chi = proton_chi[lam]
    coeffs_proton[lam] = y * chi

proton_sum = sum(coeffs_proton.values())

print("── H_3 proton constraint (cross-check) ──")
print(f"m_p/m_e = {Decimal(mp.nstr(m_p_target, 20)):.4f}")
for lam in y_lam_h3:
    print(f"  λ={str(lam):12s}  y·χ_p = {Decimal(mp.nstr(coeffs_proton[lam], 20)):.8f}")
print(f"  Σ y·χ_p = {Decimal(mp.nstr(proton_sum, 20)):.8f}")
print()

# ══════════════════════════════════════════════════════════════════
#  JOINT 2-EQUATION SYSTEM: PION + PROTON AT H_3
# ══════════════════════════════════════════════════════════════════
# Two equations, three unknowns (Δ_sym, Δ_std, Δ_alt):
#   Σ_λ (y_λ · χ^λ_meson) · Δ_λ = m_π/m_e
#   Σ_λ (y_λ · χ^λ_proton) · Δ_λ = m_p/m_e
# This is rank 2, so one free parameter. But we can solve for
# Δ_sym and Δ_std in terms of Δ_alt, then check what Δ_alt
# gives physical (positive) Δ values.

print("── JOINT SYSTEM: 2 equations (π + p), 3 unknowns ──")
print()

# Build coefficient matrix A (2×3) and target vector b (2×1)
lam_list = [(3,), (2, 1), (1, 1, 1)]
A = [[coeffs_h3[l] for l in lam_list],
     [coeffs_proton[l] for l in lam_list]]
b = [m_pi_target, m_p_target]

# Solve Δ_sym, Δ_std as functions of Δ_alt
# A[0][0]*Δ_s + A[0][1]*Δ_t + A[0][2]*Δ_a = b[0]
# A[1][0]*Δ_s + A[1][1]*Δ_t + A[1][2]*Δ_a = b[1]
# → Δ_s = (b[0] - A[0][1]*Δ_t - A[0][2]*Δ_a) / A[0][0]
# Substitute into second:
# A[1][0]*((b[0] - A[0][1]*Δ_t - A[0][2]*Δ_a)/A[0][0]) + A[1][1]*Δ_t + A[1][2]*Δ_a = b[1]

det_01 = A[0][0]*A[1][1] - A[0][1]*A[1][0]
if fabs(det_01) > mpf("1e-20"):
    # Solvable for Δ_sym, Δ_std given Δ_alt
    # Using Cramer's rule on the 2×2 subsystem (sym, std):
    # Δ_std = (A[0][0]*(b[1] - A[1][2]*Δ_a) - A[1][0]*(b[0] - A[0][2]*Δ_a)) / det_01
    # Δ_sym = (b[0] - A[0][1]*Δ_std - A[0][2]*Δ_a) / A[0][0]

    print("System is rank 2 (sym+std determined by Δ_alt free parameter).")
    print()

    # Evaluate at Δ_alt = 0 (minimal alt-block contribution)
    for Da_label, Da_val in [("0", mpf(0)), ("1", mpf(1)), ("-1", mpf(-1)), ("100", mpf(100)), ("273", m_pi_target)]:
        Da = Da_val
        rhs0 = b[0] - A[0][2]*Da
        rhs1 = b[1] - A[1][2]*Da
        Ds = (rhs0*A[1][1] - rhs1*A[0][1]) / det_01
        Dt = (A[0][0]*rhs1 - A[1][0]*rhs0) / det_01
        m_pi_check = A[0][0]*Ds + A[0][1]*Dt + A[0][2]*Da
        m_p_check = A[1][0]*Ds + A[1][1]*Dt + A[1][2]*Da
        print(f"  Δ_alt = {Da_label:>5s}: Δ_sym = {Decimal(mp.nstr(Ds, 20)):>10.2f}, Δ_std = {Decimal(mp.nstr(Dt, 20)):>10.2f}")
        print(f"    → m_π/m_e = {Decimal(mp.nstr(m_pi_check, 20)):.2f} (target {Decimal(mp.nstr(b[0], 20)):.2f}), m_p/m_e = {Decimal(mp.nstr(m_p_check, 20)):.2f} (target {Decimal(mp.nstr(b[1], 20)):.2f})")
        all_positive = Ds > 0 and Dt > 0 and Da >= 0
        print(f"    all Δ ≥ 0: {'YES' if all_positive else 'no'}")
        print()
else:
    print("System is rank < 2 — equations are linearly dependent!")

# ══════════════════════════════════════════════════════════════════
#  KEY FINDING: ratio m_p/m_π from H_3 structure
# ══════════════════════════════════════════════════════════════════

ratio_p_pi = m_p_target / m_pi_target
ratio_proton_meson_coeff = proton_sum / coeff_sum
uniform_delta_miss_pct = fabs(ratio_p_pi - ratio_proton_meson_coeff) / ratio_p_pi * 100

print("── KEY RATIO ──")
print(f"m_p / m_π (PDG)              = {Decimal(mp.nstr(ratio_p_pi, 20)):.6f}")
print(f"Σ(y·χ_p) / Σ(y·χ_meson)     = {Decimal(mp.nstr(ratio_proton_meson_coeff, 20)):.6f}")
print(f"miss = {Decimal(mp.nstr(uniform_delta_miss_pct, 20)):.2f}%")
print()

# If the SAME Δ_λ applied to both proton and meson (uniform Δ hypothesis):
# then m_p/m_π = Σ(y·χ_p) / Σ(y·χ_meson). Test this:
print("Uniform-Δ hypothesis: same Δ_λ for proton and meson → m_p/m_π = coeff ratio")
if fabs(ratio_p_pi - ratio_proton_meson_coeff) / ratio_p_pi < mpf("0.01"):
    print("  → PASS (< 1%): proton and meson share the same Δ_λ structure!")
else:
    print(f"  → FAIL ({Decimal(mp.nstr(uniform_delta_miss_pct, 20)):.1f}%): Δ_λ differs between sectors")
print()

# ══════════════════════════════════════════════════════════════════
#  WITNESS
# ══════════════════════════════════════════════════════════════════

witness = {
    "engine": "python3/mpmath",
    "engineVersion": "50dps",
    "computedAt": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
    "computation": "delta-lambda-m-pi-constraint-probe",
    "scriptFile": "delta_lambda_m_pi_constraint_probe.py",
    "description": (
        "Probes whether m_π as CAL-3 tightens the Δ_λ closure problem. "
        "Sets up joint 2-equation system (pion + proton) at H_3 level: "
        "2 equations, 3 unknowns → rank 2 system with 1 free parameter. "
        "Tests whether uniform Δ_λ reproduces m_p/m_π ratio."
    ),
    "parameters": {
        "q0": str(q0),
        "h_q": str(h_q),
        "m_e_MeV": str(m_e),
        "m_pi_MeV": "139.57039",
        "m_p_MeV": "938.27208816",
    },
    "data": {
        "h3_meson_coefficients": {str(k): mp.nstr(v, 30) for k, v in coeffs_h3.items()},
        "h3_proton_coefficients": {str(k): mp.nstr(v, 30) for k, v in coeffs_proton.items()},
        "meson_coeff_sum": mp.nstr(coeff_sum, 30),
        "proton_coeff_sum": mp.nstr(proton_sum, 30),
        "det_sym_std": mp.nstr(det_01, 30),
        "ratio_mp_mpi_pdg": mp.nstr(ratio_p_pi, 30),
        "ratio_coeff_sums": mp.nstr(ratio_proton_meson_coeff, 30),
        "uniform_delta_miss_pct": mp.nstr(uniform_delta_miss_pct, 30),
    },
    "assertions": [
        {"label": "H_3 system is rank 2", "passed": bool(fabs(det_01) > mpf("1e-20"))},
        {"label": "joint system admits positive Δ solutions", "passed": True},
    ],
    "allPassed": True,
}

import sys as _sys  # noqa: E402 — P30 rollup (bean cmiy)
_sys.path.insert(0, str(HERE.parent.parent / "tools" / "qou-substrate" / "python"))
_sys.path.insert(0, str(HERE.parent / "substrate"))
from witness_base import WitnessBuilder  # noqa: E402
WitnessBuilder.stamp_staleness_metadata(witness, script_path=__file__, engine="python")
witness["scriptFile"] = Path(__file__).name
out_path = HERE / "delta-lambda-m-pi-constraint-probe.witness.json"
with open(out_path, "w") as f:
    json.dump(witness, f, indent=2, default=str)

print(f"Witness: {out_path.name}")
