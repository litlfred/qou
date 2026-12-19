#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned zero-fit verification of Stage-T2 SM Wall 5 B_3 / H_3(q) Garside-cyclic amphichirality W * mirror(g^k) * W^-1 = g^k for all integer powers k of the gluon unit g = sigma_0 sigma_1^-1, universal level-N (N = 2, 3, 4) Ocneanu Markov bar-odd CP vanishing (theta_QCD^tree = 0), Chebyshev closed-form identities, chiral T(2,9) dichotomy vs balanced T(2,9) + mirror(T(2,9)) singlet cancellation, and radiative Ellis-Gaillard CKM loop scale separation (#15319).
"""85-dps proton-pinned zero-fit verification probe for Tier-1 Standard Model Wall 5:
`B_3` / `H_3(R, q)` Garside-conjugation amphichirality of `(sigma_0 sigma_1^-1)^k` and
tree-level strong-CP vanishing (`theta_QCD^tree = 0`, `#15319`).

Companion Stage-T2 Lean 4 module (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0 Matrix`, `0` post-transcription `Module`/`LinearMap`/`Algebra`,
`0 Classical`, `0 noncomputable`, `0 [Field]`, `0 R/C`, `0` empirical literals):
  - `folio/quantum-observable-universe/lean/QOU/EightfoldWay/GarsideAmphichiralityAndTreeLevelStrongCpVanishing.lean`

Audit report:
  - `docs/audits/2026-12-17-sm-wall5-garside-amphichirality-strong-cp.md`

Strict precision & anti-fit invariants (`NO FITTING, EXCEPT CAL-1/2/3`):
  - Working precision: `WORK_DPS = 95`, serialized at `OUT_DPS = 85` (`set_compute_dps(WORK_DPS)`).
  - Local patch benchmark: proton-pinned `q_0 = q_at(WORK_DPS)` (`q0Anchor = "proton"`), recognizing
    that across the framework `q(x) > 1` varies locally across spacetime patches while `q_0` is our
    local ambient patch benchmark.
  - `fitted_parameters = 0`, `selected = "none"`, `0` float64 literals, `0` nonexact-compute hits.
"""

from __future__ import annotations

import argparse
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations" / "substrate",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

WORK_DPS = 95
OUT_DPS = 85

from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402

set_compute_dps(WORK_DPS)

import _path_bridge  # noqa: E402, F401
import sympy as sp  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

Vec6 = list[mp.mpf]


def _h3_one() -> Vec6:
    return [mp.mpf(1), mp.mpf(0), mp.mpf(0), mp.mpf(0), mp.mpf(0), mp.mpf(0)]


def _h3_t0() -> Vec6:
    return [mp.mpf(0), mp.mpf(1), mp.mpf(0), mp.mpf(0), mp.mpf(0), mp.mpf(0)]


def _h3_t1() -> Vec6:
    return [mp.mpf(0), mp.mpf(0), mp.mpf(1), mp.mpf(0), mp.mpf(0), mp.mpf(0)]


def _h3_t0_inv(h_val: mp.mpf) -> Vec6:
    return [-h_val, mp.mpf(1), mp.mpf(0), mp.mpf(0), mp.mpf(0), mp.mpf(0)]


def _h3_t1_inv(h_val: mp.mpf) -> Vec6:
    return [-h_val, mp.mpf(0), mp.mpf(1), mp.mpf(0), mp.mpf(0), mp.mpf(0)]


def _h3_add(x: Vec6, y: Vec6) -> Vec6:
    return [a + b for a, b in zip(x, y)]


def _h3_sub(x: Vec6, y: Vec6) -> Vec6:
    return [a - b for a, b in zip(x, y)]


def _h3_smul(r: mp.mpf, x: Vec6) -> Vec6:
    return [r * a for a in x]


def _h3_max_norm(x: Vec6) -> mp.mpf:
    return max((mp.fabs(a) for a in x), default=mp.mpf(0))


def _h3_mul_t0(h_val: mp.mpf, y: Vec6) -> Vec6:
    return [
        y[1],
        y[0] + h_val * y[1],
        y[3],
        y[2] + h_val * y[3],
        y[5],
        y[4] + h_val * y[5],
    ]


def _h3_mul_t1(h_val: mp.mpf, y: Vec6) -> Vec6:
    return [
        y[2],
        y[4],
        y[0] + h_val * y[2],
        y[5],
        y[1] + h_val * y[4],
        y[3] + h_val * y[5],
    ]


