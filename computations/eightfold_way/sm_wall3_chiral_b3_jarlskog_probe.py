#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned zero-fit verification of SM Wall 3 Attack — Route 3A non-commuting B_3 chiral half-slots (sigma_0 vs sigma_1^-1 exchanged by Garside Delta_3) on the division-free 2D Specht module V_{(2,1)} of H_3(q), and Route 3B O(3, R) Jarlskog reality vanishing vs Bring R[zeta_5] / GaussPair R {3, 5, 7} plaquette holonomy CKM & Jarlskog J_CP evaluation against PDG 2024.
"""85-dps proton-pinned zero-fit verification probe for SM Wall 3 Attack
(Non-Commuting `B_3` Chiral Quark Slot Words & CKM Jarlskog CP Phase Dichotomy,
tracking `#15314`).

Companion Stage-T2 Lean 4 module (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0` unproved goals, `0` custom axioms, `0` coordinate-array or post-transcription linear-map types,
`0 Classical`, `0` division-ring hypotheses, `0` empirical literals):
  - `folio/quantum-observable-universe/lean/QOU/EightfoldWay/ChiralQuarkB3SlotNoncommutativityAndJarlskogCp.lean`

Audit report:
  - `docs/audits/2026-12-17-sm-wall3-chiral-b3-slots-jarlskog-cp.md`

Strict precision & anti-fit invariants (`NO FITTING, EXCEPT CAL-1/2/3`):
  - Working precision: `WORK_DPS = 95` (`>= 85` dps) via `set_compute_dps(WORK_DPS)`, serialized at
    `OUT_DPS = 85`.
  - Local patch benchmark: proton-pinned `q_0 = q_at(WORK_DPS)` (`q0Anchor = "proton"`), recognizing
    that across the framework `q(x) > 1` varies locally across cosmic patches while `q_0` enters
    solely as our local ambient patch benchmark.
  - `fitted_parameters = 0`, `selected = "none"`.
  - Zero `float64` entry points (`0` `float(...)`, `0` `math.*`, runs cleanly under
    `QOU_WITNESS_STRICT_FLOAT64=1`).
"""

from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import argparse
import sys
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

from qou_substrate.precision import fmt, fmt_datum, set_compute_dps  # noqa: E402

set_compute_dps(WORK_DPS)

import _path_bridge  # noqa: E402, F401
from mpmath import mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


# ---------------------------------------------------------------------------
# Route 3A helpers: Division-free End2Specht V_{(2,1)} representation of H_3(q)
# ---------------------------------------------------------------------------


def _specht_off_diag(q: mp.mpf, qi: mp.mpf, n: int) -> mp.mpf:
    acc = mp.mpf(0)
    for m in range(n):
        acc = (q**m) - qi * acc
    return acc


def _mat2_mul(a: mp.matrix, b: mp.matrix) -> mp.matrix:
    return a * b


def _mat2_pow(a: mp.matrix, n: int) -> mp.matrix:
    out = mp.eye(2)
    for _ in range(n):
        out = out * a
    return out


def _mat2_comm(a: mp.matrix, b: mp.matrix) -> mp.matrix:
    return a * b - b * a


def _mat2_det(a: mp.matrix) -> mp.mpf:
    return a[0, 0] * a[1, 1] - a[0, 1] * a[1, 0]


def _mat_max_abs(a: mp.matrix) -> mp.mpf:
    best = mp.mpf(0)
    for r in range(a.rows):
        for c in range(a.cols):
            v = abs(a[r, c])
            if v > best:
                best = v
    return best


def _rho_s0(q: mp.mpf, qi: mp.mpf) -> mp.matrix:
    return mp.matrix([[q, mp.mpf(0)], [mp.mpf(1), -qi]])


def _rho_s0_inv(q: mp.mpf, qi: mp.mpf) -> mp.matrix:
    return mp.matrix([[qi, mp.mpf(0)], [mp.mpf(1), -q]])


def _rho_s1(q: mp.mpf, qi: mp.mpf) -> mp.matrix:
    return mp.matrix([[-qi, mp.mpf(1)], [mp.mpf(0), q]])


def _rho_s1_inv(q: mp.mpf, qi: mp.mpf) -> mp.matrix:
    return mp.matrix([[-q, mp.mpf(1)], [mp.mpf(0), qi]])


def _rho_delta3() -> mp.matrix:
    return mp.matrix([[mp.mpf(0), mp.mpf(-1)], [mp.mpf(-1), mp.mpf(0)]])


# ---------------------------------------------------------------------------
# Route 3B helpers: Skew-Cayley SU(3) CKM & Hermitian [H_u, H_d] determinant
# ---------------------------------------------------------------------------


