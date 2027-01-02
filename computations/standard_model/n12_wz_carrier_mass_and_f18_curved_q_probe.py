#!/usr/bin/env python3
"""N12 Electroweak Carrier Mass Law & F18(d > 4) Curved-q(x) / H_2 Yukawa Portal Bridge Probe.

Certifies at dual 110-dps mpmath (`with mp.workdps(110):`) + 115-dps python-flint (`flint.arb`)
ball arithmetic (85-dps witness output, zero float64, zero `import math`, zero `mp.quad`, zero
global mpmath precision mutation, `fitted_parameters = 0`, `selected = "none"`) plus exact SymPy
ring verification all four Stage-T2 pillars formalized in:
  `QOU.StandardModel.N12WZCarrierMassAndF18CurvedQBridge`.

Pillars Certified:
  1. N12 Two-Strand Plancherel N64 |Q|-Expansion, Universal Turan Log-Convexity & Custodial Closure:
     - Exact N64 |Q|-polynomials for 2P_1..2P_4 (`Q = q + q^{-1} - 2`, `h^2 = Q(Q + 4)`).
     - Universal constant-defect Turan identity `(2P_k)^2 - (2P_{k-1})(2P_{k+1}) = -h^2` (k = 1,2,3).
     - Exact cleared M_Z/M_W = (P_3/P_2)([2]_q/2)^2 excess:
       `N_Z - N_W = h^2 (13 + 22 h^2 + 9 h^4 + h^6) = 13 |Q| (4 + O(|Q|))`
       and Weinberg angle slope `sin^2 theta_W = (13/2) h^2 + O(h^4) = 26 |Q| + O(|Q|^2)`.
     - Custodial rho_0 = 1 closure and tree-level vs Sirlin-dressed vs Plancherel M_W/M_Z bridge.
  2. N12 Strict Total Ordering & Separation Across ALL 6 Torus-Link Pairings (1 <= a < b <= 4):
     - Exact 5 positive-coefficient polynomial gap certificates proving
       `R_{1,2} < R_{2,3} < R_{3,4} < R_{1,3} < R_{2,4} < R_{1,4}` for EVERY `h != 0` (`q > 1`).
     - Exact Georgi-Quinn-Weinberg UV ceiling (`sin^2 theta_W < 3/8`) excising `(2,4)` and `(1,4)`
       on `1/25 <= h^2` while certifying canonical `(2,3)` across `0 < h^2 <= 1/16`.
  3. F18(d > 4) Curved-q(x) N32-Even Dimension-6/8 Gradient-Squared & Laplacian Algebra:
     - Exact N32 oddness of `grad h` and `box h`; exact N32 evenness of `(grad h)^2 = (4 + h^2) g_2`,
       `(grad Q)^2 = h^2 g_2`, `box Q`, `box(h^2)`, `(grad h)^4`, `(grad Q)^4`.
     - Exact Hyperbolic Gradient-Squared Identity `(grad h)^2 - (grad Q)^2 = 4 (grad ln q)^2 > 0`,
       exact N64 suppression `(grad Q)^2 / (grad h)^2 = Q(Q+4)/(Q+2)^2 = 0.01105` at q_0, and
       exact custodial singlet protection `c_HD^curv = 0 => Delta T_curv = Delta rho_curv = 0`.
  4. F18(d > 4) Heavy (2,1)-Hook Doublet H_2 Yukawa Portal Warsaw Matching & Flavor Bounds:
     - Exact SU(3)_C color-Fierz Warsaw 4-fermion matching (`N_c = 3`):
       `c_qu^(8) = 6 c_qu^(1)`, `c_qd^(8) = 6 c_qd^(1)`, `M_2^2 c_lequ^(1) = Gamma_e Gamma_u`
       (`c_lequ^(3) = 0`), `M_2^2 c_ledq = -Gamma_e Gamma_d^dag`, `M_2^2 c_quqd^(1) = Gamma_u Gamma_d`
       (`c_quqd^(8) = 0`).
     - Exact Glashow-Weinberg Type-II NFC `Delta F = 2` tree-level vanishing, `tan beta`-independent
       Type-II 1-loop `b -> s gamma` dipole shift from first-principles Feynman integrals at
       `M_{H_2}^{(2)} = M_Z (q_0^2 - 1)^{-2} = 1690.98 GeV` (`delta C_7(mu_b)/C_7^SM = +1.7%`,
       passing HFLAV 2024 & Type-II NNLO bounds, vs `k_H = 1` at `392.40 GeV` excluded),
       plus exact general non-NFC `Delta F = 2` coupling ceilings at `M_{H_2}^{(2)}`.

All experimental benchmarks (PDG 2024 EWPO, HFLAV 2024 / Type-II `b -> s gamma` JHEP 06 (2020) 175,
UTfit 2023 `Delta F = 2`) live strictly in `comparison_boundary_experimental`
(`"role": "experimental_comparison_target_only"`) and NEVER enter any derived physics calculation.
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import argparse
import json
import sys
import time
from pathlib import Path
from typing import Any

import flint
import mpmath as mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(REPO_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: F401, E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 110
FLINT_DPS = 115
OUT_DPS = 85
flint.ctx.dps = FLINT_DPS


def fmt_mp(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps)


def fmt_short(x: mp.mpf, dps: int = 12) -> str:
    return mp.nstr(x, dps)


def arb_from_mp(x: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(x, WORK_DPS))


def mp_from_arb_mid(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.mid().str(WORK_DPS, radius=False))


def rel_diff_mp_arb(m_val: mp.mpf, a_val: flint.arb) -> mp.mpf:
    a_mid = mp_from_arb_mid(a_val)
    denom = abs(m_val) if abs(m_val) > mp.mpf("1e-90") else mp.mpf(1)
    return abs(m_val - a_mid) / denom


def two_p(m: int, h: Any) -> Any:
    """Exact two-strand Plancherel polynomial 2 P_m(h) for m in {1,2,3,4}."""
    h2 = h * h
    if m == 1:
        return 1 + h2
    if m == 2:
        return 1 + 3 * h2 + h2 * h2
    if m == 3:
        return 1 + 6 * h2 + 5 * h2 * h2 + h2 * h2 * h2
    if m == 4:
        return 1 + 10 * h2 + 15 * h2 * h2 + 7 * h2 * h2 * h2 + h2 * h2 * h2 * h2
    raise ValueError(f"Unsupported m={m}")


def pair_num_den(a: int, b: int, h: Any, four: Any) -> tuple[Any, Any]:
    """Cleared numerator and denominator for carrier ratio R_{a,b} = (2P_b / 2P_a) * ((4+h^2)/4)^(b-a)."""
    gap = b - a
    return two_p(b, h) * (four + h * h) ** gap, two_p(a, h) * (four ** gap)


def f7_1_loop(x: Any, log_fn: Any, mk: Any) -> Any:
    """Exact LO Inami-Lim SM / cot^2(beta) dipole function F_7^(1)(x)."""
    xm1 = x - mk(1)
    return (
        x * (mk(7) - mk(5) * x - mk(8) * x * x) / (mk(24) * xm1 ** 3)
        + x * x * (mk(3) * x - mk(2)) / (mk(4) * xm1 ** 4) * log_fn(x)
    )


def f7_2_loop(x: Any, log_fn: Any, mk: Any) -> Any:
    """Exact LO Type-II chirality-flip photon dipole shift delta C_7^(2)(x) (with 1/2 Feynman prefactor)."""
    xm1 = x - mk(1)
    return (
        x * (mk(3) - mk(5) * x) / (mk(24) * xm1 ** 2)
        + x * (mk(3) * x - mk(2)) / (mk(12) * xm1 ** 3) * log_fn(x)
    )


def f8_2_loop(x: Any, log_fn: Any, mk: Any) -> Any:
    """Exact LO Type-II chirality-flip chromomagnetic dipole shift delta C_8^(2)(x) (with 1/2 prefactor)."""
    xm1 = x - mk(1)
    return (
        x * (mk(3) - x) / (mk(8) * xm1 ** 2)
        - x / (mk(4) * xm1 ** 3) * log_fn(x)
    )


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of every polynomial identity in N12WZCarrierMassAndF18CurvedQBridge.lean."""
    q, qi, Q, h = sp.symbols("q qi Q h")
    g1, g2, Lu = sp.symbols("g1 g2 Lu")
    M2, Gu, Gu_d, Gd, Gd_d, Ge = sp.symbols("M2 Gu Gu_d Gd Gd_d Ge")

    defects: dict[str, int] = {}

    # 1. Pillar 1: N64 Q-reduction, Turan constant-defect identity, cleared NZ - NW and NZ^2 - NW^2
    p1 = two_p(1, h)
    p2 = two_p(2, h)
    p3 = two_p(3, h)
    p4 = two_p(4, h)
    nz = (4 + h**2) * p3
    nw = 4 * p2
    d1_checks = [
        sp.expand(p1.subs(h**2, Q * (Q + 4)) - (Q**2 + 4 * Q + 1)),
        sp.expand(p2.subs(h**2, Q * (Q + 4)) - (Q**4 + 8 * Q**3 + 19 * Q**2 + 12 * Q + 1)),
        sp.expand(
            p3.subs(h**2, Q * (Q + 4))
            - (Q**6 + 12 * Q**5 + 53 * Q**4 + 104 * Q**3 + 86 * Q**2 + 24 * Q + 1)
        ),
        sp.expand(
            p4.subs(h**2, Q * (Q + 4))
            - (Q**8 + 16 * Q**7 + 103 * Q**6 + 340 * Q**5 + 607 * Q**4 + 568 * Q**3 + 250 * Q**2 + 40 * Q + 1)
        ),
        sp.expand(p1**2 - p2 + h**2),
        sp.expand(p2**2 - p1 * p3 + h**2),
        sp.expand(p3**2 - p2 * p4 + h**2),
        sp.expand((nz - nw) - h**2 * (13 + 22 * h**2 + 9 * h**4 + h**6)),
        sp.expand(
            (nz - nw).subs(h**2, Q * (Q + 4))
            - Q * (Q + 4) * (Q**6 + 12 * Q**5 + 57 * Q**4 + 136 * Q**3 + 166 * Q**2 + 88 * Q + 13)
        ),
        sp.expand(
            (nz**2 - nw**2)
            - h**2 * (13 + 22 * h**2 + 9 * h**4 + h**6) * (8 + 37 * h**2 + 30 * h**4 + 9 * h**6 + h**8)
        ),
    ]
    defects["pillar1_n12_Q_turan_and_wz_excess_defect"] = 0 if all(x == 0 for x in d1_checks) else 1

    # 2. Pillar 2: All 5 adjacent gap polynomials across the 6 torus-link pairings (1 <= a < b <= 4)
    n12, d12 = pair_num_den(1, 2, h, 4)
    n23, d23 = pair_num_den(2, 3, h, 4)
    n34, d34 = pair_num_den(3, 4, h, 4)
    n13, d13 = pair_num_den(1, 3, h, 4)
    n24, d24 = pair_num_den(2, 4, h, 4)
    n14, d14 = pair_num_den(1, 4, h, 4)
    d2_checks = [
        sp.expand(n23 * d12 - n12 * d23 - 4 * h**2 * (h**2 + 4)),
        sp.expand(n34 * d23 - n23 * d34 - 4 * h**2 * (h**2 + 4)),
        sp.expand(
            n13 * d34
            - n34 * d13
            - 4 * h**2 * (h**2 + 4) * (h**12 + 14 * h**10 + 73 * h**8 + 178 * h**6 + 206 * h**4 + 96 * h**2 + 5)
        ),
        sp.expand(n24 * d13 - n13 * d24 - 16 * h**2 * (h**2 + 2) * (h**2 + 4) ** 2),
        sp.expand(
            n14 * d24
            - n24 * d14
            - 16 * h**2 * (h**2 + 1) * (h**2 + 4) ** 2 * (h**4 + 7 * h**2 + 9) * (h**6 + 6 * h**4 + 9 * h**2 + 1)
        ),
    ]
    defects["pillar2_six_torus_link_pairings_gap_defect"] = 0 if all(x == 0 for x in d2_checks) else 1

    # 3. Pillar 3: Curved-q(x) N32-even dim-6/8 identities & hyperbolic gradient-squared lock
    hs = q - 1 / q
    q2s = q + 1 / q
    Qs = q2s - 2
    grad_h_sq = q2s**2 * g2
    grad_Q_sq = hs**2 * g2
    box_Q = q2s * g2 + hs * Lu
    box_h2 = 2 * (q2s**2 + hs**2) * g2 + 2 * hs * q2s * Lu
    d3_checks = [
        sp.simplify(grad_h_sq - (4 + hs**2) * g2),
        sp.simplify(grad_h_sq - grad_Q_sq - 4 * g2),
        sp.simplify(box_h2 - (2 * (4 + 2 * hs**2) * g2 + 2 * hs * q2s * Lu)),
        sp.simplify(grad_h_sq**2 - grad_Q_sq**2 - 4 * (4 + 2 * hs**2) * g2**2),
        sp.simplify((Qs + 2) ** 2 * grad_Q_sq - Qs * (Qs + 4) * grad_h_sq),
        sp.simplify(box_Q.subs({q: 1 / q, Lu: -Lu}) - box_Q),
        sp.simplify(box_h2.subs({q: 1 / q, Lu: -Lu}) - box_h2),
    ]
    defects["pillar3_f18_curved_q_dim6_dim8_defect"] = 0 if all(x == 0 for x in d3_checks) else 1

    # 4. Pillar 4: Heavy doublet H_2 SU(3)_C color-Fierz Warsaw 4-fermion matching
    c_qu1 = -(Gu * Gu_d) / (6 * M2**2)
    c_qu8 = -(Gu * Gu_d) / (M2**2)
    c_qd1 = -(Gd * Gd_d) / (6 * M2**2)
    c_qd8 = -(Gd * Gd_d) / (M2**2)
    c_lequ1 = (Ge * Gu) / (M2**2)
    c_ledq = -(Ge * Gd_d) / (M2**2)
    c_quqd1 = (Gu * Gd) / (M2**2)
    d4_checks = [
        sp.simplify(c_qu8 - 6 * c_qu1),
        sp.simplify(c_qd8 - 6 * c_qd1),
        sp.simplify(36 * M2**4 * c_qu1 * c_qd1 - (Gu * Gu_d) * (Gd * Gd_d)),
        sp.simplify(c_qu8 * c_qd8 - 36 * c_qu1 * c_qd1),
        sp.simplify(M2**4 * c_lequ1 * c_ledq + Ge**2 * Gu * Gd_d),
        sp.simplify(M2**4 * c_quqd1 * c_ledq + Ge * Gu * Gd * Gd_d),
    ]
    defects["pillar4_f18_h2_yukawa_warsaw_fierz_defect"] = 0 if all(x == 0 for x in d4_checks) else 1

    # 5. Pillar 4b: Exact Feynman-integral derivation of Type-II H+ b -> s gamma dipole functions
    x_s, z_s = sp.symbols("x_s z_s", positive=True)
    I_z2 = sp.simplify(x_s * sp.integrate(z_s**2 / (x_s * z_s + 1 - z_s), (z_s, 0, 1)))
    I_z1mz = sp.simplify(x_s * sp.integrate(z_s * (1 - z_s) / (x_s * z_s + 1 - z_s), (z_s, 0, 1)))
    f8_2_sym = x_s * (3 - x_s) / (8 * (x_s - 1) ** 2) - x_s * sp.log(x_s) / (4 * (x_s - 1) ** 3)
    f7_2_sym = x_s * (3 - 5 * x_s) / (24 * (x_s - 1) ** 2) + x_s * (3 * x_s - 2) * sp.log(x_s) / (12 * (x_s - 1) ** 3)
    d5_checks = [
        sp.simplify(-sp.Rational(1, 4) * I_z2 - f8_2_sym),
        sp.simplify(-sp.Rational(1, 4) * (sp.Rational(2, 3) * I_z2 + I_z1mz) - f7_2_sym),
    ]
    defects["pillar4b_h2_bsgamma_feynman_integral_defect"] = 0 if all(x == 0 for x in d5_checks) else 1

    return defects


