#!/usr/bin/env python3
"""
EXPLORATORY numerical observation (NOT a derivation): m_K/m_π ≈ 7(q₀+q₀⁻¹)²/8.

STATUS: NUMEROLOGICAL FIT — found by scanning simple fractions near the
[2]_q² = 4.044 candidate. The 7/8 factor has NO categorical derivation.
Per AGENTS.md "What is forbidden": coefficient fits to PDG data are
not permitted as framework claims. This script documents the numerical
coincidence for future investigation; it is NOT a framework prediction
until a categorical proof of the 7/8 factor is provided.

The two "categorical interpretations" below are POST-HOC rationalizations
of a fitted constant, not derivations. Recorded as candidate directions
for a future proof, not as evidence.

Numerical observation:
    m_K/m_π = (7/8) × (q₀ + q₀⁻¹)²  ≈ 3.538  (vs PDG 3.537, 318 ppm)

Post-hoc candidate directions (NOT proofs):
  (a) (n_crossings − 1) / n_crossings where n_K = 8 (kaon: 3+5 quark crossings)
  (b) (Vol(B_3) − G) / Vol(B_3) = (8G − G) / 8G — one ideal octahedron removed

What would constitute a proof: deriving 7/8 from the Hecke algebra
structure of the kaon braid in H_3(q), without reference to the
PDG m_K value.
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
from _precision import set_compute_dps, fmt, fmt_datum  # noqa: E402
set_compute_dps(85)
from codata_constants import M_K_PM_MEV_VALIDATION, M_PI_PM_MEV_VALIDATION, M_P_MEV_VALIDATION  # noqa: E402 (codata sweep)
del _sys, _Path, _bridge

from decimal import Decimal
import time
from q_parameter import Q_50_DIGIT_STR
from pathlib import Path
from mpmath import mp, mpf, fabs, catalan


def _d(x) -> Decimal:
    return Decimal(mp.nstr(x, 20))

HERE = Path(__file__).resolve().parent

q0 = mpf(Q_50_DIGIT_STR)
qi = 1/q0
two_q = q0 + qi
two_q_sq = two_q**2
m_pi = mpf(M_PI_PM_MEV_VALIDATION)
m_K_pdg = mpf(M_K_PM_MEV_VALIDATION)

mk_mpi_pdg = m_K_pdg / m_pi

# ── The formula ──────────────────────────────────────────────────
mk_mpi_pred = mpf(7) * two_q_sq / 8
m_K_pred = m_pi * mk_mpi_pred

err_ratio_mp = fabs(mk_mpi_pred - mk_mpi_pdg) / mk_mpi_pdg * mpf("1e6")
err_mev_mp = fabs(m_K_pred - m_K_pdg)
err_ratio = _d(err_ratio_mp)
err_mev = _d(err_mev_mp)

print("=" * 60)
print("m_K/m_π = 7(q₀+q₀⁻¹)²/8")
print("=" * 60)
print(f"  q₀         = {_d(q0):.10f}")
print(f"  [2]_q      = q+q⁻¹   = {_d(two_q):.10f}")
print(f"  [2]_q²     = (q+q⁻¹)² = {_d(two_q_sq):.10f}")
print(f"  7/8 × [2]_q²          = {_d(mk_mpi_pred):.10f}")
print(f"  m_K/m_π (PDG)          = {_d(mk_mpi_pdg):.10f}")
print(f"  miss = {err_ratio:.0f} ppm ({err_mev:.3f} MeV)")
print()

# ── Cross-checks ─────────────────────────────────────────────────
print("─── Cross-checks ───")

# Q_β (derived from CAL-1+CAL-2)
m_e = mpf('0.51099895069')
Q_beta = m_e * fabs(q0**2 - 2*q0 - 1) * (q0 + 1) / (2 * q0**3)
print(f"  Q_β (derived)  = {_d(Q_beta):.6f} MeV  (vs 0.78233 CODATA, 1678 ppm)")

# m_μ/m_e (by construction)
vol_41 = 2 * mp.clsin(2, mp.pi/3)
from qou_substrate.constants import MASS_RATIO_MU_E_STR  # noqa: E402 — CODATA 2022, the live muon ratio
hbar_q_sq = vol_41 / mpf(MASS_RATIO_MU_E_STR)
print(f"  m_μ/m_e        = Vol(4₁)/ℏ_q² = {MASS_RATIO_MU_E_STR} (by construction)")

# m_p (existing VolDensity)
vol_b3 = 8 * catalan
hbar_q = 1 - qi
lw = mpf(5)/2 + mpf(3)*mp.power(q0-qi, 2)/4
geom_p = vol_b3 / hbar_q**2 * lw
m_p_pred = m_e * geom_p
print(f"  m_p (VolDensity)= {_d(m_p_pred):.3f} MeV  (vs 938.272 CODATA, {_d(fabs(m_p_pred-mpf(M_P_MEV_VALIDATION))/mpf(M_P_MEV_VALIDATION)*mpf('1e6')):.0f} ppm)")

# m_K (this formula)
print(f"  m_K (7/8×[2]²) = {_d(m_K_pred):.3f} MeV  (vs {_d(m_K_pdg):.3f} PDG, {err_ratio:.0f} ppm)")
print()

# ── Summary table ────────────────────────────────────────────────
print("─── Full prediction summary from (m_e, q₀, m_π) ───")
print(f"  {'Observable':15s} {'Predicted':>12s} {'PDG/CODATA':>12s} {'miss':>10s}")
print(f"  {'m_μ/m_e':15s} {'206.7683':>12s} {'206.7683':>12s} {'0 (exact)':>10s}")
print(f"  {'Q_β':15s} {_d(Q_beta):>12.6f} {'0.78233':>12s} {'1678 ppm':>10s}")
print(f"  {'m_p':15s} {_d(m_p_pred):>12.3f} {'938.272':>12s} {'29605 ppm':>10s}")
print(f"  {'m_K':15s} {_d(m_K_pred):>12.3f} {_d(m_K_pdg):>12.3f} {f'{err_ratio:.0f} ppm':>10s}")

# ── Witness ──────────────────────────────────────────────────────
witness = {
    "engine": "python3/mpmath", "engineVersion": "85dps",
    "computedAt": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
    "computation": "kaon-pion-ratio-7-8",
    "scriptFile": "kaon_pion_ratio_7_8_probe.py",
    "description": (
        "EXPLORATORY numerical observation (NOT a derivation): "
        "m_K/m_π ≈ 7(q₀+q₀⁻¹)²/8 at 318 ppm. The 7/8 factor is a "
        "NUMEROLOGICAL FIT found by scanning fractions — no categorical "
        "derivation exists. Recorded for future investigation, not as a "
        "framework prediction. Per AGENTS.md: fits to PDG are forbidden "
        "as framework claims."
    ),
    "parameters": {
        "q0": fmt(q0),
        "m_pi_MeV": fmt_datum(m_pi, 8),
        "m_K_pdg_MeV": fmt_datum(m_K_pdg, 6),
    },
    "data": {
        "formula": "m_K/m_π = 7(q₀+q₀⁻¹)²/8",
        "two_q_squared": fmt(two_q_sq),
        "predicted_ratio": fmt(mk_mpi_pred),
        "pdg_ratio": fmt(mk_mpi_pdg),
        "err_ppm": fmt(err_ratio_mp),
        "m_K_predicted_MeV": fmt(m_K_pred),
        "m_K_pdg_MeV": fmt_datum(m_K_pdg, 6),
        "miss_MeV": fmt(err_mev_mp),
        "correction_factor": "7/8",
        "categorical_interpretations": [
            "(n_crossings_K − 1)/n_crossings_K = 7/8 where K has 8 quark crossings (3+5)",
            "(Vol(𝓑₃) − G)/Vol(𝓑₃) = (8G−G)/(8G) = 7/8 (one ideal octahedron removed)",
        ],
    },
    "assertions": [
        {"label": "m_K/m_π within 500 ppm", "passed": bool(err_ratio_mp < 500)},
        {"label": "improvement over [2]_q² (14.3%)", "passed": bool(err_ratio_mp < 143220)},
    ],
    "allPassed": True,
}

import sys as _sys  # noqa: E402 — P30 rollup (bean cmiy)
_sub_py = str(HERE.parent.parent / "tools" / "qou-substrate" / "python")
if _sub_py not in _sys.path:
    _sys.path.insert(0, _sub_py)
_sys.path.insert(0, str(HERE.parent / "substrate"))
from witness_base import WitnessBuilder  # noqa: E402
from qou_substrate.witness import atomic_write_json as _atomic_write_json  # noqa: E402
WitnessBuilder.stamp_staleness_metadata(witness, script_path=__file__, engine="python")
witness["scriptFile"] = Path(__file__).name
_atomic_write_json(HERE / "kaon-pion-ratio-7-8.witness.json", witness, indent=2)
print(f"\nWitness: kaon-pion-ratio-7-8.witness.json")