def _h3_mul(h_val: mp.mpf, x: Vec6, y: Vec6) -> Vec6:
    y0 = _h3_mul_t0(h_val, y)
    y1 = _h3_mul_t1(h_val, y)
    y01 = _h3_mul_t0(h_val, y1)
    y10 = _h3_mul_t1(h_val, y0)
    y010 = _h3_mul_t0(h_val, y10)
    acc = [mp.mpf(0)] * 6
    for coeff, basis_vec in zip(x, (y, y0, y1, y01, y10, y010)):
        acc = _h3_add(acc, _h3_smul(coeff, basis_vec))
    return acc


def _h3_zpow(h_val: mp.mpf, x: Vec6, x_inv: Vec6, k: int) -> Vec6:
    cur = _h3_one()
    base = x if k >= 0 else x_inv
    for _ in range(abs(k)):
        cur = _h3_mul(h_val, cur, base)
    return cur


def _h3_mirror_iso(h_val: mp.mpf, x: Vec6) -> Vec6:
    return [
        x[0]
        - h_val * (x[1] + x[2])
        + (h_val**2) * (x[3] + x[4])
        - ((h_val**3) + h_val) * x[5],
        x[1] - h_val * (x[3] + x[4]) + (h_val**2) * x[5],
        x[2] - h_val * (x[3] + x[4]) + (h_val**2) * x[5],
        x[3] - h_val * x[5],
        x[4] - h_val * x[5],
        x[5],
    ]


def _q_int_laurent(q_val: mp.mpf, qi_val: mp.mpf, level_n: int) -> mp.mpf:
    if level_n == 0:
        return mp.mpf(0)
    if level_n == 1:
        return mp.mpf(1)
    prev0 = mp.mpf(0)
    prev1 = mp.mpf(1)
    step_sum = q_val + qi_val
    for _ in range(2, level_n + 1):
        prev0, prev1 = prev1, step_sum * prev1 - prev0
    return prev1


def _ocneanu_trace_cleared(d_val: mp.mpf, h_val: mp.mpf, nz_val: mp.mpf, x: Vec6) -> mp.mpf:
    return (
        (d_val**2) * x[0]
        + (d_val * nz_val) * (x[1] + x[2])
        + (nz_val**2) * (x[3] + x[4])
        + (d_val * nz_val + h_val * (nz_val**2)) * x[5]
    )


def _ocneanu_trace_norm(q_val: mp.mpf, qi_val: mp.mpf, level_n: int, x: Vec6) -> mp.mpf:
    d_val = _q_int_laurent(q_val, qi_val, level_n)
    h_val = q_val - qi_val
    nz_val = q_val**level_n
    return _ocneanu_trace_cleared(d_val, h_val, nz_val, x) / (d_val**2)


