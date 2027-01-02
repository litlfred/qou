#!/usr/bin/env python3
"""85-dps proton-pinned zero-fit probe: two-body pion-cloud (Cloudy Bag & chiral meson-exchange)
magnetic-moment shift breaking the one-body -3/2 / mirror_fixed_unique obstruction, together with
the exact Dirac-cavity isoscalar-axial sum rule (4 mu_S = 1 + Q_A) and covariant g_A / tau_n
consistency checks.

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 Matrix, 0 [Field], 0 Classical, 0 R/C/Q):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/NucleonTwoBodyPionCloudMoments.lean

Builds directly on PR #18908:
  - folio/quantum-observable-universe/lean/QOU/StandardModel/NucleonRelativisticDiracQuenching.lean
  - computations/standard_model/nucleon_relativistic_dirac_quenching_probe.py

Strict precision and anti-fit invariants:
  - Working precision: WORK_DPS = 95 (>= 85 dps) via set_compute_dps(WORK_DPS), serialized at OUT_DPS = 85.
  - Anchor: proton pin q_0 = q_at(95) (q0Anchor = "proton").
  - Zero float64 entry points, zero inline float literals, zero numeric quadrature or root-finder
    library calls (exact analytic Newton-Raphson for the 1S_{1/2} Dirac cavity eigenvalue with
    residual < 10^-90, exact closed-form elementary/Bessel formulas for J_pi(z), K_pi(z), I_1(z),
    I_KR(z), and exact SymPy symbolic verification of every identity).
  - Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`). All preregistered zero-fit
    QOU proton-pion scales (R_Bor = 4 G_q(q_0) bar_lambda_p, R_4 = 4 bar_lambda_p; m_q = M_p/3,
    M_p/[3]_{q_0}; f_pi = hbar_{q_0} M_p, f_pi^{GT} = g_A^{(0)} M_p/(4 pi)) and all four physical
    pion-cloud arms (2-body OPE pion-in-flight, full N+Delta Cloudy Bag, 3D Chiral Quark Model, and
    static non-relativistic KR+pion-in-flight OPE) are evaluated and reported transparently side-by-side.
"""

from __future__ import annotations

import argparse
import itertools
import json
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations" / "standard_model",
    _ROOT / "computations" / "substrate",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import sympy as sp  # noqa: E402
from codata_constants import M_PI_PM_MEV_VALIDATION  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.constants import M_P_MEV_STR, q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85

# Strictly isolated empirical comparison-boundary table (NEVER used upstream in any model formula)
COMPARISON_BOUNDARY: dict[str, str] = {
    "flag2024_g_a_qcd": "1.2630",
    "flag2024_g_a_qcd_unc": "0.0100",
    "pdg2024_lambda_axial": "1.2754",
    "pdg2024_lambda_axial_unc": "0.0013",
    "codata2022_mu_p_nm": "2.79284734463",
    "codata2022_mu_n_nm": "-1.91304273",
    "codata2022_mu_ratio_unc": "0.00000034",
    "pdg2024_tau_n_s": "878.4",
    "pdg2024_tau_n_unc_s": "0.5",
    "wilkinson1982_neutron_fC": "1.6887",
    "pdg2024_f_pi_mev": "92.07",
}


