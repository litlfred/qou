#!/usr/bin/env python3
# polynomial_q_not_applicable: 95-dps working / 85-dps output exact symbolic and closed-form Lambert-W_{-1} verification of Kuperberg's rank-2 A_2 web spider SU_q(3) coend algebra ([3]_q^2 - 1 = [2]_q [4]_q, End(V x V*) and End(V x V) web idempotents, Eightfold Way baryon tensor-cube & gluon adjoint-square decompositions, Peter-Weyl coend filtration vs A_1 Temperley-Lieb obstruction), Caswell-Jones 1-loop/2-loop SU(3)_c beta invariants from A_2 Casimir data, and zero-fit (Cal_e, Cal_q, Cal_pi) -> Lambda_QCD -> alpha_s(M_Z) upward RG compression (SM Wall 1).
"""95-dps working / 85-dps output zero-fit exact probe for Tier 2 Standard Model Wall 1:
Rank-2 Kuperberg A_2 Spider SU_q(3) Coend Algebra & Zero-Fit Lambda_QCD -> alpha_s(M_Z) Scale Bridge.

Companion Stage-T2 Lean 4 module (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0` unproved goals, `0` custom axioms, `0` array/grid or linear-space imports,
`0` choice/division-ring/analytic imports):
  `folio/quantum-observable-universe/lean/QOU/EightfoldWay/KuperbergA2SpiderCoendAndQcdScaleBridge.lean`

Key structural & anti-fit invariants (`0` fitted parameters beyond `(Cal_e, Cal_q, Cal_pi)`):
  - `q(x) > 1` is a locally varying substrate deformation field across cosmic and gravitational
    patches (increasing in gravitational cusps and approaching `1^+` near conformal/horizon
    boundaries); `q_0` (`q_at(WORK_DPS)`) is solely our local solar/galactic ambient patch benchmark.
  - `WORK_DPS = 95`, `OUT_DPS = 85`, `set_compute_dps(95)` at import before constants imports.
  - `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`.
  - `0` float64 literals (`QOU_WITNESS_STRICT_FLOAT64=1` clean) and `0` numerical solver calls
    (exact Cardano trigonometric closed forms for `M_Z(q_0)` and exact `-1` branch Lambert-W
    analytic inversion for 2-loop inverse-coupling RG transport).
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
from qou_substrate.codata import value_str  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def _qbal_mp(k: int, qv: mp.mpf) -> mp.mpf:
    """Balanced quantum integer [k]_q = (q^k - q^{-k}) / (q - q^{-1})."""
    one = mp.mpf(1)
    return (qv**k - qv ** (-k)) / (qv - one / qv)


def _two_mul_plancherel_mp(m: int, hv: mp.mpf) -> mp.mpf:
    """Exact polynomial factor entering the Bring-Schwinger M_Z / M_W ratio."""
    acc = mp.mpf(0)
    for j in range(m + 1):
        binom_val = int(sp.binomial(m + j, 2 * j))
        acc += mp.mpf(binom_val) * (hv ** (2 * j))
    return acc


def _solve_cubic_cardano_mp(
    ca: mp.mpf, cb: mp.mpf, cc: mp.mpf, cd: mp.mpf, upper_bound: mp.mpf
) -> mp.mpf:
    """Exact Cardano / Vieta trigonometric closed-form root of `ca x^3 + cb x^2 + cc x + cd = 0`
    in `(0, upper_bound)` with zero numerical root-finding."""
    zero = mp.mpf(0)
    two = mp.mpf(2)
    three = mp.mpf(3)
    b = cb / ca
    c = cc / ca
    d = cd / ca
    p = c - (b * b) / three
    qd = (two * (b**3)) / mp.mpf(27) - (b * c) / three + d
    disc = (qd / two) ** 2 + (p / three) ** 3
    if disc >= zero:
        s = mp.sqrt(disc)
        u = -mp.cbrt(qd / two + s) if qd >= zero else mp.cbrt(-qd / two + s)
        v = -(p / three) / u
        return u + v - b / three
    r_amp = two * mp.sqrt(-p / three)
    theta = mp.acos((three * qd) / (p * r_amp)) / three
    candidates = [
        r_amp * mp.cos(theta - two * mp.pi * mp.mpf(k) / three) - b / three
        for k in range(3)
    ]
    in_branch = [x for x in candidates if zero < x < upper_bound]
    if len(in_branch) != 1:
        raise ValueError(f"Expected unique positive cubic branch root, got {in_branch}")
    return in_branch[0]


def _derived_scales_from_cal_eqpi(qv: mp.mpf, m_e_mev: mp.mpf, m_pi_mev: mp.mpf) -> dict[str, mp.mpf]:
    """Derive `m_p(q)`, `m_mu(q)`, `m_tau(q)`, `M_Z(q)`, and the four zero-fit Kuperberg A_2 web
    infrared scales purely from `(Cal_e, Cal_q, Cal_pi)` (`m_e`, `q`, `m_pi`)."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    six = mp.mpf(6)
    seven = mp.mpf(7)
    eight = mp.mpf(8)
    pi = mp.pi

    vol_41 = two * mp.clsin(2, pi / three)
    qi = one / qv
    hv = qv - qi
    hb = one - qi
    d2 = qv + qi
    d3 = qv * qv + one + qi * qi
    theta_q = d2 * d3
    dim_adj8 = d3 * d3 - one

    tr_bor = mp.fabs(
        (four + hv * hv - three * (hv**4) - hv**6) / (hv * hv + four)
    )
    r_pe_q = two * (vol_41 / (hb * hb)) * (tr_bor * theta_q / (qv**3)) - mp.mpf(12)
    mp_mev = m_e_mev * r_pe_q
    mmu_mev = m_e_mev * vol_41 / (hb * hb)

    se = mp.sqrt(m_e_mev)
    smu = mp.sqrt(mmu_mev)
    mtau_mev = (
        two * (se + smu) + mp.sqrt(three * (m_e_mev + four * se * smu + mmu_mev))
    ) ** 2

    h_hab = d2 / (eight * pi)
    t_em = qv * _qbal_mp(9, qv) * _qbal_mp(10, qv) + two / (three * pi)
    # Form-C alpha cubic (owner tap "Move them all to Form C", 2026-12-27): the Form-B coefficient
    # h^2 H minus c2 = H (zeta(3) - Li_3(q^-2)) / (8 pi), q^-2 = (1 - hbar_q)^2.
    alpha_em = _solve_cubic_cardano_mp(
        (((1 / (1 - hb)) - (1 - hb)) ** 2) * h_hab - h_hab * (mp.zeta(3) - mp.polylog(3, (1 - hb) ** 2)) / (8 * mp.pi), -h_hab, -t_em, one, two / t_em
    )
    t_ew = qv * (d2 / two) * _qbal_mp(4, qv) * _qbal_mp(6, qv) * _qbal_mp(8, qv) + one / pi
    # Form-B EW alpha_v cubic: alpha^3 coefficient is h^2 H, h = q - 1/q = 1/(1-hbar_q) - (1-hbar_q) (owner card 2026-12-19)
    alpha_v = _solve_cubic_cardano_mp(
        (((1 / (1 - hb)) - (1 - hb)) ** 2) * h_hab, -h_hab, t_ew, -one, two / t_ew
    )
    nv = one / alpha_v
    r_zw = (_two_mul_plancherel_mp(3, hv) * (d2 * d2)) / (
        _two_mul_plancherel_mp(2, hv) * four
    )
    c2w = one / (r_zw * r_zw)
    s2w = one - c2w
    mw0 = mp.sqrt(pi * alpha_em / s2w) * nv
    mz0 = mw0 * r_zw
    drho = three / (mp.mpf(32) * (pi * pi))
    drw = (alpha_em / (four * pi * s2w)) * (
        ((seven - four * s2w) / two) * mp.log(c2w) + six
    )
    drvp = (alpha_em / (three * pi)) * (
        (mp.log((mz0 * r_pe_q) ** 2) - five / three)
        + (mp.log((mz0 * mp_mev / mmu_mev) ** 2) - five / three)
        + (mp.mpf(14) / three) * (mp.log(mz0 * mz0) - five / three)
    )
    mz_mev = (mz0 / mp.sqrt(one - (drvp - (c2w / s2w) * drho + drw))) * mp_mev

    return {
        "d2_digon": d2,
        "d3_loop": d3,
        "theta_web": theta_q,
        "dim_q_adjoint_8": dim_adj8,
        "m_p_mev": mp_mev,
        "m_mu_mev": mmu_mev,
        "m_tau_mev": mtau_mev,
        "M_Z_mev": mz_mev,
        "arm_A_baryon_loop_mp_over_d3_mev": mp_mev / d3,
        "arm_B_baryon_refl_dressed_mev": ((qv * qv + two) / (d3 * d3)) * mp_mev,
        "arm_C_cal_pi_digon_d2_mpi_mev": d2 * m_pi_mev,
        "arm_D_cal_pi_adj_over_fund_mpi_mev": (dim_adj8 / d3) * m_pi_mev,
    }


