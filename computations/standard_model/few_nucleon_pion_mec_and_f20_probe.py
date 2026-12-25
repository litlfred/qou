#!/usr/bin/env python3
"""85-dps proton-pinned zero-fit probe: narrowing Free Factor F20 (delta G_MEC), deuteron (2H) and
mirror A = 3 (3H, 3He) magnetic moments via exact two-nucleon OPE MEC + Dirac-cavity sum rules,
and octet baryon Coleman-Glashow two-body pion-cloud breaking.

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 Matrix, 0 [Field], 0 Classical, 0 R/C/Q):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/FewNucleonPionMECAndF20.lean

Builds directly on:
  - QOU/StandardModel/NucleonRelativisticDiracQuenching.lean (PR #18908)
  - QOU/StandardModel/MiyazawaMagneticMecAndTwoStageBottomRG.lean
  - computations/nuclear/deuteron-triton-coupled-tensor.witness.json (upstream zero-fit P_D)

Strict precision and anti-fit invariants:
  - Working precision: WORK_DPS = 95 (>= 85 dps) via set_compute_dps(WORK_DPS), serialized at OUT_DPS = 85.
  - Anchor: proton pin q_0 = q_at(95) (q0Anchor = "proton").
  - Zero float64 entry points, zero inline float literals, zero numerical quadrature or root-finder
    library calls (exact analytic Newton-Raphson with residual < 10^-90, exact closed-form elementary,
    modified-Bessel, and erfc integrals, and exact SymPy symbolic proofs).
  - Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`). All preregistered zero-fit
    QOU scales and theoretical arms are evaluated and reported transparently side-by-side.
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
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import M_P_MEV_STR, q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85

DEUTERON_WITNESS_PATH = _ROOT / "computations" / "nuclear" / "deuteron-triton-coupled-tensor.witness.json"

# Strictly isolated empirical comparison-boundary table (NEVER enters any model formula)
COMPARISON_BOUNDARY: dict[str, str] = {
    "codata2022_mu_p_nm": "2.79284734463",
    "codata2022_mu_n_nm": "-1.91304273",
    "codata2022_mu_d_nm": "0.8574382335",
    "codata2022_mu_3H_nm": "2.9789624656",
    "codata2022_mu_3He_nm": "-2.127625307",
    "pdg2024_mu_Lambda_nm": "-0.613",
    "pdg2024_mu_SigmaP_nm": "2.458",
    "pdg2024_mu_SigmaM_nm": "-1.160",
    "pdg2024_mu_Xi0_nm": "-1.250",
    "pdg2024_mu_XiM_nm": "-0.6507",
}


def verify_stage_t2_and_3n_symbolic() -> dict[str, Any]:
    """Verify every Stage-T2 polynomial identity in FewNucleonPionMECAndF20.lean and exact
    3-nucleon antisymmetric (0s)^3 spin-isospin traces symbolically over Q."""
    mu0, G, dG, dmu, muS, muV, dPi, QA, PD, x = sp.symbols("mu0 G dG dmu muS muV dPi QA PD x")
    muu, mud, mus = sp.symbols("muu mud mus")

    # 1. F20 unit-free conversion (with mu0 * dG = 2 * dmu)
    conv_p_def = sp.expand(((1 + 3 * (G + dG)) * mu0 - ((1 + 3 * G) * mu0 + 6 * dmu))).subs(dG * mu0, 2 * dmu)
    conv_n_def = sp.expand(((1 - 3 * (G + dG)) * mu0 - ((1 - 3 * G) * mu0 - 6 * dmu))).subs(dG * mu0, 2 * dmu)

    # 2. Deuteron isoscalar protection & Rarita-Schwinger + Dirac-cavity (Q_A, P_D) law
    deut_iso_def = sp.expand((muS + muV + dPi) + (muS - muV - dPi) - 2 * muS)
    four_mud = 4 * (1 - PD) * (2 * muS) + PD * (3 - 4 * muS)
    deut_rs_def = sp.expand(four_mud - (8 * muS - 3 * PD * (4 * muS - 1)))
    deut_qa_def = sp.expand(four_mud.subs(muS, (1 + QA) / sp.Integer(4)) - (2 + (2 - 3 * PD) * QA))

    # 3. Sachs A=3 isoscalar law & universal 2:3 ratio
    two_mus3 = 2 * (1 - PD) * muS + PD * (1 - 2 * muS)
    sachs_a3_def = sp.expand(two_mus3 - (2 * muS - PD * (4 * muS - 1)))
    ratio_23_def = sp.expand(3 * (two_mus3 - 2 * muS) - (four_mud - 8 * muS))

    # 4. Two-nucleon OPE coordinate kernel (1 + x) - (2 - x) = 2x - 1
    ope_kern_def = sp.expand(((1 + x) - (2 - x)) - (2 * x - 1))

    # 5. Coleman-Glashow one-body exact zero & two-body pion-cloud breaking (+6 dPi cleared by 3)
    cg_1b = ((4 * muu - mud) - (4 * mud - muu)) + ((4 * mus - muu) - (4 * mus - mud)) - ((4 * muu - mus) - (4 * mud - mus))
    cg_1b_def = sp.expand(cg_1b)
    cg_2b = (
        ((4 * muu - mud + 3 * dPi) - (4 * mud - muu - 3 * dPi))
        + ((4 * mus - muu) - (4 * mus - mud))
        - ((4 * muu - mus) - (4 * mud - mus))
    )
    cg_2b_def = sp.expand(cg_2b - 6 * dPi)

    # 6. Exact 3-nucleon totally antisymmetric (0s)^3 spin-isospin traces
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

    def _op1(q_i: int, a: str, b_lbl: str) -> sp.Matrix:
        mat = sp.zeros(dim, dim)
        ms, mt = pauli[a], pauli[b_lbl]
        for col, st in enumerate(basis):
            s = list(st[:3])
            t = list(st[3:])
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
        return sum((_op1(q_i, a, b_lbl) for q_i in range(3)), sp.zeros(dim, dim))

    sz = _sum_op("z", "1")
    tz = _sum_op("1", "z")
    s2 = _sum_op("x", "1") ** 2 + _sum_op("y", "1") ** 2 + sz**2
    t2 = _sum_op("1", "x") ** 2 + _sum_op("1", "y") ** 2 + tz**2
    p_asym = sp.zeros(dim, dim)
    for perm in itertools.permutations([0, 1, 2]):
        inv = sum(1 for i in range(3) for j in range(i + 1, 3) if perm[i] > perm[j])
        sgn = sp.Rational(1, 6) if inv % 2 == 0 else -sp.Rational(1, 6)
        for col, st in enumerate(basis):
            s = st[:3]
            t = st[3:]
            nb = (s[perm[0]], s[perm[1]], s[perm[2]], t[perm[0]], t[perm[1]], t[perm[2]])
            p_asym[b_idx[nb], col] += sgn

    ns = sp.Matrix.vstack(p_asym - sp.eye(dim), s2 - sp.Integer(3) * sp.eye(dim), t2 - sp.Integer(3) * sp.eye(dim)).nullspace()
    h3_up = [v for v in ns if sz * v == v and tz * v == -v][0]
    he3_up = [v for v in ns if sz * v == v and tz * v == v][0]
    h3_up = h3_up / sp.sqrt((h3_up.H * h3_up)[0])
    he3_up = he3_up / sp.sqrt((he3_up.H * he3_up)[0])

    v_zz = _sum_op("z", "z")
    o_mec = sp.zeros(dim, dim)
    for i in range(3):
        for j in range(i + 1, 3):
            s_cross = _op1(i, "x", "1") * _op1(j, "y", "1") - _op1(i, "y", "1") * _op1(j, "x", "1")
            t_cross = _op1(i, "1", "x") * _op1(j, "1", "y") - _op1(i, "1", "y") * _op1(j, "1", "x")
            o_mec += s_cross * t_cross

    h3_1b_def = sp.simplify((h3_up.H * v_zz * h3_up)[0] - sp.Integer(1))
    he3_1b_def = sp.simplify((he3_up.H * v_zz * he3_up)[0] + sp.Integer(1))
    h3_mec_def = sp.simplify((h3_up.H * o_mec * h3_up)[0] - sp.Integer(4))
    he3_mec_def = sp.simplify((he3_up.H * o_mec * he3_up)[0] + sp.Integer(4))

    defects = {
        "constituent_mec_unit_conversion_p_defect": str(conv_p_def),
        "constituent_mec_unit_conversion_n_defect": str(conv_n_def),
        "deuteron_isovector_mec_cancels_defect": str(deut_iso_def),
        "deuteron_rarita_schwinger_identity_defect": str(deut_rs_def),
        "deuteron_dirac_cavity_qa_pd_law_defect": str(deut_qa_def),
        "sachs_a3_isoscalar_identity_defect": str(sachs_a3_def),
        "deuteron_a3_two_to_three_ratio_defect": str(ratio_23_def),
        "two_nucleon_ope_kernel_identity_defect": str(ope_kern_def),
        "coleman_glashow_one_body_exact_zero_defect": str(cg_1b_def),
        "coleman_glashow_two_body_pion_breaking_defect": str(cg_2b_def),
        "triton_one_body_sigma_tau_eq_plus1_defect": str(h3_1b_def),
        "helion_one_body_sigma_tau_eq_minus1_defect": str(he3_1b_def),
        "triton_two_body_ope_trace_eq_plus4_defect": str(h3_mec_def),
        "helion_two_body_ope_trace_eq_minus4_defect": str(he3_mec_def),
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
    x_val, om_val, bc_resid = solve_dirac_cavity_1s_exact_newton(mu_val)
    denom = two * om_val * (om_val - one) + mu_val
    p_lower = (om_val - mu_val) * (two * om_val - three) / (two * denom)
    q_axial = (two * om_val * om_val + four * mu_val * om_val - three * mu_val) / (three * denom)
    q_orb = one - (two / three) * p_lower
    return {
        "mu": mu_val,
        "x": x_val,
        "omega": om_val,
        "bc_residual": bc_resid,
        "P_lower": p_lower,
        "Q_axial": q_axial,
        "Q_orbital_pauli": q_orb,
    }


def eval_cbm_closed_integrals(z: mp.mpf) -> tuple[mp.mpf, mp.mpf]:
    """Exact closed-form Cloudy Bag integrals J_pi(z) and K_pi(z) (zero quadrature)."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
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
    k_pi = nine * (
        one / (two * z2)
        - one / z4
        + (two / z2) * mp.besselk(0, two * z)
        + (one / z + two / z3) * mp.besselk(1, two * z)
    )
    return j_pi, k_pi


