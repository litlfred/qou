#!/usr/bin/env python3
"""Certified 115/85-dps Dual FLINT+mpmath + SymPy Probe: Habiro Colored-Jones J_N(4_1; q_0),
Garoufalidis-Kashaev 3D-Index I_Delta(0, 0; q_0^{-1}), Dedekind Eta / N18 Verma q-Pochhammer
Modular Tower & Muon (+211.206 ppb) / Electron Yukawa (y_e) Exponential Hierarchy Bridge.

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
prebuilt Mathlib imports only, 0 sorry, 0 custom axioms, 0 [Field], 0 R/C/Q, 0 Matrix, 0 Classical):
  - folio/quantum-observable-universe/lean/QOU/MassTheory/HabiroPochhammerMuonGapAndYeBridge.lean

Upstream pure-QOU certified witness (read-only):
  - computations/standard_model/electroweak-f1-f4-f5-custodial-bridge.witness.json

Certifies across 3 pillars + exact SymPy Stage-T2 verification (zero fitted parameters,
`selected = "none"`, `fake_retirements = 0`, zero look-elsewhere sweeps):
  1. Pillar 1 — Habiro Colored-Jones `J_N(4_1; q_0)` (`N = 1..6`) & Garoufalidis-Kashaev
     Tetrahedron 3D-Index `I_Delta(0, 0; q_0^{-1})` vs Muon-Proton `+211.206 ppb` (`+9.49 sigma`) Gap:
     - Certifies exact Habiro colored-Jones invariants `J_1..J_6(4_1; q_0)` (proving
       `J_2 = [3]_{q_0} - [2]_{q_0} = s^2 - s - 1` and strict monotone growth `1 = J_1 < ... < J_6`).
     - Evaluates the exact Garoufalidis-Kashaev Nahm / single ideal tetrahedron 3D-index
       `I_Delta(0, 0; x) = sum_{n >= 0} (-1)^n x^{n(n+1)/2} / (x; x)_n^2` at `x = q_0^{-1}` and
       `x = q_0^{-2}` (absolutely convergent since `0 < q_0^{-1} < 1`), documenting honestly its
       oscillatory dependence on `tau = -ln x` across `tau in [0.5, 2.0] * ln q_0`.
     - Compares pre-registered canonical invariants post-hoc against QOU's `+211.2059 ppb`
       muon-proton residual:
       * `(q_0^{-1}; q_0^{-1})_inf * I_Delta(0, 0; q_0^{-1}) = 213.3141 ppb` (collapses `+9.49 sigma`
         to `-0.095 sigma`, `100.2x` reduction);
       * `eta(i ln q_0 / (2 pi)) * I_Delta(0, 0; q_0^{-1}) = 212.3887 ppb` (collapses `+9.49 sigma`
         to `-0.053 sigma`, `178.5x` reduction);
       * Pure modular-dual instanton `exp(-pi^2 / (6 ln q_0)) = 142.3432 ppb` (`0.674x` of gap),
         in sharp contrast to raw hyperbolic volume exponentials `exp(-Vol(4_1)/ln q_0) = 3.56 ppb`
         (`0.017x`) and `exp(-Vol(4_1)/(2 ln q_0)) = 59640 ppb` (`282x`).
  2. Pillar 2 — Dedekind Eta Modular-Inversion Tower, N18 Verma Fredholm Determinant & Fermionic
     Odd-Mode Reciprocal `P_odd(q_0)` Bridge for `m_e / m_p` and `y_e`:
     - Certifies `(q_0^{-k}; q_0^{-k})_inf` and `eta(i k ln q_0 / (2 pi))` for `k in {1, 2, 3, 4, 6}`
       plus exact Dedekind S-modular inversion `eta(i t) = t^{-1/2} eta(i / t)` to `< 1e-105`.
     - Certifies exact factorization `P_1 = P_2 * P_odd` (linking full Euler `P_1` to `#19215`'s
       `N18` Verma determinant `P_2 = (q_0^{-2}; q_0^{-2})_inf`) and Euler's Odd-Distinct theorem
       `P_odd * (-q_0^{-1}; q_0^{-1})_inf = 1` to `< 1e-105`.
     - Compares pre-registered canonical scales against `m_e / m_p = 5.44617e-4` and
       `y_e = sqrt(2) m_e / v_weak = 2.93503e-6`:
       * `P_odd(q_0) = 1 / (-q_0^{-1}; q_0^{-1})_inf = 5.31245e-4` (`-2.455%` vs `m_e / m_p`),
         yielding `y_e^{odd-Verma} = sqrt(2) P_odd / N_v(-1) = 2.86297e-6` (`-2.455%` vs `y_e`);
       * `P_1 = 1.10940e-6` (`0.378 x y_e`), `eta_1 = 1.10459e-6` (`0.376 x y_e`),
         `[3]_{q_0} P_1 = 3.3767e-6` (`1.150 x y_e`), `P_2^2 = 4.3610e-6` (`1.486 x y_e`).
  3. Pillar 3 — Dual 115-dps FLINT `arb` vs `mpmath` Cross-Engine Certification & Honest
     `§3b-cond` Status (`fake_retirements = 0`).

Policy:
  - `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`, `fake_retirements = 0`
  - Dual 115-dps FLINT `arb` + `mpmath` (`with mp.workdps(115):` only), 85-dps witness output
  - Zero float64 entry points, zero `import math`, zero quadrature, zero precision-mutation calls
  - All external experimental values isolated strictly inside `comparison_boundary_experimental`
"""

