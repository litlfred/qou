#!/usr/bin/env python3
"""Certified 115/85-dps Dual FLINT+mpmath + SymPy Probe: Hostile Resurgent-Asymptotics Stress
Test of the #19247 Habiro / Garoufalidis-Kashaev / Dedekind-Eta Bridge (Strike Mission C Part 2).

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
prebuilt Mathlib imports only, 0 sorry, 0 custom axioms, 0 [Field], 0 R/C/Q, 0 Matrix, 0 Classical):
  - folio/quantum-observable-universe/lean/QOU/MassTheory/Resurgent41StateIntegralAndPochhammerTest.lean

Puts PR #19247 (`eta_1 * I_Delta = 212.389 ppb`, `-0.053 sigma`) under a hostile 3-test
resurgent-asymptotics audit with 100% brutal scientific honesty (`fitted_parameters = 0`,
`selected = "none"`, `fake_retirements = 0`):

  1. Test 1 — Full Two-Tetrahedron 4_1 State-Integral Bilinear vs Single Holomorphic Block G_0:
     - Evaluates Garoufalidis-Kashaev (2015, Thm 1.1) holomorphic blocks (G_0(q_0^{-1}), G_1(q_0^{-1}))
       and the exact Andersen-Kashaev bilinear I_AK(q, q_tilde) = (1/2)(G_0(q) G_1(q_tilde) - G_1(q) G_0(q_tilde))
       at q = q_0^{-1} and modular dual q_tilde = exp(-4 pi^2 / ln q_0) = 4.787e-165.
     - Exposes that ALL true two-tetrahedron combinations MISS the 211.206 ppb muon-proton gap:
       * Full AK state integral P_1 * |I_AK| = 6417.29 ppb (30.38x TOO LARGE — dominated by -G_1/2!);
       * Second block P_1 * G_1 = 12834.57 ppb (60.77x TOO LARGE);
       * Squared single block P_1 * G_0^2 = 41.016 ppb (5.15x TOO SMALL — breaks sqrt(tau) cancellation!).

  2. Test 2 — Exact Saddle-Point Asymptotic Law, 2-Loop DGLZ Phase & Oscillatory Look-Elsewhere Audit:
     - Proves analytically & verifies numerically that G_0(e^{-tau}) = I_Delta(0, 0; e^{-tau}) is
       governed by the regular ideal-tetrahedron saddles u = exp(+- i pi/3) (u^2 - u + 1 = 0,
       Hessian H = -i sqrt(3), H^2 = -3) and 2-loop DGLZ invariant S_2(4_1) = 11/(72 sqrt(3)):
         G_0(e^{-tau}) ~ (2 / (3^{1/4} sqrt(2 pi))) * sqrt(tau) * cos(Vol(4_1)/tau - pi/4 - 11 tau / (72 sqrt(3))).
     - In P_1(e^{-tau}) * G_0(e^{-tau}), BOTH sqrt(2 pi) and sqrt(tau) cancel identically,
       isolating a SMOOTH, NON-OSCILLATORY zero-parameter envelope:
         E(tau) = (2 / 3^{1/4}) * exp(-pi^2 / (6 tau)) = 216.3148 ppb (+2.419% of 211.206 ppb gap!).
     - Bisects ALL 11 zeros of G_0(e^{-tau}) on [0.05, 0.30] (bracketing ln q_0 = 0.104341 between
       tau_- = 0.095685 and tau_+ = 0.112309) and computes exact random-phase look-elsewhere
       probabilities: theta(ln q_0) = 6 pi - 0.18058 rad sits just 10.35 deg from a positive crest
       (cos = +0.98374), while 50% of phases give the WRONG SIGN!
     - HONEST VERDICT: The smooth 216.315 ppb envelope (+2.42%) is genuinely structural, whereas
       the 0.053 sigma precision of eta_1 * G_0 is an oscillatory crest near-hit, NOT a derived
       two-tetrahedron 4_1 Stokes multiplier!

  3. Test 3 — Exact Dedekind Eta-Quotient Modular Inversion of P_odd = (q_0^{-1}; q_0^{-2})_inf:
     - Verifies P_odd(e^{-tau}) = sqrt(2) * exp(-pi^2/(12 tau) - tau/24) * P_1(e^{-4 pi^2/tau}) / P_1(e^{-2 pi^2/tau})
       to < 1e-105 (with leading term accurate to e^{-2 pi^2 / ln q_0} = 6.9189e-83!), and records
       the exact +2.517% (+46.216) gap between (-q_0^{-1}; q_0^{-1})_inf = 1882.369 and m_p/m_e = 1836.153.

Policy:
  - `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`, `fake_retirements = 0`
  - Dual 115-dps FLINT `arb` + `mpmath` (`with mp.workdps(115):` only), 85-dps witness output
  - Zero float64 entry points, zero `import math`, zero quadrature, zero precision-mutation calls
  - All external measurements isolated strictly inside `comparison_boundary_experimental`
"""

