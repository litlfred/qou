#!/usr/bin/env python3
"""85-dps proton-pinned zero-fit verification probe for the Standard Model derivation-gap drain:
Weinberg gamma-Z rotation operator & Higgs-VEV photon stabilizer (qou-4b84), fermion vector/axial
split & purely left-handed nu-nubar-Z neutral current (qou-cyna), universal tree-level FCNC absence
& Glashow-Iliopoulos-Maiani mechanism (qou-79ra), and Georgi-Glashow Lambda^{even}(5) Weinberg
trace ratio 3/8 + fundamental 5 trace 4/3 (qou-zd6l).

Companion Stage-T2 Lean 4 module ([CommRing R], 0 sorry, 0 custom axioms, 0 Matrix, 0 Classical,
0 [Field], 0 R/C, 0 measured literals):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/WeinbergRotationAndTreeLevelGIM.lean

Audit report:
  - docs/audits/2026-12-16-sm-weinberg-gim-derivation-drain.md

Strict precision and anti-fit invariants (NO FITTING, EXCEPT CAL-1/2/3):
  - Working precision: WORK_DPS = 95 (>= 85 dps) via set_compute_dps(WORK_DPS), serialized at
    OUT_DPS = 85.
  - Anchor: proton pin q_0 = q_at(WORK_DPS) (q0Anchor = "proton").
  - Zero float64 entry points (QOU_WITNESS_STRICT_FLOAT64=1 clean; all assertions serialized as
    85-dps strings).
  - Zero numeric root finders, quadratures, ODE solvers, grid scans, or fits: Bring-Schwinger
    cubics use closed-form Cardano/Vieta roots, 3-generation skew-Cayley transforms use exact
    closed-form Cramer/Cayley algebra in both Fraction and 95-dps mpmath, and multi-scale
    Weinberg evaluations record selected = "none".
"""

from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import argparse
import sys
import time
from fractions import Fraction
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from mpmath import mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85