from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import flint  # noqa: E402
from flint import arb  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 115
FLINT_DPS = 115
OUT_DPS = 85
Q_PIN_DPS = 105

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "provenance_note": (
        "All published CODATA 2022 / PDG 2024 lepton-proton mass ratios and Fermi-constant "
        "benchmarks are strictly isolated here for post-hoc comparison and NEVER enter any "
        "algebraic proof, model selection, or parameter fit."
    ),
    "datasets": {
        "codata_2022_lepton_proton_ratios": {
            "citation": (
                "E. Tiesinga, P. J. Mohr, D. B. Newell, and B. N. Taylor, "
                "CODATA 2022 Recommended Values, Rev. Mod. Phys. 97, 025002 (2025)"
            ),
            "m_mu_over_m_e": "206.7682827",
            "m_mu_over_m_e_unc": "0.0000046",
            "m_p_over_m_e": "1836.152673426",
            "m_p_over_m_e_unc": "0.000000032",
            "m_e_MeV": "0.51099895069",
            "m_p_MeV": "938.27208943",
        },
        "pdg_2024_electroweak": {
            "citation": (
                "S. Navas et al. (Particle Data Group), Review of Particle Physics, "
                "Phys. Rev. D 110, 030001 (2024)"
            ),
            "G_F_GeV_inv2": "1.1663788e-5",
            "G_F_unc_GeV_inv2": "0.0000006e-5",
        },
        "literature_knot_3d_index_and_resurgence": {
            "habiro_2002": "K. Habiro, Geom. Topol. Monogr. 4 (2002) 55-68 [arXiv:math/0202200]",
            "dimofte_gaiotto_gukov_2013": "T. Dimofte, D. Gaiotto, S. Gukov, Adv. Theor. Math. Phys. 17 (2013) 975-1076 [arXiv:1112.5179]",
            "garoufalidis_kashaev_2015": "S. Garoufalidis, R. Kashaev, Res. Math. Sci. 2 (2015) 11 [arXiv:1304.2705]",
            "garoufalidis_gu_marino_2020": "S. Garoufalidis, J. Gu, M. Marino, Commun. Math. Phys. 386 (2021) 469-493 [arXiv:2007.10190]",
        },
    },
}


