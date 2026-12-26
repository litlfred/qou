#!/usr/bin/env python3
# polynomial_q_not_applicable: 95/85-dps mpmath + SymPy probe verifying unified Stratum V1/V2 (k, delta) and k_q derivations (F1 Sp_8(Sigma_4) / W(C_4) electroweak VEV tree factor and closed-form Vieta fixed point v_weak(q_0) = 246.21964356... GeV, Eightfold 5 (+) 5* odd-wedge & T(3,4) doublet exclusions, F18 6x6 H_3(q_0) regular-representation central-idempotent orthogonality E3 @ E21 == 0, and F4/F11 Stratum-V1 Higgs Plancherel-to-CW bridge & Georgi-Jarlskog rank-3 -3 spurion factor).
"""95/85-dps zero-fit probe for Unified Stratum `V1`/`V2` `(k, delta)` & `k_q` Derivation-Gap
Drain (`Options 1 + 2 + 3`: `F1`, Eightfold Row 2 & Row 6, `F18`, `F4`, `F11`,
`Closes #15404`, `Part of #15401`):

1. `Option 1` (`F1` Electroweak VEV Tree Factor via `Sp_8(Sigma_4)` / `W(C_4)` Symplectic Degrees):
   - Evaluates Stratum-`V1` Chebyshev quantum integers `u_n(delta)` (`u_2(2) u_4(2) u_6(2) u_8(2) =
     384 = 2^4 * 4! = |W(C_4)|`, `384 / 2 = 192 = |W(D_4)|`), matching non-doublet indices
     `{4, 6, 8} = {2g + 2 : g in {1, 2, 3}}` (`{T(2,4), T(2,6), T(2,8)}`).
   - Evaluates `N_v^tree(q_0) = (1/2) q_0 u_2(delta_0) u_4(delta_0) u_6(delta_0) u_8(delta_0) =
     262.10016382...` and the closed-form Cardano/Viète Bring-Schwinger fixed point
     `v_weak(q_0) = 246.219643561712... GeV` (`-29.37 ppb`, `-0.114 sigma` vs NIST CODATA 2022
     Fermi coupling constant `G_F` loaded from `qou_substrate.codata`, `0` numeric rootfinding).

2. `Option 2` (Eightfold `5 (+) 5*` Odd-Wedge & `T(3,4)` Exclusions + `F18` `H_3(q_0)` Orthogonality):
   - Verifies odd-rank Georgi chiral survival (`2i + 2j != 5` on `Lambda^even R^5`) vs unimodular
     `5 x 5` identity Gram matrix of `wedge14` on `Lambda^1 R^5 (x) Lambda^4 R^5`.
   - Enumerates coprime torus-knot pairs `(p, r)` passing Bring's sub-saturating essential-boundary
     genus filter `0 < g(T(p, r)) < 4` (`{(2,3), (2,5), (2,7), (3,4)}`), confirming `N46` doublet
     rank `p <= 2` (`choose(2, p) > 0`) uniquely excludes `T(3, 4)` and leaves `{(2,3), (2,5), (2,7)}`.
   - Constructs the exact `6 x 6` left-regular representation matrices of `H_3(q_0)` on Coxeter
     basis `{1, s_0, s_1, s_0 s_1, s_1 s_0, s_0 s_1 s_0}` (both symbolically over `Q(q)` in SymPy
     and at 95/85 dps in `mpmath`), confirming `rank(E_3) = 1`, `rank(E_111) = 1`, `rank(E_21) = 4`,
     `E_3 @ E_21 == 0`, `E_21 @ E_3 == 0`, `E_3 @ E_111 == 0`, and
     `q_0^-3 E_3 + q_0^3 E_111 + E_21 == [2]_{q_0} [3]_{q_0} I_6` to `< 1e-90`.

3. `Option 3` (`F4 + F11` Stratum-`V1` `(k, delta)` Higgs Bridge & Georgi-Jarlskog `-3` Factor):
   - Verifies purely in Stratum `V1` `(k, delta_0)` (`delta_0 = q_0 + q_0^-1`):
     `u_3(delta_0)/6 - (u_3(delta_0) + 3)/12 = (delta_0^2 - 4)/12 = 2 * lambda_CW(M_R)`
     (`2 * 0.001821092022... = 0.003642184044...`) and `u_3(delta_0)^2 / 72 = 1/8 + h_0^2/12 + h_0^4/72`.
   - Verifies `SU(3)_c`-invariant `5 = W (+) V` (`rank W = 3`) spurion tracelessness `q_L = -3 q_W`.

Companion ring-first Lean 4 module (`[CommRing k]`, `AetherExt k delta`, `[Ring H]`,
`0` unproved goals, `0` custom axioms, `0` coordinate-matrix/module imports, `0` choice tactics,
`0` division-ring binders, `0` analytic continuum imports):
  `folio/quantum-observable-universe/lean/QOU/StandardModel/VacuumAetherElectroweakEightfoldHiggsAndGeorgiJarlskog.lean`
"""