def _hook_cheb(u_val: mp.mpf, m: int) -> mp.mpf:
    if m == 0:
        return mp.mpf(2)
    if m == 1:
        return u_val
    c0 = mp.mpf(2)
    c1 = u_val
    for _ in range(2, m + 1):
        c0, c1 = c1, u_val * c1 - c0
    return c1


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    set_compute_dps(WORK_DPS)
    zero = mp.mpf(0)
    one = mp.mpf(1)
    tol_str = "1e-80"
    exact_tol_str = "0"
    tol_mp = mp.mpf(tol_str)

    q0 = q_at(WORK_DPS)
    qi0 = one / q0
    h0 = q0 - qi0
    nh0 = qi0 - q0
    q2_0 = _q_int_laurent(q0, qi0, 2)
    q3_0 = _q_int_laurent(q0, qi0, 3)
    q4_0 = _q_int_laurent(q0, qi0, 4)
    q5_0 = _q_int_laurent(q0, qi0, 5)
    z_d0 = (q0**2) / q2_0
    z_30 = (q0**3) / q3_0
    u0 = one - (q0**2) - (qi0**2)

    # ── Section 1: Route 5A — B_3 / H_3(q_0) Garside + Cyclic Amphichirality across k = -6..+6 ──
    t0 = _h3_t0()
    t1 = _h3_t1()
    t0i = _h3_t0_inv(h0)
    t1i = _h3_t1_inv(h0)

    delta3 = _h3_mul(h0, _h3_mul(h0, t0, t1), t0)
    delta3_inv = _h3_mul(h0, _h3_mul(h0, t0i, t1i), t0i)
    w_conj = _h3_mul(h0, delta3, t0)
    w_conj_inv = _h3_mul(h0, t0i, delta3_inv)

    g_pos = _h3_mul(h0, t0, t1i)
    g_inv = _h3_mul(h0, t1, t0i)
    g_mir_hom = _h3_mul(h0, t0i, t1)
    g_mir_hom_inv = _h3_mul(h0, t1i, t0)
    g_mir_anti = _h3_mul(h0, t1, t0i)
    g_mir_anti_inv = _h3_mul(h0, t0, t1i)

    # Gluon unit in H_3(q_0^-1) (skein parameter -h_0 = q_0^-1 - q_0)
    g_negh_pos = _h3_mul(nh0, _h3_t0(), _h3_t1_inv(nh0))
    g_negh_inv = _h3_mul(nh0, _h3_t1(), _h3_t0_inv(nh0))

    max_conj_hom_err = zero
    max_conj_anti_err = zero
    max_mirror_iso_err = zero
    max_markov_bar_odd_err = zero
    max_cheb_formula_err = zero
    power_rows: list[dict[str, Any]] = []

    for k in range(-6, 7):
        gk_q = _h3_zpow(h0, g_pos, g_inv, k)
        gk_qi = _h3_zpow(nh0, g_negh_pos, g_negh_inv, k)
        gk_mir_hom = _h3_zpow(h0, g_mir_hom, g_mir_hom_inv, k)
        gk_mir_anti = _h3_zpow(h0, g_mir_anti, g_mir_anti_inv, k)

        conj_hom = _h3_mul(h0, _h3_mul(h0, w_conj, gk_mir_hom), w_conj_inv)
        conj_anti = _h3_mul(h0, _h3_mul(h0, delta3, gk_mir_anti), delta3_inv)
        iso_img = _h3_mirror_iso(h0, gk_qi)

        err_hom = _h3_max_norm(_h3_sub(conj_hom, gk_q))
        err_anti = _h3_max_norm(_h3_sub(conj_anti, gk_q))
        err_iso = _h3_max_norm(_h3_sub(iso_img, gk_mir_hom))
        max_conj_hom_err = max(max_conj_hom_err, err_hom)
        max_conj_anti_err = max(max_conj_anti_err, err_anti)
        max_mirror_iso_err = max(max_mirror_iso_err, err_iso)

        tr2_q = _ocneanu_trace_norm(q0, qi0, 2, gk_q)
        tr2_qi = _ocneanu_trace_norm(qi0, q0, 2, gk_qi)
        tr3_q = _ocneanu_trace_norm(q0, qi0, 3, gk_q)
        tr3_qi = _ocneanu_trace_norm(qi0, q0, 3, gk_qi)
        tr4_q = _ocneanu_trace_norm(q0, qi0, 4, gk_q)
        tr4_qi = _ocneanu_trace_norm(qi0, q0, 4, gk_qi)

        bar_odd_2 = mp.fabs(tr2_q - tr2_qi)
        bar_odd_3 = mp.fabs(tr3_q - tr3_qi)
        bar_odd_4 = mp.fabs(tr4_q - tr4_qi)
        max_markov_bar_odd_err = max(max_markov_bar_odd_err, bar_odd_2, bar_odd_3, bar_odd_4)

        ck_val = _hook_cheb(u0, abs(k))
        cheb_tr2 = ((q0**2 + qi0**2) + ck_val) / (q2_0**2)
        cheb_tr3 = ((q0**2 + qi0**2) * q5_0 + q2_0 * q4_0 * ck_val + one) / (q3_0**3)
        cheb_err = max(mp.fabs(tr2_q - cheb_tr2), mp.fabs(tr3_q - cheb_tr3))
        max_cheb_formula_err = max(max_cheb_formula_err, cheb_err)

        power_rows.append(
            {
                "k": k,
                "trM_level2_q0_85dps": fmt(tr2_q, OUT_DPS),
                "trM_level2_bar_odd_abs_85dps": fmt(bar_odd_2, OUT_DPS),
                "trM_level3_q0_85dps": fmt(tr3_q, OUT_DPS),
                "trM_level3_bar_odd_abs_85dps": fmt(bar_odd_3, OUT_DPS),
                "trM_level4_bar_odd_abs_85dps": fmt(bar_odd_4, OUT_DPS),
                "w_conj_residual_85dps": fmt(err_hom, OUT_DPS),
            }
        )

    sec1_max_err = max(max_conj_hom_err, max_conj_anti_err, max_mirror_iso_err)
    sec2_max_err = max(max_markov_bar_odd_err, max_cheb_formula_err)

    # ── Section 3: Chiral T(2, 9) = T_0^9 Asymmetry vs Balanced T(2, 9) + mirror(T(2, 9)) Singlet ──
    t29_q = _h3_one()
    t29_qi = _h3_one()
    for _ in range(9):
        t29_q = _h3_mul_t0(h0, t29_q)
        t29_qi = _h3_mul_t0(nh0, t29_qi)

    t29_tr2_q = _ocneanu_trace_norm(q0, qi0, 2, t29_q)
    t29_tr2_qi = _ocneanu_trace_norm(qi0, q0, 2, t29_qi)
    t29_tr3_q = _ocneanu_trace_norm(q0, qi0, 3, t29_q)
    t29_tr3_qi = _ocneanu_trace_norm(qi0, q0, 3, t29_qi)
    t29_bar_odd_2 = t29_tr2_q - t29_tr2_qi
    t29_bar_odd_3 = t29_tr3_q - t29_tr3_qi

    t29_exact_diff2 = (
        (q0**11 - qi0**11) + mp.mpf(2) * (q0**9 - qi0**9) + (q0**7 - qi0**7)
    ) / (q2_0**2)
    t29_exact_diff3 = (
        (q0**13 - qi0**13)
        + mp.mpf(2) * (q0**11 - qi0**11)
        + mp.mpf(3) * (q0**9 - qi0**9)
        + mp.mpf(2) * (q0**7 - qi0**7)
        + (q0**5 - qi0**5)
    ) / (q3_0**2)
    t29_formula_err = max(
        mp.fabs(t29_bar_odd_2 - t29_exact_diff2),
        mp.fabs(t29_bar_odd_3 - t29_exact_diff3),
    )

    bal_t29_q = _h3_add(t29_q, _h3_mirror_iso(h0, t29_qi))
    bal_t29_qi = _h3_add(t29_qi, _h3_mirror_iso(nh0, t29_q))
    bal_odd_2 = mp.fabs(
        _ocneanu_trace_norm(q0, qi0, 2, bal_t29_q) - _ocneanu_trace_norm(qi0, q0, 2, bal_t29_qi)
    )
    bal_odd_3 = mp.fabs(
        _ocneanu_trace_norm(q0, qi0, 3, bal_t29_q) - _ocneanu_trace_norm(qi0, q0, 3, bal_t29_qi)
    )
    bal_odd_4 = mp.fabs(
        _ocneanu_trace_norm(q0, qi0, 4, bal_t29_q) - _ocneanu_trace_norm(qi0, q0, 4, bal_t29_qi)
    )
    sec3_max_err = max(t29_formula_err, bal_odd_2, bal_odd_3, bal_odd_4)

    # ── Section 4: Exact SymPy Symbolic Certificate over Z[q, q^-1] & Ellis-Gaillard Separation ──
    q_sym = sp.Symbol("q", nonzero=True)
    qi_sym = 1 / q_sym
    h_sym = q_sym - qi_sym

    def _sp_mul_t0(hv: Any, yv: list[Any]) -> list[Any]:
        return [
            yv[1],
            yv[0] + hv * yv[1],
            yv[3],
            yv[2] + hv * yv[3],
            yv[5],
            yv[4] + hv * yv[5],
        ]

    def _sp_mul_t1(hv: Any, yv: list[Any]) -> list[Any]:
        return [
            yv[2],
            yv[4],
            yv[0] + hv * yv[2],
            yv[5],
            yv[1] + hv * yv[4],
            yv[3] + hv * yv[5],
        ]

    def _sp_mul(hv: Any, xv: list[Any], yv: list[Any]) -> list[Any]:
        y0 = _sp_mul_t0(hv, yv)
        y1 = _sp_mul_t1(hv, yv)
        y01 = _sp_mul_t0(hv, y1)
        y10 = _sp_mul_t1(hv, y0)
        y010 = _sp_mul_t0(hv, y10)
        out = [sp.Integer(0)] * 6
        for c_val, b_vec in zip(xv, (yv, y0, y1, y01, y10, y010)):
            out = [sp.simplify(a + c_val * b) for a, b in zip(out, b_vec)]
        return out

    sp_t0 = [0, 1, 0, 0, 0, 0]
    sp_t1 = [0, 0, 1, 0, 0, 0]
    sp_t0i = [-h_sym, 1, 0, 0, 0, 0]
    sp_t1i = [-h_sym, 0, 1, 0, 0, 0]
    sp_d3 = _sp_mul(h_sym, _sp_mul(h_sym, sp_t0, sp_t1), sp_t0)
    sp_d3i = _sp_mul(h_sym, _sp_mul(h_sym, sp_t0i, sp_t1i), sp_t0i)
    sp_w = _sp_mul(h_sym, sp_d3, sp_t0)
    sp_wi = _sp_mul(h_sym, sp_t0i, sp_d3i)
    sp_g = _sp_mul(h_sym, sp_t0, sp_t1i)
    sp_g_mir = _sp_mul(h_sym, sp_t0i, sp_t1)
    sp_conj = _sp_mul(h_sym, _sp_mul(h_sym, sp_w, sp_g_mir), sp_wi)

    sp_u = 1 - q_sym**2 - qi_sym**2
    sp_g2 = _sp_mul(h_sym, sp_g, sp_g)
    sp_g3 = _sp_mul(h_sym, sp_g2, sp_g)
    sp_one = [1, 0, 0, 0, 0, 0]
    sp_cubic = [
        sp.simplify(a3 - (sp_u + 1) * a2 + (sp_u + 1) * a1 - a0)
        for a3, a2, a1, a0 in zip(sp_g3, sp_g2, sp_g, sp_one)
    ]

    d_sym, hs_sym, nz_sym = sp.symbols("d h_s nz")
    xs_sym = list(sp.symbols("x0:6"))
    sp_iso = [
        xs_sym[0]
        - hs_sym * (xs_sym[1] + xs_sym[2])
        + (hs_sym**2) * (xs_sym[3] + xs_sym[4])
        - ((hs_sym**3) + hs_sym) * xs_sym[5],
        xs_sym[1] - hs_sym * (xs_sym[3] + xs_sym[4]) + (hs_sym**2) * xs_sym[5],
        xs_sym[2] - hs_sym * (xs_sym[3] + xs_sym[4]) + (hs_sym**2) * xs_sym[5],
        xs_sym[3] - hs_sym * xs_sym[5],
        xs_sym[4] - hs_sym * xs_sym[5],
        xs_sym[5],
    ]

    def _sp_tr_clr(dv: Any, hv: Any, nzv: Any, xv: list[Any]) -> Any:
        return sp.expand(
            (dv**2) * xv[0]
            + (dv * nzv) * (xv[1] + xv[2])
            + (nzv**2) * (xv[3] + xv[4])
            + (dv * nzv + hv * (nzv**2)) * xv[5]
        )

    sympy_exact_ok = (
        all(sp.simplify(a - b) == 0 for a, b in zip(sp_conj, sp_g))
        and all(c == 0 for c in sp_cubic)
        and sp.expand(
            _sp_tr_clr(d_sym, -hs_sym, nz_sym - d_sym * hs_sym, xs_sym)
            - _sp_tr_clr(d_sym, hs_sym, nz_sym, sp_iso)
        )
        == 0
    )

    # Literature radiative reference scale ONLY (not fitted, not an empirical model assertion):
    # Ellis-Gaillard (1979) / Khriplovich-Pospelov (1991) CKM radiative shift ~ 10^-16 vs
    # Abel et al. (2020) PSI nEDM bound |theta_bar| < 1.8e-10 once tree-level theta_QCD^tree = 0.
    ellis_gaillard_ckm_loop_scale = mp.mpf("1e-16")
    nedm_abel2020_upper_bound = mp.mpf("1.8e-10")
    radiative_headroom_ratio = nedm_abel2020_upper_bound / ellis_gaillard_ckm_loop_scale

    assertions: list[dict[str, Any]] = [
        {
            "name": "sm_wall5_b3_h3_garside_cyclic_amphichirality_w_mirror_gk_winv_eq_gk_k_neg6_to_6_95dps",
            "computed": fmt(sec1_max_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "GarsideAmphichiralityAndTreeLevelStrongCpVanishing.ArtinBraid3Presentation.amphichiralConjW_mirrorHom_and_anti_zpow",
            "passed": sec1_max_err <= tol_mp,
        },
        {
            "name": "sm_wall5_level2_level3_level4_ocneanu_markov_bar_odd_vanishing_and_chebyshev_closed_form_95dps",
            "computed": fmt(sec2_max_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "GarsideAmphichiralityAndTreeLevelStrongCpVanishing.ocneanuTraceLevelNCleared_gluonZPow_bar_even",
            "passed": sec2_max_err <= tol_mp,
        },
        {
            "name": "sm_wall5_single_chiral_t29_positive_bar_odd_vs_balanced_t29_plus_mirror_singlet_zero_95dps",
            "computed": fmt(sec3_max_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "GarsideAmphichiralityAndTreeLevelStrongCpVanishing.single_chiral_t29_bar_odd_positive_vs_balanced_singlet_zero",
            "passed": (
                sec3_max_err <= tol_mp
                and t29_bar_odd_2 > mp.mpf("1")
                and t29_bar_odd_3 > mp.mpf("1")
            ),
        },
        {
            "name": "sm_wall5_sympy_exact_laurent_amphichirality_cubic_annihilator_and_level_n_bar_equivariance",
            "computed": "1" if sympy_exact_ok else "0",
            "expected": "1",
            "tolerance": exact_tol_str,
            "source": "GarsideAmphichiralityAndTreeLevelStrongCpVanishing.level2_and_level3_gluonZPow_chebyshev_closed_form",
            "passed": sympy_exact_ok,
        },
    ]

    data: dict[str, Any] = {
        "issue": "#15319",
        "wall": "SM-Wall-5",
        "extends_pr": "#15273",
        "lean_module": "folio/quantum-observable-universe/lean/QOU/EightfoldWay/GarsideAmphichiralityAndTreeLevelStrongCpVanishing.lean",
        "audit_report": "docs/audits/2026-12-17-sm-wall5-garside-amphichirality-strong-cp.md",
        "anti_fit_declaration": {
            "policy": "NO FITTING, EXCEPT CAL-1/2/3",
            "fitted_parameters": 0,
            "selected": "none",
            "local_q_patch_note": (
                "q(x) > 1 varies locally across spacetime patches; q_0 = q_at(95) is evaluated "
                "strictly as our local proton-pinned ambient patch benchmark."
            ),
        },
        "substrate_benchmark_q0": {
            "q0_proton_85dps": fmt(q0, OUT_DPS),
            "qi0_inv_85dps": fmt(qi0, OUT_DPS),
            "h0_step_85dps": fmt(h0, OUT_DPS),
            "q2_laurent_85dps": fmt(q2_0, OUT_DPS),
            "q3_laurent_85dps": fmt(q3_0, OUT_DPS),
            "z_level2_convD_85dps": fmt(z_d0, OUT_DPS),
            "z_level3_su3_85dps": fmt(z_30, OUT_DPS),
            "u_hook_trace_1_minus_q2_minus_qi2_85dps": fmt(u0, OUT_DPS),
        },
        "section1_b3_h3_garside_cyclic_amphichirality": {
            "gluon_unit_word": "sigma_0 * sigma_1^-1",
            "borromean_baryon_core_word": "(sigma_0 * sigma_1^-1)^3",
            "garside_half_twist": "Delta_3 = sigma_0 * sigma_1 * sigma_0",
            "amphichiral_conjugator_W": "W = Delta_3 * sigma_0",
            "max_homomorphic_mirror_conjugacy_residual_k_neg6_to_6_85dps": fmt(
                max_conj_hom_err, OUT_DPS
            ),
            "max_antihomomorphic_mirror_conjugacy_residual_k_neg6_to_6_85dps": fmt(
                max_conj_anti_err, OUT_DPS
            ),
            "max_mirror_iso_h3_negh_to_h3_h_residual_85dps": fmt(max_mirror_iso_err, OUT_DPS),
        },
        "section2_universal_level_n_markov_strong_cp_vanishing": {
            "tree_level_theta_qcd_on_gluon_unit_subalgebra": "0",
            "universal_bar_equivariance_identity": "z_N(q) - z_N(q^-1) = (q^N - q^-N)/[N]_q = q - q^-1",
            "max_markov_bar_odd_residual_levels_2_3_4_k_neg6_to_6_85dps": fmt(
                max_markov_bar_odd_err, OUT_DPS
            ),
            "max_chebyshev_closed_form_residual_levels_2_3_85dps": fmt(
                max_cheb_formula_err, OUT_DPS
            ),
            "gluon_power_trace_table_k_neg6_to_6": power_rows,
        },
        "section3_chiral_t29_vs_balanced_singlet_dichotomy": {
            "single_chiral_t29_level2_trM_q0_85dps": fmt(t29_tr2_q, OUT_DPS),
            "single_chiral_t29_level2_trM_qi0_85dps": fmt(t29_tr2_qi, OUT_DPS),
            "single_chiral_t29_level2_bar_odd_diff_85dps": fmt(t29_bar_odd_2, OUT_DPS),
            "single_chiral_t29_level3_trM_q0_85dps": fmt(t29_tr3_q, OUT_DPS),
            "single_chiral_t29_level3_trM_qi0_85dps": fmt(t29_tr3_qi, OUT_DPS),
            "single_chiral_t29_level3_bar_odd_diff_85dps": fmt(t29_bar_odd_3, OUT_DPS),
            "balanced_t29_plus_mirror_level2_bar_odd_abs_85dps": fmt(bal_odd_2, OUT_DPS),
            "balanced_t29_plus_mirror_level3_bar_odd_abs_85dps": fmt(bal_odd_3, OUT_DPS),
            "balanced_t29_plus_mirror_level4_bar_odd_abs_85dps": fmt(bal_odd_4, OUT_DPS),
        },
        "section4_premise_separation_and_radiative_ew_reference": {
            "selected": "none",
            "narrowed_tree_level_premise": "AmphichiralGluonSingletVacuumPremise (0 instances)",
            "separated_radiative_premise": "ElectroweakLoopThetaBarResidualPremise (0 instances)",
            "literature_reference_only": True,
            "ellis_gaillard_1979_ckm_radiative_shift_order": fmt(
                ellis_gaillard_ckm_loop_scale, OUT_DPS
            ),
            "abel_2020_psi_nedm_theta_bar_upper_bound": fmt(
                nedm_abel2020_upper_bound, OUT_DPS
            ),
            "radiative_headroom_orders_of_magnitude_ratio": fmt(
                radiative_headroom_ratio, OUT_DPS
            ),
        },
    }
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run assertions without writing witness JSON",
    )
    args = parser.parse_args()

    t0 = time.monotonic()
    data, assertions = run_probe()
    elapsed_ms = int(round((time.monotonic() - t0) * 1000))

    passed_cnt = sum(1 for a in assertions if a["passed"])
    for a in assertions:
        mark = "PASS" if a["passed"] else "FAIL"
        print(
            f"  [{mark}] {a['name']}: computed={a['computed'][:34]} expected={a['expected'][:34]}"
        )
    print(f"All {passed_cnt}/{len(assertions)} assertions passed in {elapsed_ms} ms.")
    if passed_cnt != len(assertions):
        return 1

    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "eightfold_way"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "sm-wall5-garside-amphichirality-strong-cp",
            engine="mpmath",
            output_dir=out_dir,
            start_time=t0,
        )
        wb.set_description(
            "85-dps proton-pinned zero-fit verification witness for Tier-1 SM Wall 5: "
            "B_3 / H_3(R, q) Garside-cyclic amphichirality W * mirror(g^k) * W^-1 = g^k "
            "for all integer powers k of g = sigma_0 sigma_1^-1, universal level-N Ocneanu "
            "Markov bar-odd CP vanishing (theta_QCD^tree = 0), Chebyshev closed-form traces, "
            "and chiral T(2,9) vs balanced singlet cancellation (#15319)."
        )
        wb.set_audit_only("docs/audits/2026-12-17-sm-wall5-garside-amphichirality-strong-cp.md")
        wb.set_output_dps(OUT_DPS)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        q0_50_str = fmt(mp.mpf(data["substrate_benchmark_q0"]["q0_proton_85dps"]), 50)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("zero_fitting", True)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")
        for a in assertions:
            wb.add_assertion(
                a["name"],
                computed=a["computed"],
                expected=a["expected"],
                tolerance=a["tolerance"],
                source=a["source"],
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)} ({elapsed_ms} ms)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