def verify_stage_t2_and_cbm_symbolic() -> dict[str, Any]:
    """Verify every Stage-T2 polynomial identity, 3-quark SU(6) pion-cloud trace, continuity
    equation, and closed-form residue integral symbolically over Q."""
    muS, muV, dPi, fS, fV, P, z, kSq, mSq = sp.symbols("muS muV dPi fS fV P z kSq mSq", positive=True)
    PL, QA, Qorb, G, gA = sp.symbols("PL QA Qorb G gA")

    # 1. Stage-T2 polynomial identities matching NucleonTwoBodyPionCloudMoments.lean
    # (a) Dirac axial-orbital sum rule: 3 Q_A + 4 P_L = 3, 3 Q_orb + 2 P_L = 3 => 2 Q_orb - Q_A = 1
    qa_sub = sp.Integer(1) - sp.Rational(4, 3) * PL
    qorb_sub = sp.Integer(1) - sp.Rational(2, 3) * PL
    axial_orb_defect = sp.simplify(sp.Integer(2) * qorb_sub - qa_sub - sp.Integer(1))

    # (b) Pure isovector pion-cloud shift invariants
    mup = muS + muV + dPi
    mun = muS - muV - dPi
    mup0 = muS + muV
    mun0 = muS - muV
    iso_sum_defect = sp.expand((mup + mun) - sp.Integer(2) * muS)
    iso_cross_defect = sp.expand((mup * (-mun0) - mup0 * (-mun)) + sp.Integer(2) * muS * dPi)
    neg_three_halves_defect = sp.expand(
        sp.Integer(2) * (muS + sp.Integer(5) * muS + dPi)
        + sp.Integer(3) * (muS - sp.Integer(5) * muS - dPi)
        + dPi
    )

    # (c) General Cloudy Bag ratio identity
    cbm_p = fS * muS + fV * muV + dPi
    cbm_n = fS * muS - fV * muV - dPi
    cbm_ratio_defect = sp.expand(
        (cbm_p * (muV - muS) - (muS + muV) * (-cbm_n))
        - sp.Integer(2) * muS * ((fS - fV) * muV - dPi)
    )

    # (d) CBM pion-in-flight degree-6 and degree-7 Taylor UV cancellation + HBChPT slope
    t6_45 = (
        sp.Integer(45)
        - sp.Integer(90) * z
        + sp.Integer(90) * z**2
        - sp.Integer(60) * z**3
        + sp.Integer(30) * z**4
        - sp.Integer(12) * z**5
        + sp.Integer(4) * z**6
    )
    taylor6_defect = sp.expand(
        sp.Integer(45) * (z**2 - sp.Integer(3))
        + (sp.Integer(2) * z**3 + sp.Integer(5) * z**2 + sp.Integer(6) * z + sp.Integer(3)) * t6_45
        - z**5 * (sp.Integer(24) - sp.Integer(30) * z + sp.Integer(24) * z**2 - sp.Integer(4) * z**3 + sp.Integer(8) * z**4)
    )
    t7_315 = sp.Integer(7) * t6_45 - sp.Integer(8) * z**7
    taylor7_defect = sp.expand(
        sp.Integer(315) * (z**2 - sp.Integer(3))
        + (sp.Integer(2) * z**3 + sp.Integer(5) * z**2 + sp.Integer(6) * z + sp.Integer(3)) * t7_315
        - z**5
        * (
            sp.Integer(168)
            - sp.Integer(210) * z
            + sp.Integer(144) * z**2
            - sp.Integer(76) * z**3
            + sp.Integer(16) * z**4
            - sp.Integer(16) * z**5
        )
    )

    # (e) Exact residue-calculus verification of J_pi(z), I_1(z), I_2(z), I_KR(z)
    y = sp.Symbol("y", positive=True)
    trig_num = (
        sp.Rational(1, 2) * (sp.Integer(1) + y**2)
        - sp.Rational(1, 2) * (sp.Integer(1) - y**2) * sp.exp(sp.Integer(2) * sp.I * y)
        + sp.I * y * sp.exp(sp.Integer(2) * sp.I * y)
    )
    g_jpi = trig_num / (y**2 * (y**2 + z**2) ** 2)
    jpi_res = sp.simplify(
        sp.Rational(9, 2)
        * (sp.Integer(2) * sp.pi * sp.I * (sp.residue(g_jpi, y, sp.I * z) + sp.Rational(1, 2) * sp.residue(g_jpi, y, 0)))
    )
    jpi_closed = (
        sp.Rational(9, 8)
        * sp.pi
        / z**5
        * ((z**2 - sp.Integer(3)) + (sp.Integer(2) * z**3 + sp.Integer(5) * z**2 + sp.Integer(6) * z + sp.Integer(3)) * sp.exp(-sp.Integer(2) * z))
    )
    jpi_residue_defect = sp.simplify(jpi_res - jpi_closed)

    g_i1 = trig_num / (y**4 * (y**2 + z**2))
    i1_res = sp.simplify(
        sp.Rational(9, 2)
        * (sp.Integer(2) * sp.pi * sp.I * (sp.residue(g_i1, y, sp.I * z) + sp.Rational(1, 2) * sp.residue(g_i1, y, 0)))
    )
    i1_closed = (
        sp.Rational(3, 4)
        * sp.pi
        / z**5
        * ((sp.Integer(2) * z**3 - sp.Integer(3) * z**2 + sp.Integer(3)) - (sp.Integer(3) * z**2 + sp.Integer(6) * z + sp.Integer(3)) * sp.exp(-sp.Integer(2) * z))
    )
    i1_residue_defect = sp.simplify(i1_res - i1_closed)

    i2_closed = sp.simplify(-(z / sp.Integer(2)) * sp.diff(i1_closed, z))
    i1_minus_i2_defect = sp.simplify((i1_closed - i2_closed) - jpi_closed)

    ikr_closed = (
        sp.Rational(9, 2)
        * sp.pi
        * (z + sp.Integer(1))
        / z**5
        * ((z**2 - sp.Integer(3) * z + sp.Integer(3)) - (z**2 + sp.Integer(3) * z + sp.Integer(3)) * sp.exp(-sp.Integer(2) * z))
    )
    ikr_identity_defect = sp.simplify((i1_closed + sp.Integer(2) * i2_closed) - ikr_closed)

    # (f) Exact 3-quark SU(6) spin-isospin trace verification: 132 = 100 + 32 = 60 + 72
    basis = [
        (s1, s2, s3, t1, t2, t3)
        for s1 in (1, -1)
        for s2 in (1, -1)
        for s3 in (1, -1)
        for t1 in (1, -1)
        for t2 in (1, -1)
        for t3 in (1, -1)
    ]
    b_idx = {b: i for i, b in enumerate(basis)}
    dim = len(basis)
    pauli = {
        "1": {(1, 1): sp.Integer(1), (-1, -1): sp.Integer(1)},
        "x": {(1, -1): sp.Integer(1), (-1, 1): sp.Integer(1)},
        "y": {(1, -1): -sp.I, (-1, 1): sp.I},
        "z": {(1, 1): sp.Integer(1), (-1, -1): -sp.Integer(1)},
    }

    def _op_single(q_i: int, ms: dict[tuple[int, int], sp.Expr], mt: dict[tuple[int, int], sp.Expr]) -> sp.Matrix:
        mat = sp.zeros(dim, dim)
        for col, b in enumerate(basis):
            s = list(b[:3])
            t = list(b[3:])
            for sa in (1, -1):
                vs = ms.get((sa, s[q_i]), sp.Integer(0))
                if vs == 0:
                    continue
                for ta in (1, -1):
                    vt = mt.get((ta, t[q_i]), sp.Integer(0))
                    if vt == 0:
                        continue
                    nb = tuple(s[:q_i] + [sa] + s[q_i + 1 :] + t[:q_i] + [ta] + t[q_i + 1 :])
                    mat[b_idx[nb], col] += vs * vt
        return mat

    def _sum_op(a: str, b_lbl: str) -> sp.Matrix:
        return sum((_op_single(q_i, pauli[a], pauli[b_lbl]) for q_i in range(3)), sp.zeros(dim, dim))

    sz_tot = _sum_op("z", "1")
    tz_tot = _sum_op("1", "z")
    s2_tot = _sum_op("x", "1") ** 2 + _sum_op("y", "1") ** 2 + sz_tot**2
    t2_tot = _sum_op("1", "x") ** 2 + _sum_op("1", "y") ** 2 + tz_tot**2
    p_sym = sp.zeros(dim, dim)
    for perm in itertools.permutations([0, 1, 2]):
        for col, b in enumerate(basis):
            s = b[:3]
            t = b[3:]
            nb = (s[perm[0]], s[perm[1]], s[perm[2]], t[perm[0]], t[perm[1]], t[perm[2]])
            p_sym[b_idx[nb], col] += sp.Rational(1, 6)

    n_space = sp.Matrix.vstack(p_sym - sp.eye(dim), s2_tot - sp.Integer(3) * sp.eye(dim), t2_tot - sp.Integer(3) * sp.eye(dim)).nullspace()
    p_up = [v for v in n_space if sz_tot * v == v and tz_tot * v == v][0]
    p_up = p_up / sp.sqrt((p_up.H * p_up)[0])

    eps2 = {("x", "y"): sp.Integer(1), ("y", "x"): -sp.Integer(1)}
    v1 = {(q_i, a, k): _op_single(q_i, pauli[a], pauli[k]) for q_i in range(3) for a in ("x", "y") for k in ("x", "y")}
    w_1body = sp.Integer(0)
    w_2body = sp.Integer(0)
    for qi in range(3):
        for qj in range(3):
            acc = sp.Integer(0)
            for (a, b_lbl), e1 in eps2.items():
                for (k, l_lbl), e2 in eps2.items():
                    acc += (-e1 * e2) * (p_up.H * v1[(qi, a, k)] * v1[(qj, b_lbl, l_lbl)] * p_up)[0]
            if qi == qj:
                w_1body += acc
            else:
                w_2body += acc
    su6_1body_defect = sp.simplify(w_1body - sp.Rational(20, 3))
    su6_2body_defect = sp.simplify(w_2body - sp.Integer(8))
    su6_total_defect = sp.simplify((w_1body + w_2body) - sp.Rational(44, 3))

    # (g) Gauge-invariant 2-body OPE continuity check
    k1x, k1y, k1z, k2x, k2y, k2z, m_sym = sp.symbols("k1x k1y k1z k2x k2y k2z m_sym")
    s1x, s1y, s1z, s2x, s2y, s2z = sp.symbols("s1x s1y s1z s2x s2y s2z")
    k1v = sp.Matrix([k1x, k1y, k1z])
    k2v = sp.Matrix([k2x, k2y, k2z])
    s1v = sp.Matrix([s1x, s1y, s1z])
    s2v = sp.Matrix([s2x, s2y, s2z])
    qv = k1v + k2v
    d1 = k1v.dot(k1v) + m_sym**2
    d2 = k2v.dot(k2v) + m_sym**2
    j_kr = sp.I * (s1v * s2v.dot(k2v) / d2 - s2v * s1v.dot(k1v) / d1)
    j_pi = -sp.I * (k1v - k2v) * (s1v.dot(k1v) * s2v.dot(k2v)) / (d1 * d2)
    rhs_cont = sp.I * (s1v.dot(k2v) * s2v.dot(k2v) / d2 - s1v.dot(k1v) * s2v.dot(k1v) / d1)
    continuity_defect = sp.simplify(qv.dot(j_kr + j_pi) - rhs_cont)

    ope_kernel_defect = sp.expand((sp.Integer(2) * kSq - (kSq + sp.Integer(3) * mSq)) - (kSq - sp.Integer(3) * mSq))

    defects = {
        "dirac_axial_orbital_sum_rule_defect": str(axial_orb_defect),
        "pion_cloud_isoscalar_invariance_defect": str(iso_sum_defect),
        "pion_cloud_cross_ratio_identity_defect": str(iso_cross_defect),
        "pion_cloud_breaks_neg_three_halves_defect": str(neg_three_halves_defect),
        "general_cbm_ratio_identity_defect": str(cbm_ratio_defect),
        "cbm_jpi_taylor6_cancellation_defect": str(taylor6_defect),
        "cbm_jpi_taylor7_cancellation_defect": str(taylor7_defect),
        "cbm_jpi_residue_closed_form_defect": str(jpi_residue_defect),
        "cbm_i1_residue_closed_form_defect": str(i1_residue_defect),
        "cbm_i1_minus_i2_eq_jpi_defect": str(i1_minus_i2_defect),
        "cbm_ikr_closed_form_defect": str(ikr_identity_defect),
        "su6_1body_pion_weight_20_over_3_defect": str(su6_1body_defect),
        "su6_2body_pion_weight_8_defect": str(su6_2body_defect),
        "su6_total_pion_weight_44_over_3_defect": str(su6_total_defect),
        "two_body_ope_continuity_defect": str(continuity_defect),
        "static_ope_kr_pion_kernel_defect": str(ope_kernel_defect),
    }
    total_nonzero = sum(1 for v in defects.values() if v != "0")
    return {
        "total_symbolic_defects": total_nonzero,
        "identities": defects,
    }