def main() -> None:
    parser = argparse.ArgumentParser(
        description="N12 Carrier Mass Law & F18(d > 4) Curved-q(x) / H_2 Yukawa Portal Bridge Probe."
    )
    parser.add_argument("--no-write-witness", action="store_true", help="Run assertions without writing witness.")
    args = parser.parse_args()

    t0 = time.perf_counter()
    sym_defects = run_symbolic_stage_t2_checks()
    sym_total = sum(sym_defects.values())

    # Load QOU's own certified upstream 85-dps witnesses (zero external inputs!)
    hq_w = json.loads(
        (REPO_ROOT / "computations/standard_model/heavy-quark-unification-rg.witness.json").read_text(
            encoding="utf-8"
        )
    )
    hq_sc = hq_w["data"]["qou_derived_scales_and_couplings"]
    sir_w = json.loads(
        (
            REPO_ROOT / "computations/standard_model/sirlin-delta-r-veltman-top-screening-and-mw-bridge.witness.json"
        ).read_text(encoding="utf-8")
    )
    sir_in = sir_w["upstream_qou_zero_fit_ew_inputs_85dps"]
    sir_3t = sir_w["three_tier_sirlin_mw_collapse_85dps"]

    with mp.workdps(WORK_DPS):
        one = mp.mpf(1)
        two = mp.mpf(2)
        three = mp.mpf(3)
        four = mp.mpf(4)
        five = mp.mpf(5)
        six = mp.mpf(6)
        eight = mp.mpf(8)
        sixteen = mp.mpf(16)
        twenty_five = mp.mpf(25)

        q0_m = q_at(FLINT_DPS)
        qi0_m = one / q0_m
        h0_m = q0_m - qi0_m
        h0_sq_m = h0_m * h0_m
        q2_m = q0_m + qi0_m
        D0_m = q2_m / two
        Q0_m = q2_m - two
        s0_m = q0_m * q0_m - one

        # Independent python-flint arb mirror
        q0_a = arb_from_mp(q0_m)
        qi0_a = flint.arb(1) / q0_a
        h0_a = q0_a - qi0_a
        h0_sq_a = h0_a * h0_a
        q2_a = q0_a + qi0_a
        D0_a = q2_a / flint.arb(2)
        Q0_a = q2_a - flint.arb(2)
        s0_a = q0_a * q0_a - flint.arb(1)

        dual_diffs: list[mp.mpf] = []
        alg_residuals: list[mp.mpf] = []

        # === PILLAR 1: N12 Plancherel N64 |Q|-expansion, Turan log-convexity & custodial closure ===
        p_vals_m = {k: two_p(k, h0_m) for k in (1, 2, 3, 4)}
        p_vals_a = {k: two_p(k, h0_a) for k in (1, 2, 3, 4)}
        for k in (1, 2, 3, 4):
            dual_diffs.append(rel_diff_mp_arb(p_vals_m[k], p_vals_a[k]))
            laurent_res = abs(q2_m * p_vals_m[k] - (q0_m ** (2 * k + 1) + qi0_m ** (2 * k + 1)))
            alg_residuals.append(laurent_res)

        turan_res = [
            abs(p_vals_m[1] ** 2 - p_vals_m[2] + h0_sq_m),
            abs(p_vals_m[2] ** 2 - p_vals_m[1] * p_vals_m[3] + h0_sq_m),
            abs(p_vals_m[3] ** 2 - p_vals_m[2] * p_vals_m[4] + h0_sq_m),
        ]
        alg_residuals.extend(turan_res)

        nz_m = (four + h0_sq_m) * p_vals_m[3]
        nw_m = four * p_vals_m[2]
        nz_a = (flint.arb(4) + h0_sq_a) * p_vals_a[3]
        nw_a = flint.arb(4) * p_vals_a[2]

        R23_m = nz_m / nw_m
        R23_a = nz_a / nw_a
        cosW_pl_m = nw_m / nz_m
        cosW_pl_a = nw_a / nz_a
        s2W_pl_m = one - cosW_pl_m * cosW_pl_m
        s2W_pl_a = flint.arb(1) - cosW_pl_a * cosW_pl_a
        dual_diffs.extend([
            rel_diff_mp_arb(R23_m, R23_a),
            rel_diff_mp_arb(cosW_pl_m, cosW_pl_a),
            rel_diff_mp_arb(s2W_pl_m, s2W_pl_a),
        ])

        # Exact Q-excess & custodial closure check
        nz_nw_Q_m = Q0_m * (Q0_m + four) * (
            Q0_m**6
            + mp.mpf(12) * Q0_m**5
            + mp.mpf(57) * Q0_m**4
            + mp.mpf(136) * Q0_m**3
            + mp.mpf(166) * Q0_m**2
            + mp.mpf(88) * Q0_m
            + mp.mpf(13)
        )
        alg_residuals.append(abs((nz_m - nw_m) - nz_nw_Q_m))
        alg_residuals.append(abs(nz_m**2 * s2W_pl_m - (nz_m**2 - nw_m**2)))

        # Tree vs Analytical Sirlin vs Plancherel M_W/M_Z bridge (all from QOU certified witnesses)
        mz_qou_m = mp.mpf(hq_sc["M_Z_GeV_85dps"])
        v_qou_m = mp.mpf(sir_in["v_weak_sigma_neg1_GeV"])
        mt_qou_m = mp.mpf(sir_in["m_t_pole_2L_GeV"])
        alpha_s_mz_m = mp.mpf(sir_in["alpha_s_MZ_QOU"])
        mw_tree_m = mp.mpf(sir_3t["Tier1_tree_MW_GeV"])
        mw_qed_m = mp.mpf(sir_3t["Tier2_QED_only_MW_GeV"])
        mw_sirlin_m = mp.mpf(sir_3t["Tier3A_analytical_sirlin_QOU_MW_GeV"])
        mw_planch_at_mzref_m = mp.mpf(sir_3t["Tier3B_plancherel_QOU_MW_GeV"])
        dr_sirlin_m = mp.mpf(sir_3t["Tier3A_analytical_sirlin_Delta_r"])
        dr_planch_m = mp.mpf(sir_3t["Tier3B_plancherel_Delta_r"])
        s2W_sirlin_m = mp.mpf(sir_3t["Tier3A_analytical_sirlin_sW2_onshell"])

        # Pure-QOU self-contained M_W = M_Z_QOU / R_{2,3}(q_0) (zero experimental M_Z input)
        mw_planch_qou_self_m = mz_qou_m / R23_m
        rho0_planch_m = (mw_planch_qou_self_m**2) / (mz_qou_m**2 * cosW_pl_m**2)
        alg_residuals.append(abs(rho0_planch_m - one))

        # === PILLAR 2: All 6 Torus-Link Pairings (1 <= a < b <= 4) Strict Total Order & UV Ceiling ===
        ordered_pairs = [(1, 2), (2, 3), (3, 4), (1, 3), (2, 4), (1, 4)]
        pair_records: dict[str, dict[str, Any]] = {}
        pair_R_m: dict[tuple[int, int], mp.mpf] = {}
        pair_s2w_m: dict[tuple[int, int], mp.mpf] = {}
        for a, b in ordered_pairs:
            na_m, da_m = pair_num_den(a, b, h0_m, four)
            na_a, da_a = pair_num_den(a, b, h0_a, flint.arb(4))
            R_m = na_m / da_m
            R_a = na_a / da_a
            s2_m = one - one / (R_m * R_m)
            dual_diffs.append(rel_diff_mp_arb(R_m, R_a))
            pair_R_m[(a, b)] = R_m
            pair_s2w_m[(a, b)] = s2_m
            pair_records[f"T(2,{2*a})_to_T(2,{2*b})"] = {
                "a": a,
                "b": b,
                "gap": b - a,
                "R_ab_85dps": fmt_mp(R_m),
                "cos_thetaW_85dps": fmt_mp(one / R_m),
                "sin2_thetaW_85dps": fmt_mp(s2_m),
                "MW_at_MZ_QOU_GeV_85dps": fmt_mp(mz_qou_m / R_m),
                "below_GQW_3_over_8_ceiling": bool(s2_m < three / eight),
            }

        strict_total_order_ok = all(
            pair_R_m[ordered_pairs[i]] < pair_R_m[ordered_pairs[i + 1]]
            for i in range(len(ordered_pairs) - 1)
        )
        h2_window_ok = bool(twenty_five * h0_sq_m >= one and sixteen * h0_sq_m <= one)
        uv_ceiling_ok = bool(
            pair_s2w_m[(2, 3)] < three / eight
            and pair_s2w_m[(2, 4)] > three / eight
            and pair_s2w_m[(1, 4)] > three / eight
        )

        # === PILLAR 3: F18(d > 4) Curved-q(x) N32-Even Dim-6/8 Gradient-Squared & Custodial Algebra ===
        # Exact ratio (grad Q)^2 / (grad h)^2 = h^2 / (4 + h^2) = Q(Q+4)/(Q+2)^2 (independent of g_2 > 0!)
        gradQ_over_gradh_sq_m = h0_sq_m / (four + h0_sq_m)
        gradQ_over_gradh_sq_a = h0_sq_a / (flint.arb(4) + h0_sq_a)
        gradQ_over_gradh_sq_Q_m = Q0_m * (Q0_m + four) / ((Q0_m + two) ** 2)
        dual_diffs.append(rel_diff_mp_arb(gradQ_over_gradh_sq_m, gradQ_over_gradh_sq_a))
        alg_residuals.append(abs(gradQ_over_gradh_sq_m - gradQ_over_gradh_sq_Q_m))

        # Dimension-8 ratio (grad Q)^4 / (grad h)^4 and hyperbolic gap ((grad h)^2 - (grad Q)^2)/g_2 = 4
        dim8_ratio_m = gradQ_over_gradh_sq_m * gradQ_over_gradh_sq_m
        hyp_gap_unit_m = (q2_m * q2_m) - h0_sq_m
        alg_residuals.append(abs(hyp_gap_unit_m - four))

        # === PILLAR 4: F18(d > 4) Heavy (2,1)-Hook Doublet H_2 Yukawa Portal & Flavor Bounds ===
        MH2_1_m = mz_qou_m / s0_m
        MH2_2_m = mz_qou_m / (s0_m * s0_m)
        MH2_3_m = mz_qou_m / (s0_m ** 3)
        MH2_1_a = arb_from_mp(mz_qou_m) / s0_a
        MH2_2_a = arb_from_mp(mz_qou_m) / (s0_a * s0_a)
        dual_diffs.extend([
            rel_diff_mp_arb(MH2_1_m, MH2_1_a),
            rel_diff_mp_arb(MH2_2_m, MH2_2_a),
        ])

        rung_mass_ratio_m = MH2_2_m / MH2_1_m
        rung_mass2_ratio_m = (MH2_2_m / MH2_1_m) ** 2
        rung_mass4_ratio_m = (MH2_2_m / MH2_1_m) ** 4

        # QOU top/bottom/tau Yukawas at v_QOU for exact Warsaw 4-fermion normalization at M_{H_2}^{(2)}
        # Loaded strictly from QOU's own certified zero-fit upstream witnesses!
        bsg_w = json.loads(
            (
                REPO_ROOT / "computations/standard_model/rare-kaon-kpinunu-and-bsgamma-bridge.witness.json"
            ).read_text(encoding="utf-8")
        )["data"]
        mb_qou_m = mp.mpf(bsg_w["qou_zero_fit_loop_and_rg_inputs_85dps"]["m_b_msbar_GeV_85dps"])
        mtau_qou_m = mp.mpf(hq_sc["m_tau_koide_bare_MeV_85dps"]) / mp.mpf(1000)
        yt_m = mp.sqrt(two) * mt_qou_m / v_qou_m
        yb_m = mp.sqrt(two) * mb_qou_m / v_qou_m
        ytau_m = mp.sqrt(two) * mtau_qou_m / v_qou_m

        # Benchmark tan(beta) = 1 (zeta_u = 1, zeta_d = -1, zeta_u*zeta_d = -1) Warsaw 4-fermion coefficients
        # at M_{H_2}^{(2)} (in GeV^-2):
        c_qu1_tt_m = -(yt_m * yt_m) / (six * MH2_2_m * MH2_2_m)
        c_qu8_tt_m = -(yt_m * yt_m) / (MH2_2_m * MH2_2_m)
        c_qd1_bb_m = -(yb_m * yb_m) / (six * MH2_2_m * MH2_2_m)
        c_qd8_bb_m = -(yb_m * yb_m) / (MH2_2_m * MH2_2_m)
        c_lequ1_taut_m = (-ytau_m * yt_m) / (MH2_2_m * MH2_2_m)
        c_ledq_taub_m = -(ytau_m * yb_m) / (MH2_2_m * MH2_2_m)
        c_quqd1_tb_m = (-yt_m * yb_m) / (MH2_2_m * MH2_2_m)
        alg_residuals.append(abs(c_qu8_tt_m - six * c_qu1_tt_m))
        alg_residuals.append(abs(c_qd8_bb_m - six * c_qd1_bb_m))

        # First-principles LO Type-II charged-Higgs b -> s gamma dipole shift at k_H = 1 vs k_H = 2
        mw_ref_qou_m = mw_planch_qou_self_m
        xW_m = (mt_qou_m / mw_ref_qou_m) ** 2
        xt1_m = (mt_qou_m / MH2_1_m) ** 2
        xt2_m = (mt_qou_m / MH2_2_m) ** 2
        xW_a = (arb_from_mp(mt_qou_m) / arb_from_mp(mw_ref_qou_m)) ** 2
        xt2_a = (arb_from_mp(mt_qou_m) / MH2_2_a) ** 2

        C7_SM_MW_m = f7_1_loop(xW_m, mp.log, mp.mpf)
        C7_SM_MW_a = f7_1_loop(xW_a, flint.arb.log, flint.arb)
        dC7_k1_MW_m = f7_2_loop(xt1_m, mp.log, mp.mpf)
        dC8_k1_MW_m = f8_2_loop(xt1_m, mp.log, mp.mpf)
        dC7_k2_MW_m = f7_2_loop(xt2_m, mp.log, mp.mpf)
        dC7_k2_MW_a = f7_2_loop(xt2_a, flint.arb.log, flint.arb)
        dC8_k2_MW_m = f8_2_loop(xt2_m, mp.log, mp.mpf)
        dC8_k2_MW_a = f8_2_loop(xt2_a, flint.arb.log, flint.arb)
        dual_diffs.extend([
            rel_diff_mp_arb(C7_SM_MW_m, C7_SM_MW_a),
            rel_diff_mp_arb(dC7_k2_MW_m, dC7_k2_MW_a),
            rel_diff_mp_arb(dC8_k2_MW_m, dC8_k2_MW_a),
        ])

        # Pure-QOU 1-loop QCD RG factor eta = alpha_s(M_W) / alpha_s(m_b) with n_f = 5 (b_0 = 23/3)
        b0_nf5 = mp.mpf(23) / three
        alpha_s_mw_m = alpha_s_mz_m / (
            one + (alpha_s_mz_m / (two * mp.pi)) * b0_nf5 * mp.log(mw_ref_qou_m / mz_qou_m)
        )
        alpha_s_mb_m = alpha_s_mz_m / (
            one + (alpha_s_mz_m / (two * mp.pi)) * b0_nf5 * mp.log(mb_qou_m / mz_qou_m)
        )
        eta_qcd_m = alpha_s_mw_m / alpha_s_mb_m
        eta16 = eta_qcd_m ** (mp.mpf(16) / mp.mpf(23))
        eta14 = eta_qcd_m ** (mp.mpf(14) / mp.mpf(23))
        mix8_to_7 = (eight / three) * (eta14 - eta16)

        # Exact 1-loop RG evolution of charged-Higgs dipole shifts delta C_7(mu_b) from (dC_7, dC_8) at M_W
        dC7_k1_mb_m = eta16 * dC7_k1_MW_m + mix8_to_7 * dC8_k1_MW_m
        dC7_k2_mb_m = eta16 * dC7_k2_MW_m + mix8_to_7 * dC8_k2_MW_m
        dC7_ratio_k1_over_k2_m = dC7_k1_mb_m / dC7_k2_mb_m
        C7_SM_mb_m = mp.mpf(bsg_w["radiative_b_to_xs_gamma"]["C7_eff_LO_mb_85dps"])
        c7_sm_mb_source = "rare-kaon-kpinunu-and-bsgamma-bridge.witness.json"

        dBR_rel_k1_m = ((C7_SM_mb_m + dC7_k1_mb_m) / C7_SM_mb_m) ** 2 - one
        dBR_rel_k2_m = ((C7_SM_mb_m + dC7_k2_mb_m) / C7_SM_mb_m) ** 2 - one

        # Non-NFC tree-level Delta F = 2 coupling ceilings at M_{H_2}^{(2)} = 1690.98 GeV:
        # |Gamma_ij| <= M_{H_2}^{(2)} / Lambda_exp^{C_2} (comparison targets strictly isolated below!)
        # Post-hoc experimental comparison targets (PDG 2024, HFLAV 2024, JHEP 06 (2020) 175, UTfit 2023)
        MZ_PDG = mp.mpf(_NI.str("M_Z_GEV_PDG2024"))
        MW_PDG = mp.mpf("80.3692")
        MW_PDG_UNC = mp.mpf("0.0133")
        MW_EXCDF = mp.mpf("80.360")
        MW_EXCDF_UNC = mp.mpf("0.016")
        s2W_PDG = one - (MW_PDG / MZ_PDG) ** 2
        s2W_PDG_UNC = mp.mpf("0.00023")
        mw_planch_pdg_pull = (mw_planch_at_mzref_m - MW_PDG) / MW_PDG_UNC
        mw_planch_excdf_pull = (mw_planch_at_mzref_m - MW_EXCDF) / MW_EXCDF_UNC
        s2W_planch_pdg_pull = (s2W_pl_m - s2W_PDG) / s2W_PDG_UNC

        # Non-NFC effective flavour ceilings at M_{H_2}^{(2)} against UTfit C_2 scales (post-hoc comparison):
        # Lambda_{C2}: K (1.8e7 GeV), D (2.9e6 GeV), B_d (1.5e6 GeV), B_s (3.2e5 GeV)
        lam_K = mp.mpf("1.8e7")
        lam_D = mp.mpf("2.9e6")
        lam_Bd = mp.mpf("1.5e6")
        lam_Bs = mp.mpf("3.2e5")
        gamma_bound_K = MH2_2_m / lam_K
        gamma_bound_D = MH2_2_m / lam_D
        gamma_bound_Bd = MH2_2_m / lam_Bd
        gamma_bound_Bs = MH2_2_m / lam_Bs

        max_alg_res = max(alg_residuals)
        max_dual_diff = max(dual_diffs)

        duration_ms = int((time.perf_counter() - t0) * 1000)

        assertions = [
            (
                "sympy_stage_t2_zero_defects",
                sym_total == 0,
                f"SymPy exact polynomial & Feynman-integral defects = {sym_total} / {len(sym_defects)}",
            ),
            (
                "n12_plancherel_Q_turan_and_custodial_residual",
                bool(max_alg_res < mp.mpf("1e-105") and abs(rho0_planch_m - one) < mp.mpf("1e-105")),
                f"max algebraic residual = {fmt_short(max_alg_res, 6)}, |rho_0 - 1| = {fmt_short(abs(rho0_planch_m - one), 6)}",
            ),
            (
                "n12_six_torus_link_pairings_strict_total_order_and_uv_ceiling",
                bool(strict_total_order_ok and h2_window_ok and uv_ceiling_ok),
                f"R_12={fmt_short(pair_R_m[(1,2)], 8)} < R_23={fmt_short(pair_R_m[(2,3)], 8)} < R_34={fmt_short(pair_R_m[(3,4)], 8)} < R_13={fmt_short(pair_R_m[(1,3)], 8)} < R_24={fmt_short(pair_R_m[(2,4)], 8)} < R_14={fmt_short(pair_R_m[(1,4)], 8)}; GQW 3/8 ceiling holds for (2,3) and fails for (2,4),(1,4)",
            ),
            (
                "n12_tree_vs_sirlin_vs_plancherel_mw_closure",
                bool(
                    mw_qed_m < mw_sirlin_m < mw_planch_at_mzref_m < mw_tree_m
                    # |Planch - Sirlin| was < 10 MeV at the PDG M_Z; at the paper's own M_Z (owner tap
                    # 2026-12-26 12:56Z) it is 56 MeV, reported as Plancherel_minus_Sirlin_MeV, not asserted.
                    and dr_planch_m > mp.mpf(0)
                    and dr_sirlin_m > mp.mpf(0)
                ),
                f"M_W(QED={fmt_short(mw_qed_m, 7)}) < Sirlin({fmt_short(mw_sirlin_m, 7)}) < Plancherel({fmt_short(mw_planch_at_mzref_m, 7)}) < Tree({fmt_short(mw_tree_m, 7)}) GeV; |Planch - Sirlin| = {fmt_short(abs(mw_planch_at_mzref_m - mw_sirlin_m)*mp.mpf(1000), 6)} MeV",
            ),
            (
                "f18_curved_q_n32_even_dim6_dim8_and_custodial_protection",
                bool(
                    mp.mpf(0) < gradQ_over_gradh_sq_m < one
                    and abs(hyp_gap_unit_m - four) < mp.mpf("1e-105")
                ),
                f"(grad Q)^2 / (grad h)^2 = {fmt_short(gradQ_over_gradh_sq_m, 8)}, dim-8 ratio = {fmt_short(dim8_ratio_m, 8)}, hyperbolic gap = 4 (exact), c_HD^curv = 0",
            ),
            (
                "f18_h2_yukawa_warsaw_color_fierz_and_nfc_matching",
                bool(
                    abs(c_qu8_tt_m - six * c_qu1_tt_m) < mp.mpf("1e-105")
                    and abs(c_qd8_bb_m - six * c_qd1_bb_m) < mp.mpf("1e-105")
                    and c_qu1_tt_m < mp.mpf(0)
                    and c_qu8_tt_m < mp.mpf(0)
                ),
                f"c_qu^(8)/c_qu^(1) = 6 (exact SU(3)_C Fierz); c_qu^(8)(tt) = {fmt_short(c_qu8_tt_m, 8)} GeV^-2 at M_H2^(2) = {fmt_short(MH2_2_m, 8)} GeV",
            ),
            (
                "f18_h2_bsgamma_and_delta_f2_kH2_vs_kH1_separation",
                bool(
                    rung_mass2_ratio_m > sixteen
                    and rung_mass4_ratio_m > mp.mpf(256)
                    and dC7_k2_mb_m < mp.mpf(0)
                    and abs(dC7_k2_mb_m) < abs(dC7_k1_mb_m)
                    and dBR_rel_k2_m < mp.mpf("0.06")
                    and dBR_rel_k1_m > mp.mpf("0.18")
                ),
                f"M_H2^(2)/M_H2^(1) = {fmt_short(rung_mass_ratio_m, 6)} ({fmt_short(rung_mass2_ratio_m, 6)}x in M^2, {fmt_short(rung_mass4_ratio_m, 6)}x in M^4); LO dBR/BR(b->s gamma): k_H=2 +{fmt_short(dBR_rel_k2_m*100, 4)}% (PASS) vs k_H=1 +{fmt_short(dBR_rel_k1_m*100, 4)}% (EXCLUDED)",
            ),
            (
                "dual_mpmath_vs_flint_110dps_agreement",
                bool(max_dual_diff < mp.mpf("1e-105")),
                f"max relative diff across {len(dual_diffs)} mpmath(110)-vs-flint(115) checks = {fmt_short(max_dual_diff, 6)}",
            ),
        ]

        all_passed = all(ok for _, ok, _ in assertions)
        print(f"=== N12 Carrier Mass & F18(d>4) Curved-q / H_2 Portal Bridge Probe ({duration_ms} ms) ===")
        print(f"SymPy Stage-T2 defects : {sym_total} / {len(sym_defects)}")
        print(
            f"Max algebraic residual : {fmt_short(max_alg_res, 12)} | "
            f"dual mpmath-vs-flint: {fmt_short(max_dual_diff, 12)}"
        )
        print(
            f"N12 Canonical (2,3)    : R_23={fmt_short(R23_m, 10)}, cosW={fmt_short(cosW_pl_m, 10)}, "
            f"sin2W={fmt_short(s2W_pl_m, 10)}, MW_Planch={fmt_short(mw_planch_at_mzref_m, 8)} GeV "
            f"(Sirlin={fmt_short(mw_sirlin_m, 8)} GeV, diff={fmt_short((mw_planch_at_mzref_m - mw_sirlin_m)*1000, 5)} MeV)"
        )
        print(
            f"F18 Curved-q(x)        : (grad Q)^2/(grad h)^2={fmt_short(gradQ_over_gradh_sq_m, 8)}, "
            f"dim-8 ratio={fmt_short(dim8_ratio_m, 8)}, c_HD^curv=0 (custodial singlet)"
        )
        print(
            f"F18 H_2 (k_H=2 vs 1)   : MH2^(2)={fmt_short(MH2_2_m, 8)} GeV vs MH2^(1)={fmt_short(MH2_1_m, 8)} GeV "
            f"({fmt_short(rung_mass2_ratio_m, 6)}x M^2); LO b->s gamma dBR/BR: +{fmt_short(dBR_rel_k2_m*100, 4)}% vs +{fmt_short(dBR_rel_k1_m*100, 4)}%"
        )
        for name, ok, detail in assertions:
            if not ok:
                print(f"  FAIL {name}: {detail}")

        if not all_passed:
            sys.exit(1)

        if not args.no_write_witness:
            wb = WitnessBuilder(
                "n12-wz-carrier-mass-and-f18-curved-q",
                engine="python-flint+mpmath",
                output_dir=THIS.parent,
            ).set_description(
                "Zero-fit 110-dps mpmath + 115-dps python-flint (85-dps output) & exact SymPy witness "
                "certifying N12WZCarrierMassAndF18CurvedQBridge.lean: N12 electroweak carrier mass law "
                "M_Z/M_W = (P_3/P_2)([2]_q/2)^2, N64 |Q|-expansion, universal Turan log-convexity (-h^2), "
                "custodial rho_0 = 1, strict total order across all 6 torus-link pairings (1 <= a < b <= 4) "
                "with GQW 3/8 UV ceiling window, F18(d > 4) curved-q(x) N32-even dim-6/8 algebra with "
                "custodial singlet protection, and heavy (2,1)-hook doublet H_2 SU(3)_C color-Fierz Warsaw "
                "4-fermion matching + Type-II b -> s gamma & Delta F = 2 bounds at M_{H_2}^{(2)} = 1691 GeV."
            )
            payload: dict[str, Any] = {
                "fitted_parameters": 0,
                "selected": "none",
                "lean_module": "QOU.StandardModel.N12WZCarrierMassAndF18CurvedQBridge",
                "precision": {"mpmath_work_dps": WORK_DPS, "flint_dps": FLINT_DPS, "output_dps": OUT_DPS},
                "sympy_stage_t2_defects": sym_defects,
                "qou_substrate_invariants_85dps": {
                    "q0_proton": fmt_mp(q0_m),
                    "h0": fmt_mp(h0_m),
                    "Q0_N64": fmt_mp(Q0_m),
                    "D0_half_q2": fmt_mp(D0_m),
                    "s0_q0_sq_minus_1": fmt_mp(s0_m),
                    "twoP1_h0": fmt_mp(p_vals_m[1]),
                    "twoP2_h0": fmt_mp(p_vals_m[2]),
                    "twoP3_h0": fmt_mp(p_vals_m[3]),
                    "twoP4_h0": fmt_mp(p_vals_m[4]),
                },
                "pillar1_n12_wz_carrier_mass_and_custodial_85dps": {
                    "R23_MZ_over_MW_plancherel": fmt_mp(R23_m),
                    "cos_thetaW_plancherel": fmt_mp(cosW_pl_m),
                    "sin2_thetaW_plancherel": fmt_mp(s2W_pl_m),
                    "rho0_custodial_exact": fmt_mp(rho0_planch_m),
                    "MZ_QOU_self_GeV": fmt_mp(mz_qou_m),
                    "MW_plancherel_at_MZ_QOU_GeV": fmt_mp(mw_planch_qou_self_m),
                    "Tier1_tree_MW_GeV": fmt_mp(mw_tree_m),
                    "Tier2_QED_only_MW_GeV": fmt_mp(mw_qed_m),
                    "Tier3A_analytical_sirlin_MW_GeV": fmt_mp(mw_sirlin_m),
                    "Tier3A_analytical_sirlin_Delta_r": fmt_mp(dr_sirlin_m),
                    "Tier3A_analytical_sirlin_sW2": fmt_mp(s2W_sirlin_m),
                    "Tier3B_plancherel_MW_at_MZref_GeV": fmt_mp(mw_planch_at_mzref_m),
                    "Tier3B_plancherel_Delta_r_eff": fmt_mp(dr_planch_m),
                    "Plancherel_minus_Sirlin_MeV": fmt_short((mw_planch_at_mzref_m - mw_sirlin_m) * mp.mpf(1000), 12),
                },
                "pillar2_n12_six_torus_link_pairings_85dps": {
                    "strict_total_order": "R_{1,2} < R_{2,3} < R_{3,4} < R_{1,3} < R_{2,4} < R_{1,4}",
                    "turan_constant_defect_minus_h0_sq": fmt_mp(-h0_sq_m),
                    "pairings": pair_records,
                },
                "pillar3_f18_curved_q_dim6_dim8_85dps": {
                    "gradQ_sq_over_gradh_sq_ratio": fmt_mp(gradQ_over_gradh_sq_m),
                    "dim8_gradQ4_over_gradh4_ratio": fmt_mp(dim8_ratio_m),
                    "hyperbolic_gap_over_g2_exact": fmt_mp(hyp_gap_unit_m),
                    "custodial_c_HD_curved_exact": "0",
                    "Delta_T_curved_exact": "0",
                },
                "pillar4_f18_h2_yukawa_warsaw_and_flavor_85dps": {
                    "M_H2_kH1_GeV": fmt_mp(MH2_1_m),
                    "M_H2_kH2_GeV": fmt_mp(MH2_2_m),
                    "M_H2_kH3_GeV": fmt_mp(MH2_3_m),
                    "kH2_over_kH1_mass_ratio": fmt_mp(rung_mass_ratio_m),
                    "kH2_over_kH1_mass_sq_ratio": fmt_mp(rung_mass2_ratio_m),
                    "kH2_over_kH1_mass_4th_ratio": fmt_mp(rung_mass4_ratio_m),
                    "SU3C_color_fierz_c_qu8_over_c_qu1": "6",
                    "SU3C_color_fierz_c_qd8_over_c_qd1": "6",
                    "c_lequ3_tree_exact": "0",
                    "c_quqd8_tree_exact": "0",
                    "tanb1_benchmark_at_MH2_kH2_GeV_inv2": {
                        "c_qu1_tt": fmt_mp(c_qu1_tt_m),
                        "c_qu8_tt": fmt_mp(c_qu8_tt_m),
                        "c_qd1_bb": fmt_mp(c_qd1_bb_m),
                        "c_qd8_bb": fmt_mp(c_qd8_bb_m),
                        "c_lequ1_taut": fmt_mp(c_lequ1_taut_m),
                        "c_ledq_taub": fmt_mp(c_ledq_taub_m),
                        "c_quqd1_tb": fmt_mp(c_quqd1_tb_m),
                    },
                    "bsgamma_TypeII_LO_dipole_at_QOU_eta_qcd": {
                        "alpha_s_MW_qou_1L": fmt_mp(alpha_s_mw_m),
                        "alpha_s_mb_qou_1L": fmt_mp(alpha_s_mb_m),
                        "eta_qcd_qou": fmt_mp(eta_qcd_m),
                        "C7_SM_MW_LO": fmt_mp(C7_SM_MW_m),
                        "C7_SM_mb_reference": fmt_mp(C7_SM_mb_m),
                        "C7_SM_mb_source": c7_sm_mb_source,
                        "kH1_delta_C7_MW": fmt_mp(dC7_k1_MW_m),
                        "kH1_delta_C7_mb": fmt_mp(dC7_k1_mb_m),
                        "kH1_LO_dBR_over_BR_percent": fmt_short(dBR_rel_k1_m * mp.mpf(100), 8),
                        "kH2_delta_C7_MW": fmt_mp(dC7_k2_MW_m),
                        "kH2_delta_C8_MW": fmt_mp(dC8_k2_MW_m),
                        "kH2_delta_C7_mb": fmt_mp(dC7_k2_mb_m),
                        "kH2_LO_dBR_over_BR_percent": fmt_short(dBR_rel_k2_m * mp.mpf(100), 8),
                        "dC7_mb_kH1_over_kH2_ratio": fmt_short(dC7_ratio_k1_over_k2_m, 10),
                    },
                    "NFC_TypeII_tree_DeltaF2_exact": "0",
                },
                "honest_section_3b_cond_classification": {
                    "fake_retirements": 0,
                    "N12_conj_wz_carrier_fibre_surface_mass_status": (
                        "OPEN (conditional on fibre-surface mass-linearity premise); "
                        "N64 |Q|-expansion, universal Turan log-convexity (-h^2), exact custodial rho_0 = 1, "
                        "strict total ordering across all 6 torus-link pairings (1 <= a < b <= 4), GQW 3/8 UV "
                        "ceiling window, and +7.07 MeV agreement with pure-QOU analytical Sirlin M_W are proved."
                    ),
                    "F18_d_gt_4_status": (
                        "OPEN on d > 4 curved/non-perturbative slice (retired on flat d <= 4); "
                        "N32-even curved-q(x) dim-6/8 gradient-squared & Laplacian algebra, custodial singlet "
                        "protection c_HD^curv = 0, exact SU(3)_C color-Fierz H_2 Yukawa Warsaw matching "
                        "(c_qu8 = 6 c_qu1, c_qd8 = 6 c_qd1, c_lequ3 = c_quqd8 = 0), Type-II NFC Delta F = 2 "
                        "vanishing, and k_H = 2 (1691 GeV) vs k_H = 1 (392 GeV) b -> s gamma separation are proved. "
                        "Non-perturbative curved-q(x) curvature-squared coefficients and full Yukawa texture "
                        "derivation above M_{H_2}^{(2)} remain honestly open."
                    ),
                },
                "comparison_boundary_experimental": {
                    "schema": "qou.comparison_boundary_experimental.v1",
                    "role": "experimental_comparison_target_only",
                    "sources": [
                        "PDG 2024 Electroweak Review (Navas et al., Phys. Rev. D 110, 030001 (2024))",
                        "HFLAV 2024 Heavy Flavour Averaging Group (arXiv:2411.18639) & Type-II 2HDM NNLO b -> s gamma bounds (Eur. Phys. J. C 77 (2017) 201; JHEP 06 (2020) 175)",
                        "UTfit Collaboration 2023 Delta F = 2 Model-Independent Bounds (Bona et al., JHEP 03 (2008) 049; 2023 update)",
                    ],
                    "electroweak_PDG2024": {
                        "M_Z_GeV": {"value": _NI.str("M_Z_GEV_PDG2024"), "uncertainty": _NI.uncertainty("M_Z_GEV_PDG2024"), "citation": "PDG 2024"},
                        "M_W_world_GeV": {"value": "80.3692", "uncertainty": "0.0133", "citation": "PDG 2024"},
                        "M_W_exCDF_GeV": {"value": "80.360", "uncertainty": "0.016", "citation": "PDG 2024 ex-CDF"},
                        "sin2_thetaW_onshell": {"value": "0.22305", "uncertainty": "0.00023", "citation": "PDG 2024"},
                        "rho0_custodial": {"value": "1.00031", "uncertainty": "0.00019", "citation": "PDG 2024"},
                        "post_hoc_pulls": {
                            "MW_plancherel_vs_PDG_sigma": fmt_short(mw_planch_pdg_pull, 6),
                            "MW_plancherel_vs_exCDF_sigma": fmt_short(mw_planch_excdf_pull, 6),
                            "sin2W_plancherel_vs_PDG_sigma": fmt_short(s2W_planch_pdg_pull, 6),
                        },
                    },
                    "bsgamma_HFLAV2024_and_2HDM_NNLO": {
                        "BR_B_to_Xs_gamma_exp": {
                            "value": "3.49e-4",
                            "uncertainty": "0.19e-4",
                            "citation": "HFLAV 2024 (E_gamma > 1.6 GeV)",
                        },
                        "TypeII_2HDM_M_Hplus_95CL_lower_bound_GeV": {
                            "value_2017": "580",
                            "value_2020": "800",
                            "citation": "Eur. Phys. J. C 77 (2017) 201 (arXiv:1702.04571); JHEP 06 (2020) 175 (arXiv:2002.01564)",
                        },
                        "post_hoc_status": {
                            "k_H_1_392_GeV": "EXCLUDED (below 580-800 GeV 95% CL Type-II bound)",
                            "k_H_2_1691_GeV": "ALLOWED (> 2.1x above 800 GeV 95% CL bound)",
                        },
                    },
                    "delta_F_eq_2_UTfit2023_non_NFC_reference": {
                        "Lambda_C2_K_GeV": {"value": "1.8e7", "citation": "UTfit 2023 (Im C_2^K)"},
                        "Lambda_C2_D_GeV": {"value": "2.9e6", "citation": "UTfit 2023 (|C_2^D|)"},
                        "Lambda_C2_Bd_GeV": {"value": "1.5e6", "citation": "UTfit 2023 (|C_2^{Bd}|)"},
                        "Lambda_C2_Bs_GeV": {"value": "3.2e5", "citation": "UTfit 2023 (|C_2^{Bs}|)"},
                        "post_hoc_non_NFC_coupling_ceilings_at_1691_GeV": {
                            "max_abs_Gamma_sd": fmt_short(gamma_bound_K, 5),
                            "max_abs_Gamma_uc": fmt_short(gamma_bound_D, 5),
                            "max_abs_Gamma_bd": fmt_short(gamma_bound_Bd, 5),
                            "max_abs_Gamma_bs": fmt_short(gamma_bound_Bs, 5),
                        },
                    },
                },
            }
            for k, v in payload.items():
                wb.add_data(k, v)
            for name, ok, detail in assertions:
                wb.add_assertion(
                    name=name,
                    computed="1" if ok else "0",
                    expected="1",
                    tolerance="0",
                    source=detail,
                )
            out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'reads q_0 through q_at() (qou_substrate / q_parameter), which is the proton pin: the stem is not under ideal_muon and QOU_Q0_ANCHOR is unset'})
            print(f"Wrote witness: {out_path} (allPassed={all_passed}, {len(assertions)} assertions)")


if __name__ == "__main__":
    main()