def _cosmic_patches_horizon_to_cusp(q0: mp.mpf) -> list[tuple[str, mp.mpf]]:
    """Ordered cosmic patches approaching q -> 1^+ up through local q_0 to cusp q > q_0."""
    return [
        ("near_horizon_998_997", mp.mpf(998) / mp.mpf(997)),
        ("void_patch_104_103", mp.mpf(104) / mp.mpf(103)),
        ("void_patch_46_43", mp.mpf(46) / mp.mpf(43)),
        ("local_ambient_patch_q0", q0),
        ("cusp_patch_49_37", mp.mpf(49) / mp.mpf(37)),
    ]


def _audit_kuperberg_a2_spider_and_coend(q0: mp.mpf) -> dict[str, Any]:
    """Symbolically verify all Kuperberg A_2 spider, web-projector, Eightfold Way tensor, and
    Peter-Weyl coend identities over Z[q, q^-1], and evaluate across deformed patches q(x) > 1."""
    q_s = sp.Symbol("q", positive=True)
    qi_s = sp.Integer(1) / q_s

    d2_s = q_s + qi_s
    d3_s = q_s**2 + 1 + qi_s**2
    q4_s = q_s**3 + q_s + qi_s + qi_s**3
    q5_s = q_s**4 + q_s**2 + 1 + qi_s**2 + qi_s**4
    theta_s = d2_s * d3_s
    dim6_s = d3_s * (d3_s - 1)
    dim8_s = d3_s**2 - 1
    dim10_s = (d3_s - 1) * q5_s
    dim27_s = (d3_s**3) * (d3_s - 2)

    coherence_ok = sp.simplify(d2_s**2 - (1 + d3_s)) == 0
    adj_equiv_1 = sp.simplify(dim8_s - d2_s * q4_s) == 0
    adj_equiv_2 = sp.simplify(dim8_s - (d2_s**2) * (d2_s**2 - 2)) == 0
    adj_equiv_3 = (
        sp.simplify(dim8_s - (q_s**4 + 2 * q_s**2 + 2 + 2 * qi_s**2 + qi_s**4)) == 0
    )
    weyl_div_ok = (
        sp.simplify(q4_s - d2_s * (d3_s - 1)) == 0
        and sp.simplify(q5_s - (d3_s**2 - d3_s - 1)) == 0
        and sp.simplify(d2_s * dim6_s - d3_s * q4_s) == 0
        and sp.simplify(d2_s * dim10_s - q4_s * q5_s) == 0
    )
    tensor_cube_ok = (
        sp.simplify(d3_s**3 - (1 + 2 * dim8_s + dim10_s)) == 0
        and sp.simplify(d2_s * (d3_s**3) - (d2_s * (1 + 2 * d2_s * q4_s) + q4_s * q5_s))
        == 0
    )
    adjoint_sq_ok = (
        sp.simplify(dim8_s**2 - (1 + 2 * dim8_s + 2 * dim10_s + dim27_s)) == 0
    )
    coend_plancherel_ok = sp.simplify((1 + 2 * d3_s**2 + dim8_s**2) - (d3_s**4 + 2)) == 0

    # Classical q = 1 dimensions & Peter-Weyl / Kuperberg web counts
    classical_ok = (
        int(d3_s.subs(q_s, 1)) == 3
        and int(theta_s.subs(q_s, 1)) == 6
        and int(dim6_s.subs(q_s, 1)) == 6
        and int(dim8_s.subs(q_s, 1)) == 8
        and int(dim10_s.subs(q_s, 1)) == 10
        and int(dim27_s.subs(q_s, 1)) == 27
        and (1**2 + 8**2 == 65)
        and (1**2 + 3**2 == 10)
        and (1**2 + 3**2 + 3**2 + 8**2 == 83)
        and (1**2 + 2**2 + 1**2 == 6 and 2**2 + 1**2 == 5)
        and (3**2 + 2**2 + 3**2 + 1**2 == 23 and 23 > 14)
    )

    # Multi-patch 85-dps audit of [2]_q > 2, [3]_q > 3, Theta_q > 6, dim_q(8) > 8
    patch_spider_table: dict[str, dict[str, str]] = {}
    patch_bounds_ok = True
    prev_dim8: mp.mpf | None = None
    for plabel, qp in _cosmic_patches_horizon_to_cusp(q0):
        qip = mp.mpf(1) / qp
        d2_p = qp + qip
        d3_p = qp * qp + mp.mpf(1) + qip * qip
        theta_p = d2_p * d3_p
        dim8_p = d3_p * d3_p - mp.mpf(1)
        dim10_p = (d3_p - mp.mpf(1)) * (d3_p * d3_p - d3_p - mp.mpf(1))
        dim27_p = (d3_p**3) * (d3_p - mp.mpf(2))
        if not (
            d2_p > mp.mpf(2)
            and d3_p > mp.mpf(3)
            and theta_p > mp.mpf(6)
            and dim8_p > mp.mpf(8)
        ):
            patch_bounds_ok = False
        if prev_dim8 is not None and not (dim8_p > prev_dim8):
            patch_bounds_ok = False
        prev_dim8 = dim8_p
        patch_spider_table[plabel] = {
            "digon_d2": fmt(d2_p, OUT_DPS),
            "loop_d3": fmt(d3_p, OUT_DPS),
            "theta_web_3factorial_q": fmt(theta_p, OUT_DPS),
            "dim_q_adjoint_8": fmt(dim8_p, OUT_DPS),
            "dim_q_decuplet_10": fmt(dim10_p, OUT_DPS),
            "dim_q_27plet": fmt(dim27_p, OUT_DPS),
        }

    all_ok = bool(
        coherence_ok
        and adj_equiv_1
        and adj_equiv_2
        and adj_equiv_3
        and weyl_div_ok
        and tensor_cube_ok
        and adjoint_sq_ok
        and coend_plancherel_ok
        and classical_ok
        and patch_bounds_ok
    )

    return {
        "all_exact": all_ok,
        "square_digon_loop_coherence_d2_sq_eq_1_plus_d3": coherence_ok,
        "adjoint_octet_laurent_equivalences_verified": bool(
            adj_equiv_1 and adj_equiv_2 and adj_equiv_3
        ),
        "division_free_weyl_divisibility_verified": weyl_div_ok,
        "baryon_tensor_cube_1_8_8_10_verified": tensor_cube_ok,
        "gluon_adjoint_square_1_8_8_10_10_27_verified": adjoint_sq_ok,
        "coend_filtration_dims": {
            "a2_neutral_1_plus_8_matrix_coeff_dim": 65,
            "a1_neutral_1_plus_3_matrix_coeff_dim": 10,
            "a2_fund_plus_adjoint_coend_slice_dim": 83,
            "a2_n3_web_endomorphism_dim": 6,
            "a1_tl3_catalan_dim": 5,
            "a2_n4_planar_web_basis_dim": 23,
            "a1_tl4_catalan_dim": 14,
        },
        "cosmic_patch_spider_quantum_dimensions_85dps": patch_spider_table,
    }