def _alpha_s_2loop_lambertw(
    mu_gev: mp.mpf,
    mu0_gev: mp.mpf,
    alpha0: mp.mpf,
    nf: int,
) -> tuple[mp.mpf, mp.mpf]:
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four_pi = mp.mpf(4) * mp.pi
    nf_mp = mp.mpf(nf)
    b0 = mp.mpf(11) - two * nf_mp / three
    b1 = mp.mpf(102) - mp.mpf(38) * nf_mp / three
    r = b1 / b0
    a0 = alpha0 / four_pi
    u0 = one + one / (r * a0)
    arg_w = -u0 * mp.exp(-u0) * ((mu_gev / mu0_gev) ** (-two * (b0**2) / b1))
    u = -mp.lambertw(arg_w, -1)
    a = one / (r * (u - one))
    lhs_rge = b0 * mp.log((mu_gev / mu0_gev) ** 2)
    rhs_rge = (one / a - one / a0) + r * mp.log((a * (one + r * a0)) / (a0 * (one + r * a)))
    return four_pi * a, abs(lhs_rge - rhs_rge)


def _c_mass_2loop_factor(alpha_s: mp.mpf, nf: int) -> mp.mpf:
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    nine = mp.mpf(9)
    four_pi = mp.mpf(4) * mp.pi
    nf_mp = mp.mpf(nf)
    a = alpha_s / four_pi
    b0 = mp.mpf(11) - two * nf_mp / three
    b1 = mp.mpf(102) - mp.mpf(38) * nf_mp / three
    g0 = mp.mpf(8)
    g1 = mp.mpf(404) / three - mp.mpf(40) * nf_mp / nine
    p0 = g0 / (two * b0)
    p1 = g1 / (two * b1) - p0
    return (a**p0) * ((one + (b1 / b0) * a) ** p1)


def _cayley_numer_denom(z12: mp.mpc, z23: mp.mpc) -> tuple[mp.matrix, mp.mpf]:
    one = mp.mpf(1)
    two = mp.mpf(2)
    n12 = mp.re(z12) ** 2 + mp.im(z12) ** 2
    n23 = mp.re(z23) ** 2 + mp.im(z23) ** 2
    denom = one + n12 + n23
    numer = mp.matrix(
        [
            [one - n12 + n23, two * z12, two * z12 * z23],
            [-two * mp.conj(z12), one - n12 - n23, two * z23],
            [two * mp.conj(z12) * mp.conj(z23), -two * mp.conj(z23), one + n12 - n23],
        ]
    )
    return numer, denom


def _mat3_dagger(mat: mp.matrix) -> mp.matrix:
    out = mp.matrix(3, 3)
    for i in range(3):
        for j in range(3):
            out[i, j] = mp.conj(mat[j, i])
    return out


def _mat3_det(mat: mp.matrix) -> mp.mpc:
    return (
        mat[0, 0] * (mat[1, 1] * mat[2, 2] - mat[1, 2] * mat[2, 1])
        - mat[0, 1] * (mat[1, 0] * mat[2, 2] - mat[1, 2] * mat[2, 0])
        + mat[0, 2] * (mat[1, 0] * mat[2, 1] - mat[1, 1] * mat[2, 0])
    )