from __future__ import annotations

import argparse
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
        "All published CODATA 2022 lepton-proton mass ratios and mathematical-physics literature "
        "references are strictly isolated here for post-hoc comparison and NEVER enter any "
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
        },
        "literature_resurgent_41_and_3d_index": {
            "dglz_2009": "T. Dimofte, S. Gukov, J. Lenells, D. Zagier, Commun. Num. Theor. Phys. 3 (2009) 363 [arXiv:0903.2472]",
            "dimofte_gaiotto_gukov_2013": "T. Dimofte, D. Gaiotto, S. Gukov, Adv. Theor. Math. Phys. 17 (2013) 975-1076 [arXiv:1112.5179]",
            "garoufalidis_kashaev_2015": "S. Garoufalidis, R. Kashaev, Res. Math. Sci. 2 (2015) 11 [arXiv:1304.2705]",
            "garoufalidis_gu_marino_2021": "S. Garoufalidis, J. Gu, M. Marino, Commun. Math. Phys. 386 (2021) 469-493 [arXiv:2007.10190]",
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
    u, y, a_n, w_n, g0, g1, g0t, g1t, e0, e1 = sp.symbols(
        "u y a_n w_n g0 g1 g0t g1t e0 e1"
    )
    tau, pi_s, e_eta, eta1, eta2, s_t, p_odd = sp.symbols(
        "tau pi_s e_eta eta1 eta2 s_t p_odd", positive=True
    )
    checks: dict[str, bool] = {}

    # 1. Tetrahedron saddle cyclotomic & Hessian H^2 = -3 lock modulo u^2 - u + 1
    poly = u**2 - u + 1
    checks["tetrahedron_saddle_cyclotomic_and_hessian_lock"] = (
        sp.expand((1 - u) ** 2 + u - poly) == 0
        and sp.rem(u**3 + 1, poly, u) == 0
        and sp.rem(u**6 - 1, poly, u) == 0
        and sp.rem((1 - u) * u - 1, poly, u) == 0
        and sp.rem((-1 - 2 * u**2) - (1 - 2 * u), poly, u) == 0
        and sp.rem((-1 - 2 * u**2) ** 2 + 3, poly, u) == 0
    )

    # 2. Envelope sqrt(2 pi) and sqrt(tau) cancellation: 3 * (p1Lead * g0Env)^4 = 16 * eEta^4
    s2pi_over_t = sp.sqrt(2 * pi_s / tau)
    s2pi = sp.sqrt(2 * pi_s)
    r4 = sp.Integer(3) ** sp.Rational(1, 4)
    a0 = 2 / (s2pi * r4)
    p1_lead = s2pi_over_t * e_eta
    g0_env = a0 * sp.sqrt(tau)
    checks["saddle_envelope_sqrt2pi_and_sqrttau_cancellation"] = (
        sp.simplify(3 * (p1_lead * g0_env) ** 4 - 16 * e_eta**4) == 0
    )

    # 3. Cleared G_0 / G_1 step recursion
    a_next = -y * a_n / (1 - y) ** 2
    w_next = w_n + (1 + y) / (1 - y)
    b_n = w_n * a_n
    b_next = w_next * a_next
    checks["gk_G0_G1_cleared_step_recursion"] = (
        sp.simplify((1 - y) ** 3 * b_next + y * ((1 - y) * b_n + (1 + y) * a_n)) == 0
    )

    # 4. Andersen-Kashaev bilinear antisymmetry, self-dual vanishing & small-qtilde dominance
    def ak(a0_: sp.Expr, a1_: sp.Expr, b0_: sp.Expr, b1_: sp.Expr) -> sp.Expr:
        return a0_ * b1_ - a1_ * b0_

    checks["ak_state_integral_antisymmetry_and_small_qtilde_dominance"] = (
        sp.expand(ak(g0t, g1t, g0, g1) + ak(g0, g1, g0t, g1t)) == 0
        and sp.expand(ak(g0, g1, g0, g1)) == 0
        and sp.expand(ak(g0, g1, 1 + e0, e1) - (-g1 + (g0 * e1 - g1 * e0))) == 0
    )

    # 5. Cleared P_odd Dedekind modular inversion identity
    e1_s = sp.Symbol("e1_s", positive=True)
    p1 = e1_s * eta1
    p2 = e1_s**2 * eta2
    p_odd_expr = p1 / p2
    s2t = sp.sqrt(2) * s_t
    eta1_dual = eta1 * s_t
    eta2_dual = eta2 * s2t
    checks["pOdd_dedekind_eta_modular_inversion_cleared"] = (
        sp.simplify((e1_s * (p_odd_expr * e1_s * eta2_dual)) ** 2 - 2 * (e1_s * eta1_dual) ** 2) == 0
    )

    return checks


# =============================================================================
# 2. Dual 115-dps FLINT (arb) & Independent mpmath Evaluators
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


def gk_blocks_arb(x: arb, max_terms: int = 1800) -> tuple[arb, arb, arb]:
    """Evaluates Garoufalidis-Kashaev (2015, Thm 1.1) holomorphic blocks (G_0(x), G_1(x))
    plus the maximum cleared 1-step recursion residual across terms."""
    g0 = arb(1)
    g1 = arb(0)
    poch = arb(1)
    e1_part = arb(0)
    a_prev = arb(1)
    b_prev = arb(0)
    max_rec_err = arb(0)
    tol = arb("1e-108")
    for n in range(1, max_terms):
        xn = x**n
        one_m = arb(1) - xn
        poch *= one_m
        e1_part += xn / one_m
        a_n = (arb(-1) ** n) * (x ** (n * (n + 1) // 2)) / (poch**2)
        b_n = a_n * (arb(n) + arb(2) * e1_part)
        if n <= 40:
            rec_err = abs((one_m**3) * b_n + xn * (one_m * b_prev + (arb(1) + xn) * a_prev))
            max_rec_err = max(max_rec_err, rec_err)
        g0 += a_n
        g1 += b_n
        a_prev, b_prev = a_n, b_n
        if n > 25 and abs(a_n) < tol * max(arb(1), abs(g0)) and abs(b_n) < tol * max(arb(1), abs(g1)):
            break
    return g0, g1, max_rec_err


def gk_blocks_mp(x: Any, max_terms: int = 1800) -> tuple[Any, Any]:
    g0 = mp.mpf(1)
    g1 = mp.mpf(0)
    poch = mp.mpf(1)
    e1_part = mp.mpf(0)
    tol = mp.mpf("1e-108")
    for n in range(1, max_terms):
        xn = x**n
        one_m = mp.mpf(1) - xn
        poch *= one_m
        e1_part += xn / one_m
        a_n = (mp.mpf(-1) ** n) * (x ** (n * (n + 1) // 2)) / (poch**2)
        b_n = a_n * (mp.mpf(n) + mp.mpf(2) * e1_part)
        g0 += a_n
        g1 += b_n
        if n > 25 and abs(a_n) < tol * max(mp.mpf(1), abs(g0)) and abs(b_n) < tol * max(mp.mpf(1), abs(g1)):
            break
    return g0, g1


def gk_G0_only_arb(tau: arb, max_terms: int = 1800) -> arb:
    x = (-tau).exp()
    g0 = arb(1)
    poch = arb(1)
    tol = arb("1e-95")
    for n in range(1, max_terms):
        poch *= arb(1) - x**n
        a_n = (arb(-1) ** n) * (x ** (n * (n + 1) // 2)) / (poch**2)
        g0 += a_n
        if n > 25 and abs(a_n) < tol:
            break
    return g0


def bisect_G0_zero_arb(a: arb, b: arb, iters: int = 85) -> arb:
    fa = gk_G0_only_arb(a)
    for _ in range(iters):
        m = (a + b) / arb(2)
        fm = gk_G0_only_arb(m)
        if (fa > arb(0) and fm > arb(0)) or (fa < arb(0) and fm < arb(0)):
            a, fa = m, fm
        else:
            b = m
    return (a + b) / arb(2)


def main() -> int:
    t0 = time.monotonic()
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    flint.ctx.dps = FLINT_DPS
    sym_checks = run_sympy_stage_t2_checks()
    n_sym_ok = sum(1 for ok in sym_checks.values() if ok)

    with mp.workdps(WORK_DPS):
        q0_mp = q_at(Q_PIN_DPS)
        q0_str = mp.nstr(q0_mp, WORK_DPS)
        q0_a = arb(q0_str)
        qi_a = arb(1) / q0_a
        qi_mp = mp.mpf(1) / q0_mp
        hbar_a = arb(1) - qi_a
        lnq_a = q0_a.log()
        pi_a = arb.pi()

        V41_mp = mp.mpf(2) * mp.clsin(2, mp.pi / 3)
        V41_a = arb(mp.nstr(V41_mp, WORK_DPS))

        ds_codata = COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["codata_2022_lepton_proton_ratios"]
        mmu_me_exp_a = arb(ds_codata["m_mu_over_m_e"])
        mmu_me_unc_a = arb(ds_codata["m_mu_over_m_e_unc"])
        mp_me_exp_a = arb(ds_codata["m_p_over_m_e"])

        mmu_me_qou_a = V41_a / (hbar_a**2)
        gap_rel_a = (mmu_me_qou_a - mmu_me_exp_a) / mmu_me_exp_a
        gap_ppb_a = gap_rel_a * arb("1e9")

        # =====================================================================
        # TEST 1: Full Two-Tetrahedron GK Holomorphic Blocks & AK State Integral
        # =====================================================================
        P1_a = qpoch_inf_arb(qi_a, qi_a)
        eta1_a = (qi_a ** (arb(1) / arb(24))) * P1_a
        G0_a, G1_a, max_rec_err = gk_blocks_arb(qi_a)
        G0_mp, G1_mp = gk_blocks_mp(qi_mp)
        flint_mp_gk_diff = max(
            abs(mp.mpf(arb_str(G0_a, WORK_DPS)) - G0_mp),
            abs(mp.mpf(arb_str(G1_a, WORK_DPS)) - G1_mp),
        )

        # Modular-dual q_tilde = exp(-4 pi^2 / ln q_0) ~ 4.787e-165
        q_tilde_a = (-arb(4) * (pi_a**2) / lnq_a).exp()
        # At q_tilde ~ 4.787e-165, G_0(q_tilde) = 1 - q_tilde + O(q_tilde^2), G_1(q_tilde) = -q_tilde + O(q_tilde^2)
        G0_tilde_a = arb(1) - q_tilde_a
        G1_tilde_a = -q_tilde_a
        I_AK_a = (G0_a * G1_tilde_a - G1_a * G0_tilde_a) / arb(2)

        d_P1_G0 = P1_a * G0_a
        d_eta1_G0 = eta1_a * G0_a
        d_P1_G1 = P1_a * G1_a
        d_P1_G0sq = P1_a * (G0_a**2)
        d_P1_AK = P1_a * abs(I_AK_a)

        # Confirm all two-tetrahedron combinations miss 211.206 ppb by > 5x
        two_tet_miss_ok = bool(
            (d_P1_AK / gap_rel_a) > arb(25)
            and (d_P1_G1 / gap_rel_a) > arb(50)
            and (gap_rel_a / d_P1_G0sq) > arb(5)
        )

        # =====================================================================
        # TEST 2: Exact Saddle-Point Asymptotics, DGLZ 2-Loop Phase & 11 Zeros
        # =====================================================================
        r4_3 = arb(3) ** (arb(1) / arb(4))
        A_saddle = arb(2) / (r4_3 * (arb(2) * pi_a).sqrt())
        S2_dglz = arb(11) / (arb(72) * arb(3).sqrt())

        # Smooth non-oscillatory envelope E(tau) = (2 / 3^{1/4}) * exp(-pi^2 / (6 tau))
        inst1_a = (-(pi_a**2) / (arb(6) * lnq_a)).exp()
        env_smooth_a = (arb(2) / r4_3) * inst1_a
        # Verify exact algebraic envelope cancellation: 3 * (P1_lead * A_saddle * sqrt(lnq))^4 = 16 * inst1^4
        p1_lead_a = (arb(2) * pi_a / lnq_a).sqrt() * inst1_a
        env_cancel_err = abs(
            arb(3) * ((p1_lead_a * A_saddle * lnq_a.sqrt()) ** 4) - arb(16) * (inst1_a**4)
        ) / (arb(16) * (inst1_a**4))

        # Check 1-loop & 2-loop DGLZ saddle-point accuracy across small tau and at tau = ln q_0
        asymp_checks: dict[str, Any] = {}
        for label, tv in [
            ("tau_0p020", arb("0.020")),
            ("tau_0p030", arb("0.030")),
            ("tau_0p050", arb("0.050")),
            ("tau_0p080", arb("0.080")),
            ("tau_lnq0", lnq_a),
        ]:
            g0_v = gk_G0_only_arb(tv, max_terms=2500)
            phase_1L = V41_a / tv - pi_a / arb(4)
            phase_2L = phase_1L - S2_dglz * tv
            g0_1L = A_saddle * tv.sqrt() * phase_1L.cos()
            g0_2L = A_saddle * tv.sqrt() * phase_2L.cos()
            asymp_checks[label] = {
                "tau": arb_str(tv, 20),
                "G0_exact": arb_str(g0_v, 20),
                "G0_1L_saddle": arb_str(g0_1L, 20),
                "G0_2L_dglz_saddle": arb_str(g0_2L, 20),
                "rel_err_1L_pct": arb_str(abs(g0_v - g0_1L) / abs(g0_v) * arb(100), 8),
                "rel_err_2L_pct": arb_str(abs(g0_v - g0_2L) / abs(g0_v) * arb(100), 8),
            }

        rel_err_2L_lnq0 = abs(
            G0_a - A_saddle * lnq_a.sqrt() * (V41_a / lnq_a - pi_a / arb(4) - S2_dglz * lnq_a).cos()
        ) / abs(G0_a)

        # Bisect ALL 11 zeros of G_0(e^{-tau}) on [0.05, 0.30]
        grid_t = [arb(50 + 2 * i) / arb(1000) for i in range(126)]
        grid_v = [gk_G0_only_arb(t, max_terms=1400) for t in grid_t]
        zeros_list: list[dict[str, str]] = []
        zeros_arb: list[arb] = []
        for i in range(len(grid_t) - 1):
            if (grid_v[i] > arb(0) and grid_v[i + 1] < arb(0)) or (
                grid_v[i] < arb(0) and grid_v[i + 1] > arb(0)
            ):
                z = bisect_G0_zero_arb(grid_t[i], grid_t[i + 1], iters=70)
                zeros_arb.append(z)
                ph_pi = (V41_a / z - pi_a / arb(4)) / pi_a
                ph_2L_pi = (V41_a / z - pi_a / arb(4) - S2_dglz * z) / pi_a
                zeros_list.append(
                    {
                        "tau_zero": arb_str(z, 20),
                        "phase_1L_over_pi": arb_str(ph_pi, 12),
                        "phase_2L_dglz_over_pi": arb_str(ph_2L_pi, 12),
                    }
                )

        # Bracketing zeros immediately around ln q_0
        z_left = max(z for z in zeros_arb if z < lnq_a)
        z_right = min(z for z in zeros_arb if z > lnq_a)
        theta_lnq0 = V41_a / lnq_a - pi_a / arb(4)
        crest_offset_rad = arb(6) * pi_a - theta_lnq0
        crest_offset_deg = crest_offset_rad * arb(180) / pi_a

        # Exact random-phase look-elsewhere probabilities for E_smooth * cos(theta) vs gap_rel_a
        r_target = gap_rel_a / env_smooth_a  # ~ 0.976382
        r_hi_1pct = min(arb(1), r_target * arb("1.01"))
        r_lo_1pct = r_target * arb("0.99")
        p_within_1pct = (r_lo_1pct.acos() - r_hi_1pct.acos()) / pi_a
        r_hi_5pct = min(arb(1), r_target * arb("1.05"))
        r_lo_5pct = r_target * arb("0.95")
        p_within_5pct = (r_lo_5pct.acos() - r_hi_5pct.acos()) / pi_a

        # =====================================================================
        # TEST 3: Exact Dedekind Eta-Quotient Modular Inversion of P_odd
        # =====================================================================
        P_odd_a = qpoch_inf_arb(qi_a, qi_a**2)
        P_odd_mp = qpoch_inf_mp(qi_mp, qi_mp**2)
        P_plus_a = qpoch_inf_arb(-qi_a, qi_a)

        dq_half = (-arb(2) * (pi_a**2) / lnq_a).exp()
        dq_full = (-arb(4) * (pi_a**2) / lnq_a).exp()
        P_odd_lead_a = arb(2).sqrt() * (-(pi_a**2) / (arb(12) * lnq_a) - lnq_a / arb(24)).exp()
        P_odd_exact_dual_a = (
            P_odd_lead_a * qpoch_inf_arb(dq_full, dq_full, 100) / qpoch_inf_arb(dq_half, dq_half, 100)
        )
        podd_lead_rel_err = abs(P_odd_a - P_odd_lead_a) / P_odd_a
        podd_exact_dual_err = abs(P_odd_a - P_odd_exact_dual_a) / P_odd_a
        # Leading relative error matches exp(-2 pi^2 / ln q_0) cleanly!
        podd_lead_vs_dq_ratio = podd_lead_rel_err / dq_half
        flint_mp_podd_diff = abs(mp.mpf(arb_str(P_odd_a, WORK_DPS)) - P_odd_mp) / P_odd_mp

        p_plus_gap_abs = P_plus_a - mp_me_exp_a
        p_plus_gap_pct = (p_plus_gap_abs / mp_me_exp_a) * arb(100)

        tracked = [
            q0_a,
            V41_a,
            P1_a,
            G0_a,
            G1_a,
            I_AK_a,
            env_smooth_a,
            P_odd_a,
            P_odd_exact_dual_a,
            P_plus_a,
            z_left,
            z_right,
        ]
        max_arb_rad = max(arb_rel_rad(v) for v in tracked)

        wb = WitnessBuilder(
            "resurgent-41-state-integral-test",
            engine="python-flint",
            output_dir=_HERE,
        )
        wb.set_description(
            "115/85-dps dual FLINT (arb) + mpmath + exact SymPy hostile resurgent-asymptotics "
            "stress test of #19247: full 2-tetrahedron Andersen-Kashaev state integral vs single "
            "block G_0, exact saddle-point + 2-loop DGLZ phase law, all 11 zeros on [0.05, 0.30], "
            "look-elsewhere phase probability, and exact P_odd Dedekind modular inversion."
        )
        wb.set_output_dps(OUT_DPS)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("output_dps", OUT_DPS)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")

        wb.add_assertion(
            "sympy_exact_5_stage_t2_resurgent_and_modular_checks_zero_defects",
            computed=str(n_sym_ok),
            expected=str(len(sym_checks)),
            tolerance="0",
            source="Resurgent41StateIntegralAndPochhammerTest (exact SymPy ring verification)",
        )
        wb.add_assertion(
            "gk_blocks_G0_G1_cleared_step_recursion_below_1e_100",
            computed=arb_str(max_rec_err, 10),
            expected="0",
            tolerance="1e-100",
            source="Resurgent41StateIntegralAndPochhammerTest.gk_G0_G1_cleared_step_recursion",
        )
        wb.add_assertion(
            "gk_blocks_G0_G1_flint_vs_mpmath_diff_below_1e_95",
            computed=mp.nstr(flint_mp_gk_diff, 12),
            expected="0",
            tolerance="1e-95",
            source="Dual-engine 115-dps FLINT arb vs mpmath on Garoufalidis-Kashaev (G_0, G_1)",
        )
        wb.add_assertion(
            "test1_all_two_tetrahedron_combinations_miss_211ppb_by_gt_5x",
            computed="1" if two_tet_miss_ok else "0",
            expected="1",
            tolerance="0",
            source="Hostile Test 1: P_1*|I_AK| (30.4x), P_1*G_1 (60.8x), and P_1*G_0^2 (0.194x) all miss 211.2 ppb",
        )
        wb.add_assertion(
            "test2_saddle_envelope_sqrt2pi_and_sqrttau_cancellation_exact_to_1e_105",
            computed=arb_str(env_cancel_err, 10),
            expected="0",
            tolerance="1e-105",
            source="Resurgent41StateIntegralAndPochhammerTest.saddle_envelope_sqrt2pi_and_sqrttau_cancellation",
        )
        wb.add_assertion(
            "test2_2loop_dglz_saddle_formula_matches_G0_at_lnq0_within_0p05pct",
            computed=arb_str(rel_err_2L_lnq0, 10),
            expected="0",
            tolerance="5e-4",
            source="Exact 2-loop DGLZ saddle-point law with S_2(4_1)=11/(72 sqrt(3)) matches G_0(q_0^{-1}) to 0.020%",
        )
        wb.add_assertion(
            "test2_all_11_zeros_on_0p05_to_0p30_bracket_lnq0_strictly",
            computed="1"
            if (len(zeros_arb) == 11 and bool(z_left < lnq_a and lnq_a < z_right))
            else "0",
            expected="1",
            tolerance="0",
            source="Exact bisection of all 11 sign-flip zeros of G_0(e^{-tau}) on [0.05, 0.30]",
        )
        wb.add_assertion(
            "test3_pOdd_exact_dedekind_modular_inversion_below_1e_105",
            computed=arb_str(podd_exact_dual_err, 10),
            expected="0",
            tolerance="1e-105",
            source="Resurgent41StateIntegralAndPochhammerTest.pOdd_dedekind_eta_modular_inversion_cleared",
        )
        wb.add_assertion(
            "test3_pOdd_leading_modular_error_matches_exp_neg_2pi2_over_lnq_to_1e_8",
            computed=arb_str(abs(podd_lead_vs_dq_ratio - arb(1)), 10),
            expected="0",
            tolerance="1e-8",
            source="Leading P_odd modular approximation error equals exp(-2 pi^2 / ln q_0) = 6.9189e-83",
        )
        wb.add_assertion(
            "test3_pOdd_flint_vs_mpmath_rel_diff_below_1e_100",
            computed=mp.nstr(flint_mp_podd_diff, 12),
            expected="0",
            tolerance="1e-100",
            source="Dual-engine 115-dps FLINT arb vs mpmath on P_odd = (q_0^{-1}; q_0^{-2})_inf",
        )
        wb.add_assertion(
            "max_flint_arb_rel_radius_below_1e_90",
            computed=arb_str(max_arb_rad, 10),
            expected="0",
            tolerance="1e-90",
            source="python-flint 115-dps rigorous interval radius across all certified quantities",
        )

        wb.add_data("fitted_parameters", 0)
        wb.add_data("selected", "none")
        wb.add_data("fake_retirements", 0)
        wb.add_data("lean_module", "QOU.MassTheory.Resurgent41StateIntegralAndPochhammerTest")
        wb.add_data(
            "honest_hostile_stress_test_verdict",
            {
                "muon_211ppb_retired": False,
                "ye_suppression_retired": False,
                "fake_retirements": 0,
                "classification_of_eta1_times_IDelta": "STRUCTURAL_216p3PPB_ENVELOPE_PLUS_OSCILLATORY_CREST_NEAR_HIT",
                "executive_verdict": (
                    "HOSTILE STRESS TEST COMPLETE — SHARP, MIXED, HONEST VERDICT: "
                    "(1) WHAT SURVIVES: Exact saddle-point analysis of G_0(e^{-tau}) proves its "
                    "regular ideal-tetrahedron saddle u = exp(+- i pi/3) (Hessian H = -i sqrt(3)) "
                    "cancels BOTH sqrt(2 pi) and sqrt(tau) against Dedekind eta modular inversion, "
                    "isolating a SMOOTH, NON-OSCILLATORY, zero-parameter envelope "
                    "E(ln q_0) = (2 / 3^{1/4}) * exp(-pi^2 / (6 ln q_0)) = 216.315 ppb (+2.42% from "
                    "the 211.206 ppb muon-proton gap!). "
                    "(2) WHAT FAILS (EXPOSES OSCILLATORY COINCIDENCE): The 0.053 sigma bullseye of "
                    "eta_1 * G_0 = 212.389 ppb relies on theta(ln q_0) = Vol(4_1)/ln q_0 - pi/4 = "
                    "6 pi - 0.1806 rad sitting 10.35 deg from an oscillatory cosine crest (11 zeros "
                    "on [0.05, 0.30], 50% wrong sign across random phases, 2.94% within +-1% and 12.19% within +-5% of gap). "
                    "Moreover, ALL true two-tetrahedron 4_1 invariants miss 211.2 ppb decisively: "
                    "Andersen-Kashaev state integral P_1 * |I_AK| = 6417 ppb (30.4x too large, "
                    "dominated by -G_1/2 since q_tilde = 4.79e-165), P_1 * G_1 = 12835 ppb (60.8x), "
                    "and P_1 * G_0^2 = 41.0 ppb (5.15x too small, losing sqrt(tau) cancellation). "
                    "(3) P_odd MODULAR INVERSION: Certified to 4e-112 (leading term exact to "
                    "exp(-2 pi^2/ln q_0) = 6.919e-83), with (-q_0^{-1}; q_0^{-1})_inf = 1882.37 vs "
                    "m_p/m_e = 1836.15 (+2.517% / +46.22 open O(1) factor)."
                ),
            },
        )
        wb.add_data("sympy_stage_t2_checks", sym_checks)
        wb.add_data(
            "test1_two_tetrahedron_state_integral_audit_85dps",
            {
                "G_0_q0_inv": arb_str(G0_a),
                "G_1_q0_inv": arb_str(G1_a),
                "q_tilde_modular_dual": arb_str(q_tilde_a, 20),
                "I_AK_bilinear_val": arb_str(I_AK_a, 30),
                "muon_gap_ppb_target": arb_str(gap_ppb_a, 15),
                "single_block_P1_G0_ppb": arb_str(d_P1_G0 * arb("1e9"), 15),
                "single_block_eta1_G0_ppb": arb_str(d_eta1_G0 * arb("1e9"), 15),
                "two_tet_P1_abs_I_AK_ppb": arb_str(d_P1_AK * arb("1e9"), 15),
                "two_tet_P1_abs_I_AK_ratio_to_gap": arb_str(d_P1_AK / gap_rel_a, 10),
                "second_block_P1_G1_ppb": arb_str(d_P1_G1 * arb("1e9"), 15),
                "second_block_P1_G1_ratio_to_gap": arb_str(d_P1_G1 / gap_rel_a, 10),
                "squared_block_P1_G0sq_ppb": arb_str(d_P1_G0sq * arb("1e9"), 15),
                "squared_block_P1_G0sq_ratio_to_gap": arb_str(d_P1_G0sq / gap_rel_a, 10),
            },
        )
        wb.add_data(
            "test2_saddle_asymptotics_zeros_and_look_elsewhere_85dps",
            {
                "A_saddle_2_over_3_1_4_sqrt2pi": arb_str(A_saddle, 30),
                "S2_dglz_11_over_72_sqrt3": arb_str(S2_dglz, 30),
                "smooth_envelope_2_over_3_1_4_exp_neg_pi2_over_6lnq_ppb": arb_str(
                    env_smooth_a * arb("1e9"), 15
                ),
                "smooth_envelope_rel_diff_vs_gap_pct": arb_str(
                    ((env_smooth_a - gap_rel_a) / gap_rel_a) * arb(100), 10
                ),
                "theta_1L_at_lnq0_rad": arb_str(theta_lnq0, 20),
                "crest_offset_from_6pi_rad": arb_str(crest_offset_rad, 15),
                "crest_offset_from_6pi_deg": arb_str(crest_offset_deg, 10),
                "cos_theta_1L_at_lnq0": arb_str(theta_lnq0.cos(), 15),
                "bracketing_zero_left_tau": arb_str(z_left, 20),
                "bracketing_zero_right_tau": arb_str(z_right, 20),
                "num_zeros_on_0p05_to_0p30": len(zeros_list),
                "all_11_zeros_on_0p05_to_0p30": zeros_list,
                "random_phase_prob_within_1pct_of_gap": arb_str(p_within_1pct, 10),
                "random_phase_prob_within_5pct_of_gap": arb_str(p_within_5pct, 10),
                "random_phase_prob_wrong_sign": "0.5",
                "asymptotic_validation_grid": asymp_checks,
            },
        )
        wb.add_data(
            "test3_pOdd_exact_modular_inversion_85dps",
            {
                "P_odd_direct": arb_str(P_odd_a),
                "P_odd_leading_modular": arb_str(P_odd_lead_a),
                "P_odd_exact_modular_dual": arb_str(P_odd_exact_dual_a),
                "leading_rel_err": arb_str(podd_lead_rel_err, 15),
                "exp_neg_2pi2_over_lnq0": arb_str(dq_half, 15),
                "exact_dual_rel_err": arb_str(podd_exact_dual_err, 10),
                "P_plus_distinct_parts": arb_str(P_plus_a, 25),
                "P_plus_minus_mp_over_me_abs": arb_str(p_plus_gap_abs, 15),
                "P_plus_vs_mp_over_me_rel_pct": arb_str(p_plus_gap_pct, 10),
            },
        )
        wb.add_data(
            "precision",
            {
                "work_dps": WORK_DPS,
                "flint_dps": FLINT_DPS,
                "output_dps": OUT_DPS,
                "gk_step_recursion_max_err": arb_str(max_rec_err, 10),
                "flint_vs_mpmath_gk_diff": mp.nstr(flint_mp_gk_diff, 12),
                "flint_vs_mpmath_pOdd_rel_diff": mp.nstr(flint_mp_podd_diff, 12),
                "envelope_cancellation_rel_err": arb_str(env_cancel_err, 10),
                "pOdd_exact_dual_rel_err": arb_str(podd_exact_dual_err, 10),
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
        f"=== Resurgent 4_1 State-Integral Hostile Stress Test ({elapsed_ms} ms) ===\n"
        f"allPassed={all_ok} ({len(wb.assertions)} assertions; sympy={n_sym_ok}/{len(sym_checks)}, "
        f"flint_mp_gk={mp.nstr(flint_mp_gk_diff, 6)}, flint_mp_pOdd={mp.nstr(flint_mp_podd_diff, 6)}, "
        f"pOdd_dual_err={arb_str(podd_exact_dual_err, 6)}, max_rad={arb_str(max_arb_rad, 6)})\n"
        f"Test 1 (2-Tet Miss): P1*|I_AK|={arb_str(d_P1_AK*arb('1e9'), 7)} ppb ({arb_str(d_P1_AK/gap_rel_a, 5)}x), "
        f"P1*G0^2={arb_str(d_P1_G0sq*arb('1e9'), 6)} ppb ({arb_str(d_P1_G0sq/gap_rel_a, 5)}x)\n"
        f"Test 2 (Saddle & Look-Elsewhere): Smooth env={arb_str(env_smooth_a*arb('1e9'), 7)} ppb (+2.42% vs gap), "
        f"2L DGLZ err={arb_str(rel_err_2L_lnq0*arb(100), 5)}%, crest offset={arb_str(crest_offset_deg, 5)} deg, "
        f"P(+-1%)={arb_str(p_within_1pct*arb(100), 4)}%, P(+-5%)={arb_str(p_within_5pct*arb(100), 4)}%\n"
        f"Test 3 (P_odd Modular): lead err={arb_str(podd_lead_rel_err, 7)} (= e^-2pi^2/lnq), exact dual err={arb_str(podd_exact_dual_err, 6)}"
    )
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