def _binom_int(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    num = 1
    for i in range(k):
        num = num * (n - i) // (i + 1)
    return num


def _qbal(k: int, qv: mp.mpf) -> mp.mpf:
    one = mp.mpf(1)
    return (qv ** k - qv ** (-k)) / (qv - one / qv)


def _two_mul_plancherel(m: int, hv: mp.mpf) -> mp.mpf:
    acc = mp.mpf(0)
    for j in range(m + 1):
        acc += mp.mpf(_binom_int(m + j, 2 * j)) * (hv ** (2 * j))
    return acc


def _solve_real_cubic_closed_form(
    ca: mp.mpf, cb: mp.mpf, cc: mp.mpf, cd: mp.mpf, branch_upper_bound: mp.mpf
) -> mp.mpf:
    """Exact Cardano / Vieta closed-form root of ca * a^3 + cb * a^2 + cc * a + cd = 0
    in (0, branch_upper_bound) with zero numerical root-finding."""
    zero = mp.mpf(0)
    two = mp.mpf(2)
    three = mp.mpf(3)
    twenty_seven = mp.mpf(27)
    b = cb / ca
    c = cc / ca
    d = cd / ca
    p = c - (b ** 2) / three
    q = (two * (b ** 3)) / twenty_seven - (b * c) / three + d
    disc = (q / two) ** 2 + (p / three) ** 3
    shift = -b / three

    candidates: list[mp.mpf] = []
    if disc < zero:
        r_amp = two * mp.sqrt(-p / three)
        arg = (-q / two) / mp.sqrt(-(p ** 3) / twenty_seven)
        if arg > mp.mpf(1):
            arg = mp.mpf(1)
        elif arg < mp.mpf(-1):
            arg = mp.mpf(-1)
        phi = mp.acos(arg)
        for k_idx in range(3):
            y_k = r_amp * mp.cos((phi + two * mp.pi * mp.mpf(k_idx)) / three)
            candidates.append(y_k + shift)
    else:
        sqrt_disc = mp.sqrt(disc)
        u_raw = -q / two + sqrt_disc
        v_raw = -q / two - sqrt_disc
        u_cbrt = mp.cbrt(u_raw) if u_raw >= zero else -mp.cbrt(-u_raw)
        v_cbrt = mp.cbrt(v_raw) if v_raw >= zero else -mp.cbrt(-v_raw)
        candidates.append(u_cbrt + v_cbrt + shift)

    in_branch = [r for r in candidates if zero < r < branch_upper_bound]
    if len(in_branch) != 1:
        raise RuntimeError(f"Expected unique cubic root in (0, {branch_upper_bound}), got {in_branch}")
    return in_branch[0]


def _mat3_mul(a: list[list[Any]], b: list[list[Any]], zero: Any) -> list[list[Any]]:
    out = [[zero for _ in range(3)] for _ in range(3)]
    for i in range(3):
        for j in range(3):
            acc = zero
            for k in range(3):
                acc = acc + a[i][k] * b[k][j]
            out[i][j] = acc
    return out


def _mat3_transpose(a: list[list[Any]]) -> list[list[Any]]:
    return [[a[j][i] for j in range(3)] for i in range(3)]


def _skew_cayley_so3(x: Any, y: Any, z: Any, one: Any, two: Any) -> list[list[Any]]:
    """Closed-form skew-Cayley orthogonal operator U = (I - A)(I + A)^{-1} for
    A = [[0, x, y], [-x, 0, z], [-y, -z, 0]], det(I + A) = 1 + x^2 + y^2 + z^2."""
    denom = one + x * x + y * y + z * z
    xx = x * x
    yy = y * y
    zz = z * z
    return [
        [
            (one + zz - xx - yy) / denom,
            (-two * x - two * y * z) / denom,
            (-two * y + two * x * z) / denom,
        ],
        [
            (two * x - two * y * z) / denom,
            (one + yy - xx - zz) / denom,
            (-two * z - two * x * y) / denom,
        ],
        [
            (two * y + two * x * z) / denom,
            (two * z - two * x * y) / denom,
            (one + xx - yy - zz) / denom,
        ],
    ]


def _verify_lambda_even_5_and_fund_5() -> dict[str, Any]:
    """Exact integer verification of qou-zd6l: 16-state Lambda^{even}(5) and 5-state fundamental 5."""
    # (name, ext_deg, six_t3, six_y, six_q)
    states_16: list[tuple[str, int, int, int, int]] = [
        ("nuRc", 0, 0, 0, 0),
        ("uLr", 2, 3, 1, 4),
        ("uLg", 2, 3, 1, 4),
        ("uLb", 2, 3, 1, 4),
        ("dLr", 2, -3, 1, -2),
        ("dLg", 2, -3, 1, -2),
        ("dLb", 2, -3, 1, -2),
        ("uRcr", 2, 0, -4, -4),
        ("uRcg", 2, 0, -4, -4),
        ("uRcb", 2, 0, -4, -4),
        ("eRc", 2, 0, 6, 6),
        ("dRcr", 4, 0, 2, 2),
        ("dRcg", 4, 0, 2, 2),
        ("dRcb", 4, 0, 2, 2),
        ("nuL", 4, 3, -3, 0),
        ("eL", 4, -3, -3, -6),
    ]
    assert len(states_16) == 16
    for name, deg, t3_6, y_6, q_6 in states_16:
        assert deg in (0, 2, 4), name
        assert q_6 == t3_6 + y_6, f"Gell-Mann-Nishijima failed on {name}"

    deg_counts = {
        d: sum(1 for s in states_16 if s[1] == d)
        for d in (0, 2, 4)
    }
    assert deg_counts == {0: _binom_int(5, 0), 2: _binom_int(5, 2), 4: _binom_int(5, 4)}

    sum_6t3_sq_all = sum(s[2] ** 2 for s in states_16)
    sum_6q_sq_all = sum(s[4] ** 2 for s in states_16)
    sum_6t3_sq_active15 = sum(s[2] ** 2 for s in states_16 if s[1] != 0)
    sum_6q_sq_active15 = sum(s[4] ** 2 for s in states_16 if s[1] != 0)
    sum_6t3_sq_deg2 = sum(s[2] ** 2 for s in states_16 if s[1] == 2)
    sum_6q_sq_deg2 = sum(s[4] ** 2 for s in states_16 if s[1] == 2)
    sum_6t3_sq_deg4 = sum(s[2] ** 2 for s in states_16 if s[1] == 4)
    sum_6q_sq_deg4 = sum(s[4] ** 2 for s in states_16 if s[1] == 4)

    # Fundamental 5 = W (+) V: 3Q in (-1, -1, -1, +3, 0), 6T3 in (0, 0, 0, +3, -3)
    fund5: list[tuple[str, int, int]] = [
        ("w1", -1, 0),
        ("w2", -1, 0),
        ("w3", -1, 0),
        ("vUp", 3, 3),
        ("vDown", 0, -3),
    ]
    sum_fund5_3q_sq = sum(s[1] ** 2 for s in fund5)
    sum_fund5_6t3_sq = sum(s[2] ** 2 for s in fund5)
    sum_fund5_6q_sq = sum((2 * s[1]) ** 2 for s in fund5)

    return {
        "total_states": len(states_16),
        "exterior_degree_counts": {"deg0": deg_counts[0], "deg2": deg_counts[2], "deg4": deg_counts[4]},
        "sum_6T3_sq_16": sum_6t3_sq_all,
        "sum_6Q_sq_16": sum_6q_sq_all,
        "sum_6T3_sq_15_nonsterile": sum_6t3_sq_active15,
        "sum_6Q_sq_15_nonsterile": sum_6q_sq_active15,
        "sum_6T3_sq_Lambda2_10": sum_6t3_sq_deg2,
        "sum_6Q_sq_Lambda2_10": sum_6q_sq_deg2,
        "sum_6T3_sq_Lambda4_5bar": sum_6t3_sq_deg4,
        "sum_6Q_sq_Lambda4_5bar": sum_6q_sq_deg4,
        "cleared_8_sum6T3sq_minus_3_sum6Qsq": 8 * sum_6t3_sq_all - 3 * sum_6q_sq_all,
        "sin2_theta_w_tree_fraction": str(Fraction(sum_6t3_sq_all, sum_6q_sq_all)),
        "fund5_sum_3Q_sq": sum_fund5_3q_sq,
        "fund5_tr_Q_sq_fraction": str(Fraction(sum_fund5_3q_sq, 9)),
        "fund5_sum_6T3_sq": sum_fund5_6t3_sq,
        "fund5_sum_6Q_sq": sum_fund5_6q_sq,
        "dynkin_ratio_LambdaEven5_over_fund5_T3": sum_6t3_sq_all // sum_fund5_6t3_sq,
        "dynkin_ratio_LambdaEven5_over_fund5_Q": sum_6q_sq_all // sum_fund5_6q_sq,
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    set_compute_dps(WORK_DPS)

    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    six = mp.mpf(6)
    eight = mp.mpf(8)
    pi = mp.pi

    q0 = q_at(WORK_DPS)
    h0 = q0 - one / q0
    q2 = q0 + one / q0
    hbar_q0 = one - one / q0
    u0_sweedler = q0 ** 2 - one

    q4 = _qbal(4, q0)
    q6 = _qbal(6, q0)
    q8 = _qbal(8, q0)
    q9 = _qbal(9, q0)
    q10 = _qbal(10, q0)

    # 1. Derived zero-fit electroweak couplings and Weinberg scales from q_0 (selected = "none")
    h_hab = q2 / (eight * pi)
    t_em = q0 * q9 * q10 + two / (three * pi)
    # Form-C alpha cubic (owner tap "Move them all to Form C", 2026-12-27): the Form-B coefficient
    # h^2 H minus c2 = H (zeta(3) - Li_3(q^-2)) / (8 pi), q^-2 = (1 - hbar_q)^2.
    alpha_em_0 = _solve_real_cubic_closed_form(
        (((1 / (1 - hbar_q0)) - (1 - hbar_q0)) ** 2) * h_hab - h_hab * (mp.zeta(3) - mp.polylog(3, (1 - hbar_q0) ** 2)) / (8 * mp.pi), -h_hab, -t_em, one, two / t_em
    )
    inv_alpha_em_0 = one / alpha_em_0

    t_ew = q0 * (q2 / two) * q4 * q6 * q8 + one / pi
    # Form-B EW alpha_v cubic: alpha^3 coefficient is h^2 H, h = q - 1/q = 1/(1-hbar_q) - (1-hbar_q) (owner card 2026-12-19)
    alpha_v = _solve_real_cubic_closed_form(
        (((1 / (1 - hbar_q0)) - (1 - hbar_q0)) ** 2) * h_hab, -h_hab, t_ew, -one, two / t_ew
    )
    n_v_vev = one / alpha_v

    # Scale A: Georgi-Glashow Lambda^{even}(5) UV tree point s_W^2 = 3/8
    sw2_tree = three / eight
    cw2_tree = one - sw2_tree

    # Scale B: QOU torus-link Plancherel on-shell point s_W^{2,Planch}(q_0)
    tp2 = _two_mul_plancherel(2, h0)
    tp3 = _two_mul_plancherel(3, h0)
    r_zw = (tp3 * (q2 ** 2)) / (tp2 * four)
    cw2_planch = one / (r_zw ** 2)
    sw2_planch = one - cw2_planch

    # Scale C: 1-loop Georgi-Quinn-Weinberg RG evolution from s_W^2(M_UV) = 3/8
    # down across the Sweedler k = 18 unification ladder M_UV / M_Z = (q_0^2 - 1)^(-18),
    # with minimal-SM 1-loop beta_EM = (5/3)(41/10) + (-19/6) = 11/3 and
    # (5/8)(b_1 - b_2) = 109/24 (ElectroweakSweedlerScaleAndRGThresholds.lean).
    t_rg_k18 = (-mp.mpf(18) * mp.log(u0_sweedler)) / (two * pi)
    inv_alpha_em_rg_k18 = inv_alpha_em_0 - (mp.mpf(11) / three) * t_rg_k18
    sw2_rg_mz = sw2_tree - (mp.mpf(109) / mp.mpf(24)) * (t_rg_k18 / inv_alpha_em_rg_k18)
    cw2_rg_mz = one - sw2_rg_mz

    weinberg_scales = {
        "tree_georgi_glashow_3_over_8": (sw2_tree, cw2_tree),
        "plancherel_onshell_q0": (sw2_planch, cw2_planch),
        "rg_1loop_sweedler_k18_mz": (sw2_rg_mz, cw2_rg_mz),
    }

    # 2. qou-4b84 verification: Weinberg rotation operator End(R^2) & Higgs-VEV photon stabilizer
    rotation_checks: dict[str, Any] = {}
    max_rot_inv_err = zero
    max_det_err = zero
    max_higgs_q_err = zero
    max_higgs_jz_err = zero

    for label, (sw2, cw2) in weinberg_scales.items():
        # W(t, y) = (t + y, cw2 * t - sw2 * y), W_inv(q, j) = (sw2 * q + j, cw2 * q - j)
        e1_w = (one, cw2)
        e2_w = (one, -sw2)
        det_w = e1_w[0] * e2_w[1] - e1_w[1] * e2_w[0]
        max_det_err = max(max_det_err, mp.fabs(det_w - (-one)))

        # Test round-trip on representative current pair (2*T3 = 1, Y_W = 1/3)
        t_in = one
        y_in = one / three
        q_out = t_in + y_in
        jz_out = cw2 * t_in - sw2 * y_in
        jz_proj_diff = mp.fabs(jz_out - (t_in - sw2 * q_out))
        t_back = sw2 * q_out + jz_out
        y_back = cw2 * q_out - jz_out
        inv_err = max(mp.fabs(t_back - t_in), mp.fabs(y_back - y_in), jz_proj_diff)
        max_rot_inv_err = max(max_rot_inv_err, inv_err)

        # Higgs doublet vacuum Phi_0 = (0, v_0) with v_0 = N_v(q_0):
        # 2*Q(phi+, phi0) = (2*phi+, 0), 2*J_Z(phi+, phi0) = ((cw2 - sw2)*phi+, -(cw2 + sw2)*phi0)
        phi_plus = zero
        phi_zero = n_v_vev
        two_q_vac = (two * phi_plus, zero)
        two_jz_vac = ((cw2 - sw2) * phi_plus, -(cw2 + sw2) * phi_zero)
        higgs_q_norm = max(mp.fabs(two_q_vac[0]), mp.fabs(two_q_vac[1]))
        higgs_jz_diff = max(mp.fabs(two_jz_vac[0]), mp.fabs(two_jz_vac[1] - (-n_v_vev)))
        max_higgs_q_err = max(max_higgs_q_err, higgs_q_norm)
        max_higgs_jz_err = max(max_higgs_jz_err, higgs_jz_diff)

        rotation_checks[label] = {
            "sW2_85dps": fmt(sw2, OUT_DPS),
            "cW2_85dps": fmt(cw2, OUT_DPS),
            "det_weinbergCurrentEnd_85dps": fmt(det_w, OUT_DPS),
            "roundtrip_inversion_error_85dps": fmt(inv_err, OUT_DPS),
            "higgs_vacuum_2Q_norm_85dps": fmt(higgs_q_norm, OUT_DPS),
            "higgs_vacuum_2JZ_snd_85dps": fmt(two_jz_vac[1], OUT_DPS),
        }

    # Unnormalized coupling-pair check (g, g') derived from alpha_EM(0; q_0) and Plancherel s_W^2(q_0)
    e_sq_q0 = four * pi * alpha_em_0
    g_su2_sq = e_sq_q0 / sw2_planch
    gp_u1_sq = e_sq_q0 / cw2_planch
    u_sum_sq = g_su2_sq + gp_u1_sq
    det_coupling_rot = -(g_su2_sq + gp_u1_sq)
    t_c_back = (gp_u1_sq * (one + one / three) + (g_su2_sq * one - gp_u1_sq * (one / three))) / u_sum_sq
    y_c_back = (g_su2_sq * (one + one / three) - (g_su2_sq * one - gp_u1_sq * (one / three))) / u_sum_sq
    coupling_inv_err = max(mp.fabs(t_c_back - one), mp.fabs(y_c_back - one / three))

    # 3. qou-cyna verification: Fermion vector/axial split & purely left-handed nu-nubar-Z current
    flavors: list[tuple[str, int, int]] = [
        ("nu", 1, 0),
        ("e", -1, -6),
        ("u", 1, 4),
        ("d", -1, -2),
        ("sterileN", 0, 0),
    ]
    fermion_couplings_by_scale: dict[str, Any] = {}
    max_nu_2gv_minus_1 = zero
    max_nu_2ga_minus_1 = zero
    max_nu_gr_abs = zero
    max_sterile_abs = zero
    max_chiral_split_err = zero

    for label, (sw2, _) in weinberg_scales.items():
        per_flavor: dict[str, Any] = {}
        for fname, two_t3l_i, six_q_i in flavors:
            two_t3l = mp.mpf(two_t3l_i)
            six_q = mp.mpf(six_q_i)
            six_gv = three * two_t3l - two * six_q * sw2
            six_ga = three * two_t3l
            six_gl = three * two_t3l - six_q * sw2
            six_gr = -six_q * sw2
            two_gv = six_gv / three
            two_ga = six_ga / three

            split_err = max(
                mp.fabs(six_gv - (six_gl + six_gr)),
                mp.fabs(six_ga - (six_gl - six_gr)),
                mp.fabs((six_gv - six_ga) - two * six_gr),
            )
            max_chiral_split_err = max(max_chiral_split_err, split_err)

            if fname == "nu":
                max_nu_2gv_minus_1 = max(max_nu_2gv_minus_1, mp.fabs(two_gv - one))
                max_nu_2ga_minus_1 = max(max_nu_2ga_minus_1, mp.fabs(two_ga - one))
                max_nu_gr_abs = max(max_nu_gr_abs, mp.fabs(six_gr))
            if fname == "sterileN":
                max_sterile_abs = max(
                    max_sterile_abs,
                    mp.fabs(six_gv),
                    mp.fabs(six_ga),
                    mp.fabs(six_gl),
                    mp.fabs(six_gr),
                )

            per_flavor[fname] = {
                "twoT3L": two_t3l_i,
                "sixQ": six_q_i,
                "2gV_85dps": fmt(two_gv, OUT_DPS),
                "2gA_85dps": fmt(two_ga, OUT_DPS),
                "6gV_85dps": fmt(six_gv, OUT_DPS),
                "6gA_85dps": fmt(six_ga, OUT_DPS),
                "6gL_85dps": fmt(six_gl, OUT_DPS),
                "6gR_85dps": fmt(six_gr, OUT_DPS),
            }
        fermion_couplings_by_scale[label] = per_flavor

    tree_6gv_up = mp.mpf(fermion_couplings_by_scale["tree_georgi_glashow_3_over_8"]["u"]["6gV_85dps"])

    # 4. qou-79ra verification: 3-generation skew-Cayley unitary transforms, tree-FCNC = 0, & GIM
    # Exact rational skew-Cayley SO(3, Q) cross-check first:
    u_u_rat = _skew_cayley_so3(
        Fraction(1, 5), Fraction(1, 11), Fraction(1, 23), Fraction(1), Fraction(2)
    )
    u_d_rat = _skew_cayley_so3(
        Fraction(2, 9), Fraction(-1, 7), Fraction(3, 17), Fraction(1), Fraction(2)
    )
    v_ckm_rat = _mat3_mul(_mat3_transpose(u_u_rat), u_d_rat, Fraction(0))
    v_unit_rat = _mat3_mul(_mat3_transpose(v_ckm_rat), v_ckm_rat, Fraction(0))
    for i in range(3):
        for j in range(3):
            want = Fraction(1 if i == j else 0)
            assert v_unit_rat[i][j] == want
            if i != j:
                assert v_ckm_rat[i][j] != Fraction(0), "Non-degenerate CKM off-diagonal check"

    # 95-dps q_0-hierarchical skew-Cayley transforms U_u(q_0), U_d(q_0) in SO(3)
    u_u_mp = _skew_cayley_so3(h0 / two, (h0 ** 2) / three, h0 ** 3, one, two)
    u_d_mp = _skew_cayley_so3(h0, -(h0 ** 2) / two, two * (h0 ** 3), one, two)
    v_ckm_mp = _mat3_mul(_mat3_transpose(u_u_mp), u_d_mp, zero)
    v_ckm_t_mp = _mat3_transpose(v_ckm_mp)

    unit_left = _mat3_mul(v_ckm_t_mp, v_ckm_mp, zero)
    unit_right = _mat3_mul(v_ckm_mp, v_ckm_t_mp, zero)
    max_ckm_unitarity_err = zero
    min_ckm_offdiag_abs = mp.mpf(1)
    for i in range(3):
        for j in range(3):
            target = one if i == j else zero
            max_ckm_unitarity_err = max(
                max_ckm_unitarity_err,
                mp.fabs(unit_left[i][j] - target),
                mp.fabs(unit_right[i][j] - target),
            )
            if i != j:
                min_ckm_offdiag_abs = min(min_ckm_offdiag_abs, mp.fabs(v_ckm_mp[i][j]))

    # Tree-level FCNC check across all 8 chiral sectors of Lambda^{even}(5) under U_u and U_d
    chiral_sectors: list[tuple[str, int, int, list[list[mp.mpf]]]] = [
        ("nuL", 1, -3, u_d_mp),
        ("eL", -1, -3, u_d_mp),
        ("uL", 1, 1, u_u_mp),
        ("dL", -1, 1, u_d_mp),
        ("eR", 0, -6, u_d_mp),
        ("uR", 0, 4, u_u_mp),
        ("dR", 0, -2, u_d_mp),
        ("sterileNR", 0, 0, u_u_mp),
    ]
    max_tree_fcnc_offdiag_q = zero
    max_tree_fcnc_offdiag_jz = zero
    for _, two_t3_i, six_y_i, u_sec in chiral_sectors:
        six_q_val = mp.mpf(3 * two_t3_i + six_y_i)
        six_jz_val = cw2_planch * mp.mpf(3 * two_t3_i) - sw2_planch * mp.mpf(six_y_i)
        q_mat = [[six_q_val if i == j else zero for j in range(3)] for i in range(3)]
        jz_mat = [[six_jz_val if i == j else zero for j in range(3)] for i in range(3)]
        u_sec_t = _mat3_transpose(u_sec)
        q_rot = _mat3_mul(u_sec_t, _mat3_mul(q_mat, u_sec, zero), zero)
        jz_rot = _mat3_mul(u_sec_t, _mat3_mul(jz_mat, u_sec, zero), zero)
        for i in range(3):
            for j in range(3):
                if i != j:
                    max_tree_fcnc_offdiag_q = max(max_tree_fcnc_offdiag_q, mp.fabs(q_rot[i][j]))
                    max_tree_fcnc_offdiag_jz = max(max_tree_fcnc_offdiag_jz, mp.fabs(jz_rot[i][j]))

    # GIM box/penguin mass-independent cancellation check:
    # Internal up-quark loop weight M_loop = m0 * I_3 + diag(0, delta_c, delta_t)
    m0_baseline = mp.mpf(17) + q0 ** 4
    delta_c = u0_sweedler ** 4
    delta_t = one
    m0_mat = [[m0_baseline if i == j else zero for j in range(3)] for i in range(3)]
    delta_mat = [
        [zero, zero, zero],
        [zero, delta_c, zero],
        [zero, zero, delta_t],
    ]
    full_mat = [[m0_mat[i][j] + delta_mat[i][j] for j in range(3)] for i in range(3)]

    conj_m0 = _mat3_mul(v_ckm_t_mp, _mat3_mul(m0_mat, v_ckm_mp, zero), zero)
    conj_delta = _mat3_mul(v_ckm_t_mp, _mat3_mul(delta_mat, v_ckm_mp, zero), zero)
    conj_full = _mat3_mul(v_ckm_t_mp, _mat3_mul(full_mat, v_ckm_mp, zero), zero)

    max_gim_degenerate_offdiag = zero
    max_gim_baseline_decomp_err = zero
    min_gim_split_offdiag_abs = mp.mpf(1)
    for i in range(3):
        for j in range(3):
            decomp_rhs = (m0_baseline if i == j else zero) + conj_delta[i][j]
            max_gim_baseline_decomp_err = max(
                max_gim_baseline_decomp_err, mp.fabs(conj_full[i][j] - decomp_rhs)
            )
            if i != j:
                max_gim_degenerate_offdiag = max(
                    max_gim_degenerate_offdiag, mp.fabs(conj_m0[i][j])
                )
                min_gim_split_offdiag_abs = min(
                    min_gim_split_offdiag_abs, mp.fabs(conj_full[i][j])
                )

    # 5. qou-zd6l integer trace verification
    trace_info = _verify_lambda_even_5_and_fund_5()

    tol_str = "1e-80"
    exact_tol_str = "0"

    assertions: list[dict[str, Any]] = [
        {
            "name": "qou_4b84_weinberg_rotation_det_neg_one",
            "computed": fmt(max_det_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "WeinbergRotationAndTreeLevelGIM.weinbergCurrentEnd_det_eq_neg_one",
            "passed": max_det_err <= mp.mpf(tol_str),
        },
        {
            "name": "qou_4b84_weinberg_rotation_roundtrip_inverse_error",
            "computed": fmt(max_rot_inv_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "WeinbergRotationAndTreeLevelGIM.weinbergCurrentEquiv",
            "passed": max_rot_inv_err <= mp.mpf(tol_str),
        },
        {
            "name": "qou_4b84_coupling_pair_weinberg_equiv_inverse_error",
            "computed": fmt(coupling_inv_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "WeinbergRotationAndTreeLevelGIM.couplingWeinbergEquiv",
            "passed": coupling_inv_err <= mp.mpf(tol_str),
        },
        {
            "name": "qou_4b84_Q_annihilates_higgs_vacuum",
            "computed": fmt(max_higgs_q_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "WeinbergRotationAndTreeLevelGIM.Q_annihilates_higgs_vacuum",
            "passed": max_higgs_q_err <= mp.mpf(tol_str),
        },
        {
            "name": "qou_4b84_JZ_higgs_vacuum_thetaW_independent_eigenvalue",
            "computed": fmt(max_higgs_jz_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "WeinbergRotationAndTreeLevelGIM.JZ_higgs_vacuum_eigenvalue",
            "passed": max_higgs_jz_err <= mp.mpf(tol_str),
        },
        {
            "name": "qou_cyna_neutrino_2gV_eq_1_across_all_sW2_scales",
            "computed": fmt(max_nu_2gv_minus_1, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "WeinbergRotationAndTreeLevelGIM.neutrino_neutral_current_purely_left_handed",
            "passed": max_nu_2gv_minus_1 <= mp.mpf(tol_str),
        },
        {
            "name": "qou_cyna_neutrino_2gA_eq_1_across_all_sW2_scales",
            "computed": fmt(max_nu_2ga_minus_1, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "WeinbergRotationAndTreeLevelGIM.neutrino_neutral_current_purely_left_handed",
            "passed": max_nu_2ga_minus_1 <= mp.mpf(tol_str),
        },
        {
            "name": "qou_cyna_neutrino_right_handed_gR_vanishes_identically",
            "computed": fmt(max_nu_gr_abs, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "WeinbergRotationAndTreeLevelGIM.neutrino_neutral_current_purely_left_handed",
            "passed": max_nu_gr_abs <= mp.mpf(tol_str),
        },
        {
            "name": "qou_cyna_sterile_singlet_all_Z_couplings_zero",
            "computed": fmt(max_sterile_abs, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "WeinbergRotationAndTreeLevelGIM.sterile_singlet_neutral_current_zero",
            "passed": max_sterile_abs <= mp.mpf(tol_str),
        },
        {
            "name": "qou_cyna_georgi_glashow_up_quark_vector_Z_zero",
            "computed": fmt(tree_6gv_up, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "WeinbergRotationAndTreeLevelGIM.georgiGlashow_tree_vector_couplings",
            "passed": mp.fabs(tree_6gv_up) <= mp.mpf(tol_str),
        },
        {
            "name": "qou_79ra_tree_level_FCNC_offdiag_Q_zero",
            "computed": fmt(max_tree_fcnc_offdiag_q, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "WeinbergRotationAndTreeLevelGIM.tree_level_fcnc_absent_Q_and_JZ",
            "passed": max_tree_fcnc_offdiag_q <= mp.mpf(tol_str),
        },
        {
            "name": "qou_79ra_tree_level_FCNC_offdiag_JZ_zero",
            "computed": fmt(max_tree_fcnc_offdiag_jz, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "WeinbergRotationAndTreeLevelGIM.tree_level_fcnc_absent_Q_and_JZ",
            "passed": max_tree_fcnc_offdiag_jz <= mp.mpf(tol_str),
        },
        {
            "name": "qou_79ra_ckm_skew_cayley_two_sided_unitarity",
            "computed": fmt(max_ckm_unitarity_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "WeinbergRotationAndTreeLevelGIM.ckm_gim_unitarity",
            "passed": max_ckm_unitarity_err <= mp.mpf(tol_str) and min_ckm_offdiag_abs > mp.mpf("1e-5"),
        },
        {
            "name": "qou_79ra_gim_degenerate_offdiag_all_six_zero",
            "computed": fmt(max_gim_degenerate_offdiag, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "WeinbergRotationAndTreeLevelGIM.gen3_all_six_offDiagonal_fcnc_and_gim_zero",
            "passed": max_gim_degenerate_offdiag <= mp.mpf(tol_str),
        },
        {
            "name": "qou_79ra_gim_mass_independent_baseline_cancellation",
            "computed": fmt(max_gim_baseline_decomp_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "WeinbergRotationAndTreeLevelGIM.gim_mass_independent_cancellation",
            "passed": max_gim_baseline_decomp_err <= mp.mpf(tol_str) and min_gim_split_offdiag_abs > mp.mpf("1e-7"),
        },
        {
            "name": "qou_zd6l_lambda_even_5_cleared_8_sum6T3sq_eq_3_sum6Qsq",
            "computed": str(8 * trace_info["sum_6T3_sq_16"]),
            "expected": str(3 * trace_info["sum_6Q_sq_16"]),
            "tolerance": exact_tol_str,
            "source": "WeinbergRotationAndTreeLevelGIM.lambdaEven5_weinberg_trace_ratio_int",
            "passed": 8 * trace_info["sum_6T3_sq_16"] == 3 * trace_info["sum_6Q_sq_16"] == 576,
        },
        {
            "name": "qou_zd6l_fundamental_5_sum_3Q_sq_eq_12_F8",
            "computed": str(trace_info["fund5_sum_3Q_sq"]),
            "expected": "12",
            "tolerance": exact_tol_str,
            "source": "WeinbergRotationAndTreeLevelGIM.fund5_trace_four_thirds_and_lambdaEven5_bridge",
            "passed": trace_info["fund5_sum_3Q_sq"] == 12,
        },
    ]

    data: dict[str, Any] = {
        "beans_discharged": ["qou-4b84", "qou-cyna", "qou-79ra", "qou-zd6l (algebraic 3/8 trace & photon VEV stabilizer)"],
        "epics": ["qou-4iop", "qou-20sx"],
        "lean_module": "folio/quantum-observable-universe/lean/QOU/StandardModel/WeinbergRotationAndTreeLevelGIM.lean",
        "substrate_at_q0": {
            "q0_proton_85dps": fmt(q0, OUT_DPS),
            "h0_skein_85dps": fmt(h0, OUT_DPS),
            "hbar_q0_85dps": fmt(hbar_q0, OUT_DPS),
            "u0_sweedler_q0sq_minus_1_85dps": fmt(u0_sweedler, OUT_DPS),
            "inv_alpha_em_0_formB_85dps": fmt(inv_alpha_em_0, OUT_DPS),
            "Nv_vev_over_mp_85dps": fmt(n_v_vev, OUT_DPS),
            "t_rg_sweedler_k18_85dps": fmt(t_rg_k18, OUT_DPS),
            "inv_alpha_em_rg_k18_85dps": fmt(inv_alpha_em_rg_k18, OUT_DPS),
        },
        "weinberg_rotation_and_higgs_stabilizer_qou_4b84": {
            "selected": "none",
            "scales": rotation_checks,
            "unnormalized_coupling_pair_at_q0": {
                "g_su2_sq_85dps": fmt(g_su2_sq, OUT_DPS),
                "gp_u1_sq_85dps": fmt(gp_u1_sq, OUT_DPS),
                "det_couplingWeinbergEnd_85dps": fmt(det_coupling_rot, OUT_DPS),
                "couplingWeinbergEquiv_roundtrip_error_85dps": fmt(coupling_inv_err, OUT_DPS),
            },
        },
        "fermion_vector_axial_couplings_qou_cyna": {
            "selected": "none",
            "max_chiral_split_identity_error_85dps": fmt(max_chiral_split_err, OUT_DPS),
            "by_scale": fermion_couplings_by_scale,
        },
        "tree_level_fcnc_and_gim_qou_79ra": {
            "rational_so3_exact_check_passed": True,
            "ckm_q0_skew_cayley_matrix_85dps": [
                [fmt(v_ckm_mp[i][j], OUT_DPS) for j in range(3)] for i in range(3)
            ],
            "min_ckm_offdiag_magnitude_85dps": fmt(min_ckm_offdiag_abs, OUT_DPS),
            "max_ckm_unitarity_error_85dps": fmt(max_ckm_unitarity_err, OUT_DPS),
            "max_tree_fcnc_offdiag_6Q_85dps": fmt(max_tree_fcnc_offdiag_q, OUT_DPS),
            "max_tree_fcnc_offdiag_6JZ_85dps": fmt(max_tree_fcnc_offdiag_jz, OUT_DPS),
            "max_gim_degenerate_offdiag_85dps": fmt(max_gim_degenerate_offdiag, OUT_DPS),
            "max_gim_mass_independent_decomp_error_85dps": fmt(max_gim_baseline_decomp_err, OUT_DPS),
            "min_gim_mass_split_residual_offdiag_85dps": fmt(min_gim_split_offdiag_abs, OUT_DPS),
        },
        "georgi_glashow_lambda_even_5_trace_qou_zd6l": trace_info,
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
        print(f"  [{mark}] {a['name']}: computed={a['computed'][:34]} expected={a['expected'][:34]}")
    print(f"All {passed_cnt}/{len(assertions)} assertions passed in {elapsed_ms} ms.")
    if passed_cnt != len(assertions):
        return 1

    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "sm_weinberg_gim_neutral_current_probe",
            engine="mpmath",
            output_dir=out_dir,
            start_time=t0,
        )
        wb.set_description(
            "85-dps proton-pinned zero-fit verification witness for Standard Model derivation-gap "
            "drain (qou-4b84 Weinberg rotation & Higgs-VEV photon stabilizer, qou-cyna purely "
            "left-handed nu-nubar-Z neutral current, qou-79ra universal tree-level FCNC absence "
            "& GIM cancellation, qou-zd6l Lambda^{even}(5) 3/8 Weinberg trace ratio & fundamental "
            "5 trace 4/3)."
        )
        wb.set_audit_only("docs/audits/2026-12-16-sm-weinberg-gim-derivation-drain.md")
        wb.set_output_dps(OUT_DPS)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        q0_50_str = fmt(mp.mpf(data["substrate_at_q0"]["q0_proton_85dps"]), 50)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("zero_fitting", True)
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
        wb.add_data(
            "comparison_boundary_experimental",
            {
                "role": "experimental_comparison_target_only",
                "owner_ruling": "#23 (comparison against external experimental datasets requires explicit citation and provenance; zero experimental values enter QOU predictions)",
                "benchmarks": {
                    "sin2_thetaW_MSbar_MZ": {
                        "value": _NI.str("SIN2_THETA_W_MSBAR_PDG2024"),
                        "uncertainty": "0.00004",
                        "citation": "PDG 2024 / LEP/SLD",
                    },
                    "sin2_theta_eff_lept": {
                        "value": "0.23153",
                        "uncertainty": "0.00016",
                        "citation": "LEP/SLD & PDG 2024",
                    },
                    "M_Z_GeV": {
                        "value": "91.1880",
                        "uncertainty": "0.0020",
                        "unit": "GeV",
                        "citation": "PDG 2024 / LEP-1",
                    },
                    "N_nu_invisible_Z": {
                        "value": "2.9840",
                        "uncertainty": "0.0082",
                        "citation": "LEP-1 & PDG 2024",
                    },
                },
            },
        )
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)} ({elapsed_ms} ms)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