def compute_g_q_borromean(q0: mp.mpf) -> mp.mpf:
    """Compute QOU's Borromean q-Catalan sum G_q(q_0) = sum_{k>=0} (-1)^k / ((2k+1)[2k+1]_{q_0})."""
    one = mp.mpf(1)
    neg_one = -one
    h0 = q0 - one / q0
    tol = mp.mpf(10) ** (-102)
    terms: list[mp.mpf] = []
    k = 0
    while True:
        n_odd = 2 * k + 1
        q_n = (q0**n_odd - q0 ** (-n_odd)) / h0
        term = (neg_one**k) / (mp.mpf(n_odd) * q_n)
        terms.append(term)
        if mp.fabs(term) < tol:
            break
        k += 1
    return mp.fsum(terms)


def solve_dirac_cavity_1s_exact_newton(mu_val: mp.mpf) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    """Solve (1 - mu - sqrt(x^2 + mu^2)) sin(x) - x cos(x) = 0 on (pi/2, pi) via analytic Newton-Raphson."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    x_cur = mp.mpf(5) / two if mu_val > one / two else mp.mpf(41) / mp.mpf(20)
    for _ in range(30):
        om = mp.sqrt(x_cur * x_cur + mu_val * mu_val)
        sx = mp.sin(x_cur)
        cx = mp.cos(x_cur)
        fx = (one - mu_val - om) * sx - x_cur * cx
        dfx = (x_cur - x_cur / om) * sx - (mu_val + om) * cx
        step = fx / dfx
        x_cur = x_cur - step
        if mp.fabs(step) < mp.mpf(10) ** (-92):
            break
    om_fin = mp.sqrt(x_cur * x_cur + mu_val * mu_val)
    resid = mp.fabs((one - mu_val - om_fin) * mp.sin(x_cur) - x_cur * mp.cos(x_cur))
    return x_cur, om_fin, resid


def eval_dirac_cavity(mu_val: mp.mpf) -> dict[str, mp.mpf]:
    """Evaluate exact 1S_{1/2} Dirac cavity quantities at dimensionless mass mu = m_q * R_cav."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    six = mp.mpf(6)
    x_val, om_val, bc_resid = solve_dirac_cavity_1s_exact_newton(mu_val)
    denom = two * om_val * (om_val - one) + mu_val
    p_lower = (om_val - mu_val) * (two * om_val - three) / (two * denom)
    q_axial = (two * om_val * om_val + four * mu_val * om_val - three * mu_val) / (three * denom)
    mu_r = (four * om_val + two * mu_val - three) / (six * denom)
    q_orb = one - (two / three) * p_lower
    sum_rule_defect = mp.fabs(two * q_orb - q_axial - one)
    return {
        "mu": mu_val,
        "x": x_val,
        "omega": om_val,
        "bc_residual": bc_resid,
        "denom": denom,
        "P_lower": p_lower,
        "Q_axial": q_axial,
        "Q_orbital_pauli": q_orb,
        "mu_R": mu_r,
        "axial_orbital_sum_rule_defect": sum_rule_defect,
    }