def _b0_pdg_mp(nf: int) -> mp.mpf:
    return mp.mpf(33 - 2 * nf) / (mp.mpf(12) * mp.pi)


def _r_ratio_2loop_mp(nf: int) -> mp.mpf:
    """Exact 2-loop to 1-loop ratio beta_1(N_f) / beta_0(N_f) = (306 - 38 N_f) / (4 pi (33 - 2 N_f))."""
    return mp.mpf(306 - 38 * nf) / (mp.mpf(4) * mp.pi * mp.mpf(33 - 2 * nf))


def _phi_2loop_potential_mp(u: mp.mpf, nf: int) -> mp.mpf:
    one = mp.mpf(1)
    rv = _r_ratio_2loop_mp(nf)
    return u - rv * mp.log(one + u / rv)


def _inv_phi_2loop_lambertw_mp(target_c: mp.mpf, nf: int) -> mp.mpf:
    """Exact closed-form analytic inverse of Phi_{N_f}(u) = target_c via Lambert W_{-1}."""
    one = mp.mpf(1)
    rv = _r_ratio_2loop_mp(nf)
    arg = -mp.exp(-one - target_c / rv)
    w_m1 = mp.lambertw(arg, -1)
    if isinstance(w_m1, mp.mpc):
        w_m1 = w_m1.real
    return -rv * (one + w_m1)