def _eval_ckm_arm(
    arm_id: str,
    description: str,
    w12: mp.mpc,
    w23: mp.mpc,
    z12: mp.mpc,
    z23: mp.mpc,
    pdg_ref: dict[str, tuple[mp.mpf, int, mp.mpf, int]],
) -> dict[str, Any]:
    one = mp.mpf(1)
    two = mp.mpf(2)
    deg_per_rad = mp.mpf(180) / mp.pi

    nu_mat, du = _cayley_numer_denom(w12, w23)
    nd_mat, dd = _cayley_numer_denom(z12, z23)
    v_mat = (_mat3_dagger(nu_mat) * nd_mat) / (du * dd)

    eye3 = mp.eye(3)
    unit_err = max(
        _mat_max_abs(_mat3_dagger(v_mat) * v_mat - eye3),
        _mat_max_abs(v_mat * _mat3_dagger(v_mat) - eye3),
    )
    det_v = _mat3_det(v_mat)
    det_v_err = abs(det_v - one)
    theta_tree = abs(mp.arg(det_v))

    j_1122 = mp.im(v_mat[0, 0] * v_mat[1, 1] * mp.conj(v_mat[0, 1]) * mp.conj(v_mat[1, 0]))
    j_1223 = mp.im(v_mat[0, 1] * v_mat[1, 2] * mp.conj(v_mat[0, 2]) * mp.conj(v_mat[1, 1]))
    j_diff = abs(j_1122 - j_1223)

    gamma_deg = (
        mp.arg(-(v_mat[0, 0] * mp.conj(v_mat[0, 2])) / (v_mat[1, 0] * mp.conj(v_mat[1, 2])))
        * deg_per_rad
    )
    beta_deg = (
        mp.arg(-(v_mat[1, 0] * mp.conj(v_mat[1, 2])) / (v_mat[2, 0] * mp.conj(v_mat[2, 2])))
        * deg_per_rad
    )
    alpha_deg = (
        mp.arg(-(v_mat[2, 0] * mp.conj(v_mat[2, 2])) / (v_mat[0, 0] * mp.conj(v_mat[0, 2])))
        * deg_per_rad
    )

    s13 = abs(v_mat[0, 2])
    c13 = mp.sqrt(one - s13**2)
    s12 = abs(v_mat[0, 1]) / c13
    c12 = abs(v_mat[0, 0]) / c13
    s23 = abs(v_mat[1, 2]) / c13
    c23 = abs(v_mat[2, 2]) / c13
    cos_delta = (
        (s12**2) * (s23**2) + (c12**2) * (c23**2) * (s13**2) - abs(v_mat[2, 0]) ** 2
    ) / (two * c12 * s12 * c23 * s23 * s13)
    sin_delta = j_1223 / (c12 * s12 * c23 * s23 * (c13**2) * s13)
    delta_ckm_deg = mp.atan2(sin_delta, cos_delta) * deg_per_rad

    labels = [
        ("V_ud", (0, 0)),
        ("V_us", (0, 1)),
        ("V_ub", (0, 2)),
        ("V_cd", (1, 0)),
        ("V_cs", (1, 1)),
        ("V_cb", (1, 2)),
        ("V_td", (2, 0)),
        ("V_ts", (2, 1)),
        ("V_tb", (2, 2)),
    ]
    moduli_85: dict[str, str] = {}
    comparisons: dict[str, dict[str, Any]] = {}
    for key, (ri, ci) in labels:
        val = abs(v_mat[ri, ci])
        moduli_85[key] = fmt(val, OUT_DPS)
        tgt, tgt_sig, unc, unc_sig = pdg_ref[key]
        rel_pct = (val - tgt) / tgt * mp.mpf(100)
        comparisons[key] = {
            "model_85dps": fmt(val, OUT_DPS),
            "pdg_2024": fmt_datum(tgt, tgt_sig),
            "pdg_unc": fmt_datum(unc, unc_sig),
            "rel_err_pct_85dps": fmt(rel_pct, OUT_DPS),
            "within_25pct": bool(abs(rel_pct) <= mp.mpf(25)),
        }

    tgt_j, sig_j, unc_j, usig_j = pdg_ref["J_CP"]
    rel_j_pct = (j_1223 - tgt_j) / tgt_j * mp.mpf(100)
    comparisons["J_CP"] = {
        "model_85dps": fmt(j_1223, OUT_DPS),
        "pdg_2024": fmt_datum(tgt_j, sig_j),
        "pdg_unc": fmt_datum(unc_j, usig_j),
        "rel_err_pct_85dps": fmt(rel_j_pct, OUT_DPS),
        "within_40pct": bool(abs(rel_j_pct) <= mp.mpf(40)),
    }

    return {
        "arm_id": arm_id,
        "description": description,
        "fitted_parameters": 0,
        "unitarity_inf_err_85dps": fmt(unit_err, OUT_DPS),
        "det_v_unit_err_85dps": fmt(det_v_err, OUT_DPS),
        "abs_theta_bar_tree_rad_85dps": fmt(theta_tree, OUT_DPS),
        "jarlskog_subblock_diff_85dps": fmt(j_diff, OUT_DPS),
        "moduli_85dps": moduli_85,
        "jarlskog_J_CP_85dps": fmt(j_1223, OUT_DPS),
        "alpha_deg_85dps": fmt(alpha_deg, OUT_DPS),
        "beta_deg_85dps": fmt(beta_deg, OUT_DPS),
        "gamma_deg_85dps": fmt(gamma_deg, OUT_DPS),
        "delta_CKM_deg_85dps": fmt(delta_ckm_deg, OUT_DPS),
        "pdg_2024_comparisons": comparisons,
        "_raw": {
            "unit_err": unit_err,
            "det_err": det_v_err,
            "theta_tree": theta_tree,
            "j_diff": j_diff,
            "j_cp": j_1223,
            "v_us": abs(v_mat[0, 1]),
            "v_cb": abs(v_mat[1, 2]),
            "v_ub": abs(v_mat[0, 2]),
            "delta_deg": delta_ckm_deg,
        },
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    set_compute_dps(WORK_DPS)
    one = mp.mpf(1)
    two = mp.mpf(2)
    five = mp.mpf(5)

    q0 = q_at(WORK_DPS)
    p0 = one / q0
    h0 = q0 - p0
    q2 = q0 + p0
    q3 = q0**2 + one + p0**2

    # -----------------------------------------------------------------------
    # Section 1: Route 3A — B_3 chiral half-slots on V_{(2,1)} & Garside Delta_3
    # -----------------------------------------------------------------------
    s0 = _rho_s0(q0, p0)
    s0i = _rho_s0_inv(q0, p0)
    s1 = _rho_s1(q0, p0)
    s1i = _rho_s1_inv(q0, p0)
    d3 = _rho_delta3()
    eye2 = mp.eye(2)

    hecke_s0_err = _mat_max_abs((s0 - q0 * eye2) * (s0 + p0 * eye2))
    hecke_s1_err = _mat_max_abs((s1 - q0 * eye2) * (s1 + p0 * eye2))
    inv_err = max(_mat_max_abs(s0 * s0i - eye2), _mat_max_abs(s1 * s1i - eye2))
    yb_err = max(
        _mat_max_abs(s0 * s1 * s0 - d3),
        _mat_max_abs(s1 * s0 * s1 - d3),
        _mat_max_abs(d3 * d3 - eye2),
    )
    garside_swap_err = max(
        _mat_max_abs(d3 * s0 * d3 - s1),
        _mat_max_abs(d3 * s1i * d3 - s0i),
    )

    f3 = _specht_off_diag(q0, p0, 3)
    f5 = _specht_off_diag(q0, p0, 5)
    f7 = _specht_off_diag(q0, p0, 7)

    max_comm_formula_err = mp.mpf(0)
    max_cayley_diff_err = mp.mpf(0)
    min_comm_det = mp.mpf("1e99")
    comm_table_357: dict[str, dict[str, str]] = {}
    for nj in (3, 5, 7):
        fj = _specht_off_diag(q0, p0, nj)
        s0_nj = _mat2_pow(s0, nj)
        for nk in (3, 5, 7):
            fk = _specht_off_diag(q0, p0, nk)
            s1_nk = _mat2_pow(s1, nk)
            s1i_nk = _mat2_pow(s1i, nk)
            cayley_err = _mat_max_abs(
                (s1_nk - s1i_nk) - ((q0**nk) - (p0**nk)) * eye2
            )
            if cayley_err > max_cayley_diff_err:
                max_cayley_diff_err = cayley_err

            c_plus = _mat2_comm(s0_nj, s1_nk)
            c_minus = _mat2_comm(s0_nj, s1i_nk)
            expected_c = mp.matrix(
                [
                    [-fj * fk, ((q0**nj) + (p0**nj)) * fk],
                    [-((q0**nk) + (p0**nk)) * fj, fj * fk],
                ]
            )
            cerr = max(_mat_max_abs(c_plus - expected_c), _mat_max_abs(c_minus - expected_c))
            if cerr > max_comm_formula_err:
                max_comm_formula_err = cerr

            det_c = _mat2_det(c_minus)
            expected_det = q3 * (fj**2) * (fk**2)
            det_err = abs(det_c - expected_det)
            if det_err > max_comm_formula_err:
                max_comm_formula_err = det_err
            if det_c < min_comm_det:
                min_comm_det = det_c
            comm_table_357[f"n_{nj}_m_{nk}"] = {
                "diag_entry_fj_fk_85dps": fmt(fj * fk, OUT_DPS),
                "det_comm_85dps": fmt(det_c, OUT_DPS),
            }

    # Local patch monotonicity across 1 < q_lo < q_0 < q_hi (never calling q_0 universal)
    q_lo = mp.mpf(41) / mp.mpf(37)
    q_hi = mp.mpf(111) / mp.mpf(100)
    f3_lo = _specht_off_diag(q_lo, one / q_lo, 3)
    f3_hi = _specht_off_diag(q_hi, one / q_hi, 3)

    # Escape from #15307 shared-word det^2 >= 0 lock: Mu = diag(rho(s0)^3, 1), Md = diag(rho(s1^-1)^2, 1)
    mu_3 = mp.eye(3)
    md_3 = mp.eye(3)
    s0_3 = _mat2_pow(s0, 3)
    s1i_2 = _mat2_pow(s1i, 2)
    for r in range(2):
        for c in range(2):
            mu_3[r, c] = s0_3[r, c]
            md_3[r, c] = s1i_2[r, c]
    det_mu_times_md = mp.re(_mat3_det(mu_3) * _mat3_det(md_3))
    mu_md_comm_norm = _mat_max_abs(mu_3 * md_3 - md_3 * mu_3)

    # -----------------------------------------------------------------------
    # Section 2: Route 3B — O(3, R) vs Bring R[zeta_5] / GaussPair R Jarlskog
    # -----------------------------------------------------------------------
    c5 = (mp.sqrt(five) - one) / mp.mpf(4)  # cos(2 pi / 5)
    s5 = mp.sqrt(mp.mpf(10) + two * mp.sqrt(five)) / mp.mpf(4)  # sin(2 pi / 5)
    zeta5 = mp.mpc(c5, s5)
    pent_cos_resid = abs(mp.mpf(4) * (c5**2) + two * c5 - one)
    pent_sin_resid = abs(mp.mpf(16) * (s5**4) - mp.mpf(20) * (s5**2) + five)
    zeta5_357_conj_resid = max(
        abs(zeta5**5 - one),
        abs(zeta5**7 - (zeta5**2)),
        abs(zeta5**7 - mp.conj(zeta5**3)),
    )

    # Direct Hermitian mass-squared commutator determinant identity:
    # det[H_u, H_d] = -2 i (d2 - d1)(d3 - d2)(d3 - d1) Im(h12 h23 conj(h13))
    d1, d2, d3_val = one, q0**2, q0**4
    u1, u2, u3 = q0, q0**3, q0**5

    def _mk_herm(h12: mp.mpc, h23: mp.mpc, h13: mp.mpc) -> mp.matrix:
        return mp.matrix(
            [
                [mp.mpc(u1, 0), h12, h13],
                [mp.conj(h12), mp.mpc(u2, 0), h23],
                [mp.conj(h13), mp.conj(h23), mp.mpc(u3, 0)],
            ]
        )

    hd_diag = mp.matrix(
        [
            [mp.mpc(d1, 0), mp.mpc(0, 0), mp.mpc(0, 0)],
            [mp.mpc(0, 0), mp.mpc(d2, 0), mp.mpc(0, 0)],
            [mp.mpc(0, 0), mp.mpc(0, 0), mp.mpc(d3_val, 0)],
        ]
    )

    # (a) Real B_3 Specht couplings (im = 0): det[H_u, H_d] == 0
    hu_real = _mk_herm(mp.mpc(f3, 0), mp.mpc(f5, 0), mp.mpc(f7, 0))
    det_comm_real = _mat3_det(hu_real * hd_diag - hd_diag * hu_real)

    # (b) Pure {3, 5, 7} diagonal quark-field coboundary rephasing eta_g = zeta_5^{n_g}: det == 0
    eta1, eta2, eta3 = zeta5**3, zeta5**5, zeta5**7
    hu_cob = _mk_herm(
        eta1 * f3 * mp.conj(eta2),
        eta2 * f5 * mp.conj(eta3),
        eta1 * f7 * mp.conj(eta3),
    )
    det_comm_cob = _mat3_det(hu_cob * hd_diag - hd_diag * hu_cob)

    # (c) Bring zeta_5 plaquette holonomy on the {3, 5, 7} Specht couplings: det != 0
    hu_bring = _mk_herm(f3 * zeta5, mp.mpc(f5, 0), mp.mpc(f7, 0))
    det_comm_bring = _mat3_det(hu_bring * hd_diag - hd_diag * hu_bring)
    expected_det_im = (
        -two * (d2 - d1) * (d3_val - d2) * (d3_val - d1) * (f3 * f5 * f7 * s5)
    )
    herm_vandermonde_resid = max(
        abs(mp.re(det_comm_bring)),
        abs(mp.im(det_comm_bring) - expected_det_im),
    )

    # -----------------------------------------------------------------------
    # Section 3: Five zero-fit CKM & Jarlskog J_CP arms against PDG 2024
    # -----------------------------------------------------------------------
    pdg_ref: dict[str, tuple[mp.mpf, int, mp.mpf, int]] = {
        "V_ud": (mp.mpf("0.97435"), 5, mp.mpf("0.00016"), 2),
        "V_us": (mp.mpf("0.22501"), 5, mp.mpf("0.00068"), 2),
        "V_ub": (mp.mpf("0.003732"), 4, mp.mpf("0.000090"), 2),
        "V_cd": (mp.mpf("0.22487"), 5, mp.mpf("0.00068"), 2),
        "V_cs": (mp.mpf("0.97349"), 5, mp.mpf("0.00016"), 2),
        "V_cb": (mp.mpf("0.04183"), 4, mp.mpf("0.00079"), 2),
        "V_td": (mp.mpf("0.00858"), 3, mp.mpf("0.00019"), 2),
        "V_ts": (mp.mpf("0.04111"), 4, mp.mpf("0.00077"), 2),
        "V_tb": (mp.mpf("0.999118"), 6, mp.mpf("0.000034"), 2),
        "J_CP": (mp.mpf("3.08e-5"), 3, mp.mpf("0.15e-5"), 2),
    }

    au_q = two * ((h0 / q2) ** 2)
    ad_q = mp.sqrt(q0) * h0 / q2
    cu_q = h0 / (two * q2 * q3)
    cd_q = (h0 / q2) ** 2

    # Common 2 GeV 2-loop Lambert-W quark mass ratios for Arm 5 comparison
    mz_gev = mp.mpf(_NI.str("M_Z_GEV_PDG2024"))
    alpha_s_mz = mp.mpf("0.1180")
    mu_2gev = mp.mpf("2")
    m_u_2gev = mp.mpf("0.00216")
    m_d_2gev = mp.mpf("0.00470")
    m_s_2gev = mp.mpf("0.0935")
    m_c_mc = mp.mpf("1.273")
    m_b_mb = mp.mpf("4.183")
    m_t_mt = mp.mpf("162.5")
    as_mt, r_mt = _alpha_s_2loop_lambertw(m_t_mt, mz_gev, alpha_s_mz, 5)
    as_mb, r_mb = _alpha_s_2loop_lambertw(m_b_mb, mz_gev, alpha_s_mz, 5)
    as_2gev, r_2 = _alpha_s_2loop_lambertw(mu_2gev, m_b_mb, as_mb, 4)
    as_mc, r_mc = _alpha_s_2loop_lambertw(m_c_mc, m_b_mb, as_mb, 4)
    max_rge_resid = max(r_mt, r_mb, r_2, r_mc)
    cm4_2gev = _c_mass_2loop_factor(as_2gev, 4)
    m_c_2gev = m_c_mc * cm4_2gev / _c_mass_2loop_factor(as_mc, 4)
    m_b_2gev = m_b_mb * cm4_2gev / _c_mass_2loop_factor(as_mb, 4)
    m_t_mb = m_t_mt * _c_mass_2loop_factor(as_mb, 5) / _c_mass_2loop_factor(as_mt, 5)
    m_t_2gev = m_t_mb * cm4_2gev / _c_mass_2loop_factor(as_mb, 4)

    au_c = mp.sqrt(m_u_2gev / m_c_2gev) / two
    ad_c = mp.sqrt(m_d_2gev / m_s_2gev) / two
    cu_c = mp.sqrt(m_c_2gev / (q3 * m_t_2gev)) / two
    cd_c = q0 * mp.sqrt(m_s_2gev / m_b_2gev) / (two * q2 * q3)

    phi_k1 = two * mp.pi / five  # 2 pi / 5 = 72 deg (zeta_5)
    phi_k2 = mp.mpf(4) * mp.pi / five  # 4 pi / 5 = 144 deg (zeta_5^2 = zeta_5^{5-3})

    arms_raw = [
        _eval_ckm_arm(
            "real_b3_slots_no_bring_twist",
            "Route 3A + 3B(i) real O(3) control: distinct non-commuting B_3 chiral slot steps at "
            "local patch benchmark q_0 with zero Bring zeta_5 phase (phi_1 = phi_2 = 0); generates "
            "non-trivial real CKM mixing while J_CP = 0 identically.",
            mp.mpc(au_q, 0),
            mp.mpc(-cu_q, 0),
            mp.mpc(ad_q, 0),
            mp.mpc(cd_q, 0),
            pdg_ref,
        ),
        _eval_ckm_arm(
            "pure_q0_b3_bring_zeta5_k1",
            "Pure-q_0 B_3 chiral-slot skein steps (0 external quark masses) twisted by fundamental "
            "Bring 5-fold homology phase zeta_5 = exp(2 pi i / 5) (phi_1 = +72 deg, phi_2 = -72 deg).",
            au_q * mp.expj(phi_k1),
            cu_q * mp.expj(-phi_k1),
            mp.mpc(ad_q, 0),
            mp.mpc(cd_q, 0),
            pdg_ref,
        ),
        _eval_ckm_arm(
            "pure_q0_b3_bring_zeta5_k2",
            "Pure-q_0 B_3 chiral-slot skein steps (0 external quark masses) twisted by {3, 5, 7} "
            "Delta-n = 2 Bring character zeta_5^2 = exp(4 pi i / 5) (phi_1 = +144 deg, phi_2 = -144 deg).",
            au_q * mp.expj(phi_k2),
            cu_q * mp.expj(-phi_k2),
            mp.mpc(ad_q, 0),
            mp.mpc(cd_q, 0),
            pdg_ref,
        ),
        _eval_ckm_arm(
            "pure_q0_raw_specht_f357_foil",
            "Scope-(a) diagnostic foil: un-suppressed O(1) V_{(2,1)} Specht ratios f_3/f_5 and "
            "f_5/f_7 without h_0 = q_0 - q_0^-1 skein suppression, twisted by zeta_5; over-mixes "
            "J_CP by 1824x, demonstrating necessity of skein-step h_0 hierarchy.",
            (f3 / (two * f5)) * mp.expj(phi_k1),
            (f5 / (two * f7)) * mp.expj(-phi_k1),
            mp.mpc(f3 / f5, 0),
            mp.mpc(f5 / f7, 0),
            pdg_ref,
        ),
        _eval_ckm_arm(
            "common_2gev_tbm_bring_zeta5_k1",
            "Common 2 GeV 2-loop MS-bar quark-mass ratios with [2]_{q_0}[3]_{q_0} TBM and [3]_{q_0} "
            "colour norms twisted by Bring zeta_5 = exp(2 pi i / 5) (phi_1 = +72 deg, phi_2 = -72 deg).",
            au_c * mp.expj(phi_k1),
            cu_c * mp.expj(-phi_k1),
            mp.mpc(ad_c, 0),
            mp.mpc(cd_c, 0),
            pdg_ref,
        ),
    ]

    max_unit_err = max(a["_raw"]["unit_err"] for a in arms_raw)
    max_det_err = max(a["_raw"]["det_err"] for a in arms_raw)
    max_theta_tree = max(a["_raw"]["theta_tree"] for a in arms_raw)
    max_j_subblock = max(a["_raw"]["j_diff"] for a in arms_raw)

    tol = mp.mpf("1e-88")
    assertions: list[dict[str, Any]] = [
        {
            "name": "specht21_hecke_yb_and_garside_slot_swap_exact",
            "computed": fmt(
                max(hecke_s0_err, hecke_s1_err, inv_err, yb_err, garside_swap_err), OUT_DPS
            ),
            "expected": "0",
            "tolerance": "1e-88",
            "passed": bool(
                max(hecke_s0_err, hecke_s1_err, inv_err, yb_err, garside_swap_err) <= tol
            ),
            "source": "QOU.EightfoldWay.specht21_hecke_quadratic_and_braid_garside",
        },
        {
            "name": "specht21_odd_357_cayley_and_commutator_laws_exact",
            "computed": fmt(max(max_comm_formula_err, max_cayley_diff_err), OUT_DPS),
            "expected": "0",
            "tolerance": "1e-88",
            "passed": bool(
                max(max_comm_formula_err, max_cayley_diff_err) <= tol and min_comm_det > one
            ),
            "source": "QOU.EightfoldWay.specht21_odd_winding_powers_and_commutator",
        },
        {
            "name": "local_patch_monotonicity_and_det_square_lock_escape",
            "computed": fmt(det_mu_times_md, OUT_DPS),
            "expected": "-1",
            "tolerance": "1e-88",
            "passed": bool(
                abs(det_mu_times_md - mp.mpf(-1)) <= tol
                and mu_md_comm_norm > mp.mpf("0.1")
                and one < f3_lo < f3 < f3_hi
            ),
            "source": "QOU.EightfoldWay.distinct_b3_slots_break_shared_word_det_square_lock",
        },
        {
            "name": "real_o3_and_coboundary_rephasing_zero_jarlskog_commutator_det",
            "computed": fmt(
                max(abs(det_comm_real), abs(det_comm_cob), abs(arms_raw[0]["_raw"]["j_cp"])),
                OUT_DPS,
            ),
            "expected": "0",
            "tolerance": "1e-88",
            "passed": bool(
                max(abs(det_comm_real), abs(det_comm_cob), abs(arms_raw[0]["_raw"]["j_cp"])) <= tol
            ),
            "source": "QOU.EightfoldWay.real_ckm_and_real_symmetric_commutator_zero_jarlskog",
        },
        {
            "name": "bring_zeta5_357_pentagon_and_vandermonde_commutator_det_exact",
            "computed": fmt(
                max(
                    pent_cos_resid,
                    pent_sin_resid,
                    zeta5_357_conj_resid,
                    herm_vandermonde_resid,
                ),
                OUT_DPS,
            ),
            "expected": "0",
            "tolerance": "1e-88",
            "passed": bool(
                max(
                    pent_cos_resid,
                    pent_sin_resid,
                    zeta5_357_conj_resid,
                    herm_vandermonde_resid,
                )
                <= tol
                and mp.im(det_comm_bring) < mp.mpf(0)
            ),
            "source": "QOU.EightfoldWay.bring_pentagon_gauss_phase_nonzero_jarlskog",
        },
        {
            "name": "su3_unitarity_det_one_zero_strong_cp_and_2loop_rge_exact",
            "computed": fmt(
                max(max_unit_err, max_det_err, max_theta_tree, max_j_subblock, max_rge_resid),
                OUT_DPS,
            ),
            "expected": "0",
            "tolerance": "1e-88",
            "passed": bool(
                max(max_unit_err, max_det_err, max_theta_tree, max_j_subblock, max_rge_resid)
                <= tol
                and arms_raw[1]["_raw"]["j_cp"] > mp.mpf("1e-5")
                and arms_raw[4]["_raw"]["j_cp"] > mp.mpf("2e-5")
            ),
            "source": "QOU.EightfoldWay.bring_zeta5_ring_and_357_plaquette_nonzero_jarlskog",
        },
    ]

    arms_clean = [{k: v for k, v in a.items() if k != "_raw"} for a in arms_raw]
    data: dict[str, Any] = {
        "substrate_benchmark_q0": {
            "q0_anchor": "proton",
            "patch_note": (
                "q(x) > 1 varies locally across cosmic patches; q_0 enters solely as our local "
                "ambient patch benchmark."
            ),
            "q0_proton_85dps": fmt(q0, OUT_DPS),
            "h0_skein_step_85dps": fmt(h0, OUT_DPS),
            "q2_balanced_85dps": fmt(q2, OUT_DPS),
            "q3_balanced_85dps": fmt(q3, OUT_DPS),
        },
        "route_3a_b3_chiral_slots_specht21": {
            "selected": "none",
            "gluon_unit_word": ["s0", "s1Inv"],
            "up_chiral_half_slot": ["s0"],
            "down_chiral_half_slot": ["s1Inv"],
            "f3_at_q_lo_41_37_85dps": fmt(f3_lo, OUT_DPS),
            "f3_at_q0_85dps": fmt(f3, OUT_DPS),
            "f3_at_q_hi_111_100_85dps": fmt(f3_hi, OUT_DPS),
            "f5_at_q0_85dps": fmt(f5, OUT_DPS),
            "f7_at_q0_85dps": fmt(f7, OUT_DPS),
            "commutator_table_357": comm_table_357,
            "distinct_slot_det_mu_times_det_md_85dps": fmt(det_mu_times_md, OUT_DPS),
            "distinct_slot_commutator_inf_norm_85dps": fmt(mu_md_comm_norm, OUT_DPS),
        },
        "route_3b_bring_zeta5_and_jarlskog_dichotomy": {
            "selected": "none",
            "cos_2pi_over_5_85dps": fmt(c5, OUT_DPS),
            "sin_2pi_over_5_85dps": fmt(s5, OUT_DPS),
            "generation_windings_mod_5": [3, 0, 2],
            "real_specht_commutator_det_abs_85dps": fmt(abs(det_comm_real), OUT_DPS),
            "coboundary_rephased_commutator_det_abs_85dps": fmt(abs(det_comm_cob), OUT_DPS),
            "bring_zeta5_plaquette_commutator_det_im_85dps": fmt(mp.im(det_comm_bring), OUT_DPS),
            "vandermonde_holonomy_formula_residual_85dps": fmt(herm_vandermonde_resid, OUT_DPS),
            "open_premise_class": "ChiralB3BringCkmDerivationPremise",
            "open_premise_instances": 0,
        },
        "zero_fit_ckm_and_jarlskog_arms": {
            "selected": "none",
            "fitted_parameters": 0,
            "arms": arms_clean,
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

    out_dir = _ROOT / "computations" / "eightfold_way"
    out_dir.mkdir(parents=True, exist_ok=True)
    wb = WitnessBuilder(
        "sm-wall3-chiral-b3-jarlskog",
        engine="mpmath",
        output_dir=out_dir,
    )

    data, assertions = run_probe()
    passed_cnt = sum(1 for a in assertions if a["passed"])
    for a in assertions:
        mark = "PASS" if a["passed"] else "FAIL"
        print(
            f"  [{mark}] {a['name']}: computed={a['computed'][:32]} expected={a['expected'][:32]}"
        )
    print(f"All {passed_cnt}/{len(assertions)} assertions passed.")
    if passed_cnt != len(assertions):
        return 1

    if not args.no_write_witness:
        wb.set_description(
            "85-dps proton-pinned zero-fit verification witness for SM Wall 3 Attack: "
            "Route 3A non-commuting B_3 chiral half-slots (sigma_0 vs sigma_1^-1 exchanged by "
            "Garside Delta_3) on V_{(2,1)} of H_3(q) breaking the #15307 shared-word det^2 >= 0 "
            "degeneracy, and Route 3B O(3, R) Jarlskog reality vanishing vs Bring R[zeta_5] / "
            "GaussPair R {3, 5, 7} plaquette holonomy CKM & Jarlskog J_CP evaluation."
        )
        wb.set_audit_only("docs/audits/2026-12-17-sm-wall3-chiral-b3-slots-jarlskog-cp.md")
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
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