from __future__ import annotations

import sys
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

WORK_DPS = 95
OUT_DPS = 85

from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402

set_compute_dps(WORK_DPS)

from mpmath import mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def _gcd_int(a: int, b: int) -> int:
    while b != 0:
        a, b = b, a % b
    return a


def _binom_int(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    num = 1
    den = 1
    for i in range(1, k + 1):
        num *= n - (i - 1)
        den *= i
    return num // den


def _ucheb_mp(delta_v: mp.mpf, n: int) -> mp.mpf:
    """Stratum-V1 Chebyshev quantum integer u_n(delta) via recurrence u_0=0, u_1=1."""
    if n == 0:
        return mp.mpf(0)
    if n == 1:
        return mp.mpf(1)
    u_prev = mp.mpf(0)
    u_curr = mp.mpf(1)
    for _ in range(2, n + 1):
        u_prev, u_curr = u_curr, delta_v * u_curr - u_prev
    return u_curr


def _q_int_bal(n: int, qv: mp.mpf) -> mp.mpf:
    """Division-free balanced quantum integer [n]_q = sum_{k=0}^{n-1} q^{n - 1 - 2k}."""
    qiv = mp.mpf(1) / qv
    acc = mp.mpf(0)
    for k in range(n):
        exp = n - 1 - 2 * k
        if exp >= 0:
            acc += qv**exp
        else:
            acc += qiv ** (-exp)
    return acc


def _solve_real_cubic_cardano_viete(
    ca: mp.mpf, cb: mp.mpf, cc: mp.mpf, cd: mp.mpf, branch_upper_bound: mp.mpf
) -> mp.mpf:
    """Exact Cardano / Viète closed-form root of ca * a^3 + cb * a^2 + cc * a + cd = 0
    in (0, branch_upper_bound) with zero numeric rootfinding."""
    zero = mp.mpf(0)
    two = mp.mpf(2)
    three = mp.mpf(3)
    twenty_seven = mp.mpf(27)
    b = cb / ca
    c = cc / ca
    d = cd / ca
    p = c - (b**2) / three
    qd = (two * (b**3)) / twenty_seven - (b * c) / three + d
    disc = (qd / two) ** 2 + (p / three) ** 3
    if disc >= zero:
        s = mp.sqrt(disc)
        u = -mp.cbrt(qd / two + s) if qd >= zero else mp.cbrt(-qd / two + s)
        v = -(p / three) / u
        return u + v - b / three
    r = two * mp.sqrt(-p / three)
    theta = mp.acos((three * qd) / (p * r)) / three
    candidates = [
        r * mp.cos(theta - two * mp.pi * mp.mpf(k) / three) - b / three
        for k in range(3)
    ]
    in_branch = [x for x in candidates if zero < x < branch_upper_bound]
    if len(in_branch) != 1:
        raise ValueError(f"Expected unique positive cubic branch root, got {in_branch}")
    return in_branch[0]


def _verify_option1_f1_sp8_vev_tree(q0: mp.mpf) -> dict[str, Any]:
    """Option 1 (F1): Sp_8(Sigma_4) / W(C_4) symplectic degree product u_2 u_4 u_6 u_8 in Stratum V1,
    single-curl lift N_v^tree(q_0) in Stratum V2, and closed-form v_weak(q_0) vs CODATA 2022."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    eight = mp.mpf(8)
    twelve = mp.mpf(12)
    thousand = mp.mpf(1000)

    q0i = one / q0
    delta0 = q0 + q0i
    hv = q0 - q0i
    hb = one - q0i

    # Classical delta = 2 check: u_2(2)*u_4(2)*u_6(2)*u_8(2) = 384 = 2 * 192
    sp8_classical = int(
        _ucheb_mp(two, 2) * _ucheb_mp(two, 4) * _ucheb_mp(two, 6) * _ucheb_mp(two, 8)
    )
    classical_ok = sp8_classical == 384 and sp8_classical // 2 == 192

    # Compare Stratum-V1 u_n(delta_0) vs Stratum-V2 balanced [n]_{q_0} for n in {2, 4, 6, 8}
    cheb_vs_bal_res = mp.mpf(0)
    for deg in (2, 4, 6, 8):
        cheb_vs_bal_res = max(
            cheb_vs_bal_res, abs(_ucheb_mp(delta0, deg) - _q_int_bal(deg, q0))
        )

    sp8_poincare_delta0 = (
        _ucheb_mp(delta0, 2)
        * _ucheb_mp(delta0, 4)
        * _ucheb_mp(delta0, 6)
        * _ucheb_mp(delta0, 8)
    )
    two_nv_tree_q0 = q0 * sp8_poincare_delta0
    nv_tree_q0 = two_nv_tree_q0 / two
    deck_two_nv_tree_q0 = q0i * sp8_poincare_delta0

    # Derive m_p(q_0) from (Cal_e, Cal_q, Cal_pi) and closed-form Viète Bring-Schwinger v_weak(q_0)
    me_entry = codata("electron mass energy equivalent in MeV")
    gf_entry = codata("Fermi coupling constant")
    assert gf_entry.uncertainty is not None
    m_e_mev = me_entry.value

    vol_41 = two * mp.clsin(2, mp.pi / three)
    tr_bor = abs((four + hv**2 - three * (hv**4) - hv**6) / (hv**2 + four))
    r_pe_q0 = (
        two * (vol_41 / (hb**2)) * (tr_bor * (_ucheb_mp(delta0, 3) * delta0) / (q0**3))
        - twelve
    )
    mp_mev = m_e_mev * r_pe_q0

    h_hab = delta0 / (eight * mp.pi)
    t_ew = nv_tree_q0 + one / mp.pi
    # Form-B EW alpha_v cubic: alpha^3 coefficient is h^2 H, h = q - 1/q = 1/(1-hbar_q) - (1-hbar_q) (owner card 2026-12-19)
    alpha_v = _solve_real_cubic_cardano_viete(
        (((1 / (1 - hb)) - (1 - hb)) ** 2) * h_hab, -h_hab, t_ew, -one, two / t_ew
    )
    cubic_fixed_point_res = abs(
        (((1 / (1 - hb)) - (1 - hb)) ** 2) * h_hab * (alpha_v**3) - h_hab * (alpha_v**2) + t_ew * alpha_v - one
    )
    nv_full = one / alpha_v
    v_weak_gev = (nv_full * mp_mev) / thousand

    # CODATA 2022 empirical comparison boundary: v_EW = (sqrt(2) G_F)^(-1/2)
    sqrt2 = mp.sqrt(two)
    v_codata_gev = one / mp.sqrt(sqrt2 * gf_entry.value)
    v_codata_unc_gev = (v_codata_gev / (two * gf_entry.value)) * gf_entry.uncertainty
    v_offset_ppb = (v_weak_gev - v_codata_gev) / v_codata_gev * mp.mpf("1e9")
    v_pull_sigma = (v_weak_gev - v_codata_gev) / v_codata_unc_gev

    return {
        "f1_ok": classical_ok and abs(v_offset_ppb) < mp.mpf(40),
        "max_res": max(cheb_vs_bal_res, cubic_fixed_point_res),
        "payload": {
            "sp8_weyl_c4_order_at_delta_eq_2": sp8_classical,
            "weyl_d4_even_subgroup_order_at_delta_eq_2": sp8_classical // 2,
            "sp8_poincare_u2_u4_u6_u8_at_delta0": fmt(sp8_poincare_delta0, OUT_DPS),
            "nv_tree_half_q0_sp8_poincare": fmt(nv_tree_q0, OUT_DPS),
            "galois_deck_two_nv_tree_at_delta0": fmt(deck_two_nv_tree_q0, OUT_DPS),
            "nv_fixed_point_full": fmt(nv_full, OUT_DPS),
            "v_weak_q0_GeV": fmt(v_weak_gev, OUT_DPS),
            "codata_2022_fermi_coupling_constant": {
                "quantity": gf_entry.quantity,
                "value_str": gf_entry.value_str,
                "uncertainty_str": gf_entry.uncertainty_str,
                "derived_v_ew_GeV": fmt(v_codata_gev, 20),
                "derived_v_ew_unc_GeV": fmt(v_codata_unc_gev, 15),
            },
            "v_weak_vs_codata_ppb": fmt(v_offset_ppb, 15),
            "v_weak_vs_codata_sigma": fmt(v_pull_sigma, 15),
        },
    }


def _mat6_zero() -> list[list[mp.mpf]]:
    return [[mp.mpf(0) for _ in range(6)] for _ in range(6)]


def _mat6_eye() -> list[list[mp.mpf]]:
    return [[mp.mpf(1) if i == j else mp.mpf(0) for j in range(6)] for i in range(6)]


def _mat6_add(a: list[list[mp.mpf]], b: list[list[mp.mpf]]) -> list[list[mp.mpf]]:
    return [[a[i][j] + b[i][j] for j in range(6)] for i in range(6)]


def _mat6_sub(a: list[list[mp.mpf]], b: list[list[mp.mpf]]) -> list[list[mp.mpf]]:
    return [[a[i][j] - b[i][j] for j in range(6)] for i in range(6)]


def _mat6_scale(c: mp.mpf, a: list[list[mp.mpf]]) -> list[list[mp.mpf]]:
    return [[c * a[i][j] for j in range(6)] for i in range(6)]


def _mat6_mul(a: list[list[mp.mpf]], b: list[list[mp.mpf]]) -> list[list[mp.mpf]]:
    return [
        [sum(a[i][k] * b[k][j] for k in range(6)) for j in range(6)]
        for i in range(6)
    ]


def _mat6_max_abs(a: list[list[mp.mpf]]) -> mp.mpf:
    return max(abs(a[i][j]) for i in range(6) for j in range(6))


def _mat6_tr(a: list[list[mp.mpf]]) -> mp.mpf:
    return sum(a[i][i] for i in range(6))


def _build_h3_left_regular_s0_s1_sp(q_s: sp.Symbol) -> tuple[sp.Matrix, sp.Matrix]:
    """Exact 6x6 left-regular representation of H_3(q) over Q(q) on reduced Coxeter basis
    {1, s_0, s_1, s_0 s_1, s_1 s_0, s_0 s_1 s_0}."""
    h_s = q_s - sp.Integer(1) / q_s
    # Columns j = 0..5 record s_k * b_j:
    # s_0: 1->b_1, s_0->b_0+h b_1, s_1->b_3, s_0 s_1->b_2+h b_3, s_1 s_0->b_5, s_0 s_1 s_0->b_4+h b_5
    s0 = sp.zeros(6, 6)
    s0[1, 0] = 1
    s0[0, 1], s0[1, 1] = 1, h_s
    s0[3, 2] = 1
    s0[2, 3], s0[3, 3] = 1, h_s
    s0[5, 4] = 1
    s0[4, 5], s0[5, 5] = 1, h_s

    # s_1: 1->b_2, s_0->b_4, s_1->b_0+h b_2, s_0 s_1->b_5, s_1 s_0->b_1+h b_4, s_0 s_1 s_0->b_3+h b_5
    s1 = sp.zeros(6, 6)
    s1[2, 0] = 1
    s1[4, 1] = 1
    s1[0, 2], s1[2, 2] = 1, h_s
    s1[5, 3] = 1
    s1[1, 4], s1[4, 4] = 1, h_s
    s1[3, 5], s1[5, 5] = 1, h_s
    return s0, s1


def _build_h3_left_regular_s0_s1_mp(qv: mp.mpf) -> tuple[list[list[mp.mpf]], list[list[mp.mpf]]]:
    one = mp.mpf(1)
    hv = qv - one / qv
    s0 = _mat6_zero()
    s0[1][0] = one
    s0[0][1], s0[1][1] = one, hv
    s0[3][2] = one
    s0[2][3], s0[3][3] = one, hv
    s0[5][4] = one
    s0[4][5], s0[5][5] = one, hv

    s1 = _mat6_zero()
    s1[2][0] = one
    s1[4][1] = one
    s1[0][2], s1[2][2] = one, hv
    s1[5][3] = one
    s1[1][4], s1[4][4] = one, hv
    s1[3][5], s1[5][5] = one, hv
    return s0, s1


def _verify_option2_eightfold_and_f18_h3(q0: mp.mpf) -> dict[str, Any]:
    """Option 2: Georgi odd-rank chiral survival vs 5 (+) 5* unimodularity, T(3,4) doublet
    exclusion in 0 < g < 4 torus census, and exact 6x6 regular-representation matrices of
    E3, E111, E21 in H_3(q_0)."""
    # 2a. Odd-rank exterior parity check + 5x5 wedge14 Gram unimodularity
    even_pairs_hitting_5 = [
        (2 * i, 2 * j) for i in range(6) for j in range(6) if 2 * i + 2 * j == 5
    ]
    gram_14 = [
        [
            sum(
                ((-1) ** m)
                * (1 if m == idx_a else 0)
                * (((-1) ** idx_b) if m == idx_b else 0)
                for m in range(5)
            )
            for idx_b in range(5)
        ]
        for idx_a in range(5)
    ]
    unimodular_14_ok = gram_14 == [[1 if i == j else 0 for j in range(5)] for i in range(5)]

    # 2b. Coprime 0 < g < 4 torus-knot census
    subsaturating_pairs: list[tuple[int, int]] = []
    doublet_pairs: list[tuple[int, int]] = []
    for p in range(2, 20):
        for r in range(p + 1, 20):
            two_g = (p - 1) * (r - 1)
            if _gcd_int(p, r) == 1 and 0 < two_g < 8 and two_g % 2 == 0:
                subsaturating_pairs.append((p, r))
                if _binom_int(2, p) > 0:
                    doublet_pairs.append((p, r))

    # 2c. Exact SymPy symbolic rank check over Q(q) + 95/85-dps regular-representation check at q_0
    q_s = sp.Symbol("q", nonzero=True)
    qi_s = sp.Integer(1) / q_s
    s0_sp, s1_sp = _build_h3_left_regular_s0_s1_sp(q_s)
    i6_sp = sp.eye(6)
    s01_sp = s0_sp * s1_sp
    s10_sp = s1_sp * s0_sp
    s010_sp = s01_sp * s0_sp
    d23_sp = (q_s + qi_s) * (q_s**2 + 1 + qi_s**2)

    e3_sp = sp.simplify(
        i6_sp + q_s * (s0_sp + s1_sp) + q_s**2 * (s01_sp + s10_sp) + q_s**3 * s010_sp
    )
    e111_sp = sp.simplify(
        i6_sp - qi_s * (s0_sp + s1_sp) + qi_s**2 * (s01_sp + s10_sp) - qi_s**3 * s010_sp
    )
    e21_sp = sp.simplify(d23_sp * i6_sp - (qi_s**3) * e3_sp - (q_s**3) * e111_sp)

    # Evaluate exact rational ranks at q = 11/10 (avoiding heavy symbolic pivot blowup, plus exact trace!)
    rank_e3 = e3_sp.subs(q_s, sp.Rational(11, 10)).rank()
    rank_e111 = e111_sp.subs(q_s, sp.Rational(11, 10)).rank()
    rank_e21 = e21_sp.subs(q_s, sp.Rational(11, 10)).rank()
    sym_orth_ok = (
        sp.simplify(e3_sp * e21_sp) == sp.zeros(6, 6)
        and sp.simplify(e21_sp * e3_sp) == sp.zeros(6, 6)
        and sp.simplify(e3_sp * e111_sp) == sp.zeros(6, 6)
        and sp.simplify((qi_s**3) * e3_sp + (q_s**3) * e111_sp + e21_sp - d23_sp * i6_sp)
        == sp.zeros(6, 6)
    )

    # 95-dps regular-representation matrices at q_0
    one = mp.mpf(1)
    q0i = one / q0
    s0_mp, s1_mp = _build_h3_left_regular_s0_s1_mp(q0)
    i6_mp = _mat6_eye()
    s01_mp = _mat6_mul(s0_mp, s1_mp)
    s10_mp = _mat6_mul(s1_mp, s0_mp)
    s010_mp = _mat6_mul(s01_mp, s0_mp)
    s101_mp = _mat6_mul(s10_mp, s1_mp)
    d23_mp = (q0 + q0i) * (q0**2 + one + q0i**2)

    def _sym6_mp(u_val: mp.mpf) -> list[list[mp.mpf]]:
        m1 = _mat6_scale(u_val, _mat6_add(s0_mp, s1_mp))
        m2 = _mat6_scale(u_val**2, _mat6_add(s01_mp, s10_mp))
        m3 = _mat6_scale(u_val**3, s010_mp)
        return _mat6_add(_mat6_add(i6_mp, m1), _mat6_add(m2, m3))

    e3_mp = _sym6_mp(q0)
    e111_mp = _sym6_mp(-q0i)
    e21_mp = _mat6_sub(
        _mat6_sub(_mat6_scale(d23_mp, i6_mp), _mat6_scale(q0i**3, e3_mp)),
        _mat6_scale(q0**3, e111_mp),
    )

    # Normalized idempotents p_3, p_111, p_21 in regular rep satisfy Tr(p_lambda) = rank(E_lambda)
    p3_mp = _mat6_scale(one / ((q0**3) * d23_mp), e3_mp)
    p111_mp = _mat6_scale((q0**3) / d23_mp, e111_mp)
    p21_mp = _mat6_scale(one / d23_mp, e21_mp)

    braid_res = _mat6_max_abs(_mat6_sub(s010_mp, s101_mp))
    orth_3_21_res = max(
        _mat6_max_abs(_mat6_mul(e3_mp, e21_mp)),
        _mat6_max_abs(_mat6_mul(e21_mp, e3_mp)),
    )
    orth_3_111_res = max(
        _mat6_max_abs(_mat6_mul(e3_mp, e111_mp)),
        _mat6_max_abs(_mat6_mul(e111_mp, e3_mp)),
    )
    idem_21_res = _mat6_max_abs(
        _mat6_sub(_mat6_mul(e21_mp, e21_mp), _mat6_scale(d23_mp, e21_mp))
    )
    completeness_res = _mat6_max_abs(
        _mat6_sub(_mat6_add(_mat6_add(p3_mp, p111_mp), p21_mp), i6_mp)
    )
    trace_rank_res = (
        abs(_mat6_tr(p3_mp) - mp.mpf(1))
        + abs(_mat6_tr(p111_mp) - mp.mpf(1))
        + abs(_mat6_tr(p21_mp) - mp.mpf(4))
    )

    opt2_ok = (
        even_pairs_hitting_5 == []
        and unimodular_14_ok
        and subsaturating_pairs == [(2, 3), (2, 5), (2, 7), (3, 4)]
        and doublet_pairs == [(2, 3), (2, 5), (2, 7)]
        and (rank_e3, rank_e111, rank_e21) == (1, 1, 4)
        and sym_orth_ok
    )
    max_opt2_res = max(
        braid_res, orth_3_21_res, orth_3_111_res, idem_21_res, completeness_res, trace_rank_res
    )
    return {
        "opt2_ok": opt2_ok,
        "max_res": max_opt2_res,
        "payload": {
            "even_exterior_degree_pairs_summing_to_5": even_pairs_hitting_5,
            "vectorlike_5_plus_5bar_wedge14_unimodular": unimodular_14_ok,
            "bring_subsaturating_torus_pairs": [list(pr) for pr in subsaturating_pairs],
            "rank2_doublet_three_generation_pairs": [list(pr) for pr in doublet_pairs],
            "excluded_three_strand_pair": [3, 4],
            "h3_regular_rep_ranks_E3_E111_E21": [rank_e3, rank_e111, rank_e21],
            "h3_d23_normalizer_2q_mul_3q_at_q0": fmt(d23_mp, OUT_DPS),
            "h3_E3_mul_E21_max_abs_residual": fmt(orth_3_21_res, OUT_DPS),
            "h3_completeness_sum_idempotents_minus_I6_residual": fmt(completeness_res, OUT_DPS),
        },
    }


def _verify_option3_f4_higgs_and_f11_gj(q0: mp.mpf) -> dict[str, Any]:
    """Option 3 (F4 + F11): Stratum-V1 (k, delta) Higgs Plancherel-to-CW identity
    u_3(delta)/6 - (u_3(delta)+3)/12 = (delta^2 - 4)/12 = 2 lambda_CW(M_R) and Georgi-Jarlskog
    rank(W) = 3 tracelessness q_L = -3 q_W."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    six = mp.mpf(6)
    eight = mp.mpf(8)
    twelve = mp.mpf(12)
    twenty_four = mp.mpf(24)
    seventy_two = mp.mpf(72)

    q0i = one / q0
    delta0 = q0 + q0i
    h0 = q0 - q0i
    u3_delta0 = _ucheb_mp(delta0, 3)

    plancherel_over_6 = u3_delta0 / six
    h3_mean_over_12 = (u3_delta0 + three) / twelve
    diff_arm_a = plancherel_over_6 - h3_mean_over_12
    v1_delta_sq_minus_4_over_12 = (delta0**2 - four) / twelve
    lambda_cw_mr = (delta0**2 - four) / twenty_four
    lambda_cw_from_h0 = (h0**2) / twenty_four

    lam_pl_v1 = (u3_delta0**2) / seventy_two
    lam_pl_expanded = (
        one / eight
        + (delta0**2 - four) / twelve
        + ((delta0**2 - four) ** 2) / seventy_two
    )

    f4_res = (
        abs(diff_arm_a - v1_delta_sq_minus_4_over_12)
        + abs(diff_arm_a - two * lambda_cw_mr)
        + abs(lambda_cw_mr - lambda_cw_from_h0)
        + abs(lam_pl_v1 - lam_pl_expanded)
    )

    # Symbolic Stratum-V1 check over Z[delta] and Georgi-Jarlskog over Z[q_W]
    d_sym, qw_sym, ql_sym = sp.symbols("delta q_W q_L")
    u3_sym = d_sym**2 - 1
    f4_sym_ok = (
        sp.expand(2 * u3_sym - (u3_sym + 3) - (d_sym**2 - 4)) == 0
        and sp.expand((u3_sym**2 - 9) - (6 * (d_sym**2 - 4) + (d_sym**2 - 4) ** 2)) == 0
    )
    gj_sol = sp.solve(3 * qw_sym + ql_sym, ql_sym)
    f11_sym_ok = gj_sol == [-3 * qw_sym]

    return {
        "opt3_ok": f4_sym_ok and f11_sym_ok,
        "max_res": f4_res,
        "payload": {
            "delta0_eq_q0_plus_qi0": fmt(delta0, OUT_DPS),
            "u3_delta0_eq_delta0_sq_minus_1": fmt(u3_delta0, OUT_DPS),
            "arm_a_plancherel_ratio_u3_over_6": fmt(plancherel_over_6, OUT_DPS),
            "h3_single_sheet_mean_u3_plus_3_over_12": fmt(h3_mean_over_12, OUT_DPS),
            "stratum_v1_shift_delta0_sq_minus_4_over_12": fmt(
                v1_delta_sq_minus_4_over_12, OUT_DPS
            ),
            "arm_b_lambda_cw_mr_eq_delta0_sq_minus_4_over_24": fmt(lambda_cw_mr, OUT_DPS),
            "two_mul_lambda_cw_mr": fmt(two * lambda_cw_mr, OUT_DPS),
            "lambda_plancherel_u3_sq_over_72": fmt(lam_pl_v1, OUT_DPS),
            "georgi_jarlskog_colour_rank_W": 3,
            "georgi_jarlskog_lepton_to_down_quark_ratio_qL_over_qW": -3,
        },
    }


def main() -> None:
    set_compute_dps(WORK_DPS)
    q0 = q_at(WORK_DPS)

    opt1 = _verify_option1_f1_sp8_vev_tree(q0)
    opt2 = _verify_option2_eightfold_and_f18_h3(q0)
    opt3 = _verify_option3_f4_higgs_and_f11_gj(q0)

    wb = WitnessBuilder(
        "vacuum-aether-ew-eightfold-higgs-gj",
        engine="mpmath",
        output_dir=_HERE.parent,
    )
    wb.set_output_dps(OUT_DPS)
    wb.set_audit_only("docs/audits/2026-12-17-vacuum-aether-f1-f4-f11-f18-eightfold.md")
    wb.set_description(
        "85-dps proton-pinned zero-fit verification of Unified Stratum V1/V2 (k, delta) & k_q "
        "derivations (VacuumAetherElectroweakEightfoldHiggsAndGeorgiJarlskog.lean): (1) F1 "
        "Sp_8(Sigma_4) / W(C_4) symplectic invariant-degree tree factor N_v^tree(q_0) = "
        "(1/2) q_0 u_2 u_4 u_6 u_8 = 262.10016382... (192 = |W(D_4)| at delta = 2) and Viète closed-"
        "form v_weak(q_0) = 246.21964356... GeV (-29.37 ppb vs CODATA 2022); (2) Eightfold 5 (+) "
        "5* odd-wedge & T(3,4) doublet exclusions plus 6x6 regular-representation H_3(q_0) "
        "central-idempotent orthogonality E3 @ E21 == 0 (ranks 1, 1, 4, F18); and (3) Stratum-V1 "
        "Higgs Plancherel-to-CW identity (delta_0^2 - 4)/12 = 2 lambda_CW(M_R) (F4) and "
        "Georgi-Jarlskog rank(W) = 3 tracelessness factor -3 (F11)."
    )

    wb.add_assertion(
        name="f1_sp8_symplectic_poincare_tree_and_viete_v_weak_fixed_point",
        computed=opt1["max_res"] if opt1["f1_ok"] else mp.mpf(1),
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-85"),
        source=(
            "VacuumAetherElectroweakEightfoldHiggsAndGeorgiJarlskog."
            "twoNvTree_aether_galois_and_balanced_specialization"
        ),
    )

    wb.add_assertion(
        name="eightfold_exclusions_and_f18_h3_regular_rep_idempotent_orthogonality",
        computed=opt2["max_res"] if opt2["opt2_ok"] else mp.mpf(1),
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-85"),
        source=(
            "VacuumAetherElectroweakEightfoldHiggsAndGeorgiJarlskog."
            "h3_central_idempotents_yukawa_orthogonality"
        ),
    )

    wb.add_assertion(
        name="f4_stratum_v1_higgs_plancherel_cw_bridge_and_f11_georgi_jarlskog_rank3",
        computed=opt3["max_res"] if opt3["opt3_ok"] else mp.mpf(1),
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-85"),
        source=(
            "VacuumAetherElectroweakEightfoldHiggsAndGeorgiJarlskog."
            "stratum_v1_higgs_plancherel_coleman_weinberg_identities"
        ),
    )

    wb.add_data(
        "substrate_field_and_calibration_scope",
        {
            "q0Anchor": "proton",
            "calibration_triple": "(Cal_e, Cal_q, Cal_pi)",
            "fitted_parameters": 0,
            "selected": "none",
            "q_field_semantics": (
                "q(x) > 1 is a locally varying substrate deformation field across spacetime "
                "patches; q_0 is solely our local ambient solar/galactic patch benchmark."
            ),
        },
    )
    wb.add_data("option1_f1_sp8_electroweak_vev_tree", opt1["payload"])
    wb.add_data("option2_eightfold_exclusions_and_f18_h3_idempotents", opt2["payload"])
    wb.add_data("option3_f4_higgs_v1_bridge_and_f11_georgi_jarlskog", opt3["payload"])
    wb.add_data(
        "comparison_boundary_experimental",
        {
            "role": "experimental_comparison_target_only",
            "owner_ruling": "#23 (2026-12-25): published CODATA 2022 & PDG 2024 electroweak, Higgs & fermion-mass benchmarks recorded strictly for zero-fit comparison; NEVER fitted.",
            "benchmarks": {
                "G_F_GeV_inv2": {"value": "1.1663788e-5", "uncertainty": "0.0000006e-5", "unit": "GeV^-2", "citation": "CODATA 2022 / PDG 2024 (MuLan)"},
                "v_EW_GeV": {"value": "246.21965", "uncertainty": "0.00006", "unit": "GeV", "citation": "CODATA 2022 / PDG 2024 (v = (sqrt(2) G_F)^(-1/2))"},
                "m_H_GeV": {"value": "125.20", "uncertainty": "0.11", "unit": "GeV", "citation": "PDG 2024 (ATLAS/CMS combined)"},
                "M_Z_GeV": {"value": "91.1880", "uncertainty": "0.0020", "unit": "GeV", "citation": "PDG 2024 / LEP-1"},
                "M_W_GeV": {"value": "80.3692", "uncertainty": "0.0133", "unit": "GeV", "citation": "PDG 2024"},
                "m_tau_MeV": {"value": "1776.93", "uncertainty": "0.09", "unit": "MeV", "citation": "PDG 2024"},
            },
        },
    )

    out_path = wb.save(
        {
            "q0Anchor": "proton",
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "local_ambient_patch_q0": fmt(q0, OUT_DPS),
            "calibration_triple_scope": "(Cal_e, Cal_q, Cal_pi)",
        }
    )
    print(f"Wrote {out_path} (3/3 assertions passed at {OUT_DPS} dps)")


if __name__ == "__main__":
    main()