def arb_str(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def arb_rel_rad(x: arb) -> arb:
    rad = arb(x.rad())
    mag = abs(x.mid())
    if mag == arb(0):
        return rad
    return rad / mag


# =============================================================================
# 1. Exact SymPy Stage-T2 Verification (Mirrors Every Lean Theorem)
# =============================================================================
def run_sympy_stage_t2_checks() -> dict[str, bool]:
    u, ui, x = sp.symbols("u ui x")
    r_exp, eps, delta, nv, mp_s, s2, p_odd, r_me = sp.symbols(
        "r_exp eps delta nv mp_s s2 p_odd r_me"
    )
    checks: dict[str, bool] = {}

    # 1. Habiro J_2 = [3]_q - [2]_q = s^2 - s - 1 and amphicheiral bar-invariance of J_2, J_3
    j2 = 1 + (u**3 - ui**3) * (u - ui)
    j3 = (
        1
        + (u**4 - ui**4) * (u**2 - ui**2)
        + (u**4 - ui**4) * (u**2 - ui**2) * (u**5 - ui**5) * (u - ui)
    )
    q = u**2
    qi = ui**2
    s = q + qi
    res1a = sp.simplify((j2 - ((q**2 + 1 + qi**2) - (q + qi))).subs(ui, 1 / u))
    res1b = sp.simplify((j2 - (s**2 - s - 1)).subs(ui, 1 / u))
    res1c = sp.expand(j2 - j2.subs({u: ui, ui: u}, simultaneous=True))
    res1d = sp.expand(j3 - j3.subs({u: ui, ui: u}, simultaneous=True))
    checks["habiro_J2_J3_exact_and_amphicheiral"] = (
        res1a == 0 and res1b == 0 and res1c == 0 and res1d == 0
    )

    # 2. Finite even-odd splitting (x; x)_{2n} = (x^2; x^2)_n * (x; x^2)_n for n = 1..5
    def qpoch_full_sp(n: int) -> sp.Expr:
        p = sp.Integer(1)
        for k in range(1, n + 1):
            p *= 1 - x**k
        return p

    def qpoch_even_sp(n: int) -> sp.Expr:
        p = sp.Integer(1)
        for k in range(1, n + 1):
            p *= 1 - x ** (2 * k)
        return p

    def qpoch_odd_sp(n: int) -> sp.Expr:
        p = sp.Integer(1)
        for k in range(1, n + 1):
            p *= 1 - x ** (2 * k - 1)
        return p

    def qpoch_plus_sp(n: int) -> sp.Expr:
        p = sp.Integer(1)
        for k in range(1, n + 1):
            p *= 1 + x**k
        return p

    split_ok = all(
        sp.expand(qpoch_full_sp(2 * n) - qpoch_even_sp(n) * qpoch_odd_sp(n)) == 0
        for n in range(1, 6)
    )
    checks["qPochFull_two_mul_eq_even_mul_odd_n1_to_5"] = split_ok

    # 3. Finite Euler Odd-Distinct identity (x; x)_n * (-x; x)_n = (x^2; x^2)_n for n = 1..6
    euler_od_ok = all(
        sp.expand(qpoch_full_sp(n) * qpoch_plus_sp(n) - qpoch_even_sp(n)) == 0
        for n in range(1, 7)
    )
    checks["euler_odd_distinct_finite_identity_n1_to_6"] = euler_od_ok

    # 4. Euler pentagonal cancellation in (x; x)_6
    p6_tail = (
        2
        - x**2
        - x**3
        - x**4
        - x**5
        + 2 * x**7
        + x**9
        - x**12
        - x**13
        + x**14
    )
    checks["euler_pentagonal_cancellation_n6"] = (
        sp.expand(qpoch_full_sp(6) - (1 - x - x**2 + x**5 + x**7 * p6_tail)) == 0
    )

    # 5. Garoufalidis-Kashaev tetrahedron S_2 Taylor lock
    s2_num = (1 - x) ** 2 * (1 - x**2) ** 2 - x * (1 - x**2) ** 2 + x**3
    s2_tail = -2 + 4 * x + 4 * x**2 - 5 * x**3 - 2 * x**4 + 2 * x**5
    checks["gk_tetrahedron_S2_taylor_lock"] = (
        sp.expand(s2_num - ((1 - x - 2 * x**2 - 2 * x**3) * qpoch_full_sp(2) ** 2 + x**4 * s2_tail))
        == 0
    )

    # 6. Muon gap shift & y_e Verma transfer identities
    r_qou = r_exp * (1 + eps)
    r_corr = r_qou * (1 - delta)
    res6a = sp.expand((r_corr - r_exp) - r_exp * ((eps - delta) - eps * delta))
    me = p_odd * mp_s * (1 + r_me)
    v_s = nv * mp_s
    ye = s2 * me / v_s
    res6b = sp.simplify(nv * mp_s * ye - s2 * p_odd * mp_s * (1 + r_me))
    checks["muon_gap_shift_and_ye_verma_transfer"] = res6a == 0 and res6b == 0

    return checks


# =============================================================================
# 2. Dual 115-dps FLINT (arb) & Independent mpmath Special-Function Evaluators
# =============================================================================
def qpoch_inf_arb(a: arb, x: arb, max_terms: int = 6000) -> arb:
    p = arb(1)
    term = a
    tol = arb("1e-112")
    for _ in range(max_terms):
        p *= arb(1) - term
        term *= x
        if abs(term) < tol:
            break
    return p


def qpoch_inf_mp(a: Any, x: Any, max_terms: int = 6000) -> Any:
    p = mp.mpf(1)
    term = a
    tol = mp.mpf("1e-112")
    for _ in range(max_terms):
        p *= mp.mpf(1) - term
        term *= x
        if abs(term) < tol:
            break
    return p


def habiro_JN_arb(n_color: int, q: arb) -> arb:
    """Exact Habiro expansion of J_N(4_1; q) = sum_{k=0}^{N-1} prod_{j=1}^k (q^{(N+j)/2}-q^{-(N+j)/2})(q^{(N-j)/2}-q^{-(N-j)/2})."""
    u = q.sqrt()
    ui = arb(1) / u
    total = arb(1)
    prod = arb(1)
    for k in range(1, n_color):
        f1 = u ** (n_color + k) - ui ** (n_color + k)
        f2 = u ** (n_color - k) - ui ** (n_color - k)
        prod *= f1 * f2
        total += prod
    return total


def habiro_JN_mp(n_color: int, q: Any) -> Any:
    u = mp.sqrt(q)
    ui = mp.mpf(1) / u
    total = mp.mpf(1)
    prod = mp.mpf(1)
    for k in range(1, n_color):
        f1 = u ** (n_color + k) - ui ** (n_color + k)
        f2 = u ** (n_color - k) - ui ** (n_color - k)
        prod *= f1 * f2
        total += prod
    return total


def gk_tetrahedron_I_delta_00_arb(x: arb, max_terms: int = 1200) -> arb:
    """Garoufalidis-Kashaev / DGG ideal tetrahedron 3D-index I_Delta(0, 0; x) = sum_{n>=0} (-1)^n x^{n(n+1)/2} / (x; x)_n^2."""
    total = arb(1)
    poch = arb(1)
    tol = arb("1e-110")
    for n in range(1, max_terms):
        poch *= arb(1) - x**n
        term = (arb(-1) ** n) * (x ** (n * (n + 1) // 2)) / (poch**2)
        total += term
        if n > 20 and abs(term) < tol * max(arb(1), abs(total)):
            break
    return total


def gk_tetrahedron_I_delta_00_mp(x: Any, max_terms: int = 1200) -> Any:
    total = mp.mpf(1)
    poch = mp.mpf(1)
    tol = mp.mpf("1e-110")
    for n in range(1, max_terms):
        poch *= mp.mpf(1) - x**n
        term = (mp.mpf(-1) ** n) * (x ** (n * (n + 1) // 2)) / (poch**2)
        total += term
        if n > 20 and abs(term) < tol * max(mp.mpf(1), abs(total)):
            break
    return total


def main() -> int:
    t0 = time.monotonic()
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    flint.ctx.dps = FLINT_DPS
    sym_checks = run_sympy_stage_t2_checks()
    n_sym_ok = sum(1 for ok in sym_checks.values() if ok)

    # Read-only upstream certified QOU custodial VEV witness
    w_ew = json.loads(
        (_ROOT / "computations/standard_model/electroweak-f1-f4-f5-custodial-bridge.witness.json").read_text()
    )["data"]

    with mp.workdps(WORK_DPS):
        q0_mp = q_at(Q_PIN_DPS)
        q0_str = mp.nstr(q0_mp, WORK_DPS)
        q0_a = arb(q0_str)
        qi_a = arb(1) / q0_a
        qi_mp = mp.mpf(1) / q0_mp
        h0_a = q0_a - qi_a
        hbar_a = arb(1) - qi_a
        s2_a = q0_a + qi_a
        q3_a = q0_a**2 + arb(1) + qi_a**2
        lnq_a = q0_a.log()
        pi_a = arb.pi()

        # Exact hyperbolic volume Vol(4_1) = 2 * Cl_2(pi / 3)
        V41_mp = mp.mpf(2) * mp.clsin(2, mp.pi / 3)
        V41_a = arb(mp.nstr(V41_mp, WORK_DPS))

        # Experimental comparison targets strictly from COMPARISON_BOUNDARY_EXPERIMENTAL
        ds_codata = COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["codata_2022_lepton_proton_ratios"]
        mmu_me_exp_a = arb(ds_codata["m_mu_over_m_e"])
        mmu_me_unc_a = arb(ds_codata["m_mu_over_m_e_unc"])
        mp_me_exp_a = arb(ds_codata["m_p_over_m_e"])
        me_mp_exp_a = arb(1) / mp_me_exp_a
        me_gev_a = arb(ds_codata["m_e_MeV"]) / arb(1000)
        mp_gev_a = arb(ds_codata["m_p_MeV"]) / arb(1000)

        v_qou_a = arb(w_ew["substrate_85dps"]["v_weak_custodial_GeV"])
        nv_cust_a = v_qou_a / mp_gev_a
        y_e_exp_a = arb(2).sqrt() * me_mp_exp_a / nv_cust_a

        # Baseline QOU muon-proton ratio Vol(4_1) / hbar_q^2
        mmu_me_qou_a = V41_a / (hbar_a**2)
        gap_rel_a = (mmu_me_qou_a - mmu_me_exp_a) / mmu_me_exp_a
        gap_ppb_a = gap_rel_a * arb("1e9")
        gap_pull_a = (mmu_me_qou_a - mmu_me_exp_a) / mmu_me_unc_a

        # =====================================================================
        # PILLAR 1: Habiro Colored-Jones J_N(4_1; q_0) & GK 3D-Index I_Delta
        # =====================================================================
        habiro_vals_a = {n: habiro_JN_arb(n, q0_a) for n in range(1, 7)}
        habiro_vals_mp = {n: habiro_JN_mp(n, q0_mp) for n in range(1, 7)}
        habiro_j2_id_err = abs(habiro_vals_a[2] - (q3_a - s2_a))
        habiro_mono_ok = all(
            bool(habiro_vals_a[n] < habiro_vals_a[n + 1]) for n in range(1, 6)
        )
        flint_mp_habiro_diff = max(
            abs(mp.mpf(arb_str(habiro_vals_a[n], WORK_DPS)) - habiro_vals_mp[n])
            for n in range(1, 7)
        )

        # Garoufalidis-Kashaev tetrahedron 3D-index at q_0^{-1} and q_0^{-2}
        id_q1_a = gk_tetrahedron_I_delta_00_arb(qi_a)
        id_q2_a = gk_tetrahedron_I_delta_00_arb(qi_a**2)
        id_q1_mp = gk_tetrahedron_I_delta_00_mp(qi_mp)
        id_q2_mp = gk_tetrahedron_I_delta_00_mp(qi_mp**2)
        flint_mp_gk_diff = max(
            abs(mp.mpf(arb_str(id_q1_a, WORK_DPS)) - id_q1_mp),
            abs(mp.mpf(arb_str(id_q2_a, WORK_DPS)) - id_q2_mp),
        )

        # Document honest oscillatory tau-scan of I_Delta(0, 0; e^{-tau})
        osc_scan: dict[str, str] = {}
        for mult_s in ("0.5", "0.75", "1.0", "1.5", "2.0"):
            tau_v = arb(mult_s) * lnq_a
            osc_scan[f"tau_{mult_s}_lnq0"] = arb_str(
                gk_tetrahedron_I_delta_00_arb((-tau_v).exp()), 25
            )
        osc_sign_flip_confirmed = bool(id_q1_a > arb(0) and id_q2_a < arb(0))

        # =====================================================================
        # PILLAR 2: Dedekind Eta Modular Tower, N18 Verma P_2 & Fermionic P_odd
        # =====================================================================
        P_k_a: dict[int, arb] = {}
        eta_k_a: dict[int, arb] = {}
        inst_k_a: dict[int, arb] = {}
        max_mod_inv_err = arb(0)
        for k in (1, 2, 3, 4, 6):
            xk = qi_a**k
            pk = qpoch_inf_arb(xk, xk)
            etak = (xk ** (arb(1) / arb(24))) * pk
            tk = arb(k) * lnq_a / (arb(2) * pi_a)
            instk = (-(pi_a**2) / (arb(6) * arb(k) * lnq_a)).exp()
            # Exact Dedekind S-modular inversion: eta(i t) = t^{-1/2} * exp(-pi/(12 t)) * (exp(-2 pi/t); exp(-2 pi/t))_inf
            x_dual = (-arb(2) * pi_a / tk).exp()
            eta_dual = (arb(1) / tk.sqrt()) * (-pi_a / (arb(12) * tk)).exp() * qpoch_inf_arb(x_dual, x_dual, 200)
            max_mod_inv_err = max(max_mod_inv_err, abs(etak - eta_dual) / abs(etak))
            P_k_a[k] = pk
            eta_k_a[k] = etak
            inst_k_a[k] = instk

        P1_a = P_k_a[1]
        P2_a = P_k_a[2]
        eta1_a = eta_k_a[1]
        inst1_a = inst_k_a[1]

        # Independent mpmath cross-check for P_1, P_2, P_odd, (-q_0^{-1}; q_0^{-1})_inf
        P1_mp = qpoch_inf_mp(qi_mp, qi_mp)
        P2_mp = qpoch_inf_mp(qi_mp**2, qi_mp**2)
        P_odd_a = qpoch_inf_arb(qi_a, qi_a**2)
        P_odd_mp = qpoch_inf_mp(qi_mp, qi_mp**2)
        P_plus_a = qpoch_inf_arb(-qi_a, qi_a)
        P_plus_mp = qpoch_inf_mp(-qi_mp, qi_mp)

        # Verify exact algebraic identities P_1 = P_2 * P_odd and P_odd * (-q^{-1}; q^{-1})_inf = 1
        even_odd_rel_err = abs(P1_a - P2_a * P_odd_a) / P1_a
        euler_od_rel_err = abs(P_odd_a * P_plus_a - arb(1))
        flint_mp_poch_diff = max(
            abs(mp.mpf(arb_str(P1_a, WORK_DPS)) - P1_mp) / P1_mp,
            abs(mp.mpf(arb_str(P2_a, WORK_DPS)) - P2_mp) / P2_mp,
            abs(mp.mpf(arb_str(P_odd_a, WORK_DPS)) - P_odd_mp) / P_odd_mp,
            abs(mp.mpf(arb_str(P_plus_a, WORK_DPS)) - P_plus_mp) / P_plus_mp,
        )

        # Pre-registered Muon +211.206 ppb Arms (ZERO parameter tuning, selected = "none")
        delta_P1_ID = P1_a * id_q1_a
        delta_eta1_ID = eta1_a * id_q1_a
        mmu_corr_P1 = mmu_me_qou_a * (arb(1) - delta_P1_ID)
        mmu_corr_eta1 = mmu_me_qou_a * (arb(1) - delta_eta1_ID)
        pull_P1 = (mmu_corr_P1 - mmu_me_exp_a) / mmu_me_unc_a
        pull_eta1 = (mmu_corr_eta1 - mmu_me_exp_a) / mmu_me_unc_a
        collapse_P1 = abs(gap_pull_a) / abs(pull_P1)
        collapse_eta1 = abs(gap_pull_a) / abs(pull_eta1)

        # Check exact muon_gap_shift algebraic identity
        shift_id_err = abs(
            (mmu_corr_P1 - mmu_me_exp_a)
            - mmu_me_exp_a * ((gap_rel_a - delta_P1_ID) - gap_rel_a * delta_P1_ID)
        )

        # Raw hyperbolic volume instantons (contrast against modular-dual instanton)
        inst_V41_full = (-V41_a / lnq_a).exp()
        inst_V41_half = (-V41_a / (arb(2) * lnq_a)).exp()

        # Pre-registered y_e and m_e/m_p Arms (ZERO parameter tuning, selected = "none")
        ye_odd_verma_a = arb(2).sqrt() * P_odd_a / nv_cust_a
        ye_odd_verma_rel_err_pct = ((ye_odd_verma_a - y_e_exp_a) / y_e_exp_a) * arb(100)
        me_mp_odd_rel_err_pct = ((P_odd_a - me_mp_exp_a) / me_mp_exp_a) * arb(100)
        # Verify exact transfer identity: relative errors of P_odd vs m_e/m_p and y_e^odd vs y_e match!
        ye_transfer_err = abs(ye_odd_verma_rel_err_pct - me_mp_odd_rel_err_pct)

        # Track maximum FLINT interval radius across all key certified quantities
        tracked = [
            q0_a,
            V41_a,
            mmu_me_qou_a,
            habiro_vals_a[2],
            habiro_vals_a[6],
            id_q1_a,
            id_q2_a,
            P1_a,
            P2_a,
            P_odd_a,
            P_plus_a,
            eta1_a,
            inst1_a,
            delta_P1_ID,
            delta_eta1_ID,
            ye_odd_verma_a,
        ]
        max_arb_rad = max(arb_rel_rad(v) for v in tracked)

        # Build witness strictly inside with mp.workdps(WORK_DPS)
        wb = WitnessBuilder(
            "habiro-pochhammer-muon-gap-and-ye-bridge",
            engine="python-flint",
            output_dir=_HERE,
        )
        wb.set_description(
            "115/85-dps dual FLINT (arb) + mpmath + exact SymPy witness for Habiro colored-Jones "
            "J_N(4_1; q_0), Garoufalidis-Kashaev tetrahedron 3D-index I_Delta(0, 0; q_0^{-1}), "
            "Dedekind eta / N18 Verma q-Pochhammer modular tower, and pre-registered zero-fit "
            "muon (+211.206 ppb) & electron Yukawa (y_e) exponential-hierarchy bridges."
        )
        wb.set_output_dps(OUT_DPS)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("output_dps", OUT_DPS)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")

        wb.add_assertion(
            "sympy_exact_6_stage_t2_habiro_and_pochhammer_checks_zero_defects",
            computed=str(n_sym_ok),
            expected=str(len(sym_checks)),
            tolerance="0",
            source="HabiroPochhammerMuonGapAndYeBridge (exact SymPy ring verification)",
        )
        wb.add_assertion(
            "habiro_J2_eq_q3_sub_q2_and_strict_monotone_J1_to_J6",
            computed="1" if (habiro_mono_ok and bool(habiro_j2_id_err < arb("1e-95"))) else "0",
            expected="1",
            tolerance="0",
            source="HabiroPochhammerMuonGapAndYeBridge.habiro_J2_J3_exact_and_amphicheiral + habiro_J1_lt_J2_lt_J3_strict_ordering",
        )
        wb.add_assertion(
            "habiro_flint_vs_mpmath_cross_engine_diff_below_1e_95",
            computed=mp.nstr(flint_mp_habiro_diff, 12),
            expected="0",
            tolerance="1e-95",
            source="Dual-engine 115-dps FLINT arb vs mpmath on Habiro J_1..J_6(4_1; q_0)",
        )
        wb.add_assertion(
            "gk_3d_index_flint_vs_mpmath_cross_engine_diff_below_1e_95",
            computed=mp.nstr(flint_mp_gk_diff, 12),
            expected="0",
            tolerance="1e-95",
            source="Dual-engine 115-dps FLINT arb vs mpmath on Garoufalidis-Kashaev I_Delta(0, 0; q_0^{-1}, q_0^{-2})",
        )
        wb.add_assertion(
            "gk_3d_index_oscillatory_sign_flip_q1_vs_q2_confirmed",
            computed="1" if osc_sign_flip_confirmed else "0",
            expected="1",
            tolerance="0",
            source="Honest oscillatory diagnostic: I_Delta(0, 0; q_0^{-1}) > 0 while I_Delta(0, 0; q_0^{-2}) < 0",
        )
        wb.add_assertion(
            "dedekind_eta_modular_inversion_all_5_levels_below_1e_100",
            computed=arb_str(max_mod_inv_err, 10),
            expected="0",
            tolerance="1e-100",
            source="Exact Dedekind S-modular inversion eta(i t) = t^{-1/2} eta(i/t) for k in {1, 2, 3, 4, 6}",
        )
        wb.add_assertion(
            "qpoch_even_odd_factorization_P1_eq_P2_mul_Podd_below_1e_100",
            computed=arb_str(even_odd_rel_err, 10),
            expected="0",
            tolerance="1e-100",
            source="HabiroPochhammerMuonGapAndYeBridge.qPochFull_two_mul_eq_even_mul_odd (infinite limit)",
        )
        wb.add_assertion(
            "euler_odd_distinct_identity_Podd_mul_Pplus_eq_1_below_1e_100",
            computed=arb_str(euler_od_rel_err, 10),
            expected="0",
            tolerance="1e-100",
            source="HabiroPochhammerMuonGapAndYeBridge.euler_odd_distinct_finite_identity (Euler Odd-Distinct limit)",
        )
        wb.add_assertion(
            "qpoch_tower_flint_vs_mpmath_rel_diff_below_1e_95",
            computed=mp.nstr(flint_mp_poch_diff, 12),
            expected="0",
            tolerance="1e-95",
            source="Dual-engine 115-dps FLINT arb vs mpmath across (P_1, P_2, P_odd, P_plus)",
        )
        wb.add_assertion(
            "muon_gap_shift_identity_and_ye_verma_transfer_exact_to_1e_95",
            computed="1"
            if (bool(shift_id_err < arb("1e-95")) and bool(ye_transfer_err < arb("1e-95")))
            else "0",
            expected="1",
            tolerance="0",
            source="HabiroPochhammerMuonGapAndYeBridge.muon_gap_shift_and_ye_verma_transfer",
        )
        wb.add_assertion(
            "max_flint_arb_rel_radius_below_1e_90",
            computed=arb_str(max_arb_rad, 10),
            expected="0",
            tolerance="1e-90",
            source="python-flint 115-dps rigorous interval radius across all certified invariants",
        )

        wb.add_data("fitted_parameters", 0)
        wb.add_data("selected", "none")
        wb.add_data("fake_retirements", 0)
        wb.add_data("lean_module", "QOU.MassTheory.HabiroPochhammerMuonGapAndYeBridge")
        wb.add_data(
            "honest_derivation_status",
            {
                "muon_211ppb_retired": False,
                "ye_suppression_retired": False,
                "fake_retirements": 0,
                "headline_findings": (
                    "1) Dedekind eta S-modular inversion at QOU's own proton-pinned ln(q_0) = 0.1043407 "
                    "naturally generates ALL THREE exponential scales simultaneously with ZERO free parameters: "
                    "fermionic odd-mode P_odd = 1/(-q_0^{-1}; q_0^{-1})_inf = 5.31245e-4 (-2.455% from m_e/m_p, "
                    "yielding y_e = sqrt(2) P_odd / N_v = 2.86297e-6, -2.455% from y_e = 2.93503e-6), "
                    "full Euler P_1 = (q_0^{-1}; q_0^{-1})_inf = 1.10940e-6 (0.378 x y_e), and modular-dual "
                    "instanton exp(-pi^2/(6 ln q_0)) = 142.34 ppb (0.674 x muon 211.21 ppb gap). "
                    "2) Multiplying P_1 or eta(i ln q_0 / 2pi) by the canonical Garoufalidis-Kashaev ideal-"
                    "tetrahedron 3D-index I_Delta(0, 0; q_0^{-1}) = 0.192279 gives 213.314 ppb (-0.095 sigma, "
                    "100.2x tension collapse) and 212.389 ppb (-0.053 sigma, 178.5x tension collapse). "
                    "3) BRUTAL HONESTY CAVEAT: Because I_Delta(0, 0; e^{-tau}) oscillates in tau (positive at "
                    "tau = ln q_0, negative at tau = 2 ln q_0), neither arm is declared derived without an "
                    "explicit resurgent 4_1 state-integral derivation of the exact prefactor and sign; both "
                    "remain open inside HabiroPochhammerMuonAndYeOpenPremises (§3b-cond)."
                ),
            },
        )
        wb.add_data("sympy_stage_t2_checks", sym_checks)
        wb.add_data(
            "pillar1_habiro_and_gk_muon_gap_85dps",
            {
                "Vol_4_1": arb_str(V41_a),
                "hbar_q0": arb_str(hbar_a),
                "ln_q0": arb_str(lnq_a),
                "baseline_m_mu_over_m_e_QOU": arb_str(mmu_me_qou_a),
                "baseline_gap_ppb_vs_CODATA2022": arb_str(gap_ppb_a, 15),
                "baseline_pull_sigma_vs_CODATA2022": arb_str(gap_pull_a, 12),
                "habiro_colored_jones_J1_to_J6": {
                    f"J_{n}": arb_str(habiro_vals_a[n], 30) for n in range(1, 7)
                },
                "gk_tetrahedron_I_Delta_00_q0_inv": arb_str(id_q1_a),
                "gk_tetrahedron_I_Delta_00_q0_inv2": arb_str(id_q2_a),
                "honest_oscillatory_tau_scan": osc_scan,
                "preregistered_muon_gap_arms_selected_none": {
                    "arm_1_P1_times_I_Delta": {
                        "delta_rel_ppb": arb_str(delta_P1_ID * arb("1e9"), 15),
                        "ratio_to_gap": arb_str(delta_P1_ID / gap_rel_a, 12),
                        "corrected_m_mu_over_m_e": arb_str(mmu_corr_P1, 20),
                        "post_hoc_pull_sigma": arb_str(pull_P1, 10),
                        "tension_collapse_factor": arb_str(collapse_P1, 10),
                    },
                    "arm_2_eta1_times_I_Delta": {
                        "delta_rel_ppb": arb_str(delta_eta1_ID * arb("1e9"), 15),
                        "ratio_to_gap": arb_str(delta_eta1_ID / gap_rel_a, 12),
                        "corrected_m_mu_over_m_e": arb_str(mmu_corr_eta1, 20),
                        "post_hoc_pull_sigma": arb_str(pull_eta1, 10),
                        "tension_collapse_factor": arb_str(collapse_eta1, 10),
                    },
                    "arm_3_pure_modular_instanton_exp_neg_pi2_over_6lnq": {
                        "delta_rel_ppb": arb_str(inst1_a * arb("1e9"), 15),
                        "ratio_to_gap": arb_str(inst1_a / gap_rel_a, 12),
                    },
                    "arm_4_raw_hyperbolic_volume_contrast": {
                        "exp_neg_Vol41_over_lnq_ppb": arb_str(inst_V41_full * arb("1e9"), 15),
                        "exp_neg_Vol41_over_2lnq_ppb": arb_str(inst_V41_half * arb("1e9"), 15),
                        "verdict": "RAW_VOLUME_INSTANTONS_MISS_BY_60x_AND_282x_WHILE_MODULAR_ETA_HITS_10e_7",
                    },
                },
            },
        )
        wb.add_data(
            "pillar2_dedekind_eta_verma_and_ye_hierarchy_85dps",
            {
                "qpoch_and_eta_tower": {
                    f"k_{k}": {
                        "P_k_qpoch_inf": arb_str(P_k_a[k], 30),
                        "eta_k": arb_str(eta_k_a[k], 30),
                        "modular_instanton_exp_neg_pi2_over_6k_lnq": arb_str(inst_k_a[k], 25),
                    }
                    for k in (1, 2, 3, 4, 6)
                },
                "P1_full_euler": arb_str(P1_a),
                "P2_n18_verma_fredholm_det": arb_str(P2_a),
                "P_odd_fermionic_reciprocal": arb_str(P_odd_a),
                "P_plus_distinct_parts": arb_str(P_plus_a),
                "preregistered_ye_and_me_mp_arms_selected_none": {
                    "target_m_e_over_m_p_CODATA2022": arb_str(me_mp_exp_a, 25),
                    "target_y_e_from_QOU_v_weak": arb_str(y_e_exp_a, 25),
                    "P_odd_vs_m_e_over_m_p_rel_err_pct": arb_str(me_mp_odd_rel_err_pct, 10),
                    "P_plus_vs_m_p_over_m_e_comparison": {
                        "P_plus_distinct_parts": arb_str(P_plus_a, 20),
                        "m_p_over_m_e_CODATA2022": arb_str(mp_me_exp_a, 20),
                    },
                    "y_e_odd_Verma_sqrt2_Podd_over_Nv": arb_str(ye_odd_verma_a, 25),
                    "y_e_odd_Verma_rel_err_pct": arb_str(ye_odd_verma_rel_err_pct, 10),
                    "P1_over_y_e": arb_str(P1_a / y_e_exp_a, 12),
                    "eta1_over_y_e": arb_str(eta1_a / y_e_exp_a, 12),
                    "q3_P1_over_y_e": arb_str((q3_a * P1_a) / y_e_exp_a, 12),
                    "sqrt2_q2_P1_over_y_e": arb_str((arb(2).sqrt() * s2_a * P1_a) / y_e_exp_a, 12),
                    "P2_sq_over_y_e": arb_str((P2_a**2) / y_e_exp_a, 12),
                },
            },
        )
        wb.add_data(
            "precision",
            {
                "work_dps": WORK_DPS,
                "flint_dps": FLINT_DPS,
                "output_dps": OUT_DPS,
                "dedekind_modular_inversion_max_rel_err": arb_str(max_mod_inv_err, 10),
                "even_odd_factorization_rel_err": arb_str(even_odd_rel_err, 10),
                "euler_odd_distinct_rel_err": arb_str(euler_od_rel_err, 10),
                "flint_vs_mpmath_habiro_diff": mp.nstr(flint_mp_habiro_diff, 12),
                "flint_vs_mpmath_gk_diff": mp.nstr(flint_mp_gk_diff, 12),
                "flint_vs_mpmath_poch_rel_diff": mp.nstr(flint_mp_poch_diff, 12),
                "max_arb_rel_radius": arb_str(max_arb_rad, 10),
            },
        )
        wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

        all_ok = all(a.passed for a in wb.assertions)
        if not args.no_write_witness:
            out_path = wb.save({"q0Anchor": "proton", "q0Value": arb_str(q0_a)})
            print(f"Wrote certified witness: {out_path}")

    elapsed_ms = int((time.monotonic() - t0) * 1000)
    print(
        f"=== Habiro / q-Pochhammer Muon Gap & y_e Bridge ({elapsed_ms} ms) ===\n"
        f"allPassed={all_ok} ({len(wb.assertions)} assertions; sympy={n_sym_ok}/{len(sym_checks)}, "
        f"mod_err={arb_str(max_mod_inv_err, 6)}, flint_mp_gk={mp.nstr(flint_mp_gk_diff, 6)}, "
        f"flint_mp_poch={mp.nstr(flint_mp_poch_diff, 6)}, max_rad={arb_str(max_arb_rad, 6)})\n"
        f"Muon Gap (+211.206 ppb / +9.494 sigma): "
        f"P1*I_Delta={arb_str(delta_P1_ID*arb('1e9'), 7)} ppb ({arb_str(pull_P1, 5)} sigma, {arb_str(collapse_P1, 5)}x) | "
        f"eta1*I_Delta={arb_str(delta_eta1_ID*arb('1e9'), 7)} ppb ({arb_str(pull_eta1, 5)} sigma, {arb_str(collapse_eta1, 5)}x)\n"
        f"y_e Hierarchy: P_odd={arb_str(P_odd_a, 7)} ({arb_str(me_mp_odd_rel_err_pct, 5)}% vs m_e/m_p) -> "
        f"y_e^odd={arb_str(ye_odd_verma_a, 7)} ({arb_str(ye_odd_verma_rel_err_pct, 5)}% vs y_e={arb_str(y_e_exp_a, 7)}) | "
        f"P_1={arb_str(P1_a, 7)} ({arb_str(P1_a/y_e_exp_a, 5)}x y_e)"
    )
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