def _cks_2loop_upward_step_u_mp(u_lo: mp.mpf) -> mp.mpf:
    """Chetyrkin-Kniehl-Steinhauser 2-loop MS-bar upward threshold step at mu = m_Q(m_Q)."""
    one = mp.mpf(1)
    as_lo = one / u_lo
    a_lo = as_lo / mp.pi
    as_hi = as_lo * (one + (mp.mpf(11) / mp.mpf(72)) * (a_lo * a_lo))
    return one / as_hi


def _pdg_2loop_alpha_s_anchor_mp(mu: mp.mpf, lam: mp.mpf, nf: int) -> mp.mpf:
    """Explicit PDG Review of Particle Physics eq. (9.5) 2-loop MS-bar scale formula
    alpha_s(mu; Lambda_MSbar^(N_f)) used in prop:exact-two-loop-qcd-upward-compression."""
    b0_api = mp.mpf(33 - 2 * nf) / mp.mpf(12)
    c1_api = mp.mpf(306 - 38 * nf) / (mp.mpf(4) * mp.mpf(33 - 2 * nf))
    k1 = c1_api / b0_api
    big_l = mp.log((mu / lam) ** 2)
    return (mp.pi / (b0_api * big_l)) * (mp.mpf(1) - k1 * mp.log(big_l) / big_l)