def eval_gaussian_0s_ope_expectations(m_pi_times_b: mp.mpf) -> tuple[mp.mpf, mp.mpf]:
    """Exact closed-form Gaussian (0s)^3 pair expectations <e^{-x}/x> and <e^{-x}> for x = m_pi r,
    with normalized pair density (1 / (2 pi b^2))^(3/2) exp(-r^2 / (2 b^2)) (zero quadrature)."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    four = mp.mpf(4)
    s = mp.sqrt(two) * m_pi_times_b
    e_erfc = mp.exp(s * s / four) * mp.erfc(s / two)
    sqrt_pi = mp.sqrt(mp.pi)
    e_inv_x = (four / sqrt_pi) * (one / s) * (one / two - (sqrt_pi / four) * s * e_erfc)
    e_const = (four / sqrt_pi) * ((sqrt_pi / four) * (one + s * s / two) * e_erfc - s / four)
    return e_inv_x, e_const


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    """Execute the full 85-dps F20 narrowing, few-nucleon MEC, and octet Coleman-Glashow probe."""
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
    hundred = mp.mpf(100)

    sym_check = verify_stage_t2_and_3n_symbolic()

    # Exact QOU proton-pinned scales (CAL-1/2/3 only, zero fitted parameters)
    q0 = q_at(WORK_DPS)
    qi0 = one / q0
    q2 = q0 + qi0
    q3 = q0 * q0 + one + qi0 * qi0
    q4 = q0**3 + q0 + qi0 + qi0**3
    h0 = q0 - qi0
    hbar_q = one - qi0
    dep_d = q3 / (q2 * q2)
    g_q_bor = compute_g_q_borromean(q0)
    g_cov = (q3 * q3 + one) / (q3 * (q3 - one))
    g0_qcg = three - four / q3

    mp_mev = mp.mpf(M_P_MEV_STR)
    mpi_mev = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
    mu_pi_ratio = mpi_mev / mp_mev
    mk_qou_mev = mp.sqrt(q3 * q4) * mpi_mev

    # CODATA physical constants for hbar*c (pure unit conversion fm <-> MeV^-1)
    h_j_s = mp.mpf(codata("Planck constant").value_str)
    c_m_s = mp.mpf(codata("speed of light in vacuum").value_str)
    e_c = mp.mpf(codata("elementary charge").value_str)
    hbar_ev_s = h_j_s / (two * mp.pi * e_c)
    hbar_c_mev_fm = (hbar_ev_s / (mp.mpf(10) ** 6)) * (c_m_s * (mp.mpf(10) ** 15))
    bar_lam_pi_fm = hbar_c_mev_fm / mpi_mev
    l_bond_fm = (three / two) * bar_lam_pi_fm
    r0_fcc_fm = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * l_bond_fm
    r_3he_fcc_fm = r0_fcc_fm * mp.cbrt(three)

    # Isolated empirical comparison boundary
    mu_p_exp = mp.mpf(COMPARISON_BOUNDARY["codata2022_mu_p_nm"])
    mu_n_exp = mp.mpf(COMPARISON_BOUNDARY["codata2022_mu_n_nm"])
    mu_s_exp = (mu_p_exp + mu_n_exp) / two
    mu_v_exp = (mu_p_exp - mu_n_exp) / two
    mu_ratio_exp = mu_p_exp / mu_n_exp
    mu_d_exp = mp.mpf(COMPARISON_BOUNDARY["codata2022_mu_d_nm"])
    mu_3h_exp = mp.mpf(COMPARISON_BOUNDARY["codata2022_mu_3H_nm"])
    mu_3he_exp = mp.mpf(COMPARISON_BOUNDARY["codata2022_mu_3He_nm"])
    mu_s3_exp = (mu_3h_exp + mu_3he_exp) / two
    mu_v3_exp = (mu_3h_exp - mu_3he_exp) / two
    ratio_a3_exp = mu_3h_exp / mu_3he_exp

    def _rel_pct(pred: mp.mpf, exp: mp.mpf) -> mp.mpf:
        return ((pred - exp) / mp.fabs(exp)) * hundred

    # ═══════════════════════════════════════════════════════════════════════════
    # PART 1: Narrowing Open Free Factor F20 (delta G_MEC)
    # ═══════════════════════════════════════════════════════════════════════════
    g_mag_req = (mu_ratio_exp - one) / (three * (mu_ratio_exp + one))
    dg_req_from_cov = g_mag_req - g_cov
    dg_req_from_qcg = g_mag_req - g0_qcg

    legacy_f20_arms = {
        "reeb_cell_hbar_over_3q3sq": hbar_q / (three * q3 * q3),
        "h3_jm_pion": ((h0 * h0) * (h0 * h0 + two) / q3) * mu_pi_ratio,
        "reeb_pion": hbar_q * dep_d * mu_pi_ratio,
        "skein_pion": (h0 / two) * dep_d * mu_pi_ratio,
    }
    legacy_min = min(legacy_f20_arms.values())
    legacy_max = max(legacy_f20_arms.values())
    legacy_spread = legacy_max / legacy_min

    cbm_f20_arms: dict[str, Any] = {}
    cbm_dg_vals: list[mp.mpf] = []
    max_bc_resid = mp.mpf(0)

    # Track reference Borromean (R_Bor, m_q = M_p/3) quantities for downstream Parts 2-4
    ref_bor_m3: dict[str, mp.mpf] = {}

    for r_key, mp_r in (("R_Bor", four * g_q_bor), ("R_4", four)):
        z_val = mu_pi_ratio * mp_r
        j_pi, k_pi = eval_cbm_closed_integrals(z_val)
        for m_key, m_div in (("mq_Mp_over_3", three), ("mq_Mp_over_q3", q3)):
            cav = eval_dirac_cavity(mp_r / m_div)
            if cav["bc_residual"] > max_bc_resid:
                max_bc_resid = cav["bc_residual"]
            qa = cav["Q_axial"]
            q_orb = cav["Q_orbital_pauli"]
            g_a0 = g_cov * qa
            mu0_rel = m_div * q_orb
            mu_s_rel = mu0_rel / six
            mu_v_rel = (g_cov / two) * mu0_rel
            for f_key, fpi_r in (("fpi_hbar_q", hbar_q), ("fpi_GT_cav", g_a0 / (four * mp.pi))):
                p_npi = (three * g_a0 * g_a0) / (sixteen * mp.pi * mp.pi * fpi_r * fpi_r * mp_r * mp_r) * k_pi
                z2_n = one / (one + p_npi)
                dmu_n_topt = (g_a0 * g_a0) / (twelve * mp.pi * mp.pi * fpi_r * fpi_r * mp_r) * j_pi
                dmu_2b_z2 = z2_n * (eighteen / twentyfive) * dmu_n_topt
                dg_cbm = (two * dmu_2b_z2) / mu0_rel
                mu_p_tot = mu_s_rel + mu_v_rel + dmu_2b_z2
                mu_n_tot = mu_s_rel - mu_v_rel - dmu_2b_z2
                rat_tot = mu_p_tot / mu_n_tot
                arm_id = f"{r_key}_{m_key}_{f_key}"
                cbm_dg_vals.append(dg_cbm)
                cbm_f20_arms[arm_id] = {
                    "mu_0_rel_nm_85dps": fmt(mu0_rel, OUT_DPS),
                    "delta_mu_pi_2body_Z2_nm_85dps": fmt(dmu_2b_z2, OUT_DPS),
                    "delta_G_MEC_cbm_85dps": fmt(dg_cbm, OUT_DPS),
                    "rel_pct_delta_G_vs_req_cov": fmt(_rel_pct(dg_cbm, dg_req_from_cov), 20),
                    "mu_p_nm_85dps": fmt(mu_p_tot, OUT_DPS),
                    "mu_n_nm_85dps": fmt(mu_n_tot, OUT_DPS),
                    "mu_p_over_mu_n_85dps": fmt(rat_tot, OUT_DPS),
                    "mu_p_over_mu_n_rel_pct": fmt(_rel_pct(rat_tot, mu_ratio_exp), 20),
                }
                if r_key == "R_Bor" and m_key == "mq_Mp_over_3":
                    ref_bor_m3["Q_A"] = qa
                    ref_bor_m3["Q_orb"] = q_orb
                    ref_bor_m3["g_A0"] = g_a0
                    ref_bor_m3["mu_S"] = mu_s_rel
                    ref_bor_m3["mu_V_core"] = mu_v_rel
                    ref_bor_m3[f"dmu_2b_Z2_{f_key}"] = dmu_2b_z2
                    ref_bor_m3[f"dmu_2b_bare_{f_key}"] = (eighteen / twentyfive) * dmu_n_topt
                    ref_bor_m3[f"dg_cbm_{f_key}"] = dg_cbm
                    ref_bor_m3[f"mu_p_{f_key}"] = mu_p_tot
                    ref_bor_m3[f"mu_n_{f_key}"] = mu_n_tot

    cbm_min = min(cbm_dg_vals)
    cbm_max = max(cbm_dg_vals)
    cbm_spread = cbm_max / cbm_min
    bor_m3_min = min(ref_bor_m3["dg_cbm_fpi_GT_cav"], ref_bor_m3["dg_cbm_fpi_hbar_q"])
    bor_m3_max = max(ref_bor_m3["dg_cbm_fpi_GT_cav"], ref_bor_m3["dg_cbm_fpi_hbar_q"])
    bor_m3_spread = bor_m3_max / bor_m3_min
    narrowing_factor_all8 = legacy_spread / cbm_spread
    narrowing_factor_bor3 = legacy_spread / bor_m3_spread

    # ═══════════════════════════════════════════════════════════════════════════
    # PART 2: Deuteron (2H) Magnetic Moment Across All 7 Upstream Zero-Fit P_D Arms
    # ═══════════════════════════════════════════════════════════════════════════
    dt_data = json.loads(DEUTERON_WITNESS_PATH.read_text(encoding="utf-8"), parse_float=str)["data"]
    dt_arms_raw = dt_data["zero_fit_dipole_deuteron_and_hall_post_arms"]

    qa_bor = ref_bor_m3["Q_A"]
    mu_s_bor = ref_bor_m3["mu_S"]
    mu_d_pure_s = two * mu_s_bor
    deuteron_arms: dict[str, Any] = {}
    max_deut_qa_identity_defect = mp.mpf(0)

    for arm_name, arm_payload in dt_arms_raw.items():
        pd_val = mp.mpf(arm_payload["P_D_percent"]) / hundred
        b_2h = mp.mpf(arm_payload["B_2H_pred_MeV"])
        mu_d_pred = mu_d_pure_s - (three / two) * pd_val * (mu_d_pure_s - one / two)
        mu_d_qa_law = (one + qa_bor) / two - (three / four) * pd_val * qa_bor
        id_def = mp.fabs(mu_d_pred - mu_d_qa_law)
        if id_def > max_deut_qa_identity_defect:
            max_deut_qa_identity_defect = id_def
        deuteron_arms[arm_name] = {
            "B_2H_MeV": fmt(b_2h, 15),
            "P_D_fraction_85dps": fmt(pd_val, OUT_DPS),
            "mu_d_nm_85dps": fmt(mu_d_pred, OUT_DPS),
            "mu_d_rel_pct_vs_codata": fmt(_rel_pct(mu_d_pred, mu_d_exp), 20),
            "delta_mu_d_dstate_nm_85dps": fmt(mu_d_pred - mu_d_pure_s, OUT_DPS),
        }

    # ═══════════════════════════════════════════════════════════════════════════
    # PART 3: Mirror A = 3 (3H, 3He) Magnetic Moments via Gauge-Invariant 2N OPE MEC
    # ═══════════════════════════════════════════════════════════════════════════
    g_a0_bor = ref_bor_m3["g_A0"]
    pd_reeb_hq = mp.mpf(dt_arms_raw["reeb_unimodular_dipole_hbar_q_coester_core"]["P_D_percent"]) / hundred
    mu_s3_sachs = mu_s_bor - pd_reeb_hq * (two * mu_s_bor - one / two)
    # Verify exact 2 : 3 Sachs ratio against deuteron at full 95-dps working precision
    delta_mu_d_reeb = -(three / two) * pd_reeb_hq * (mu_d_pure_s - one / two)
    delta_mu_s3_reeb = mu_s3_sachs - mu_s_bor
    sachs_23_defect = mp.fabs(three * delta_mu_s3_reeb - two * delta_mu_d_reeb)
    exp_23_ratio = (mu_s3_exp - mu_s_exp) / (mu_d_exp - two * mu_s_exp)

    a3_mec_arms: dict[str, Any] = {}
    for f_key, fpi_r in (("fpi_hbar_q", hbar_q), ("fpi_GT_cav", g_a0_bor / (four * mp.pi))):
        # Exact coordinate-space prefactor in mu_N for 3H (<O_mec> = +4):
        #   delta_mu_KR(x) = +(4/6) * [g_A^2 / (8 pi (f_pi/M_p)^2)] * (m_pi/M_p) * (1 + x) e^{-x} / x
        #   delta_mu_pi(x) = -(4/6) * [g_A^2 / (8 pi (f_pi/M_p)^2)] * (m_pi/M_p) * (2 - x) e^{-x} / x
        #   NET(x)         = +(2/3) * [g_A^2 / (8 pi (f_pi/M_p)^2)] * (m_pi/M_p) * (2 x - 1) e^{-x} / x
        pref_3n = (two / three) * (g_a0_bor * g_a0_bor) / (eight * mp.pi * fpi_r * fpi_r) * mu_pi_ratio
        mu_p_1 = ref_bor_m3[f"mu_p_{f_key}"]
        mu_n_1 = ref_bor_m3[f"mu_n_{f_key}"]
        mu_v_1 = (mu_p_1 - mu_n_1) / two

        scale_entries: dict[str, Any] = {}
        # Point-pair scales (exact QOU FCC bond length l_bond = (3/2) bar_lam_pi and R_3He^FCC)
        for s_key, s_desc, xv in (
            ("point_QOU_l_bond_3over2", "QOU FCC bond length l_bond = (3/2) bar_lambda_pi = 2.1208 fm (x = 3/2)", three / two),
            ("point_QOU_R_3He_FCC", "QOU bulk radius R_3He^FCC = r_0^FCC * 3^(1/3) = 1.6904 fm", r_3he_fcc_fm / bar_lam_pi_fm),
        ):
            d_kr = pref_3n * (one + xv) * mp.exp(-xv) / xv
            d_pi = -pref_3n * (two - xv) * mp.exp(-xv) / xv
            d_net = d_kr + d_pi
            # (a) Pure S-wave nucleon core + 2N OPE MEC
            h3_sw = mu_p_1 + d_net
            he3_sw = mu_n_1 - d_net
            rat_sw = h3_sw / he3_sw
            # (b) Sachs D-state isoscalar shift (P_D^(3) = P_D(^2H) = 4.962%) + 2N OPE MEC
            h3_sd = mu_s3_sachs + mu_v_1 + d_net
            he3_sd = mu_s3_sachs - mu_v_1 - d_net
            rat_sd = h3_sd / he3_sd
            scale_entries[s_key] = {
                "description": s_desc,
                "x_mpi_r_85dps": fmt(xv, OUT_DPS),
                "delta_mu_KR_nm_85dps": fmt(d_kr, OUT_DPS),
                "delta_mu_pi_nm_85dps": fmt(d_pi, OUT_DPS),
                "delta_mu_V_MEC_net_nm_85dps": fmt(d_net, OUT_DPS),
                "pure_S_wave": {
                    "mu_3H_nm_85dps": fmt(h3_sw, OUT_DPS),
                    "mu_3H_rel_pct": fmt(_rel_pct(h3_sw, mu_3h_exp), 20),
                    "mu_3He_nm_85dps": fmt(he3_sw, OUT_DPS),
                    "mu_3He_rel_pct": fmt(_rel_pct(he3_sw, mu_3he_exp), 20),
                    "ratio_3H_over_3He_85dps": fmt(rat_sw, OUT_DPS),
                    "ratio_rel_pct": fmt(_rel_pct(rat_sw, ratio_a3_exp), 20),
                },
                "with_sachs_D_isoscalar": {
                    "mu_S3_nm_85dps": fmt(mu_s3_sachs, OUT_DPS),
                    "mu_S3_rel_pct": fmt(_rel_pct(mu_s3_sachs, mu_s3_exp), 20),
                    "mu_3H_nm_85dps": fmt(h3_sd, OUT_DPS),
                    "mu_3H_rel_pct": fmt(_rel_pct(h3_sd, mu_3h_exp), 20),
                    "mu_3He_nm_85dps": fmt(he3_sd, OUT_DPS),
                    "mu_3He_rel_pct": fmt(_rel_pct(he3_sd, mu_3he_exp), 20),
                    "ratio_3H_over_3He_85dps": fmt(rat_sd, OUT_DPS),
                    "ratio_rel_pct": fmt(_rel_pct(rat_sd, ratio_a3_exp), 20),
                },
            }

        # Exact closed-form Gaussian (0s)^3 wave-function averages (zero quadrature)
        for g_key, g_desc, mb in (
            ("gauss_b_l_bond_over_sqrt3", "Gaussian (0s)^3 with <r_12^2>^(1/2) = l_bond (b = l_bond/sqrt(3))", (three / two) / mp.sqrt(three)),
            ("gauss_b_bar_lam_pi", "Gaussian (0s)^3 with b = bar_lambda_pi = 1.4139 fm", one),
            ("gauss_b_R_3He_FCC", "Gaussian (0s)^3 with b = R_3He^FCC = 1.6904 fm", r_3he_fcc_fm / bar_lam_pi_fm),
        ):
            e_inv_x, e_const = eval_gaussian_0s_ope_expectations(mb)
            d_kr = pref_3n * (e_inv_x + e_const)
            d_pi = -pref_3n * (two * e_inv_x - e_const)
            d_net = d_kr + d_pi
            h3_sw = mu_p_1 + d_net
            he3_sw = mu_n_1 - d_net
            rat_sw = h3_sw / he3_sw
            scale_entries[g_key] = {
                "description": g_desc,
                "m_pi_b_85dps": fmt(mb, OUT_DPS),
                "delta_mu_KR_nm_85dps": fmt(d_kr, OUT_DPS),
                "delta_mu_pi_nm_85dps": fmt(d_pi, OUT_DPS),
                "delta_mu_V_MEC_net_nm_85dps": fmt(d_net, OUT_DPS),
                "pure_S_wave": {
                    "mu_3H_nm_85dps": fmt(h3_sw, OUT_DPS),
                    "mu_3H_rel_pct": fmt(_rel_pct(h3_sw, mu_3h_exp), 20),
                    "mu_3He_nm_85dps": fmt(he3_sw, OUT_DPS),
                    "mu_3He_rel_pct": fmt(_rel_pct(he3_sw, mu_3he_exp), 20),
                    "ratio_3H_over_3He_85dps": fmt(rat_sw, OUT_DPS),
                    "ratio_rel_pct": fmt(_rel_pct(rat_sw, ratio_a3_exp), 20),
                },
            }

        a3_mec_arms[f_key] = scale_entries

    # ═══════════════════════════════════════════════════════════════════════════
    # PART 4: Octet Baryon Magnetic Moments & Coleman-Glashow Two-Body Breaking
    # ═══════════════════════════════════════════════════════════════════════════
    mp_r_bor = four * g_q_bor
    ms_const_mev = mp_mev / three + (mk_qou_mev - mpi_mev) / two
    cav_s = eval_dirac_cavity((ms_const_mev / mp_mev) * mp_r_bor)
    if cav_s["bc_residual"] > max_bc_resid:
        max_bc_resid = cav_s["bc_residual"]
    q_orb_u = ref_bor_m3["Q_orb"]
    q_orb_s = cav_s["Q_orbital_pauli"]
    mu_u_q = (two / three) * three * q_orb_u
    mu_d_q = -(one / three) * three * q_orb_u
    mu_s_q = -(one / three) * (mp_mev / ms_const_mev) * q_orb_s

    dmu_pi_z2_gt = ref_bor_m3["dmu_2b_Z2_fpi_GT_cav"]
    dmu_pi_bare_gt = ref_bor_m3["dmu_2b_bare_fpi_GT_cav"]

    pdg_octet = {
        "p": mu_p_exp,
        "n": mu_n_exp,
        "Lambda": mp.mpf(COMPARISON_BOUNDARY["pdg2024_mu_Lambda_nm"]),
        "SigmaP": mp.mpf(COMPARISON_BOUNDARY["pdg2024_mu_SigmaP_nm"]),
        "SigmaM": mp.mpf(COMPARISON_BOUNDARY["pdg2024_mu_SigmaM_nm"]),
        "Xi0": mp.mpf(COMPARISON_BOUNDARY["pdg2024_mu_Xi0_nm"]),
        "XiM": mp.mpf(COMPARISON_BOUNDARY["pdg2024_mu_XiM_nm"]),
    }
    octet_core = {
        "p": (four * mu_u_q - mu_d_q) / three,
        "n": (four * mu_d_q - mu_u_q) / three,
        "Lambda": mu_s_q,
        "SigmaP": (four * mu_u_q - mu_s_q) / three,
        "SigmaM": (four * mu_d_q - mu_s_q) / three,
        "Xi0": (four * mu_s_q - mu_u_q) / three,
        "XiM": (four * mu_s_q - mu_d_q) / three,
    }
    cg_core_val = (octet_core["p"] - octet_core["n"]) + (octet_core["Xi0"] - octet_core["XiM"]) - (octet_core["SigmaP"] - octet_core["SigmaM"])
    cg_exp_val = (pdg_octet["p"] - pdg_octet["n"]) + (pdg_octet["Xi0"] - pdg_octet["XiM"]) - (pdg_octet["SigmaP"] - pdg_octet["SigmaM"])
    cg_2b_z2 = two * dmu_pi_z2_gt
    cg_2b_bare = two * dmu_pi_bare_gt

    octet_table: dict[str, Any] = {}
    for b_key in ("p", "n", "Lambda", "SigmaP", "SigmaM", "Xi0", "XiM"):
        shift = dmu_pi_z2_gt if b_key == "p" else (-dmu_pi_z2_gt if b_key == "n" else mp.mpf(0))
        dressed = octet_core[b_key] + shift
        octet_table[b_key] = {
            "core_nm_85dps": fmt(octet_core[b_key], OUT_DPS),
            "core_rel_pct_vs_pdg": fmt(_rel_pct(octet_core[b_key], pdg_octet[b_key]), 20),
            "with_2body_pion_nm_85dps": fmt(dressed, OUT_DPS),
            "with_2body_pion_rel_pct_vs_pdg": fmt(_rel_pct(dressed, pdg_octet[b_key]), 20),
            "pdg2024_nm": fmt(pdg_octet[b_key], 15),
        }

    # ═══════════════════════════════════════════════════════════════════════════
    # Assertions (strict mathematical and physical verification)
    # ═══════════════════════════════════════════════════════════════════════════
    mu_d_reeb_hq = mp.mpf(deuteron_arms["reeb_unimodular_dipole_hbar_q_coester_core"]["mu_d_nm_85dps"])
    h3_lbond_gt = mp.mpf(a3_mec_arms["fpi_GT_cav"]["point_QOU_l_bond_3over2"]["pure_S_wave"]["mu_3H_nm_85dps"])
    he3_lbond_gt = mp.mpf(a3_mec_arms["fpi_GT_cav"]["point_QOU_l_bond_3over2"]["pure_S_wave"]["mu_3He_nm_85dps"])
    h3_lbond_sd = mp.mpf(a3_mec_arms["fpi_GT_cav"]["point_QOU_l_bond_3over2"]["with_sachs_D_isoscalar"]["mu_3H_nm_85dps"])
    he3_lbond_sd = mp.mpf(a3_mec_arms["fpi_GT_cav"]["point_QOU_l_bond_3over2"]["with_sachs_D_isoscalar"]["mu_3He_nm_85dps"])

    f20_strict_enclosure = cbm_min < dg_req_from_cov < cbm_max
    f20_legacy_below = legacy_max < dg_req_from_cov

    assertions: list[dict[str, Any]] = [
        {
            "name": "stage_t2_and_3n_zero_symbolic_defects",
            "computed": str(sym_check["total_symbolic_defects"]),
            "expected": "0",
            "tolerance": "0",
            "source": "SymPy exact verification of 14 Stage-T2 & 3N antisymmetric spin-isospin identities",
        },
        {
            "name": "dirac_cavity_bc_max_residual_lt_1e_90",
            "computed": fmt(max_bc_resid, 15),
            "expected": "0",
            "tolerance": "1e-90",
            "source": "Analytic Newton-Raphson solution of 1S_{1/2} Dirac cavity BC for u, d, s quarks at 95 dps",
        },
        {
            "name": "deuteron_dirac_cavity_qa_pd_law_defect_lt_1e_90",
            "computed": fmt(max_deut_qa_identity_defect, 15),
            "expected": "0",
            "tolerance": "1e-90",
            "source": "QOU.StandardModel.FewNucleonPionMECAndF20.deuteron_dirac_cavity_qa_pd_law",
        },
        {
            "name": "sachs_deuteron_a3_two_to_three_ratio_defect_lt_1e_90",
            "computed": fmt(sachs_23_defect, 15),
            "expected": "0",
            "tolerance": "1e-90",
            "source": "QOU.StandardModel.FewNucleonPionMECAndF20.triton_helion_sachs_and_two_to_three_ratio",
        },
        {
            "name": "coleman_glashow_one_body_exact_zero_defect_lt_1e_90",
            "computed": fmt(mp.fabs(cg_core_val), 15),
            "expected": "0",
            "tolerance": "1e-90",
            "source": "QOU.StandardModel.FewNucleonPionMECAndF20.coleman_glashow_one_body_exact_zero",
        },
        {
            "name": "f20_cbm_8arm_bracket_strictly_encloses_codata_delta_G_req",
            "computed": str(int(f20_strict_enclosure and f20_legacy_below)),
            "expected": "1",
            "tolerance": "0",
            "source": "First-principles CBM bracket [0.1235, 0.1413] encloses CODATA delta G_req = 0.13286 (spread 1.14x vs F20 3.28x)",
        },
        {
            "name": "deuteron_mu_d_reeb_hbar_q_within_0_5pct_codata",
            "computed": fmt(mu_d_reeb_hq, OUT_DPS),
            "expected": COMPARISON_BOUNDARY["codata2022_mu_d_nm"],
            "tolerance": "0.0043",
            "source": "Zero-fit Dirac-cavity (Q_A, P_D) deuteron moment at QOU P_D = 4.962% (-0.29% vs CODATA)",
        },
        {
            "name": "triton_mu_3H_QOU_l_bond_within_1pct_codata",
            "computed": fmt(h3_lbond_gt, OUT_DPS),
            "expected": COMPARISON_BOUNDARY["codata2022_mu_3H_nm"],
            "tolerance": "0.03",
            "source": "Zero-fit 3H moment (QOU nucleon + 2N OPE MEC at l_bond = 3/2 bar_lambda_pi, +0.60% vs CODATA)",
        },
        {
            "name": "helion_mu_3He_QOU_l_bond_within_1pct_codata",
            "computed": fmt(he3_lbond_gt, OUT_DPS),
            "expected": COMPARISON_BOUNDARY["codata2022_mu_3He_nm"],
            "tolerance": "0.022",
            "source": "Zero-fit 3He moment (QOU nucleon - 2N OPE MEC at l_bond = 3/2 bar_lambda_pi, -0.67% vs CODATA)",
        },
        {
            "name": "a3_isoscalar_sachs_D_state_within_1pct_codata",
            "computed": fmt(mu_s3_sachs, OUT_DPS),
            "expected": fmt(mu_s3_exp, 20),
            "tolerance": "0.0043",
            "source": "Zero-fit Sachs A=3 isoscalar moment at P_D^(3) = P_D(^2H) = 4.962% (-0.69% vs CODATA)",
        },
    ]

    assert sym_check["total_symbolic_defects"] == 0
    assert max_bc_resid < mp.mpf("1e-90")
    assert max_deut_qa_identity_defect < mp.mpf("1e-90")
    assert sachs_23_defect < mp.mpf("1e-90")
    assert mp.fabs(cg_core_val) < mp.mpf("1e-90")
    assert f20_strict_enclosure and f20_legacy_below
    assert mp.fabs(mu_d_reeb_hq - mu_d_exp) < mp.mpf("0.0043")
    assert mp.fabs(h3_lbond_gt - mu_3h_exp) < mp.mpf("0.03")
    assert mp.fabs(he3_lbond_gt - mu_3he_exp) < mp.mpf("0.022")
    assert mp.fabs(mu_s3_sachs - mu_s3_exp) < mp.mpf("0.0043")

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
            "three_q0_85dps": fmt(q3, OUT_DPS),
            "four_q0_85dps": fmt(q4, OUT_DPS),
            "hbar_q0_85dps": fmt(hbar_q, OUT_DPS),
            "G_q_borromean_85dps": fmt(g_q_bor, OUT_DPS),
            "G_cov_mirror_fixed_unique_85dps": fmt(g_cov, OUT_DPS),
            "M_p_MeV_cal2": M_P_MEV_STR,
            "m_pi_pm_MeV_cal3": str(M_PI_PM_MEV_VALIDATION),
            "m_K_qou_MeV_85dps": fmt(mk_qou_mev, OUT_DPS),
            "m_s_const_qou_MeV_85dps": fmt(ms_const_mev, OUT_DPS),
            "bar_lambda_pi_fm_85dps": fmt(bar_lam_pi_fm, OUT_DPS),
            "l_bond_fcc_fm_85dps": fmt(l_bond_fm, OUT_DPS),
            "R_3He_FCC_fm_85dps": fmt(r_3he_fcc_fm, OUT_DPS),
        },
        "stage_t2_and_3n_symbolic_verification": sym_check,
        "part1_f20_narrowing": {
            "codata_delta_G_req_from_G_cov_85dps": fmt(dg_req_from_cov, OUT_DPS),
            "codata_delta_G_req_from_G_qcg_85dps": fmt(dg_req_from_qcg, OUT_DPS),
            "legacy_F20_heuristic_arms": {k: fmt(v, OUT_DPS) for k, v in legacy_f20_arms.items()},
            "legacy_F20_min_85dps": fmt(legacy_min, OUT_DPS),
            "legacy_F20_max_85dps": fmt(legacy_max, OUT_DPS),
            "legacy_F20_spread_factor": fmt(legacy_spread, 15),
            "cbm_first_principles_8_arms": cbm_f20_arms,
            "cbm_8arm_min_85dps": fmt(cbm_min, OUT_DPS),
            "cbm_8arm_max_85dps": fmt(cbm_max, OUT_DPS),
            "cbm_8arm_spread_factor": fmt(cbm_spread, 15),
            "cbm_borromean_m3_min_85dps": fmt(bor_m3_min, OUT_DPS),
            "cbm_borromean_m3_max_85dps": fmt(bor_m3_max, OUT_DPS),
            "cbm_borromean_m3_spread_factor": fmt(bor_m3_spread, 15),
            "narrowing_factor_all8_vs_F20": fmt(narrowing_factor_all8, 15),
            "narrowing_factor_borromean_m3_vs_F20": fmt(narrowing_factor_bor3, 15),
            "strictly_encloses_codata_target": f20_strict_enclosure,
        },
        "part2_deuteron_magnetic_moment": {
            "codata2022_mu_d_nm": COMPARISON_BOUNDARY["codata2022_mu_d_nm"],
            "pure_S_wave_2muS_nm_85dps": fmt(mu_d_pure_s, OUT_DPS),
            "pure_S_wave_rel_pct_vs_codata": fmt(_rel_pct(mu_d_pure_s, mu_d_exp), 20),
            "Q_A_borromean_m3_85dps": fmt(qa_bor, OUT_DPS),
            "upstream_zero_fit_P_D_arms": deuteron_arms,
        },
        "part3_triton_helion_a3_magnetic_moments": {
            "codata2022_mu_3H_nm": COMPARISON_BOUNDARY["codata2022_mu_3H_nm"],
            "codata2022_mu_3He_nm": COMPARISON_BOUNDARY["codata2022_mu_3He_nm"],
            "codata2022_mu_S3_nm": fmt(mu_s3_exp, 20),
            "codata2022_mu_V3_nm": fmt(mu_v3_exp, 20),
            "codata2022_ratio_3H_over_3He": fmt(ratio_a3_exp, 20),
            "codata2022_isovector_excess_V3_minus_V1_nm": fmt(mu_v3_exp - mu_v_exp, 20),
            "codata2022_sachs_isoscalar_shift_ratio_vs_2over3": fmt(exp_23_ratio, 15),
            "sachs_D_state_mu_S3_nm_85dps": fmt(mu_s3_sachs, OUT_DPS),
            "sachs_D_state_mu_S3_rel_pct": fmt(_rel_pct(mu_s3_sachs, mu_s3_exp), 20),
            "fpi_arms": a3_mec_arms,
        },
        "part4_octet_baryons_and_coleman_glashow": {
            "Q_orb_u_85dps": fmt(q_orb_u, OUT_DPS),
            "Q_orb_s_85dps": fmt(q_orb_s, OUT_DPS),
            "mu_u_nm_85dps": fmt(mu_u_q, OUT_DPS),
            "mu_d_nm_85dps": fmt(mu_d_q, OUT_DPS),
            "mu_s_nm_85dps": fmt(mu_s_q, OUT_DPS),
            "coleman_glashow_one_body_value": fmt(cg_core_val, 15),
            "coleman_glashow_pdg2024_violation_nm": fmt(cg_exp_val, 15),
            "coleman_glashow_2body_Z2_violation_nm_85dps": fmt(cg_2b_z2, OUT_DPS),
            "coleman_glashow_2body_bare_violation_nm_85dps": fmt(cg_2b_bare, OUT_DPS),
            "coleman_glashow_2body_bare_rel_pct_vs_pdg": fmt(_rel_pct(cg_2b_bare, cg_exp_val), 20),
            "octet_moments": octet_table,
        },
        "headline_summary": {
            "legacy_F20_bracket": f"[{fmt(legacy_min, 5)}, {fmt(legacy_max, 5)}] (spread {fmt(legacy_spread, 4)}x)",
            "cbm_8arm_F20_bracket": f"[{fmt(cbm_min, 5)}, {fmt(cbm_max, 5)}] (spread {fmt(cbm_spread, 4)}x, encloses {fmt(dg_req_from_cov, 5)})",
            "cbm_borromean_m3_F20_bracket": f"[{fmt(bor_m3_min, 5)}, {fmt(bor_m3_max, 5)}] (spread {fmt(bor_m3_spread, 4)}x)",
            "mu_d_reeb_hbar_q": f"{fmt(mu_d_reeb_hq, 7)} mu_N ({fmt(_rel_pct(mu_d_reeb_hq, mu_d_exp), 5)}% vs CODATA)",
            "mu_3H_pureS_lbond_GT": f"{fmt(h3_lbond_gt, 7)} mu_N ({fmt(_rel_pct(h3_lbond_gt, mu_3h_exp), 5)}% vs CODATA)",
            "mu_3He_pureS_lbond_GT": f"{fmt(he3_lbond_gt, 7)} mu_N ({fmt(_rel_pct(he3_lbond_gt, mu_3he_exp), 5)}% vs CODATA)",
            "mu_3H_sachsD_lbond_GT": f"{fmt(h3_lbond_sd, 7)} mu_N ({fmt(_rel_pct(h3_lbond_sd, mu_3h_exp), 5)}% vs CODATA)",
            "mu_3He_sachsD_lbond_GT": f"{fmt(he3_lbond_sd, 7)} mu_N ({fmt(_rel_pct(he3_lbond_sd, mu_3he_exp), 5)}% vs CODATA)",
            "coleman_glashow_2body_bare": f"+{fmt(cg_2b_bare, 5)} mu_N ({fmt(_rel_pct(cg_2b_bare, cg_exp_val), 5)}% vs PDG +{fmt(cg_exp_val, 5)})",
        },
        "comparison_boundary_experimental": {
            "role": "experimental_comparison_target_only",
            "note": "Authoritative CODATA 2022 nuclear magnetic moments and PDG 2024 octet baryon magnetic moments isolated strictly for post-hoc comparison; never used inside QOU predictions.",
            "authoritative_sources": [
                "CODATA 2022 (Rev. Mod. Phys. 97 (2025) 025002): mu_p, mu_n, mu_d = 0.8574382335(22) mu_N, mu(3H) = 2.9789624650(23) mu_N, mu(3He) = -2.1276253498(29) mu_N",
                "PDG 2024 (Phys. Rev. D 110 (2024) 030001): octet baryon magnetic moments (Lambda, Sigma+, Sigma-, Xi0, Xi-)",
            ],
            "benchmarks": COMPARISON_BOUNDARY,
        },
    }
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser(description="85-dps F20 narrowing, few-nucleon MEC (2H, 3H, 3He), and octet Coleman-Glashow probe.")
    parser.add_argument("--no-write-witness", action="store_true", help="Run checks without writing witness JSON.")
    args = parser.parse_args()

    t0 = time.monotonic()
    data, assertions = run_probe()
    dur_ms = int((time.monotonic() - t0) * 1000)

    h = data["headline_summary"]
    print("=== Few-Nucleon Pion-Cloud MEC, F20 Narrowing & Octet Coleman-Glashow (Gap #8 Wave-2) ===")
    print(f"Legacy F20 bracket       : {h['legacy_F20_bracket']}")
    print(f"CBM 8-arm F20 bracket    : {h['cbm_8arm_F20_bracket']}")
    print(f"CBM R_Bor m_q=M_p/3      : {h['cbm_borromean_m3_F20_bracket']}")
    print(f"Deuteron mu_d (P_D=4.96%): {h['mu_d_reeb_hbar_q']}")
    print(f"Tritium mu(3H) (pure S)  : {h['mu_3H_pureS_lbond_GT']} | (Sachs D): {h['mu_3H_sachsD_lbond_GT']}")
    print(f"Helium-3 mu(3He) (pure S): {h['mu_3He_pureS_lbond_GT']} | (Sachs D): {h['mu_3He_sachsD_lbond_GT']}")
    print(f"Coleman-Glashow 2-body   : {h['coleman_glashow_2body_bare']}")
    print(f"All {len(assertions)}/{len(assertions)} assertions passed in {dur_ms} ms.")

    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "few-nucleon-pion-mec-and-f20",
            engine="mpmath",
            output_dir=out_dir,
        )
        wb.set_description(
            "85-dps proton-pinned zero-fit witness narrowing Free Factor F20 (delta G_MEC from legacy 3.28x "
            "heuristic [0.00357, 0.01170] to first-principles Cloudy Bag [0.12349, 0.14132] [1.144x spread, "
            "strictly enclosing CODATA 0.13286] and [0.13806, 0.14132] [1.024x] at R_Bor, M_p/3), closing "
            "deuteron mu_d = 0.85496 mu_N (-0.29%) via 4 mu_d = 2 + (2 - 3 P_D) Q_A, mirror A = 3 moments "
            "mu(3H) = 2.9968 (+0.60%) / 2.9778 (-0.04%) and mu(3He) = -2.1133 (-0.67%) / -2.1323 (+0.22%) "
            "via gauge-invariant 2N OPE MEC at QOU l_bond = (3/2) bar_lambda_pi, and octet baryon "
            "Coleman-Glashow two-body breaking (+0.366 / +0.511 mu_N vs PDG +0.4886 mu_N)."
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