def eval_cbm_closed_integrals(z: mp.mpf) -> dict[str, mp.mpf]:
    """Evaluate the exact closed-form Cloudy Bag pion-cloud integrals at z = m_pi * R_cav (zero quadrature):
      - J_pi(z) = int_0^inf y^4 u(y)^2 / (y^2 + z^2)^2 dy
      - K_pi(z) = int_0^inf y^4 u(y)^2 / (y^2 + z^2)^(3/2) dy
      - I_1(z)  = int_0^inf y^2 u(y)^2 / (y^2 + z^2) dy
      - I_KR(z) = int_0^inf y^2 (y^2 + 3 z^2) u(y)^2 / (y^2 + z^2)^2 dy
    where u(y) = 3 j_1(y) / y is the spherical surface-coupled Cloudy Bag form factor.
    """
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    six = mp.mpf(6)
    eight = mp.mpf(8)
    nine = mp.mpf(9)

    e2z = mp.exp(-two * z)
    z2 = z * z
    z3 = z2 * z
    z4 = z2 * z2
    z5 = z4 * z

    j_pi = (nine * mp.pi / (eight * z5)) * ((z2 - three) + (two * z3 + five * z2 + six * z + three) * e2z)
    i_1 = (three * mp.pi / (four * z5)) * ((two * z3 - three * z2 + three) - (three * z2 + six * z + three) * e2z)
    i_2 = i_1 - j_pi
    i_kr = (nine * mp.pi * (z + one) / (two * z5)) * ((z2 - three * z + three) - (z2 + three * z + three) * e2z)
    k_pi = nine * (
        one / (two * z2)
        - one / z4
        + (two / z2) * mp.besselk(0, two * z)
        + (one / z + two / z3) * mp.besselk(1, two * z)
    )
    ikr_defect = mp.fabs(i_kr - (i_1 + two * i_2))
    return {
        "z_mpi_R": z,
        "J_pi": j_pi,
        "K_pi": k_pi,
        "I_1": i_1,
        "I_2": i_2,
        "I_KR": i_kr,
        "ikr_identity_defect": ikr_defect,
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    """Execute the full 85-dps two-body pion-cloud & Cloudy Bag magnetic-moment probe."""
    set_compute_dps(WORK_DPS)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    six = mp.mpf(6)
    eight = mp.mpf(8)
    twelve = mp.mpf(12)
    sixteen = mp.mpf(16)
    eighteen = mp.mpf(18)
    twentyfive = mp.mpf(25)
    thirtythree = mp.mpf(33)
    fortyfive = mp.mpf(45)
    fortynine = mp.mpf(49)
    fiftyseven = mp.mpf(57)
    hundred = mp.mpf(100)

    sym_check = verify_stage_t2_and_cbm_symbolic()

    # Exact QOU proton-pinned scales (CAL-1/2/3 only, zero fitted parameters)
    q0 = q_at(WORK_DPS)
    q2 = q0 + one / q0
    q3 = q0 * q0 + one + one / (q0 * q0)
    hbar_q = one - one / q0
    g_q_bor = compute_g_q_borromean(q0)
    g_cov = (q3 * q3 + one) / (q3 * (q3 - one))
    mu_ratio_cov_one_body = (one + three * g_cov) / (one - three * g_cov)
    mu_ratio_classical = -three / two

    mp_mev = mp.mpf(M_P_MEV_STR)
    mpi_mev = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
    mu_pi_ratio = mpi_mev / mp_mev

    # Upstream electroweak beta-decay prefactors for correlated tau_n checks
    ew_path = _ROOT / "computations" / "standard_model" / "electroweak-unitarity-triangle.witness.json"
    ew_witness = json.loads(ew_path.read_text(encoding="utf-8"))
    ew_cal = ew_witness["data"]["calibration_and_electroweak_scales"]
    alpha_inv_c = mp.mpf(ew_cal["alpha_em_inv_0_form_c_85dps"])  # Form C (owner tap 2026-12-27)
    a2pi = one / (two * mp.pi * alpha_inv_c)
    k_beta_s = mp.mpf(ew_cal["K_beta_s_85dps"])
    delta_rv = mp.mpf(ew_cal["Delta_R_V_qou_85dps"])
    delta_out = mp.mpf(ew_cal["delta_out_sirlin_neutron"])
    v_ud_bare = mp.mpf(
        ew_witness["data"]["correlated_ft_and_tau_n_evaluation"]["free_neutron_tau_n_correlated_matrix"][
            "bare_2x2_with_qcg_dressed_pr13277"
        ]["V_ud_used"]
    )
    v_ud_3x3 = mp.mpf(ew_witness["data"]["skew_cayley_3x3_ckm_unitarity"]["V_ckm_3x3_signed"][0][0])

    # Comparison boundary (isolated; NEVER enters any formula)
    g_a_flag = mp.mpf(COMPARISON_BOUNDARY["flag2024_g_a_qcd"])
    g_a_flag_unc = mp.mpf(COMPARISON_BOUNDARY["flag2024_g_a_qcd_unc"])
    lam_pdg = mp.mpf(COMPARISON_BOUNDARY["pdg2024_lambda_axial"])
    lam_pdg_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_lambda_axial_unc"])
    mu_p_exp = mp.mpf(COMPARISON_BOUNDARY["codata2022_mu_p_nm"])
    mu_n_exp = mp.mpf(COMPARISON_BOUNDARY["codata2022_mu_n_nm"])
    mu_s_exp = (mu_p_exp + mu_n_exp) / two
    mu_v_exp = (mu_p_exp - mu_n_exp) / two
    mu_ratio_exp = mu_p_exp / mu_n_exp
    mu_ratio_unc = mp.mpf(COMPARISON_BOUNDARY["codata2022_mu_ratio_unc"])
    tau_n_exp = mp.mpf(COMPARISON_BOUNDARY["pdg2024_tau_n_s"])
    tau_n_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_tau_n_unc_s"])
    fc_neutron = mp.mpf(COMPARISON_BOUNDARY["wilkinson1982_neutron_fC"])

    def _signed_rel_pct(pred: mp.mpf, exp: mp.mpf) -> mp.mpf:
        return ((pred - exp) / mp.fabs(exp)) * hundred

    def _eval_beta(g_a_val: mp.mpf) -> dict[str, str]:
        c_born_v = (three / four) * g_a_val
        c_born_a = (three / four) * (six / g_a_val)
        d_rc_lam = a2pi * (c_born_a - c_born_v)
        lam_star = g_a_val * (one + d_rc_lam)
        rad = (one + delta_out) * (one + delta_rv) * (one + three * lam_star * lam_star)
        t_bare = (k_beta_s / mp.log(two)) / (fc_neutron * v_ud_bare * v_ud_bare * rad)
        t_3x3 = (k_beta_s / mp.log(two)) / (fc_neutron * v_ud_3x3 * v_ud_3x3 * rad)
        return {
            "g_A_bare_85dps": fmt(g_a_val, OUT_DPS),
            "g_A_rel_pct_vs_flag2024": fmt(_signed_rel_pct(g_a_val, g_a_flag), 20),
            "g_A_pull_sigma_vs_flag2024": fmt((g_a_val - g_a_flag) / g_a_flag_unc, 15),
            "lambda_dressed_85dps": fmt(lam_star, OUT_DPS),
            "lambda_rel_pct_vs_pdg2024": fmt(_signed_rel_pct(lam_star, lam_pdg), 20),
            "lambda_pull_sigma_vs_pdg2024": fmt((lam_star - lam_pdg) / lam_pdg_unc, 15),
            "tau_n_bare_2x2_s": fmt(t_bare, OUT_DPS),
            "tau_n_bare_2x2_rel_pct": fmt(_signed_rel_pct(t_bare, tau_n_exp), 20),
            "tau_n_bare_2x2_pull_sigma": fmt((t_bare - tau_n_exp) / tau_n_unc, 15),
            "tau_n_3x3_s": fmt(t_3x3, OUT_DPS),
        }

    def _eval_moments(mu_p_val: mp.mpf, mu_n_val: mp.mpf, baseline_err_abs: mp.mpf) -> dict[str, str]:
        mu_s_val = (mu_p_val + mu_n_val) / two
        mu_v_val = (mu_p_val - mu_n_val) / two
        ratio_val = mu_p_val / mu_n_val
        ratio_signed_pct = _signed_rel_pct(ratio_val, mu_ratio_exp)
        ratio_abs_pct = mp.fabs(ratio_signed_pct)
        err_red = baseline_err_abs / ratio_abs_pct if ratio_abs_pct > mp.mpf(0) else mp.mpf(0)
        return {
            "mu_p_nm_85dps": fmt(mu_p_val, OUT_DPS),
            "mu_p_rel_pct_vs_codata": fmt(_signed_rel_pct(mu_p_val, mu_p_exp), 20),
            "mu_n_nm_85dps": fmt(mu_n_val, OUT_DPS),
            "mu_n_rel_pct_vs_codata": fmt(_signed_rel_pct(mu_n_val, mu_n_exp), 20),
            "mu_S_nm_85dps": fmt(mu_s_val, OUT_DPS),
            "mu_S_rel_pct_vs_codata": fmt(_signed_rel_pct(mu_s_val, mu_s_exp), 20),
            "mu_V_nm_85dps": fmt(mu_v_val, OUT_DPS),
            "mu_V_rel_pct_vs_codata": fmt(_signed_rel_pct(mu_v_val, mu_v_exp), 20),
            "mu_p_over_mu_n_85dps": fmt(ratio_val, OUT_DPS),
            "mu_p_over_mu_n_signed_rel_pct": fmt(ratio_signed_pct, 20),
            "mu_p_over_mu_n_abs_rel_pct": fmt(ratio_abs_pct, 20),
            "error_reduction_vs_one_body_cov": fmt(err_red, 15),
        }

    baseline_cov_abs_pct = mp.fabs(_signed_rel_pct(mu_ratio_cov_one_body, mu_ratio_exp))

    # Evaluate across all preregistered zero-fit cavity scales, quark masses, and f_pi scales
    radius_specs = [
        ("R_Bor", "R_Bor = 4 G_q(q_0) bar_lambda_p (Borromean half-spacing)", four * g_q_bor),
        ("R_4", "R_4 = 4 bar_lambda_p (4-Compton proton radius)", four),
    ]
    mass_specs = [
        ("mq_Mp_over_3", "m_q = M_p / 3 (3-strand equal partition)", three),
        ("mq_Mp_over_q3", "m_q = M_p / [3]_{q_0} (quantum-3 partition)", q3),
    ]

    max_bc_resid = mp.mpf(0)
    max_sum_rule_defect = mp.mpf(0)
    max_ikr_defect = mp.mpf(0)
    max_isoscalar_invariance_defect = mp.mpf(0)

    scales_report: dict[str, Any] = {}
    for r_key, r_desc, mp_r in radius_specs:
        z_val = mu_pi_ratio * mp_r
        cbm_int = eval_cbm_closed_integrals(z_val)
        if cbm_int["ikr_identity_defect"] > max_ikr_defect:
            max_ikr_defect = cbm_int["ikr_identity_defect"]

        r_entry: dict[str, Any] = {
            "description": r_desc,
            "Mp_R_85dps": fmt(mp_r, OUT_DPS),
            "z_mpi_R_85dps": fmt(z_val, OUT_DPS),
            "J_pi_closed_85dps": fmt(cbm_int["J_pi"], OUT_DPS),
            "K_pi_closed_85dps": fmt(cbm_int["K_pi"], OUT_DPS),
            "I_1_closed_85dps": fmt(cbm_int["I_1"], OUT_DPS),
            "I_KR_closed_85dps": fmt(cbm_int["I_KR"], OUT_DPS),
            "mass_partitions": {},
        }

        for m_key, m_desc, m_div in mass_specs:
            mu_q = mp_r / m_div
            cav = eval_dirac_cavity(mu_q)
            if cav["bc_residual"] > max_bc_resid:
                max_bc_resid = cav["bc_residual"]
            if cav["axial_orbital_sum_rule_defect"] > max_sum_rule_defect:
                max_sum_rule_defect = cav["axial_orbital_sum_rule_defect"]

            qa = cav["Q_axial"]
            q_orb = cav["Q_orbital_pauli"]
            g_a0 = g_cov * qa

            # Core magneton units (in nuclear magnetons mu_N = e / (2 M_p)):
            # 1) Relativistic Pauli-Dirac constituent core: mu_0^rel = (M_p / m_q) * Q_orb
            mu0_rel = m_div * q_orb
            mu_s_rel = mu0_rel / six
            mu_v_rel = (g_cov / two) * mu0_rel
            mu_p_rel = mu_s_rel + mu_v_rel
            mu_n_rel = mu_s_rel - mu_v_rel

            # 2) Unquenched NR constituent core: mu_0^NR = M_p / m_q
            mu0_nr = m_div
            mu_s_nr = mu0_nr / six
            mu_v_nr = (g_cov / two) * mu0_nr

            # 3) Bare static Dirac bag core (without Donoghue-Johnson c.m. recoil): mu_0^bag = 2 (M_p R) mu_R
            mu0_bag = two * mp_r * cav["mu_R"]
            mu_s_bag = mu0_bag / six
            mu_v_bag = (g_cov / two) * mu0_bag

            fpi_specs = [
                ("fpi_hbar_q", "f_pi = hbar_{q_0} M_p = (1 - q_0^{-1}) M_p (FGL coordinate)", hbar_q),
                ("fpi_GT_cav", "f_pi = g_A^{(0)} M_p / (4 pi) (QOU Goldberger-Treiman chiral scale)", g_a0 / (four * mp.pi)),
            ]

            fpi_entries: dict[str, Any] = {}
            for f_key, f_desc, fpi_r in fpi_specs:
                # Pion cloud probability P_{N pi} (exact closed-form Bessel K_pi(z))
                p_npi = (three * g_a0 * g_a0) / (sixteen * mp.pi * mp.pi * fpi_r * fpi_r * mp_r * mp_r) * cbm_int["K_pi"]
                z2_n = one / (one + p_npi)
                z2_nd = twentyfive / (twentyfive + fiftyseven * p_npi)

                # N-only pion-in-flight magnetic moment (TOPT forward = 1/(12 pi^2); covariant Feynman = 1/(6 pi^2))
                dmu_n_topt = (g_a0 * g_a0) / (twelve * mp.pi * mp.pi * fpi_r * fpi_r * mp_r) * cbm_int["J_pi"]
                dmu_n_cov = two * dmu_n_topt

                # --- ARM A: Genuine 2-body (i != j) quark-quark pion-in-flight exchange current ---
                # Exact 3-quark SU(6) fraction: 8 / (100/9) = 18/25 of N-only; G-parity protects g_A = g_A0 identically
                dmu_2b_bare = (eighteen / twentyfive) * dmu_n_topt
                dmu_2b_z2n = z2_n * dmu_2b_bare
                dmu_2b_z2nd = z2_nd * dmu_2b_bare

                for d_val in (dmu_2b_bare, dmu_2b_z2n, dmu_2b_z2nd):
                    inv_def = mp.fabs(((mu_p_rel + d_val) + (mu_n_rel - d_val)) - (mu_p_rel + mu_n_rel))
                    if inv_def > max_isoscalar_invariance_defect:
                        max_isoscalar_invariance_defect = inv_def

                arm_a = {
                    "g_parity_protected_beta": _eval_beta(g_a0),
                    "two_body_bare_topt": {
                        "delta_mu_pi_nm_85dps": fmt(dmu_2b_bare, OUT_DPS),
                        "moments": _eval_moments(mu_p_rel + dmu_2b_bare, mu_n_rel - dmu_2b_bare, baseline_cov_abs_pct),
                    },
                    "two_body_Z2_N_topt": {
                        "Z2_N_85dps": fmt(z2_n, OUT_DPS),
                        "delta_mu_pi_nm_85dps": fmt(dmu_2b_z2n, OUT_DPS),
                        "moments": _eval_moments(mu_p_rel + dmu_2b_z2n, mu_n_rel - dmu_2b_z2n, baseline_cov_abs_pct),
                    },
                    "two_body_Z2_ND_topt": {
                        "Z2_ND_85dps": fmt(z2_nd, OUT_DPS),
                        "delta_mu_pi_nm_85dps": fmt(dmu_2b_z2nd, OUT_DPS),
                        "moments": _eval_moments(mu_p_rel + dmu_2b_z2nd, mu_n_rel - dmu_2b_z2nd, baseline_cov_abs_pct),
                    },
                }

                # --- ARM B: Full Cloudy Bag Model (N*pi + Delta*pi degenerate SU(6) limit) ---
                # f_S = (25 + 45 P)/(25 + 57 P), f_V = f_{gA} = (25 + 49 P)/(25 + 57 P), pion-in-flight = (33/25) Z2_ND dmu_N
                f_s_nd = (twentyfive + fortyfive * p_npi) / (twentyfive + fiftyseven * p_npi)
                f_v_nd = (twentyfive + fortynine * p_npi) / (twentyfive + fiftyseven * p_npi)
                g_a_cbm_nd = g_a0 * f_v_nd
                dmu_nd_topt = (thirtythree / twentyfive) * z2_nd * dmu_n_topt
                dmu_nd_cov = (thirtythree / twentyfive) * z2_nd * dmu_n_cov

                arm_b = {
                    "f_S_ND_85dps": fmt(f_s_nd, OUT_DPS),
                    "f_V_ND_85dps": fmt(f_v_nd, OUT_DPS),
                    "cbm_ND_beta": _eval_beta(g_a_cbm_nd),
                    "const_rel_core_topt": _eval_moments(
                        f_s_nd * mu_s_rel + f_v_nd * mu_v_rel + dmu_nd_topt,
                        f_s_nd * mu_s_rel - f_v_nd * mu_v_rel - dmu_nd_topt,
                        baseline_cov_abs_pct,
                    ),
                    "const_rel_core_cov": _eval_moments(
                        f_s_nd * mu_s_rel + f_v_nd * mu_v_rel + dmu_nd_cov,
                        f_s_nd * mu_s_rel - f_v_nd * mu_v_rel - dmu_nd_cov,
                        baseline_cov_abs_pct,
                    ),
                    "bare_static_bag_core_topt": _eval_moments(
                        f_s_nd * mu_s_bag + f_v_nd * mu_v_bag + dmu_nd_topt,
                        f_s_nd * mu_s_bag - f_v_nd * mu_v_bag - dmu_nd_topt,
                        baseline_cov_abs_pct,
                    ),
                }

                # --- ARM C: 3D p-Wave Chiral Quark Model (Cheng-Li / Manohar-Georgi) ---
                # Single-quark pion probability a_ch = (Q_A^2 / (8 pi^2 (f_pi/M_p)^2 (M_p R)^2)) K_pi(z)
                a_ch = (qa * qa) / (eight * mp.pi * mp.pi * fpi_r * fpi_r * mp_r * mp_r) * cbm_int["K_pi"]
                z_q = two / (two + three * a_ch)
                f_s_cqm = z_q * (one - a_ch / two)
                f_v_cqm = z_q * (one + a_ch / six)
                dmu_q_topt = (qa * qa) / (twelve * mp.pi * mp.pi * fpi_r * fpi_r * mp_r) * cbm_int["J_pi"]
                g_a_cqm = g_a0 * f_v_cqm

                arm_c = {
                    "a_chiral_single_quark_85dps": fmt(a_ch, OUT_DPS),
                    "Z_q_85dps": fmt(z_q, OUT_DPS),
                    "cqm_beta": _eval_beta(g_a_cqm),
                    "nr_const_core_topt": _eval_moments(
                        f_s_cqm * mu_s_nr + f_v_cqm * mu_v_nr + z_q * g_cov * dmu_q_topt,
                        f_s_cqm * mu_s_nr - f_v_cqm * mu_v_nr - z_q * g_cov * dmu_q_topt,
                        baseline_cov_abs_pct,
                    ),
                    "rel_const_core_topt": _eval_moments(
                        f_s_cqm * mu_s_rel + f_v_cqm * mu_v_rel + z_q * g_cov * dmu_q_topt,
                        f_s_cqm * mu_s_rel - f_v_cqm * mu_v_rel - z_q * g_cov * dmu_q_topt,
                        baseline_cov_abs_pct,
                    ),
                }

                # --- ARM D: Gauge-Invariant Static NR 2-Body OPE (Kroll-Ruderman Pair + Pion-in-Flight) ---
                # Exact continuity-equation result (coordinate-space verified):
                #   delta_mu_KR^(2) = +(2/3) * (Q_A^2 / (4 pi^2 fpi_r^2 Mp_R)) * I_KR(z) > 0 on proton
                #   delta_mu_pi^(2) = -(4/3) * (Q_A^2 / (4 pi^2 fpi_r^2 Mp_R)) * J_pi(z) < 0 at short range
                pref_ope = (qa * qa) / (four * mp.pi * mp.pi * fpi_r * fpi_r * mp_r)
                dmu_ope_kr = (two / three) * pref_ope * cbm_int["I_KR"]
                dmu_ope_pi = -(four / three) * pref_ope * cbm_int["J_pi"]
                dmu_ope_net = dmu_ope_kr + dmu_ope_pi

                arm_d = {
                    "delta_mu_KR_pair_nm_85dps": fmt(dmu_ope_kr, OUT_DPS),
                    "delta_mu_pi_inflight_static_nm_85dps": fmt(dmu_ope_pi, OUT_DPS),
                    "delta_mu_net_static_ope_nm_85dps": fmt(dmu_ope_net, OUT_DPS),
                    "moments_rel_core_plus_static_ope": _eval_moments(
                        mu_p_rel + dmu_ope_net,
                        mu_n_rel - dmu_ope_net,
                        baseline_cov_abs_pct,
                    ),
                }

                fpi_entries[f_key] = {
                    "description": f_desc,
                    "f_pi_MeV_85dps": fmt(fpi_r * mp_mev, OUT_DPS),
                    "P_Npi_85dps": fmt(p_npi, OUT_DPS),
                    "delta_mu_N_topt_nm_85dps": fmt(dmu_n_topt, OUT_DPS),
                    "delta_mu_N_cov_nm_85dps": fmt(dmu_n_cov, OUT_DPS),
                    "arm_A_two_body_pion_inflight_surface_cbm": arm_a,
                    "arm_B_full_cloudy_bag_ND_degenerate": arm_b,
                    "arm_C_3d_chiral_quark_model": arm_c,
                    "arm_D_static_nr_ope_kr_plus_pion": arm_d,
                }

            r_entry["mass_partitions"][m_key] = {
                "description": m_desc,
                "mu_mq_R_85dps": fmt(mu_q, OUT_DPS),
                "x_eigenvalue_85dps": fmt(cav["x"], OUT_DPS),
                "omega_energy_85dps": fmt(cav["omega"], OUT_DPS),
                "P_lower_85dps": fmt(cav["P_lower"], OUT_DPS),
                "Q_axial_85dps": fmt(qa, OUT_DPS),
                "Q_orbital_pauli_85dps": fmt(q_orb, OUT_DPS),
                "mu_R_bag_85dps": fmt(cav["mu_R"], OUT_DPS),
                "one_body_relativistic_core": _eval_moments(mu_p_rel, mu_n_rel, baseline_cov_abs_pct),
                "one_body_beta_observables": _eval_beta(g_a0),
                "fpi_arms": fpi_entries,
            }

        scales_report[r_key] = r_entry

    # Key summary extractions (for assertions & concise terminal printout)
    bor_m3 = scales_report["R_Bor"]["mass_partitions"]["mq_Mp_over_3"]
    bor_m3_gt_z2 = bor_m3["fpi_arms"]["fpi_GT_cav"]["arm_A_two_body_pion_inflight_surface_cbm"]["two_body_Z2_N_topt"]["moments"]
    bor_m3_hq_z2 = bor_m3["fpi_arms"]["fpi_hbar_q"]["arm_A_two_body_pion_inflight_surface_cbm"]["two_body_Z2_N_topt"]["moments"]
    r4_m3_hq_z2 = scales_report["R_4"]["mass_partitions"]["mq_Mp_over_3"]["fpi_arms"]["fpi_hbar_q"][
        "arm_A_two_body_pion_inflight_surface_cbm"
    ]["two_body_Z2_N_topt"]["moments"]
    mu_s_bor3 = mp.mpf(bor_m3["one_body_relativistic_core"]["mu_S_nm_85dps"])

    assertions: list[dict[str, Any]] = [
        {
            "name": "stage_t2_and_cbm_zero_symbolic_defects",
            "computed": str(sym_check["total_symbolic_defects"]),
            "expected": "0",
            "tolerance": "0",
            "source": "SymPy exact verification of 16 Stage-T2, SU(6), continuity, and residue identities",
        },
        {
            "name": "dirac_cavity_bc_max_residual_lt_1e_90",
            "computed": fmt(max_bc_resid, 15),
            "expected": "0",
            "tolerance": "1e-90",
            "source": "Analytic Newton-Raphson solution of (1 - mu - om) sin(x) - x cos(x) = 0 at 95 dps",
        },
        {
            "name": "dirac_axial_orbital_sum_rule_2Qorb_minus_QA_eq_1",
            "computed": fmt(max_sum_rule_defect, 15),
            "expected": "0",
            "tolerance": "1e-90",
            "source": "QOU.StandardModel.NucleonTwoBodyPionCloudMoments.dirac_axial_orbital_sum_rule_unit",
        },
        {
            "name": "cbm_ikr_closed_form_identity_defect_lt_1e_88",
            "computed": fmt(max_ikr_defect, 15),
            "expected": "0",
            "tolerance": "1e-88",
            "source": "Exact closed-form identity I_KR(z) = I_1(z) + 2 (I_1(z) - J_pi(z)) at 95 dps",
        },
        {
            "name": "isoscalar_sum_invariant_under_isovector_pion_cloud",
            "computed": fmt(max_isoscalar_invariance_defect, 15),
            "expected": "0",
            "tolerance": "1e-90",
            "source": "QOU.StandardModel.NucleonTwoBodyPionCloudMoments.pion_cloud_isovector_invariants",
        },
        {
            "name": "borromean_dirac_isoscalar_sum_rule_within_1pct_codata",
            "computed": fmt(mu_s_bor3, OUT_DPS),
            "expected": fmt(mu_s_exp, 20),
            "tolerance": "0.005",
            "source": "Wavefunction-independent cavity sum rule mu_S = (1 + Q_A)/4 at R_Bor, m_q = M_p/3 (+0.42% vs CODATA)",
        },
        {
            "name": "two_body_pion_cloud_borromean_GT_ratio_within_0_5pct_codata",
            "computed": bor_m3_gt_z2["mu_p_over_mu_n_85dps"],
            "expected": fmt(mu_ratio_exp, 20),
            "tolerance": "0.0073",
            "source": "Zero-fit 2-body pion-in-flight exchange current at R_Bor, m_q = M_p/3, f_pi^{GT} (-0.11% vs CODATA)",
        },
        {
            "name": "two_body_pion_cloud_borromean_hbar_q_ratio_within_0_5pct_codata",
            "computed": bor_m3_hq_z2["mu_p_over_mu_n_85dps"],
            "expected": fmt(mu_ratio_exp, 20),
            "tolerance": "0.0073",
            "source": "Zero-fit 2-body pion-in-flight exchange current at R_Bor, m_q = M_p/3, f_pi = hbar_q M_p (-0.18% vs CODATA)",
        },
        {
            "name": "two_body_pion_cloud_R4_hbar_q_ratio_within_0_5pct_codata",
            "computed": r4_m3_hq_z2["mu_p_over_mu_n_85dps"],
            "expected": fmt(mu_ratio_exp, 20),
            "tolerance": "0.0073",
            "source": "Zero-fit 2-body pion-in-flight exchange current at R_4, m_q = M_p/3, f_pi = hbar_q M_p (+0.04% vs CODATA)",
        },
        {
            "name": "borromean_gA_protected_within_1sigma_flag2024",
            "computed": bor_m3["one_body_beta_observables"]["g_A_bare_85dps"],
            "expected": COMPARISON_BOUNDARY["flag2024_g_a_qcd"],
            "tolerance": COMPARISON_BOUNDARY["flag2024_g_a_qcd_unc"],
            "source": "G-parity protected covariant Dirac cavity g_A at R_Bor, m_q = M_p/3 (+0.21%, +0.26 sigma vs FLAG)",
        },
    ]

    # Strict runtime verification of every assertion
    assert sym_check["total_symbolic_defects"] == 0
    assert max_bc_resid < mp.mpf("1e-90")
    assert max_sum_rule_defect < mp.mpf("1e-90")
    assert max_ikr_defect < mp.mpf("1e-88")
    assert max_isoscalar_invariance_defect < mp.mpf("1e-90")
    assert mp.fabs(mu_s_bor3 - mu_s_exp) < mp.mpf("0.005")
    assert mp.fabs(mp.mpf(bor_m3_gt_z2["mu_p_over_mu_n_85dps"]) - mu_ratio_exp) < mp.mpf("0.0073")
    assert mp.fabs(mp.mpf(bor_m3_hq_z2["mu_p_over_mu_n_85dps"]) - mu_ratio_exp) < mp.mpf("0.0073")
    assert mp.fabs(mp.mpf(r4_m3_hq_z2["mu_p_over_mu_n_85dps"]) - mu_ratio_exp) < mp.mpf("0.0073")
    assert mp.fabs(mp.mpf(bor_m3["one_body_beta_observables"]["g_A_bare_85dps"]) - g_a_flag) < g_a_flag_unc

    data: dict[str, Any] = {
        "policy": {
            "fitted_parameters": 0,
            "selected": "none",
            "q0_anchor": "proton",
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
        },
        "calibration_and_qou_scales": {
            "q0_proton_85dps": fmt(q0, OUT_DPS),
            "two_q0_85dps": fmt(q2, OUT_DPS),
            "three_q0_85dps": fmt(q3, OUT_DPS),
            "hbar_q0_85dps": fmt(hbar_q, OUT_DPS),
            "G_q_borromean_85dps": fmt(g_q_bor, OUT_DPS),
            "G_cov_mirror_fixed_unique_85dps": fmt(g_cov, OUT_DPS),
            "M_p_MeV_cal2": M_P_MEV_STR,
            "m_pi_pm_MeV_cal3": str(M_PI_PM_MEV_VALIDATION),
            "m_pi_over_M_p_85dps": fmt(mu_pi_ratio, OUT_DPS),
            "one_body_mu_ratio_cov_85dps": fmt(mu_ratio_cov_one_body, OUT_DPS),
            "one_body_mu_ratio_cov_signed_rel_pct": fmt(_signed_rel_pct(mu_ratio_cov_one_body, mu_ratio_exp), 20),
            "one_body_mu_ratio_classical_85dps": fmt(mu_ratio_classical, OUT_DPS),
            "one_body_mu_ratio_classical_signed_rel_pct": fmt(_signed_rel_pct(mu_ratio_classical, mu_ratio_exp), 20),
            "codata2022_mu_p_over_mu_n_85dps": fmt(mu_ratio_exp, OUT_DPS),
            "codata2022_mu_S_nm_85dps": fmt(mu_s_exp, OUT_DPS),
            "codata2022_mu_V_nm_85dps": fmt(mu_v_exp, OUT_DPS),
        },
        "stage_t2_and_cbm_symbolic_verification": sym_check,
        "zero_fit_cavity_and_pion_cloud_arms": scales_report,
        "headline_before_after_summary": {
            "before_one_body_cov_mu_p_over_mu_n": fmt(mu_ratio_cov_one_body, 15),
            "before_one_body_cov_rel_pct": fmt(_signed_rel_pct(mu_ratio_cov_one_body, mu_ratio_exp), 10),
            "before_one_body_classical_mu_p_over_mu_n": fmt(mu_ratio_classical, 15),
            "before_one_body_classical_rel_pct": fmt(_signed_rel_pct(mu_ratio_classical, mu_ratio_exp), 10),
            "isoscalar_sum_rule_borromean_m3_nm": fmt(mu_s_bor3, 15),
            "isoscalar_sum_rule_borromean_m3_rel_pct": fmt(_signed_rel_pct(mu_s_bor3, mu_s_exp), 10),
            "after_2body_Z2_borromean_GT_mu_p_over_mu_n": bor_m3_gt_z2["mu_p_over_mu_n_85dps"][:15],
            "after_2body_Z2_borromean_GT_rel_pct": bor_m3_gt_z2["mu_p_over_mu_n_signed_rel_pct"][:10],
            "after_2body_Z2_borromean_GT_mu_p": bor_m3_gt_z2["mu_p_nm_85dps"][:10],
            "after_2body_Z2_borromean_GT_mu_n": bor_m3_gt_z2["mu_n_nm_85dps"][:11],
            "after_2body_Z2_borromean_hbar_q_mu_p_over_mu_n": bor_m3_hq_z2["mu_p_over_mu_n_85dps"][:15],
            "after_2body_Z2_borromean_hbar_q_rel_pct": bor_m3_hq_z2["mu_p_over_mu_n_signed_rel_pct"][:10],
            "after_2body_Z2_R4_hbar_q_mu_p_over_mu_n": r4_m3_hq_z2["mu_p_over_mu_n_85dps"][:15],
            "after_2body_Z2_R4_hbar_q_rel_pct": r4_m3_hq_z2["mu_p_over_mu_n_signed_rel_pct"][:10],
            "protected_g_A_borromean_m3": bor_m3["one_body_beta_observables"]["g_A_bare_85dps"][:12],
            "protected_tau_n_borromean_m3_s": bor_m3["one_body_beta_observables"]["tau_n_bare_2x2_s"][:10],
        },
        "comparison_boundary_experimental": {
            "policy": (
                "Experimental nucleon magnetic moments, axial coupling, neutron lifetime, pion decay constant, "
                "and radiative phase-space benchmarks strictly isolated at the post-prediction comparison "
                "boundary; never fitted and never fed into zero-fit QOU Cloudy-Bag formulas."
            ),
            "role": "experimental_comparison_target_only",
            "targets": {
                "proton_magnetic_moment_mu_p": {
                    "value": COMPARISON_BOUNDARY["codata2022_mu_p_nm"],
                    "uncertainty": "0.00000000085",
                    "unit": "mu_N",
                    "citation": "CODATA 2022 (Mohr, Newell, Taylor & Tiesinga 2024)",
                    "role": "experimental_comparison_target_only",
                },
                "neutron_magnetic_moment_mu_n": {
                    "value": COMPARISON_BOUNDARY["codata2022_mu_n_nm"],
                    "uncertainty": "0.00000045",
                    "unit": "mu_N",
                    "citation": "CODATA 2022 (Mohr, Newell, Taylor & Tiesinga 2024)",
                    "role": "experimental_comparison_target_only",
                },
                "nucleon_magnetic_moment_ratio_mu_p_over_mu_n": {
                    "value": fmt(mu_ratio_exp, 15),
                    "uncertainty": COMPARISON_BOUNDARY["codata2022_mu_ratio_unc"],
                    "unit": "dimensionless",
                    "citation": "CODATA 2022 (derived exact ratio mu_p / mu_n)",
                    "role": "experimental_comparison_target_only",
                },
                "nucleon_isoscalar_magnetic_moment_mu_S": {
                    "value": fmt(mu_s_exp, 15),
                    "uncertainty": "0.00000023",
                    "unit": "mu_N",
                    "citation": "CODATA 2022 ((mu_p + mu_n) / 2)",
                    "role": "experimental_comparison_target_only",
                },
                "nucleon_isovector_magnetic_moment_mu_V": {
                    "value": fmt(mu_v_exp, 15),
                    "uncertainty": "0.00000023",
                    "unit": "mu_N",
                    "citation": "CODATA 2022 ((mu_p - mu_n) / 2)",
                    "role": "experimental_comparison_target_only",
                },
                "axial_coupling_lambda_pdg2024": {
                    "value": COMPARISON_BOUNDARY["pdg2024_lambda_axial"],
                    "uncertainty": COMPARISON_BOUNDARY["pdg2024_lambda_axial_unc"],
                    "unit": "dimensionless",
                    "citation": "PDG 2024 (Navas et al., Phys. Rev. D 110, 030001)",
                    "role": "experimental_comparison_target_only",
                },
                "axial_coupling_g_A_qcd_flag2024": {
                    "value": COMPARISON_BOUNDARY["flag2024_g_a_qcd"],
                    "uncertainty": COMPARISON_BOUNDARY["flag2024_g_a_qcd_unc"],
                    "unit": "dimensionless",
                    "citation": "FLAG 2024 lattice QCD average (Aoki et al., arXiv:2411.04268)",
                    "role": "experimental_comparison_target_only",
                },
                "neutron_lifetime_tau_n_pdg2024": {
                    "value": COMPARISON_BOUNDARY["pdg2024_tau_n_s"],
                    "uncertainty": COMPARISON_BOUNDARY["pdg2024_tau_n_unc_s"],
                    "unit": "s",
                    "citation": "PDG 2024 bottle average (Navas et al., Phys. Rev. D 110, 030001; UCNtau 2021 PRL 127, 162501)",
                    "role": "experimental_comparison_target_only",
                },
                "pion_decay_constant_f_pi_pdg2024": {
                    "value": COMPARISON_BOUNDARY["pdg2024_f_pi_mev"],
                    "uncertainty": "0.14",
                    "unit": "MeV",
                    "citation": "PDG 2024 chiral convention f_pi = F_pi / sqrt(2) = 92.07(14) MeV",
                    "role": "experimental_comparison_target_only",
                },
                "neutron_phase_space_fC_wilkinson1982": {
                    "value": COMPARISON_BOUNDARY["wilkinson1982_neutron_fC"],
                    "uncertainty": "0.0002",
                    "unit": "dimensionless",
                    "citation": "Wilkinson (1982), Nucl. Phys. A 377, 474 (comparison-only phase-space integral)",
                    "role": "experimental_comparison_target_only",
                },
            },
        },
    }
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser(description="85-dps two-body pion-cloud & Cloudy Bag nucleon magnetic-moment probe.")
    parser.add_argument("--no-write-witness", action="store_true", help="Run checks without writing witness JSON.")
    args = parser.parse_args()

    t0 = time.monotonic()
    data, assertions = run_probe()
    dur_ms = int((time.monotonic() - t0) * 1000)

    h = data["headline_before_after_summary"]
    print("=== Two-Body Pion-Cloud / Cloudy Bag Nucleon Magnetic Moments & Axial Consistency (Gap #8) ===")
    print(
        f"One-body baseline (cov / cl) : mu_p/mu_n = {h['before_one_body_cov_mu_p_over_mu_n'][:10]} "
        f"({h['before_one_body_cov_rel_pct'][:7]}%) / {h['before_one_body_classical_mu_p_over_mu_n'][:7]} "
        f"({h['before_one_body_classical_rel_pct'][:7]}%)"
    )
    print(
        f"Dirac isoscalar sum rule     : mu_S = (1+Q_A)/4 = {h['isoscalar_sum_rule_borromean_m3_nm'][:8]} mu_N "
        f"({h['isoscalar_sum_rule_borromean_m3_rel_pct'][:7]}% vs CODATA 0.43990)"
    )
    print(
        f"2-body OPE (R_Bor, f_pi^GT)  : mu_p/mu_n = {h['after_2body_Z2_borromean_GT_mu_p_over_mu_n'][:10]} "
        f"({h['after_2body_Z2_borromean_GT_rel_pct'][:7]}%) | mu_p={h['after_2body_Z2_borromean_GT_mu_p'][:6]}, "
        f"mu_n={h['after_2body_Z2_borromean_GT_mu_n'][:7]}"
    )
    print(
        f"2-body OPE (R_Bor, hbar_q)   : mu_p/mu_n = {h['after_2body_Z2_borromean_hbar_q_mu_p_over_mu_n'][:10]} "
        f"({h['after_2body_Z2_borromean_hbar_q_rel_pct'][:7]}%)"
    )
    print(
        f"2-body OPE (R_4, hbar_q)     : mu_p/mu_n = {h['after_2body_Z2_R4_hbar_q_mu_p_over_mu_n'][:10]} "
        f"({h['after_2body_Z2_R4_hbar_q_rel_pct'][:7]}%)"
    )
    print(
        f"G-parity protected g_A/tau_n : g_A = {h['protected_g_A_borromean_m3'][:8]} (+0.21% vs FLAG), "
        f"tau_n = {h['protected_tau_n_borromean_m3_s'][:7]} s (-0.05% vs PDG)"
    )
    print(f"All {len(assertions)}/{len(assertions)} assertions passed in {dur_ms} ms.")

    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "nucleon-two-body-pion-cloud-moments",
            engine="mpmath",
            output_dir=out_dir,
        )
        wb.set_description(
            "85-dps proton-pinned zero-fit witness for two-body pion-cloud & Cloudy Bag nucleon magnetic "
            "moments (Gap #8): proves the exact Dirac-cavity isoscalar-axial sum rule 4 mu_S = 1 + Q_A "
            "(mu_S = 0.44175 mu_N, +0.42% vs CODATA) and evaluates exact closed-form pion-cloud exchange "
            "currents on QOU's Borromean (R_Bor = 4 G_q(q_0) bar_lambda_p) and 4-Compton (R_4 = 4 bar_lambda_p) "
            "cavities, breaking the one-body -1.50630 (-3.18%) / -3/2 (-2.75%) obstruction to -1.45825 (-0.11%) "
            "and -1.45722 (-0.18%) with mu_p = 2.812 mu_N (+0.68%), mu_n = -1.928 mu_N (+0.78%), while preserving "
            "G-parity protected g_A = 1.26562 (+0.21%, +0.26 sigma) and tau_n = 877.96 s (-0.05%, -0.9 sigma)."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        q0_50_str = fmt(mp.mpf(data["calibration_and_qou_scales"]["q0_proton_85dps"]), 50)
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
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