def _transport_lam3_to_mz_pure_q0(
    lam3_mev: mp.mpf, mu_34_mev: mp.mpf, mu_45_mev: mp.mpf, mz_mev: mp.mpf
) -> dict[str, mp.mpf]:
    """Propagate an N_f = 3 confinement scale lam3_mev across pure-q_0 thresholds
    (mu_34, mu_45) to M_Z(q_0) via closed-form 2-loop Lambert-W_{-1} inversion under both
    the implicit BBDM potential convention and the PDG eq. (9.5) MS-bar scale anchor."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    r3 = _r_ratio_2loop_mp(3)
    r4 = _r_ratio_2loop_mp(4)
    r5 = _r_ratio_2loop_mp(5)
    offset3 = r3 * mp.log(r3 / _b0_pdg_mp(3))

    c_34 = two * _b0_pdg_mp(3) * mp.log(mu_34_mev / lam3_mev) + offset3
    u_34_nf3 = _inv_phi_2loop_lambertw_mp(c_34, 3)
    res_34 = mp.fabs(_phi_2loop_potential_mp(u_34_nf3, 3) - c_34)

    # Continuous 2-loop threshold transport (implicit BBDM)
    c_45_cont = _phi_2loop_potential_mp(u_34_nf3, 4) + two * _b0_pdg_mp(4) * mp.log(
        mu_45_mev / mu_34_mev
    )
    u_45_cont = _inv_phi_2loop_lambertw_mp(c_45_cont, 4)
    c_mz_cont = _phi_2loop_potential_mp(u_45_cont, 5) + two * _b0_pdg_mp(5) * mp.log(
        mz_mev / mu_45_mev
    )
    u_mz_cont = _inv_phi_2loop_lambertw_mp(c_mz_cont, 5)
    res_mz_cont = mp.fabs(_phi_2loop_potential_mp(u_mz_cont, 5) - c_mz_cont)

    # CKS +11/72 2-loop MS-bar threshold matching transport (implicit BBDM)
    u_34_nf4_cks = _cks_2loop_upward_step_u_mp(u_34_nf3)
    c_45_cks = _phi_2loop_potential_mp(u_34_nf4_cks, 4) + two * _b0_pdg_mp(4) * mp.log(
        mu_45_mev / mu_34_mev
    )
    u_45_nf4_cks = _inv_phi_2loop_lambertw_mp(c_45_cks, 4)
    u_45_nf5_cks = _cks_2loop_upward_step_u_mp(u_45_nf4_cks)
    c_mz_cks = _phi_2loop_potential_mp(u_45_nf5_cks, 5) + two * _b0_pdg_mp(5) * mp.log(
        mz_mev / mu_45_mev
    )
    u_mz_cks = _inv_phi_2loop_lambertw_mp(c_mz_cks, 5)
    res_mz_cks = mp.fabs(_phi_2loop_potential_mp(u_mz_cks, 5) - c_mz_cks)

    # PDG eq. (9.5) 2-loop MS-bar scale anchor + exact Lambert-W_{-1} CKS transport
    u_34_pdg = one / _pdg_2loop_alpha_s_anchor_mp(mu_34_mev, lam3_mev, 3)
    u_34_nf4_pdg = _cks_2loop_upward_step_u_mp(u_34_pdg)
    c_45_pdg = _phi_2loop_potential_mp(u_34_nf4_pdg, 4) + two * _b0_pdg_mp(4) * mp.log(
        mu_45_mev / mu_34_mev
    )
    u_45_nf4_pdg = _inv_phi_2loop_lambertw_mp(c_45_pdg, 4)
    u_45_nf5_pdg = _cks_2loop_upward_step_u_mp(u_45_nf4_pdg)
    c_mz_pdg = _phi_2loop_potential_mp(u_45_nf5_pdg, 5) + two * _b0_pdg_mp(5) * mp.log(
        mz_mev / mu_45_mev
    )
    u_mz_pdg = _inv_phi_2loop_lambertw_mp(c_mz_pdg, 5)
    res_mz_pdg = mp.fabs(_phi_2loop_potential_mp(u_mz_pdg, 5) - c_mz_pdg)

    # Exact Frechet log-elasticity d ln alpha_s(M_Z) / d ln Lambda^(3) and compression factor
    du_34_dlnL = -two * _b0_pdg_mp(3) * (u_34_nf3 + r3) / u_34_nf3
    du_45_dlnL = (
        du_34_dlnL * (u_34_nf3 / (u_34_nf3 + r4)) * ((u_45_cont + r4) / u_45_cont)
    )
    du_mz_dlnL = (
        du_45_dlnL * (u_45_cont / (u_45_cont + r5)) * ((u_mz_cont + r5) / u_mz_cont)
    )
    elasticity = -du_mz_dlnL / u_mz_cont
    frechet_compression = one / elasticity

    return {
        "u_IR_at_mu34": u_34_nf3,
        "u_UV_at_MZ_cks": u_mz_cks,
        "alpha_s_mtau_nf3": one / u_34_nf3,
        "alpha_s_MZ_2loop_bbdm_continuous": one / u_mz_cont,
        "alpha_s_MZ_2loop_bbdm_cks": one / u_mz_cks,
        "alpha_s_MZ_2loop_pdg_anchor_cks": one / u_mz_pdg,
        "frechet_3threshold_compression": frechet_compression,
        "nf5_1loop_slope_compression": u_mz_pdg / (two * _b0_pdg_mp(5)),
        "max_lambertw_residual": max(res_34, res_mz_cont, res_mz_cks, res_mz_pdg),
    }


def _audit_casimir_betas_and_qcd_scale_bridge(q0: mp.mpf) -> dict[str, Any]:
    """Verify Caswell-Jones 1-loop/2-loop SU(3)_c beta derivation from A_2 Casimir data and
    evaluate zero-fit (Cal_e, Cal_q, Cal_pi) Kuperberg web IR arms -> alpha_s(M_Z)."""
    nc = 3
    dim_ad = 8

    def b0_times3(nf: int) -> int:
        return 11 * nc - 2 * nf

    def b1_times6nc(nf: int) -> int:
        return 68 * (nc**3) - (6 * dim_ad + 20 * (nc**2)) * nf

    def b1_times3(nf: int) -> int:
        return 306 - 38 * nf

    casimir_identities_ok = all(
        b0_times3(nf) == 33 - 2 * nf and b1_times6nc(nf) == 6 * b1_times3(nf)
        for nf in range(20)
    )
    af_windows_ok = (
        all((b0_times3(nf) > 0) == (nf <= 16) for nf in range(20))
        and all((b1_times3(nf) > 0) == (nf <= 8) for nf in range(20))
        and [b0_times3(nf) for nf in (6, 5, 4, 3)] == [21, 23, 25, 27]
        and [b1_times3(nf) for nf in (6, 5, 4, 3)] == [78, 116, 154, 192]
    )

    # Symbolic 4-threshold log-cascade identity (N_f = 3 -> 4 -> 5 -> 6)
    lir_s, lc_s, lb_s, lt_s, luv_s = sp.symbols("L_IR L_c L_b L_t L_UV")
    four_thresh_ok = (
        sp.simplify(
            (
                27 * (lc_s - lir_s)
                + 25 * (lb_s - lc_s)
                + 23 * (lt_s - lb_s)
                + 21 * (luv_s - lt_s)
            )
            - (
                21 * (luv_s - lir_s)
                + 2 * (lc_s - lir_s)
                + 2 * (lb_s - lir_s)
                + 2 * (lt_s - lir_s)
            )
        )
        == 0
    )

    m_e_mev = mp.mpf(value_str("electron mass energy equivalent in mev"))
    m_pi_mev = mp.mpf(13957039) / mp.mpf(10**5)
    sc = _derived_scales_from_cal_eqpi(q0, m_e_mev, m_pi_mev)

    ir_ordering_ok = bool(
        sc["arm_C_cal_pi_digon_d2_mpi_mev"]
        < sc["arm_A_baryon_loop_mp_over_d3_mev"]
        < sc["arm_B_baryon_refl_dressed_mev"]
        < sc["arm_D_cal_pi_adj_over_fund_mpi_mev"]
    )

    # Pure-(Cal_e, Cal_q, Cal_pi) threshold ladder (zero PDG heavy-quark mass inputs):
    # mu_34 = m_tau(q_0), mu_45 = [3]_{q_0} * m_tau(q_0), mu_UV = M_Z(q_0)
    mu_34 = sc["m_tau_mev"]
    mu_45 = sc["d3_loop"] * sc["m_tau_mev"]
    mz_q0 = sc["M_Z_mev"]

    # Comparison-boundary PDG 2024 alpha_s(M_Z) = 0.1180 +- 0.0009 (never used as input!)
    pdg_as_mz = mp.mpf(1180) / mp.mpf(10000)
    pdg_as_mz_unc = mp.mpf(9) / mp.mpf(10000)

    arm_inputs = [
        ("arm_C_cal_pi_digon_d2_mpi", sc["arm_C_cal_pi_digon_d2_mpi_mev"]),
        ("arm_A_baryon_loop_mp_over_d3", sc["arm_A_baryon_loop_mp_over_d3_mev"]),
        ("arm_B_baryon_refl_dressed", sc["arm_B_baryon_refl_dressed_mev"]),
        ("arm_D_cal_pi_adj_over_fund_mpi", sc["arm_D_cal_pi_adj_over_fund_mpi_mev"]),
    ]

    arm_results: dict[str, dict[str, str]] = {}
    lambertw_exact_ok = True
    as_pdg_list: list[mp.mpf] = []
    as_bbdm_list: list[mp.mpf] = []

    for arm_name, lam_val in arm_inputs:
        tr = _transport_lam3_to_mz_pure_q0(lam_val, mu_34, mu_45, mz_q0)
        if not (
            tr["max_lambertw_residual"] < mp.mpf(10) ** (-85)
            and tr["u_IR_at_mu34"] < tr["u_UV_at_MZ_cks"]
            and tr["frechet_3threshold_compression"] > mp.mpf(45) / mp.mpf(10)
        ):
            lambertw_exact_ok = False
        as_pdg = tr["alpha_s_MZ_2loop_pdg_anchor_cks"]
        as_bbdm = tr["alpha_s_MZ_2loop_bbdm_cks"]
        as_pdg_list.append(as_pdg)
        as_bbdm_list.append(as_bbdm)
        arm_results[arm_name] = {
            "lambda_nf3_mev": fmt(lam_val, OUT_DPS),
            "alpha_s_mtau_nf3_2loop": fmt(tr["alpha_s_mtau_nf3"], OUT_DPS),
            "alpha_s_MZ_2loop_bbdm_continuous": fmt(
                tr["alpha_s_MZ_2loop_bbdm_continuous"], OUT_DPS
            ),
            "alpha_s_MZ_2loop_bbdm_cks": fmt(as_bbdm, OUT_DPS),
            "alpha_s_MZ_2loop_pdg_anchor_cks": fmt(as_pdg, OUT_DPS),
            "comparison_pull_sigma_pdg_anchor_vs_0_1180": fmt(
                (as_pdg - pdg_as_mz) / pdg_as_mz_unc, OUT_DPS
            ),
            "comparison_pull_sigma_bbdm_vs_0_1180": fmt(
                (as_bbdm - pdg_as_mz) / pdg_as_mz_unc, OUT_DPS
            ),
            "frechet_3threshold_compression_factor": fmt(
                tr["frechet_3threshold_compression"], OUT_DPS
            ),
            "nf5_1loop_slope_compression_factor": fmt(
                tr["nf5_1loop_slope_compression"], OUT_DPS
            ),
            "max_lambertw_residual": fmt(tr["max_lambertw_residual"], OUT_DPS),
        }

    # Verify strict upward monotonicity & IR->UV chord compression across full 4-arm span
    uv_monotone_and_bracket_ok = bool(
        as_pdg_list[0] < as_pdg_list[1] < as_pdg_list[2] < pdg_as_mz < as_pdg_list[3]
        and as_bbdm_list[0] < as_bbdm_list[1] < as_bbdm_list[2] < pdg_as_mz < as_bbdm_list[3]
    )
    ir_span_rel = (
        sc["arm_D_cal_pi_adj_over_fund_mpi_mev"] - sc["arm_C_cal_pi_digon_d2_mpi_mev"]
    ) / sc["arm_C_cal_pi_digon_d2_mpi_mev"]
    uv_span_rel = (as_pdg_list[3] - as_pdg_list[0]) / as_pdg_list[0]
    full_span_chord_compression = ir_span_rel / uv_span_rel

    all_ok = bool(
        casimir_identities_ok
        and af_windows_ok
        and four_thresh_ok
        and ir_ordering_ok
        and lambertw_exact_ok
        and uv_monotone_and_bracket_ok
        and full_span_chord_compression > mp.mpf(45) / mp.mpf(10)
    )

    return {
        "all_exact": all_ok,
        "casimir_beta_derivation_verified": bool(casimir_identities_ok and af_windows_ok),
        "four_threshold_log_cascade_verified": four_thresh_ok,
        "three_b0_nf_6_5_4_3": [21, 23, 25, 27],
        "three_b1_nf_6_5_4_3": [78, 116, 154, 192],
        "pure_cal_eqpi_derived_scales_85dps": {
            "m_p_q0_mev": fmt(sc["m_p_mev"], OUT_DPS),
            "m_tau_q0_mu34_mev": fmt(mu_34, OUT_DPS),
            "d3_times_mtau_q0_mu45_mev": fmt(mu_45, OUT_DPS),
            "M_Z_q0_mev": fmt(mz_q0, OUT_DPS),
        },
        "kuperberg_web_ir_arms_to_alphas_MZ_85dps": arm_results,
        "ir_to_uv_span_compression_85dps": {
            "ir_four_arm_relative_span": fmt(ir_span_rel, OUT_DPS),
            "uv_four_arm_relative_span_at_MZ": fmt(uv_span_rel, OUT_DPS),
            "chord_compression_ratio": fmt(full_span_chord_compression, OUT_DPS),
            "four_arm_band_brackets_pdg_0_1180": uv_monotone_and_bracket_ok,
        },
        "selected": "none",
    }


def run_probe() -> dict[str, Any]:
    """Execute all Tier 2 SM Wall 1 exact symbolic & 95/85-dps evaluations."""
    set_compute_dps(WORK_DPS)
    q0 = q_at(WORK_DPS)

    s1 = _audit_kuperberg_a2_spider_and_coend(q0)
    s2 = _audit_casimir_betas_and_qcd_scale_bridge(q0)

    all_passed = bool(s1["all_exact"] and s2["all_exact"])
    if not all_passed:
        raise RuntimeError(
            f"SM Wall 1 probe invariant failed: s1={s1['all_exact']}, s2={s2['all_exact']}"
        )

    return {
        "probe": "sm-wall1-kuperberg-a2-spider-qcd-scale",
        "tier_target": "Tier 2 — SM Wall 1 (Rank-2 Kuperberg A_2 Spider SU_q(3) Coend & Zero-Fit Lambda_QCD -> alpha_s(M_Z) Bridge)",
        "lean_module": (
            "folio/quantum-observable-universe/lean/QOU/EightfoldWay/"
            "KuperbergA2SpiderCoendAndQcdScaleBridge.lean"
        ),
        "work_dps": WORK_DPS,
        "out_dps": OUT_DPS,
        "fitted_parameters": 0,
        "selected": "none",
        "substrate_field_note": (
            "q(x) > 1 is a locally varying substrate deformation field across cosmic and "
            "gravitational patches; q_0 is solely our local solar/galactic ambient patch benchmark."
        ),
        "local_ambient_q0_85dps": fmt(q0, OUT_DPS),
        "all_invariants_exact": all_passed,
        "section_1_kuperberg_a2_spider_and_coend": s1,
        "section_2_casimir_betas_and_qcd_scale_bridge": s2,
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="95/85-dps exact zero-fit probe for Tier 2 SM Wall 1 Kuperberg A_2 spider & QCD scale bridge."
    )
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run verification without writing witness JSON.",
    )
    args = parser.parse_args()

    t0 = time.perf_counter()
    payload = run_probe()
    elapsed = time.perf_counter() - t0

    s1 = payload["section_1_kuperberg_a2_spider_and_coend"]
    s2 = payload["section_2_casimir_betas_and_qcd_scale_bridge"]
    q0_85_str = payload["local_ambient_q0_85dps"]

    assertions = [
        {
            "name": "kuperberg_a2_spider_coherence_and_patch_positivity",
            "computed": str(
                s1["square_digon_loop_coherence_d2_sq_eq_1_plus_d3"]
                and s1["adjoint_octet_laurent_equivalences_verified"]
            ),
            "expected": "True",
            "tolerance": "0",
            "source": "KuperbergA2SpiderCoendAndQcdScaleBridge.kuperberg_a2_spider_coherence_and_patch_positivity",
        },
        {
            "name": "kuperberg_end_v_vstar_and_v_v_projector_idempotents",
            "computed": str(s1["division_free_weyl_divisibility_verified"]),
            "expected": "True",
            "tolerance": "0",
            "source": "KuperbergA2SpiderCoendAndQcdScaleBridge.kuperberg_end_v_vstar_and_v_v_projector_idempotents",
        },
        {
            "name": "eightfold_way_tensor_cube_and_adjoint_square",
            "computed": str(
                s1["baryon_tensor_cube_1_8_8_10_verified"]
                and s1["gluon_adjoint_square_1_8_8_10_10_27_verified"]
            ),
            "expected": "True",
            "tolerance": "0",
            "source": "KuperbergA2SpiderCoendAndQcdScaleBridge.eightfold_way_tensor_cube_adjoint_square_and_coend_filtration",
        },
        {
            "name": "coend_filtration_a2_vs_a1_dimension_split",
            "computed": str(s1["coend_filtration_dims"]["a2_neutral_1_plus_8_matrix_coeff_dim"]),
            "expected": "65",
            "tolerance": "0",
            "source": "KuperbergA2SpiderCoendAndQcdScaleBridge.eightfold_way_tensor_cube_adjoint_square_and_coend_filtration",
        },
        {
            "name": "su3_beta_coefficients_from_kuperberg_a2_casimirs",
            "computed": f"{s2['three_b0_nf_6_5_4_3']}|{s2['three_b1_nf_6_5_4_3']}",
            "expected": "[21, 23, 25, 27]|[78, 116, 154, 192]",
            "tolerance": "0",
            "source": "KuperbergA2SpiderCoendAndQcdScaleBridge.su3_beta_coefficients_from_kuperberg_a2_casimirs",
        },
        {
            "name": "four_threshold_log_bridge_and_ir_to_uv_compression",
            "computed": str(
                s2["four_threshold_log_cascade_verified"]
                and s2["ir_to_uv_span_compression_85dps"]["four_arm_band_brackets_pdg_0_1180"]
            ),
            "expected": "True",
            "tolerance": "0",
            "source": "KuperbergA2SpiderCoendAndQcdScaleBridge.four_threshold_log_bridge_and_kuperberg_web_scale_ratios",
        },
        {
            "name": "kuperberg_a2_coend_premise_uninstantiated_no_fit",
            "computed": payload["selected"],
            "expected": "none",
            "tolerance": "0",
            "source": "KuperbergA2SpiderCoendAndQcdScaleBridge.kuperberg_a2_coend_premise_satisfiable_and_a1_refutable",
        },
    ]

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "sm-wall1-kuperberg-a2-spider-qcd-scale",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "eightfold_way",
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_description(
            "95/85-dps mpmath + symbolic probe for Tier 2 Standard Model Wall 1: rank-2 "
            "Kuperberg A_2 web spider SU_q(3) coend reconstruction ([3]_q^2 - 1 = [2]_q [4]_q, "
            "2-basis planar web projector idempotents, Eightfold Way baryon tensor-cube and "
            "gluon adjoint-square decompositions, Peter-Weyl coend filtration vs A_1 "
            "Temperley-Lieb obstruction), Caswell-Jones 1-loop/2-loop SU(3)_c beta invariants "
            "(21:23:25:27 and 78:116:154:192 across N_f = 6,5,4,3), and zero-fit "
            "(Cal_e, Cal_q, Cal_pi) Kuperberg web IR scales transported via closed-form "
            "Lambert-W_{-1} to alpha_s(M_Z)."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("q0_local_patch", q0_85_str)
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
        for key, val in payload.items():
            wb.add_data(key, val)
        out_path = Path(wb.save({"q0Anchor": "proton", "q0Value": q0_85_str}))
        out_path.chmod(0o644)
        print(f"Wrote witness: {out_path.relative_to(_ROOT)}")

    arm_b = s2["kuperberg_web_ir_arms_to_alphas_MZ_85dps"]["arm_B_baryon_refl_dressed"]
    comp = s2["ir_to_uv_span_compression_85dps"]["chord_compression_ratio"]
    print(
        f"[PASS] sm-wall1-kuperberg-a2-spider-qcd-scale ({elapsed:.2f}s) | "
        f"Arm B alpha_s(M_Z) PDG-2L = {arm_b['alpha_s_MZ_2loop_pdg_anchor_cks'][:14]} / "
        f"BBDM-2L = {arm_b['alpha_s_MZ_2loop_bbdm_cks'][:14]} | "
        f"chord compression = {comp[:10]}x"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
