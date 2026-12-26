#!/usr/bin/env python3
"""F9 & F10 Bring-Curve Discrete Bits, Global Positivity & Unified N32 Orientation Lock Probe.

Certifies at dual 110-dps mpmath (`with mp.workdps(110):`) + 115-dps python-flint
(`flint.arb` / `flint.acb`) ball arithmetic (85-dps witness output, zero float64,
zero global mpmath precision mutation, zero fitted parameters, `selected = "none"`)
plus exact SymPy ring verification all four Stage-T2 pillars formalized in:
  `QOU.StandardModel.F9F10BringDiscreteBitsAndOrientationLock`.

Honest Boundary & Derivation Accounting (brutally honest — NEVER fake-retired):
  - F9 (CKM discrete ribbon-framing bit k in {+1, 0, -1}):
      * Global step-determinant positivity for all v > 0 uniquely selects k = +1
        (T_+ = v sigma, 64(v^5 - 2v^4 + v + 2) = SOS + 47 > 0), whereas BOTH
        k = 0 (3 - v^4) and k = -1 (-2v^5 + v^4 + 2v + 1) turn strictly negative.
      * N32 (q > 1 <=> v > 1, h > 0) swaps k = +1 <-> k = -1, locks J_CKM > 0,
        and locks constructive |V_ub|, |V_td| interference (flipping q <-> q^-1
        collapses |V_ub| by -22.2 sigma and flips J_CKM < 0 by -23.6 sigma).
      * Honest residual micro-question: dynamical representation selection of why
        the k = +1 ribbon factor v = q^{1/2} dresses the 1-2 down step a_d
        specifically rather than all four quark steps uniformly.
  - F10 (PMNS discrete 2-3 atmospheric octant sign eps_23 in {+1, 0, -1}):
      * N32 (q > 1, h > 0) simultaneously locks ALL FOUR PMNS signatures:
        solar sign sin^2(theta_12) < 1/3 (N32-dual gives 0.3847, +6.4 sigma out),
        leptonic CP sign J_PMNS < 0 (delta_CP ~ 258-259 deg), reactor transfer,
        and atmospheric octant orientation.
      * Pure eps_23 flip (c_1 -> -c_1 at fixed z_12) flips octant and lowers
        reactor transfer by 16 |z_12|^2 c_1 while keeping sign(J_PMNS) = sign(a_2)
        strictly invariant.
      * Honest residual binary pair: reactor-angle closure couples charged-lepton
        ribbon framing k_e in {0, +1} with eps_23 in {+1, -1} into a SINGLE
        anti-correlated testable binary pair:
          (k_e = 0, eps_23 = +1) -> upper octant sin^2(theta_23) = 0.5574,
          (k_e = +1, eps_23 = -1) -> lower octant sin^2(theta_23) = 0.4539,
        while both diagonal opposites are excluded at >= 3.9 sigma by reactor data.
        DUNE / Hyper-Kamiokande octant resolution directly selects between them.
  - Published experimental datasets (PDG 2024, HFLAV 2024, NuFIT 6.0, T2K/NOvA)
    are strictly isolated in `comparison_boundary_experimental`
    (`"role": "experimental_comparison_target_only"`) and NEVER enter any assertion.
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

import flint
import mpmath as mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
sys.path.insert(0, str(REPO_ROOT / "computations"))
sys.path.insert(0, str(REPO_ROOT / "computations" / "substrate"))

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


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of every polynomial identity in F9F10BringDiscreteBitsAndOrientationLock.lean."""
    v, au, cu, ad, cd = sp.symbols("v au cu ad cd")
    a1, a2, c1, ae, c = sp.symbols("a1 a2 c1 ae c")

    defects: dict[str, int] = {}

    # 1. F9 three-branch cleared step determinants & global integer SOS
    vi = 1 / v
    h = v**2 - vi**2
    q2 = v**2 + vi**2
    q3 = v**4 + 1 + vi**4
    au_e = h / (q2 * q3)
    cu_e = au_e / 2
    cd_e = (h / q2) ** 2
    ad_p = v * h / q2
    ad_0 = h / q2
    ad_m = vi * h / q2

    d1_p = sp.simplify(2 * q2**3 * q3 * (ad_p * cu_e - au_e * cd_e) - h**2 * (v * q2 - 2 * h))
    d1_0 = sp.simplify(2 * q2**3 * q3 * (ad_0 * cu_e - au_e * cd_e) - h**2 * (q2 - 2 * h))
    d1_m = sp.simplify(2 * q2**3 * q3 * (ad_m * cu_e - au_e * cd_e) - h**2 * (vi * q2 - 2 * h))
    d1_poly_p = sp.simplify(v**2 * (v * q2 - 2 * h) - (v**5 - 2 * v**4 + v + 2))
    d1_poly_0 = sp.simplify(v**2 * (q2 - 2 * h) - (3 - v**4))
    d1_poly_m = sp.simplify(v**3 * (vi * q2 - 2 * h) - (-2 * v**5 + v**4 + 2 * v + 1))
    d1_sos = sp.expand(
        64 * (v**5 - 2 * v**4 + v + 2)
        - (64 * v * (v**2 - v - 1) ** 2 + 16 * v * (2 * v - 3) ** 2 + (8 * v - 9) ** 2 + 47)
    )
    ok1 = all(x == 0 for x in (d1_p, d1_0, d1_m, d1_poly_p, d1_poly_0, d1_poly_m, d1_sos))
    defects["pillar1_f9_three_branch_step_det_and_sos_defect"] = 0 if ok1 else 1

    # 2. F9 exact N32 deck-involution CKM moduli factorizations over [CommRing R]
    def v13_sq(au_, cu_, ad_, cd_):
        r = (1 - au_**2 + cu_**2) * (2 * ad_ * cd_) + 2 * au_ * cu_ * (1 + ad_**2 - cd_**2)
        im = -4 * au_ * cd_
        return r**2 + im**2

    def v31_sq(au_, cu_, ad_, cd_):
        r = 2 * au_ * cu_ * (1 - ad_**2 + cd_**2) + (1 + au_**2 - cu_**2) * (2 * ad_ * cd_)
        im = -4 * cu_ * ad_
        return r**2 + im**2

    def v23_sq(au_, cu_, ad_, cd_):
        r = (1 - au_**2 - cu_**2) * (2 * cd_)
        im = 2 * cu_ * (1 + ad_**2 - cd_**2) - 4 * au_ * ad_ * cd_
        return r**2 + im**2

    d2_v13 = sp.expand(
        (v13_sq(au, cu, ad, cd) - v13_sq(-au, -cu, -ad, cd))
        - 16 * ad * au * cd * cu * (1 + ad**2 - cd**2) * (1 - au**2 + cu**2)
    )
    d2_v31 = sp.expand(
        (v31_sq(au, cu, ad, cd) - v31_sq(-au, -cu, -ad, cd))
        - 16 * ad * au * cd * cu * (1 - ad**2 + cd**2) * (1 + au**2 - cu**2)
    )
    d2_v23 = sp.expand(
        (v23_sq(-au, -cu, -ad, cd) - v23_sq(au, cu, ad, cd))
        - 32 * ad * au * cd * cu * (1 + ad**2 - cd**2)
    )
    defects["pillar2_f9_n32_ckm_moduli_asymmetry_defect"] = (
        0 if (d2_v13 == 0 and d2_v31 == 0 and d2_v23 == 0) else 1
    )

    # 3. F10 exact general-phase 3x3 PMNS Jarlskog factorization (arbitrary a1 != 0)
    n12 = a1**2 + a2**2
    de = 1 + n12 + c1**2
    r2e = 1 - n12 + c1**2 - 2 * a1 + 2 * a1 * c1
    i2e = -2 * a2 + 2 * a2 * c1
    r2m = 1 - n12 - c1**2 + 2 * a1 - 2 * c1
    i2m = -2 * a2
    r3e = -2 * a1 * (1 + c1)
    i3e = -2 * a2 * (1 + c1)
    r3m = 1 - n12 + 2 * c1 - c1**2
    pr = r2e * r3m
    pi = i2e * r3m
    qr = r3e * r2m - i3e * i2m
    qi = r3e * i2m + i3e * r2m
    j_pmns_cl = pi * qr - pr * qi
    j_pmns_fac = (
        2
        * a2
        * (1 + c1)
        * de
        * (1 + n12 - 2 * c1 - c1**2)
        * (1 - n12 + 2 * c1 - c1**2)
    )
    d3_j = sp.expand(j_pmns_cl - j_pmns_fac)
    defects["pillar3_f10_general_phase_jarlskog_factorization_defect"] = 0 if d3_j == 0 else 1

    # 4. F10 pure eps_23 & full N32 splits
    reac = lambda x1, x2, yc: 4 * (x1**2 + x2**2) * (1 + yc) ** 2
    octd = lambda x1, x2, yc: 4 * (1 - yc**2) * (x1**2 + x2**2 - 2 * yc)
    sold = lambda x1, x2, yc: (
        8 * (x1**2 + x2**2) * yc + 4 * x1 * (1 - yc) * (1 - (x1**2 + x2**2) + yc**2)
    )
    d4_reac = sp.expand((reac(a1, a2, c1) - reac(a1, a2, -c1)) - 16 * n12 * c1)
    d4_oct = sp.expand((octd(a1, a2, -c1) - octd(a1, a2, c1)) - 16 * (1 - c1**2) * c1)
    d4_sol = sp.expand(
        (sold(a1, a2, c1) - sold(-a1, -a2, -c1)) - 8 * (a1 * (1 - n12 + c1**2) + 2 * n12 * c1)
    )
    d4_j_n32 = sp.expand(
        j_pmns_fac.subs({a1: -a1, a2: -a2, c1: -c1}) + j_pmns_fac.subs({c1: -c1})
    )
    defects["pillar3_f10_eps23_and_n32_splits_defect"] = (
        0 if all(x == 0 for x in (d4_reac, d4_oct, d4_sol, d4_j_n32)) else 1
    )

    # 5. Pillar 4: F9-F10 coupled reactor-octant dichotomy polynomial differences
    d5_a = sp.expand(4 * ae**2 * (1 + c) ** 2 - 4 * ae**2 * (1 - c) ** 2 - 16 * ae**2 * c)
    d5_b = sp.expand(
        4 * (v * ae) ** 2 * (1 + c) ** 2
        - 4 * ae**2 * (1 + c) ** 2
        - 4 * ae**2 * (v**2 - 1) * (1 + c) ** 2
    )
    d5_c = sp.expand(
        4 * (v * ae) ** 2 * (1 + c) ** 2
        - 4 * (v * ae) ** 2 * (1 - c) ** 2
        - 16 * v**2 * ae**2 * c
    )
    d5_d = sp.expand(
        4 * (v * ae) ** 2 * (1 - c) ** 2
        - 4 * ae**2 * (1 - c) ** 2
        - 4 * ae**2 * (v**2 - 1) * (1 - c) ** 2
    )
    defects["pillar4_f9_f10_reactor_coupling_identities_defect"] = (
        0 if all(x == 0 for x in (d5_a, d5_b, d5_c, d5_d)) else 1
    )

    return defects


# ---------------------------------------------------------------------------
# Dual-engine (110-dps mpmath + 115-dps python-flint) Skew-Cayley Evaluators
# ---------------------------------------------------------------------------


def cayley_mp(z12: mp.mpc, z23: mp.mpc) -> tuple[mp.matrix, mp.mpf]:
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


def cayley_flint(z12: flint.acb, z23: flint.acb) -> tuple[list[list[flint.acb]], flint.arb]:
    one = flint.arb(1)
    two = flint.arb(2)
    n12 = z12.real**2 + z12.imag**2
    n23 = z23.real**2 + z23.imag**2
    denom = one + n12 + n23
    z12c = z12.conjugate()
    z23c = z23.conjugate()
    numer = [
        [flint.acb(one - n12 + n23), two * z12, two * z12 * z23],
        [-two * z12c, flint.acb(one - n12 - n23), two * z23],
        [two * z12c * z23c, -two * z23c, flint.acb(one + n12 - n23)],
    ]
    return numer, denom


def mat3_dag_mp(m: mp.matrix) -> mp.matrix:
    out = mp.matrix(3, 3)
    for i in range(3):
        for j in range(3):
            out[i, j] = mp.conj(m[j, i])
    return out


def mat3_det_mp(m: mp.matrix) -> mp.mpc:
    return (
        m[0, 0] * (m[1, 1] * m[2, 2] - m[1, 2] * m[2, 1])
        - m[0, 1] * (m[1, 0] * m[2, 2] - m[1, 2] * m[2, 0])
        + m[0, 2] * (m[1, 0] * m[2, 1] - m[1, 1] * m[2, 0])
    )


def mat3_max_abs_mp(m: mp.matrix) -> mp.mpf:
    best = mp.mpf(0)
    for i in range(3):
        for j in range(3):
            v = abs(m[i, j])
            if v > best:
                best = v
    return best


def eval_ckm_branch(
    branch_id: str,
    description: str,
    au_m: mp.mpf,
    cu_m: mp.mpf,
    ad_m: mp.mpf,
    cd_m: mp.mpf,
    au_a: flint.arb,
    cu_a: flint.arb,
    ad_a: flint.arb,
    cd_a: flint.arb,
) -> tuple[dict[str, object], dict[str, mp.mpf]]:
    """Evaluate a CKM branch on the Hodge-dual skew-Cayley manifold in both mpmath and flint."""
    zero = mp.mpf(0)
    one = mp.mpf(1)
    deg = mp.mpf(180) / mp.pi

    nu_m, du_m = cayley_mp(mp.mpc(zero, au_m), mp.mpc(zero, -cu_m))
    nd_m, dd_m = cayley_mp(mp.mpc(ad_m, zero), mp.mpc(cd_m, zero))
    v_cl_m = mat3_dag_mp(nu_m) * nd_m
    v_m = v_cl_m / (du_m * dd_m)

    unit_err_m = max(
        mat3_max_abs_mp(mat3_dag_mp(v_m) * v_m - mp.eye(3)),
        mat3_max_abs_mp(v_m * mat3_dag_mp(v_m) - mp.eye(3)),
    )
    det_err_m = abs(mat3_det_mp(v_m) - one)
    j_cp_m = mp.im(v_m[0, 1] * v_m[1, 2] * mp.conj(v_m[0, 2]) * mp.conj(v_m[1, 1]))
    step_det_m = ad_m * cu_m - au_m * cd_m

    # Unitarity triangle angles (standard PDG convention)
    # beta = arg(-(V_cd V_cb*)/(V_td V_tb*)), gamma = arg(-(V_ud V_ub*)/(V_cd V_cb*))
    beta_rad = mp.arg(-(v_m[1, 0] * mp.conj(v_m[1, 2])) / (v_m[2, 0] * mp.conj(v_m[2, 2])))
    gamma_rad = mp.arg(-(v_m[0, 0] * mp.conj(v_m[0, 2])) / (v_m[1, 0] * mp.conj(v_m[1, 2])))
    sin_2beta = mp.sin(mp.mpf(2) * beta_rad)

    # Independent python-flint 115-dps evaluation
    z0_a = flint.arb(0)
    nu_a, du_a = cayley_flint(flint.acb(z0_a, au_a), flint.acb(z0_a, -cu_a))
    nd_a, dd_a = cayley_flint(flint.acb(ad_a, z0_a), flint.acb(cd_a, z0_a))
    denom_a = flint.acb(du_a * dd_a)
    v_a = [[flint.acb(0) for _ in range(3)] for _ in range(3)]
    for i in range(3):
        for j in range(3):
            acc = flint.acb(0)
            for k in range(3):
                acc += nu_a[k][i].conjugate() * nd_a[k][j]
            v_a[i][j] = acc / denom_a

    j_cp_a = (v_a[0][1] * v_a[1][2] * v_a[0][2].conjugate() * v_a[1][1].conjugate()).imag
    step_det_a = ad_a * cu_a - au_a * cd_a

    names = [
        ("V_ud", 0, 0),
        ("V_us", 0, 1),
        ("V_ub", 0, 2),
        ("V_cd", 1, 0),
        ("V_cs", 1, 1),
        ("V_cb", 1, 2),
        ("V_td", 2, 0),
        ("V_ts", 2, 1),
        ("V_tb", 2, 2),
    ]
    mod_m: dict[str, mp.mpf] = {}
    mod_out: dict[str, str] = {}
    dual_max = max(
        rel_diff_mp_arb(j_cp_m, j_cp_a),
        rel_diff_mp_arb(step_det_m, step_det_a),
    )
    for nm, i, j in names:
        vm = abs(v_m[i, j])
        va = abs(v_a[i][j])
        mod_m[nm] = vm
        mod_out[nm] = fmt_mp(vm)
        d = rel_diff_mp_arb(vm, va)
        if d > dual_max:
            dual_max = d

    # Exact cleared modulus-squared cross-checks against Lean definitions
    v13_cl_lean = (
        ((one - au_m**2 + cu_m**2) * (mp.mpf(2) * ad_m * cd_m)
         + mp.mpf(2) * au_m * cu_m * (one + ad_m**2 - cd_m**2)) ** 2
        + (-mp.mpf(4) * au_m * cd_m) ** 2
    )
    v31_cl_lean = (
        ((mp.mpf(2) * au_m * cu_m) * (one - ad_m**2 + cd_m**2)
         + (one + au_m**2 - cu_m**2) * (mp.mpf(2) * ad_m * cd_m)) ** 2
        + (-mp.mpf(4) * cu_m * ad_m) ** 2
    )
    v23_cl_lean = (
        ((one - au_m**2 - cu_m**2) * (mp.mpf(2) * cd_m)) ** 2
        + (mp.mpf(2) * cu_m * (one + ad_m**2 - cd_m**2) - mp.mpf(4) * au_m * ad_m * cd_m) ** 2
    )
    cl_mod_resid = max(
        abs(abs(v_cl_m[0, 2]) ** 2 - v13_cl_lean),
        abs(abs(v_cl_m[2, 0]) ** 2 - v31_cl_lean),
        abs(abs(v_cl_m[1, 2]) ** 2 - v23_cl_lean),
    )

    out: dict[str, object] = {
        "branch_id": branch_id,
        "description": description,
        "inputs_85dps": {
            "a_u": fmt_mp(au_m),
            "c_u": fmt_mp(cu_m),
            "a_d": fmt_mp(ad_m),
            "c_d": fmt_mp(cd_m),
        },
        "moduli_85dps": mod_out,
        "step_det_ad_cu_minus_au_cd": fmt_mp(step_det_m),
        "V_td_sq_minus_V_ub_sq": fmt_mp(mod_m["V_td"] ** 2 - mod_m["V_ub"] ** 2),
        "J_CP": fmt_mp(j_cp_m),
        "sin_2beta": fmt_mp(sin_2beta),
        "beta_deg": fmt_mp(beta_rad * deg, 20),
        "gamma_deg": fmt_mp(gamma_rad * deg, 20),
        "unitarity_max_err": fmt_mp(unit_err_m, 20),
        "det_minus_1_err": fmt_mp(det_err_m, 20),
        "lean_cleared_moduli_resid": fmt_mp(cl_mod_resid, 20),
        "dual_mpmath_flint_max_rel_diff": fmt_mp(dual_max, 20),
    }
    raw: dict[str, mp.mpf] = {
        **mod_m,
        "du_dd": du_m * dd_m,
        "v13_cl_sq": v13_cl_lean,
        "v31_cl_sq": v31_cl_lean,
        "v23_cl_sq": v23_cl_lean,
        "step_det": step_det_m,
        "J_CP": j_cp_m,
        "unit_err": unit_err_m,
        "det_err": det_err_m,
        "cl_mod_resid": cl_mod_resid,
        "dual_max": dual_max,
    }
    return out, raw


def eval_pmns_branch(
    branch_id: str,
    description: str,
    a1_m: mp.mpf,
    a2_m: mp.mpf,
    c1_m: mp.mpf,
    a1_a: flint.arb,
    a2_a: flint.arb,
    c1_a: flint.arb,
) -> tuple[dict[str, object], dict[str, mp.mpf]]:
    """Evaluate a 3x3 PMNS branch U_PMNS = U_e(z_12, z_23)^dagger U_TBM in both mpmath and flint."""
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    six = mp.mpf(6)
    eight = mp.mpf(8)
    deg = mp.mpf(180) / mp.pi

    z12_m = mp.mpc(a1_m, a2_m)
    z23_m = mp.mpc(c1_m, zero)
    ne_m, de_m = cayley_mp(z12_m, z23_m)
    ne_dag_m = mat3_dag_mp(ne_m)

    v1 = mp.matrix([[two], [-one], [-one]])
    v2 = mp.matrix([[one], [one], [one]])
    v3 = mp.matrix([[zero], [one], [-one]])
    u1_m = ne_dag_m * v1
    u2_m = ne_dag_m * v2
    u3_m = ne_dag_m * v3

    # Exact cleared unitarity & orthogonality checks
    unit_err_m = max(
        abs(sum(abs(u1_m[i, 0]) ** 2 for i in range(3)) - six * (de_m**2)),
        abs(sum(abs(u2_m[i, 0]) ** 2 for i in range(3)) - three * (de_m**2)),
        abs(sum(abs(u3_m[i, 0]) ** 2 for i in range(3)) - two * (de_m**2)),
        abs(sum(mp.conj(u1_m[i, 0]) * u2_m[i, 0] for i in range(3))),
        abs(sum(mp.conj(u1_m[i, 0]) * u3_m[i, 0] for i in range(3))),
        abs(sum(mp.conj(u2_m[i, 0]) * u3_m[i, 0] for i in range(3))),
    )

    n12_m = a1_m**2 + a2_m**2
    reac_cl_m = four * n12_m * ((one + c1_m) ** 2)
    oct_cl_m = four * (one - c1_m**2) * (n12_m - two * c1_m)
    sol_dev_cl_m = eight * n12_m * c1_m + four * a1_m * (one - c1_m) * (one - n12_m + c1_m**2)
    j_cl_fac_m = (
        two
        * a2_m
        * (one + c1_m)
        * de_m
        * (one + n12_m - two * c1_m - c1_m**2)
        * (one - n12_m + two * c1_m - c1_m**2)
    )

    # Cleared Jarlskog directly from matrix entries u2[0], u3[1], u3[0], u2[1]
    # U_{e2} = u2[0]/(sqrt(3) D_e), U_{mu3} = u3[1]/(sqrt(2) D_e),
    # U_{e3} = u3[0]/(sqrt(2) D_e), U_{mu2} = u2[1]/(sqrt(3) D_e),
    # so J_CP = Im(u2[0] u3[1] conj(u3[0]) conj(u2[1])) / (6 D_e^4)
    j_cl_direct_m = mp.im(u2_m[0, 0] * u3_m[1, 0] * mp.conj(u3_m[0, 0]) * mp.conj(u2_m[1, 0]))
    j_cp_m = j_cl_direct_m / (six * (de_m**4))

    lean_resid_m = max(
        abs(abs(u3_m[0, 0]) ** 2 - reac_cl_m),
        abs((abs(u3_m[2, 0]) ** 2 - abs(u3_m[1, 0]) ** 2) - oct_cl_m),
        abs((de_m**2 - abs(u2_m[0, 0]) ** 2) - sol_dev_cl_m),
        abs(j_cl_direct_m - j_cl_fac_m),
    )

    s13_sq_m = abs(u3_m[0, 0]) ** 2 / (two * (de_m**2))
    c13_sq_m = one - s13_sq_m
    s12_sq_m = (abs(u2_m[0, 0]) ** 2 / (three * (de_m**2))) / c13_sq_m
    s23_sq_m = (abs(u3_m[1, 0]) ** 2 / (two * (de_m**2))) / c13_sq_m
    th13_deg_m = mp.asin(mp.sqrt(s13_sq_m)) * deg
    th12_deg_m = mp.asin(mp.sqrt(s12_sq_m)) * deg
    th23_deg_m = mp.asin(mp.sqrt(s23_sq_m)) * deg

    # Exact PDG Dirac phase delta_CP from (J_CP, cos delta_CP) via |U_{mu 1}|^2
    c12_m = mp.sqrt(one - s12_sq_m)
    s12_m = mp.sqrt(s12_sq_m)
    c23_m = mp.sqrt(one - s23_sq_m)
    s23_m = mp.sqrt(s23_sq_m)
    c13_m = mp.sqrt(c13_sq_m)
    s13_m = mp.sqrt(s13_sq_m)
    j_max_m = c12_m * s12_m * c23_m * s23_m * c13_sq_m * s13_m
    sin_delta_m = j_cp_m / j_max_m
    umu1_sq_m = abs(u1_m[1, 0]) ** 2 / (six * (de_m**2))
    cos_delta_m = (
        umu1_sq_m - (s12_sq_m * (one - s23_sq_m) + (one - s12_sq_m) * s23_sq_m * s13_sq_m)
    ) / (two * c12_m * s12_m * c23_m * s23_m * s13_m)
    delta_rad_m = mp.atan2(sin_delta_m, cos_delta_m)
    if delta_rad_m < zero:
        delta_rad_m += two * mp.pi
    delta_deg_m = delta_rad_m * deg
    sincos_err_m = abs(sin_delta_m**2 + cos_delta_m**2 - one)

    # Independent python-flint 115-dps evaluation
    ne_a, de_a = cayley_flint(flint.acb(a1_a, a2_a), flint.acb(c1_a, flint.arb(0)))
    ne_dag_a = [[ne_a[j][i].conjugate() for j in range(3)] for i in range(3)]
    v1_a = [flint.acb(2), flint.acb(-1), flint.acb(-1)]
    v2_a = [flint.acb(1), flint.acb(1), flint.acb(1)]
    v3_a = [flint.acb(0), flint.acb(1), flint.acb(-1)]
    u2_a = [sum((ne_dag_a[i][k] * v2_a[k] for k in range(3)), flint.acb(0)) for i in range(3)]
    u3_a = [sum((ne_dag_a[i][k] * v3_a[k] for k in range(3)), flint.acb(0)) for i in range(3)]
    _ = v1_a
    s13_sq_a = (abs(u3_a[0]) ** 2) / (flint.arb(2) * (de_a**2))
    c13_sq_a = flint.arb(1) - s13_sq_a
    s12_sq_a = ((abs(u2_a[0]) ** 2) / (flint.arb(3) * (de_a**2))) / c13_sq_a
    s23_sq_a = ((abs(u3_a[1]) ** 2) / (flint.arb(2) * (de_a**2))) / c13_sq_a
    j_cp_a = (u2_a[0] * u3_a[1] * u3_a[0].conjugate() * u2_a[1].conjugate()).imag / (
        flint.arb(6) * (de_a**4)
    )

    dual_max = max(
        rel_diff_mp_arb(s13_sq_m, s13_sq_a),
        rel_diff_mp_arb(s12_sq_m, s12_sq_a),
        rel_diff_mp_arb(s23_sq_m, s23_sq_a),
        rel_diff_mp_arb(j_cp_m, j_cp_a),
    )

    octant_label = "upper" if s23_sq_m > mp.mpf("0.5") else "lower"
    out: dict[str, object] = {
        "branch_id": branch_id,
        "description": description,
        "inputs_85dps": {
            "a1_re_z12": fmt_mp(a1_m),
            "a2_im_z12": fmt_mp(a2_m),
            "c1_re_z23": fmt_mp(c1_m),
        },
        "sin2_theta13": fmt_mp(s13_sq_m),
        "theta13_deg": fmt_mp(th13_deg_m, 20),
        "sin2_theta12": fmt_mp(s12_sq_m),
        "theta12_deg": fmt_mp(th12_deg_m, 20),
        "sin2_theta23": fmt_mp(s23_sq_m),
        "theta23_deg": fmt_mp(th23_deg_m, 20),
        "atmospheric_octant": octant_label,
        "J_CP": fmt_mp(j_cp_m),
        "delta_CP_deg": fmt_mp(delta_deg_m, 20),
        "cleared_identities_85dps": {
            "pmns3ReactorSq": fmt_mp(reac_cl_m),
            "pmns3OctantDiff": fmt_mp(oct_cl_m),
            "pmns3SolarDev": fmt_mp(sol_dev_cl_m),
            "pmns3ClearedJarlskog": fmt_mp(j_cl_fac_m),
        },
        "unitarity_orthogonality_max_err": fmt_mp(unit_err_m, 20),
        "lean_identities_max_resid": fmt_mp(lean_resid_m, 20),
        "sincos_delta_err": fmt_mp(sincos_err_m, 20),
        "dual_mpmath_flint_max_rel_diff": fmt_mp(dual_max, 20),
    }
    raw: dict[str, mp.mpf] = {
        "s13_sq": s13_sq_m,
        "s12_sq": s12_sq_m,
        "s23_sq": s23_sq_m,
        "J_CP": j_cp_m,
        "delta_deg": delta_deg_m,
        "reac_cl": reac_cl_m,
        "oct_cl": oct_cl_m,
        "sol_dev_cl": sol_dev_cl_m,
        "j_cl": j_cl_fac_m,
        "unit_err": unit_err_m,
        "lean_resid": lean_resid_m,
        "sincos_err": sincos_err_m,
        "dual_max": dual_max,
    }
    return out, raw


def main() -> None:
    parser = argparse.ArgumentParser(
        description="F9 & F10 Bring-Curve Discrete Bits, Global Positivity & Unified N32 Orientation Lock Probe."
    )
    parser.add_argument("--dry-run", action="store_true", help="Run assertions without writing witness.")
    args = parser.parse_args()

    sym_defects = run_symbolic_stage_t2_checks()
    sym_total = sum(sym_defects.values())

    with mp.workdps(WORK_DPS):
        zero = mp.mpf(0)
        one = mp.mpf(1)
        two = mp.mpf(2)
        three = mp.mpf(3)
        four = mp.mpf(4)
        five = mp.mpf(5)
        eight = mp.mpf(8)
        sixteen = mp.mpf(16)
        sixty_four = mp.mpf(64)

        # Pure QOU substrate constants (proton-anchored q_0, zero fitted parameters)
        q0_m = q_at(FLINT_DPS)
        qi0_m = one / q0_m
        v0_m = mp.sqrt(q0_m)
        vi0_m = one / v0_m
        h0_m = q0_m - qi0_m
        q2_m = q0_m + qi0_m
        q3_m = q0_m**2 + one + qi0_m**2
        c5_m = (mp.sqrt(five) - one) / four
        s5_m = mp.sqrt(one - c5_m**2)

        q0_a = arb_from_mp(q0_m)
        qi0_a = flint.arb(1) / q0_a
        v0_a = q0_a.sqrt()
        vi0_a = flint.arb(1) / v0_a
        h0_a = q0_a - qi0_a
        q2_a = q0_a + qi0_a
        q3_a = q0_a**2 + flint.arb(1) + qi0_a**2
        c5_a = (flint.arb(5).sqrt() - flint.arb(1)) / flint.arb(4)
        s5_a = (flint.arb(1) - c5_a**2).sqrt()

        dual_sub_max = max(
            rel_diff_mp_arb(v0_m, v0_a),
            rel_diff_mp_arb(h0_m, h0_a),
            rel_diff_mp_arb(q2_m, q2_a),
            rel_diff_mp_arb(q3_m, q3_a),
            rel_diff_mp_arb(c5_m, c5_a),
            rel_diff_mp_arb(s5_m, s5_a),
        )

        # ------------------------------------------------------------------
        # PILLAR 1 & 2: F9 CKM Three-Branch Ribbon Framing + N32 Deck Action
        # ------------------------------------------------------------------
        au_m = h0_m / (q2_m * q3_m)
        cu_m = au_m / two
        cd_m = (h0_m / q2_m) ** 2
        ad_p_m = v0_m * h0_m / q2_m
        ad_0_m = h0_m / q2_m
        ad_m_m = vi0_m * h0_m / q2_m

        au_a = h0_a / (q2_a * q3_a)
        cu_a = au_a / flint.arb(2)
        cd_a = (h0_a / q2_a) ** 2
        ad_p_a = v0_a * h0_a / q2_a
        ad_0_a = h0_a / q2_a
        ad_m_a = vi0_a * h0_a / q2_a

        # Exact cleared step-determinant factor polynomials & global SOS check
        poly_k1_m = v0_m**5 - two * (v0_m**4) + v0_m + two
        sos_k1_m = (
            sixty_four * v0_m * ((v0_m**2 - v0_m - one) ** 2)
            + sixteen * v0_m * ((two * v0_m - three) ** 2)
            + (eight * v0_m - mp.mpf(9)) ** 2
            + mp.mpf(47)
        )
        sos_resid_m = abs(sixty_four * poly_k1_m - sos_k1_m)
        poly_k0_at_2 = three - two**4  # -13
        poly_km1_at_2 = -two * (two**5) + two**4 + two * two + one  # -43
        v_5_4 = five / four
        poly_km1_at_5_4_x1024 = mp.mpf(1024) * (
            -two * (v_5_4**5) + v_5_4**4 + two * v_5_4 + one
        )  # -166

        ckm_specs = [
            (
                "F9_k_plus1_ribbon_T_plus",
                "k = +1 positive ribbon framing T_+ = v_0 sigma (a_d = v_0 h_0 / [2]; unique globally positive branch).",
                au_m, cu_m, ad_p_m, cd_m,
                au_a, cu_a, ad_p_a, cd_a,
            ),
            (
                "F9_k_0_unframed_sigma",
                "k = 0 unframed Hecke generator sigma (a_d = h_0 / [2]; fails global positivity for v > 3^(1/4)).",
                au_m, cu_m, ad_0_m, cd_m,
                au_a, cu_a, ad_0_a, cd_a,
            ),
            (
                "F9_k_minus1_ribbon_T_minus",
                "k = -1 negative ribbon framing T_- = v_0^-1 sigma (a_d = v_0^-1 h_0 / [2]; N32-excluded dual twist).",
                au_m, cu_m, ad_m_m, cd_m,
                au_a, cu_a, ad_m_a, cd_a,
            ),
            (
                "F9_N32_pure_parity_flip_fixed_ad",
                "Exact Theorem 2 N32 parity flip (-a_u, -c_u, -a_d^(+1), +c_d) at fixed |a_d^(+1)|.",
                -au_m, -cu_m, -ad_p_m, cd_m,
                -au_a, -cu_a, -ad_p_a, cd_a,
            ),
            (
                "F9_N32_full_deck_q0_to_q0inv",
                "Full physical N32 deck image q_0 -> q_0^-1 (v_0 -> v_0^-1, h_0 -> -h_0) of k = +1: (-a_u, -c_u, -a_d^(-1), +c_d).",
                -au_m, -cu_m, -ad_m_m, cd_m,
                -au_a, -cu_a, -ad_m_a, cd_a,
            ),
        ]
        ckm_out: dict[str, dict[str, object]] = {}
        ckm_raw: dict[str, dict[str, mp.mpf]] = {}
        for spec in ckm_specs:
            bo, br = eval_ckm_branch(*spec)
            ckm_out[spec[0]] = bo
            ckm_raw[spec[0]] = br

        # Theorem 2 exact cleared N32 moduli difference residuals
        r_kp1 = ckm_raw["F9_k_plus1_ribbon_T_plus"]
        r_k0 = ckm_raw["F9_k_0_unframed_sigma"]
        r_km1 = ckm_raw["F9_k_minus1_ribbon_T_minus"]
        r_n32_par = ckm_raw["F9_N32_pure_parity_flip_fixed_ad"]
        r_n32_full = ckm_raw["F9_N32_full_deck_q0_to_q0inv"]

        thm2_v13_rhs = (
            sixteen * ad_p_m * au_m * cd_m * cu_m * (one + ad_p_m**2 - cd_m**2) * (one - au_m**2 + cu_m**2)
        )
        thm2_v31_rhs = (
            sixteen * ad_p_m * au_m * cd_m * cu_m * (one - ad_p_m**2 + cd_m**2) * (one + au_m**2 - cu_m**2)
        )
        thm2_v23_rhs = mp.mpf(32) * ad_p_m * au_m * cd_m * cu_m * (one + ad_p_m**2 - cd_m**2)
        thm2_resid = max(
            abs((r_kp1["v13_cl_sq"] - r_n32_par["v13_cl_sq"]) - thm2_v13_rhs),
            abs((r_kp1["v31_cl_sq"] - r_n32_par["v31_cl_sq"]) - thm2_v31_rhs),
            abs((r_n32_par["v23_cl_sq"] - r_kp1["v23_cl_sq"]) - thm2_v23_rhs),
        )

        # Theorem 1 exact cleared step determinant residual across all 3 k-branches
        thm1_resid = max(
            abs(two * (q2_m**3) * q3_m * r_kp1["step_det"] - (h0_m**2) * (v0_m * q2_m - two * h0_m)),
            abs(two * (q2_m**3) * q3_m * r_k0["step_det"] - (h0_m**2) * (q2_m - two * h0_m)),
            abs(two * (q2_m**3) * q3_m * r_km1["step_det"] - (h0_m**2) * (vi0_m * q2_m - two * h0_m)),
        )

        # ------------------------------------------------------------------
        # PILLAR 3 & 4: F10 PMNS (k_e, eps_23) Branches + N32 4-Sign Flip
        # ------------------------------------------------------------------
        ae_0_m = h0_m / q2_m
        ae_1_m = v0_m * h0_m / q2_m
        ae_m1_m = vi0_m * h0_m / q2_m
        ce_full_m = h0_m / (q2_m * q3_m)
        ce_half_m = ce_full_m / two

        ae_0_a = h0_a / q2_a
        ae_1_a = v0_a * h0_a / q2_a
        ae_m1_a = vi0_a * h0_a / q2_a
        ce_full_a = h0_a / (q2_a * q3_a)
        ce_half_a = ce_full_a / flint.arb(2)

        pmns_specs = [
            (
                "F10_ke0_eps_plus1_full_upper",
                "(k_e=0, eps_23=+1) unframed a_e = h_0/[2], c_e = +h_0/([2][3]), Bring C_5 phase -2pi/5 [UPPER-OCTANT SURVIVOR].",
                ae_0_m * c5_m, -ae_0_m * s5_m, ce_full_m,
                ae_0_a * c5_a, -ae_0_a * s5_a, ce_full_a,
            ),
            (
                "F10_ke0_eps_0_single_step",
                "(k_e=0, eps_23=0) single-step control a_e = h_0/[2], c_e = 0 (forced lower octant).",
                ae_0_m * c5_m, -ae_0_m * s5_m, zero,
                ae_0_a * c5_a, -ae_0_a * s5_a, flint.arb(0),
            ),
            (
                "F10_ke0_eps_minus1_full_lower",
                "(k_e=0, eps_23=-1) pure eps_23 flip of upper survivor: c_e = -h_0/([2][3]) [reactor undershoot, CP sign invariant].",
                ae_0_m * c5_m, -ae_0_m * s5_m, -ce_full_m,
                ae_0_a * c5_a, -ae_0_a * s5_a, -ce_full_a,
            ),
            (
                "F10_ke1_eps_plus1_full_upper",
                "(k_e=+1, eps_23=+1, full) ribbon a_e = v_0 h_0/[2], c_e = +h_0/([2][3]) [reactor overshoot].",
                ae_1_m * c5_m, -ae_1_m * s5_m, ce_full_m,
                ae_1_a * c5_a, -ae_1_a * s5_a, ce_full_a,
            ),
            (
                "F10_ke1_eps_plus1_half_upper",
                "(k_e=+1, eps_23=+1, half) ribbon a_e = v_0 h_0/[2], c_e = +h_0/(2[2][3]) [reactor overshoot].",
                ae_1_m * c5_m, -ae_1_m * s5_m, ce_half_m,
                ae_1_a * c5_a, -ae_1_a * s5_a, ce_half_a,
            ),
            (
                "F10_ke1_eps_0_single_step",
                "(k_e=+1, eps_23=0) ribbon single-step control a_e = v_0 h_0/[2], c_e = 0.",
                ae_1_m * c5_m, -ae_1_m * s5_m, zero,
                ae_1_a * c5_a, -ae_1_a * s5_a, flint.arb(0),
            ),
            (
                "F10_ke1_eps_minus1_half_lower",
                "(k_e=+1, eps_23=-1, half) ribbon a_e = v_0 h_0/[2], c_e = -h_0/(2[2][3]), Bring C_5 phase -2pi/5 [LOWER-OCTANT SURVIVOR].",
                ae_1_m * c5_m, -ae_1_m * s5_m, -ce_half_m,
                ae_1_a * c5_a, -ae_1_a * s5_a, -ce_half_a,
            ),
            (
                "F10_ke0_eps_plus1_N32_dual_q0inv",
                "Full N32 deck image (q_0 -> q_0^-1) of upper survivor: (-a_1, -a_2, -c_1) [flips ALL 4 PMNS signatures].",
                -ae_0_m * c5_m, ae_0_m * s5_m, -ce_full_m,
                -ae_0_a * c5_a, ae_0_a * s5_a, -ce_full_a,
            ),
            (
                "F10_ke1_eps_minus1_N32_dual_q0inv",
                "Full N32 deck image (q_0 -> q_0^-1) of lower survivor: (-v_0^-1 h_0/[2] z_5, +h_0/(2[2][3])) [flips solar & CP].",
                -ae_m1_m * c5_m, ae_m1_m * s5_m, ce_half_m,
                -ae_m1_a * c5_a, ae_m1_a * s5_a, ce_half_a,
            ),
        ]
        pmns_out: dict[str, dict[str, object]] = {}
        pmns_raw: dict[str, dict[str, mp.mpf]] = {}
        for spec in pmns_specs:
            bo, br = eval_pmns_branch(*spec)
            pmns_out[spec[0]] = bo
            pmns_raw[spec[0]] = br

        p_up = pmns_raw["F10_ke0_eps_plus1_full_upper"]
        p_00 = pmns_raw["F10_ke0_eps_0_single_step"]
        p_dn_unfr = pmns_raw["F10_ke0_eps_minus1_full_lower"]
        p_rib_up_full = pmns_raw["F10_ke1_eps_plus1_full_upper"]
        p_rib_up_half = pmns_raw["F10_ke1_eps_plus1_half_upper"]
        p_rib_dn_half = pmns_raw["F10_ke1_eps_minus1_half_lower"]
        p_n32_up = pmns_raw["F10_ke0_eps_plus1_N32_dual_q0inv"]
        p_n32_dn = pmns_raw["F10_ke1_eps_minus1_N32_dual_q0inv"]

        # Exact Theorem 3 split residuals on the Bring C_5 golden-phase point
        a1_u = ae_0_m * c5_m
        a2_u = -ae_0_m * s5_m
        n12_u = a1_u**2 + a2_u**2
        thm3_resid = max(
            abs((p_up["reac_cl"] - p_dn_unfr["reac_cl"]) - sixteen * n12_u * ce_full_m),
            abs((p_dn_unfr["oct_cl"] - p_up["oct_cl"]) - sixteen * (one - ce_full_m**2) * ce_full_m),
            abs(
                (p_up["sol_dev_cl"] - p_n32_up["sol_dev_cl"])
                - eight * (a1_u * (one - n12_u + ce_full_m**2) + two * n12_u * ce_full_m)
            ),
            abs(p_n32_up["j_cl"] + p_dn_unfr["j_cl"]),
        )

        # Global residuals & dual-engine diffs across ALL 5 CKM + 9 PMNS branches
        global_max_resid = max(
            sos_resid_m,
            thm1_resid,
            thm2_resid,
            thm3_resid,
            *(max(r["unit_err"], r["det_err"], r["cl_mod_resid"]) for r in ckm_raw.values()),
            *(max(r["unit_err"], r["lean_resid"], r["sincos_err"]) for r in pmns_raw.values()),
        )
        global_max_dual = max(
            dual_sub_max,
            *(r["dual_max"] for r in ckm_raw.values()),
            *(r["dual_max"] for r in pmns_raw.values()),
        )

        # ------------------------------------------------------------------
        # Build Certified Witness (pure mathematical / dual-engine assertions)
        # ------------------------------------------------------------------
        def _flag(cond: bool) -> str:
            return "1" if cond else "0"

        wb = WitnessBuilder(
            "f9-f10-bring-discrete-bits",
            engine="python-flint+mpmath",
            output_dir=THIS.parent,
        ).set_description(
            "Zero-fit 110-dps mpmath + 115-dps python-flint (85-dps output) & exact SymPy witness "
            "certifying F9F10BringDiscreteBitsAndOrientationLock.lean: F9 three-branch ribbon-framing "
            "global positivity (k=+1 SOS certificate vs k=0,-1 failures), F9 N32 CKM moduli & CP sign "
            "lock, F10 general-phase 3x3 PMNS Jarlskog factorization, pure eps_23 CP-sign invariance, "
            "full N32 simultaneous 4-sign PMNS flip, and coupled (k_e, eps_23) reactor-octant dichotomy."
        )

        wb.add_assertion(
            name="sympy_all_five_stage_t2_polynomial_defects_zero",
            computed=str(sym_total),
            expected="0",
            tolerance="0",
            source="F9F10BringDiscreteBitsAndOrientationLock exact SymPy ring checks",
        )
        wb.add_assertion(
            name="dual_mpmath_flint_all_14_branches_rel_diff_below_1e_minus_100",
            computed=fmt_mp(global_max_dual, 20),
            expected="0",
            tolerance="1e-100",
            source="110-dps mpmath vs 115-dps flint.arb/acb across 5 CKM + 9 PMNS branches",
        )
        wb.add_assertion(
            name="all_cleared_identities_unitarity_and_factorizations_below_1e_minus_100",
            computed=fmt_mp(global_max_resid, 20),
            expected="0",
            tolerance="1e-100",
            source="Stage-T2 cleared residuals, unitarity, det=1, general-phase Jarlskog & N32 splits",
        )
        wb.add_assertion(
            name="f9_k_plus1_global_sos_positive_and_k0_km1_counterexamples_negative",
            computed=_flag(
                poly_k1_m > zero
                and (v0_m * q2_m - two * h0_m) > zero
                and poly_k0_at_2 == mp.mpf(-13)
                and poly_km1_at_2 == mp.mpf(-43)
                and poly_km1_at_5_4_x1024 == mp.mpf(-166)
            ),
            expected="1",
            tolerance="0",
            source="F9F10BringDiscreteBitsAndOrientationLock.f9_framing_global_positivity_uniquely_selects_k_plus_one",
        )
        wb.add_assertion(
            name="f9_strict_three_branch_ladder_ad_step_det_and_v_us",
            computed=_flag(
                zero < ad_m_m < ad_0_m < ad_p_m
                and zero < r_km1["step_det"] < r_k0["step_det"] < r_kp1["step_det"]
                and r_km1["V_us"] < r_k0["V_us"] < r_kp1["V_us"]
                and r_kp1["V_ud"] < r_k0["V_ud"] < r_km1["V_ud"]
                and r_km1["J_CP"] < r_k0["J_CP"] < r_kp1["J_CP"]
            ),
            expected="1",
            tolerance="0",
            source="F9F10BringDiscreteBitsAndOrientationLock.f9_framing_global_positivity_uniquely_selects_k_plus_one",
        )
        wb.add_assertion(
            name="f9_n32_constructive_enhancement_of_v_ub_v_td_and_jarlskog_sign_lock",
            computed=_flag(
                r_n32_par["v13_cl_sq"] < r_kp1["v13_cl_sq"]
                and r_n32_par["v31_cl_sq"] < r_kp1["v31_cl_sq"]
                and r_kp1["v23_cl_sq"] < r_n32_par["v23_cl_sq"]
                and r_n32_full["V_ub"] < r_kp1["V_ub"]
                and r_n32_full["V_td"] < r_kp1["V_td"]
                and r_kp1["V_cb"] < r_n32_full["V_cb"]
                and r_kp1["J_CP"] > zero
                and r_n32_full["J_CP"] < zero
                and r_n32_par["J_CP"] < zero
            ),
            expected="1",
            tolerance="0",
            source="F9F10BringDiscreteBitsAndOrientationLock.f9_n32_deck_ckm_enhancement_and_jarlskog_sign",
        )
        wb.add_assertion(
            name="f9_v_td_strictly_exceeds_v_ub_on_physical_sheet",
            computed=_flag(
                r_kp1["V_td"] > r_kp1["V_ub"]
                and r_k0["V_td"] > r_k0["V_ub"]
                and r_km1["V_td"] > r_km1["V_ub"]
            ),
            expected="1",
            tolerance="0",
            source="Exact physical hierarchy |V_td| > |V_ub| from positive step determinant",
        )
        wb.add_assertion(
            name="f10_pure_eps23_flip_drops_reactor_flips_octant_and_preserves_negative_cp_sign",
            computed=_flag(
                p_dn_unfr["s13_sq"] < p_00["s13_sq"] < p_up["s13_sq"]
                and p_up["oct_cl"] < zero < p_dn_unfr["oct_cl"]
                and p_up["s23_sq"] > mp.mpf("0.5") > p_dn_unfr["s23_sq"]
                and p_up["J_CP"] < zero
                and p_dn_unfr["J_CP"] < zero
                and p_00["J_CP"] < zero
            ),
            expected="1",
            tolerance="0",
            source="F9F10BringDiscreteBitsAndOrientationLock.f10_eps23_sign_flip_reactor_octant_and_cp_invariance",
        )
        wb.add_assertion(
            name="f10_n32_deck_involution_simultaneously_flips_all_four_pmns_signatures",
            computed=_flag(
                p_up["oct_cl"] < zero < p_n32_up["oct_cl"]
                and p_n32_up["reac_cl"] < p_up["reac_cl"]
                and p_n32_up["s13_sq"] < p_up["s13_sq"]
                and p_up["sol_dev_cl"] > zero > p_n32_up["sol_dev_cl"]
                and p_up["s12_sq"] < (one / three) < p_n32_up["s12_sq"]
                and p_up["J_CP"] < zero < p_n32_up["J_CP"]
                and p_rib_dn_half["s12_sq"] < (one / three) < p_n32_dn["s12_sq"]
                and p_rib_dn_half["J_CP"] < zero < p_n32_dn["J_CP"]
            ),
            expected="1",
            tolerance="0",
            source="F9F10BringDiscreteBitsAndOrientationLock.f10_n32_deck_involution_simultaneous_four_sign_flip",
        )
        wb.add_assertion(
            name="f9_f10_coupled_reactor_octant_dichotomy_ordering",
            computed=_flag(
                p_dn_unfr["reac_cl"] < p_up["reac_cl"] < p_rib_up_full["reac_cl"]
                and p_dn_unfr["s13_sq"] < p_up["s13_sq"] < p_rib_up_full["s13_sq"]
                and p_rib_dn_half["s13_sq"] < p_rib_up_half["s13_sq"]
                and p_up["s23_sq"] > mp.mpf("0.5") > p_rib_dn_half["s23_sq"]
                and p_up["J_CP"] < zero
                and p_rib_dn_half["J_CP"] < zero
            ),
            expected="1",
            tolerance="0",
            source="F9F10BringDiscreteBitsAndOrientationLock.f9_f10_reactor_coupling_ribbon_vs_octant_dichotomy",
        )
        wb.add_assertion(
            name="f10_single_step_control_forced_into_lower_octant",
            computed=_flag(
                p_00["oct_cl"] > zero
                and p_00["s23_sq"] < mp.mpf("0.5")
                and pmns_raw["F10_ke1_eps_0_single_step"]["oct_cl"] > zero
                and pmns_raw["F10_ke1_eps_0_single_step"]["s23_sq"] < mp.mpf("0.5")
            ),
            expected="1",
            tolerance="0",
            source="Single-step z_23 = 0 lower-octant obstruction for both k_e = 0 and k_e = +1",
        )

        # Assemble structured data payload
        data: dict[str, object] = {
            "lean_companion": "QOU.StandardModel.F9F10BringDiscreteBitsAndOrientationLock",
            "anti_fit_contract": {
                "free_parameters": 0,
                "selected": "none",
                "fake_retirements": 0,
                "sympy_defects": sym_defects,
                "working_dps_mpmath": WORK_DPS,
                "working_dps_flint": FLINT_DPS,
                "output_dps": OUT_DPS,
                "global_max_cleared_residual": fmt_mp(global_max_resid, 20),
                "global_max_mpmath_vs_flint_rel_diff": fmt_mp(global_max_dual, 20),
            },
            "qou_pure_substrate_constants_85dps": {
                "q0_proton_pin": fmt_mp(q0_m),
                "v0_sqrt_q0": fmt_mp(v0_m),
                "vi0_inv_sqrt_q0": fmt_mp(vi0_m),
                "h0_q0_minus_q0inv": fmt_mp(h0_m),
                "q2_q0_plus_q0inv": fmt_mp(q2_m),
                "q3_quantum_3": fmt_mp(q3_m),
                "c5_cos_2pi_over_5": fmt_mp(c5_m),
                "s5_sin_2pi_over_5": fmt_mp(s5_m),
                "f9_k_plus1_global_pos_poly_at_v0": fmt_mp(poly_k1_m),
                "f9_k_plus1_sos_resid": fmt_mp(sos_resid_m, 20),
            },
            "f9_ckm_discrete_branches_85dps": ckm_out,
            "f10_pmns_discrete_branches_85dps": pmns_out,
            "honest_derivation_status": {
                "F9_retired_into_N32_and_global_positivity": (
                    "k = -1 (T_- = v^-1 sigma) is excluded by N32 (v > 1) and fails global step-determinant "
                    "positivity (-2 v^5 + v^4 + 2 v + 1 < 0 for v > 1.2386, e.g. -166/1024 at v=5/4). "
                    "k = 0 (unframed sigma) also fails global positivity (3 - v^4 < 0 for v > 3^(1/4), e.g. -13 at v=2). "
                    "k = +1 (T_+ = v sigma) is uniquely globally positive for EVERY v > 0 via "
                    "64(v^5 - 2v^4 + v + 2) = 64v(v^2-v-1)^2 + 16v(2v-3)^2 + (8v-9)^2 + 47 > 0. "
                    "N32 (q > 1) further locks J_CKM > 0 and constructive |V_ub|, |V_td| enhancement."
                ),
                "F9_honest_remaining_micro_question": (
                    "Dynamical representation selection of why the k = +1 ribbon factor v = q^(1/2) dresses "
                    "the 1-2 down step a_d specifically (Stage 3A) rather than all four quark steps uniformly. "
                    "Not fake-retired."
                ),
                "F10_retired_into_N32": (
                    "N32 (q > 1 <=> h > 0) simultaneously locks BOTH the solar sign sin^2(theta_12) < 1/3 "
                    "(N32-dual gives 0.3847, excluded by +6.4 sigma) AND the leptonic CP sign J_PMNS < 0 "
                    "(delta_CP ~ 258.3 - 259.1 deg), matching T2K/NOvA preference for sin(delta_CP) < 0."
                ),
                "F10_honest_remaining_binary_choice": (
                    "Reactor-angle closure couples charged-lepton ribbon framing k_e in {0, +1} with F10's "
                    "2-3 sign eps_23 in {+1, -1} into a SINGLE anti-correlated testable binary pair: "
                    "(k_e = 0, eps_23 = +1) -> upper octant sin^2(theta_23) = 0.5574, sin^2(theta_13) = 0.02257, "
                    "sin^2(theta_12) = 0.2991, delta_CP = 258.3 deg; vs "
                    "(k_e = +1, eps_23 = -1, half) -> lower octant sin^2(theta_23) = 0.4539, sin^2(theta_13) = 0.02262, "
                    "sin^2(theta_12) = 0.2963, delta_CP = 259.1 deg. "
                    "Both diagonal opposites (k_e=0, eps_23=-1) [sin^2(theta_13) = 0.01969, -3.9 sigma] and "
                    "(k_e=+1, eps_23=+1) [sin^2(theta_13) = 0.02422 - 0.02500, +3.9 to +5.3 sigma] are excluded "
                    "by Daya Bay / NuFIT 6.0. DUNE / Hyper-Kamiokande atmospheric octant resolution directly selects "
                    "between the two survivors. Not fake-retired."
                ),
            },
            "comparison_boundary_experimental": {
                "role": "experimental_comparison_target_only",
                "note": (
                    "Authoritative published experimental benchmarks strictly isolated from all "
                    "probe assertions and derivation inputs."
                ),
                "sources": {
                    "PDG_2024_CKM_unitarity_fit": {
                        "citation": "S. Navas et al. (Particle Data Group), Phys. Rev. D 110, 030001 (2024), Sec. 12 CKM Quark-Mixing Matrix",
                        "V_ud": {"value": "0.97435", "uncertainty": "0.00016"},
                        "V_us": {"value": "0.22501", "uncertainty": "0.00068"},
                        "V_ub": {"value": "0.003732", "uncertainty": "0.000090"},
                        "V_cd": {"value": "0.22487", "uncertainty": "0.00068"},
                        "V_cs": {"value": "0.97349", "uncertainty": "0.00016"},
                        "V_cb": {"value": "0.04183", "uncertainty": "0.00079"},
                        "V_td": {"value": "0.00858", "uncertainty": "0.00019"},
                        "V_ts": {"value": "0.04111", "uncertainty": "0.00077"},
                        "V_tb": {"value": "0.999118", "uncertainty": "0.000034"},
                        "J_CP": {"value": "3.08e-5", "uncertainty": "0.15e-5"},
                        "sin_2beta": {"value": "0.699", "uncertainty": "0.017"},
                        "gamma_deg": {"value": "65.6", "uncertainty": "1.5"},
                    },
                    "HFLAV_2024_CKM_CP": {
                        "citation": "Heavy Flavor Averaging Group (HFLAV) 2024 Winter/Summer averages (arXiv:2411.18639)",
                        "sin_2beta_b_to_ccs": {"value": "0.708", "uncertainty": "0.011"},
                        "gamma_direct_deg": {"value": "66.4", "uncertainty": "3.0"},
                    },
                    "NuFIT_6_0_2024_NO": {
                        "citation": "I. Esteban et al., NuFIT 6.0 (2024), JHEP 12 (2024) 216 (arXiv:2410.05380), Normal Ordering",
                        "IC24_no_SK_atm": {
                            "sin2_theta13": {"value": "0.02195", "uncertainty": "0.00058"},
                            "sin2_theta12": {"value": "0.308", "uncertainty": "0.012"},
                            "sin2_theta23": {"value": "0.561", "uncertainty": "0.015"},
                            "delta_CP_deg": {"value": "177", "uncertainty": "20"},
                        },
                        "IC19_with_SK_atm": {
                            "sin2_theta13": {"value": "0.02215", "uncertainty": "0.00058"},
                            "sin2_theta12": {"value": "0.308", "uncertainty": "0.012"},
                            "sin2_theta23": {"value": "0.470", "uncertainty": "0.017"},
                            "delta_CP_deg": {"value": "212", "uncertainty": "34"},
                        },
                    },
                    "PDG_2024_PMNS_and_T2K_NOvA": {
                        "citation": "S. Navas et al. (PDG 2024), Sec. 14 Neutrino Masses, Mixing, and Oscillations; T2K+NOvA Joint Analysis (2024)",
                        "PDG_2024_sin2_theta23_NO": {"value": "0.547", "uncertainty": "0.021"},
                        "PDG_2024_theta13_deg": {"value": "8.53", "uncertainty": "0.13"},
                        "T2K_2023_delta_CP_NO_deg": {"value": "246", "uncertainty": "40", "note": "sin(delta_CP) < 0 preferred"},
                    },
                },
            },
        }
        for k, v in data.items():
            wb.add_data(k, v)

        print(f"F9 & F10 Bring Discrete Bits & N32 Orientation Lock ({len(wb.assertions)} assertions):")
        print(f"  SymPy defects       : {sym_total}/5")
        print(f"  Global max resid    : {fmt_short(global_max_resid, 10)}")
        print(f"  Dual mp vs arb diff : {fmt_short(global_max_dual, 10)}")
        print(
            f"  F9 k=+1 / 0 / -1    : |V_us| = {fmt_short(r_kp1['V_us'], 8)} / "
            f"{fmt_short(r_k0['V_us'], 8)} / {fmt_short(r_km1['V_us'], 8)}; "
            f"J_CP = {fmt_short(r_kp1['J_CP'], 7)} (N32-dual: {fmt_short(r_n32_full['J_CP'], 7)})"
        )
        print(
            f"  F10 upper survivor  : s13^2={fmt_short(p_up['s13_sq'], 6)}, "
            f"s12^2={fmt_short(p_up['s12_sq'], 6)}, s23^2={fmt_short(p_up['s23_sq'], 6)}, "
            f"delta={fmt_short(p_up['delta_deg'], 6)} deg"
        )
        print(
            f"  F10 lower survivor  : s13^2={fmt_short(p_rib_dn_half['s13_sq'], 6)}, "
            f"s12^2={fmt_short(p_rib_dn_half['s12_sq'], 6)}, s23^2={fmt_short(p_rib_dn_half['s23_sq'], 6)}, "
            f"delta={fmt_short(p_rib_dn_half['delta_deg'], 6)} deg"
        )
        print(
            f"  F10 N32-dual (up)   : s13^2={fmt_short(p_n32_up['s13_sq'], 6)}, "
            f"s12^2={fmt_short(p_n32_up['s12_sq'], 6)} (>1/3!), s23^2={fmt_short(p_n32_up['s23_sq'], 6)}, "
            f"delta={fmt_short(p_n32_up['delta_deg'], 6)} deg (J>0!)"
        )

        if args.dry_run:
            failed = [a for a in wb.assertions if not a.passed]
            if failed:
                raise SystemExit(f"FAILED assertions: {[a.to_dict() for a in failed]}")
            print(f"Dry-run OK: {len(wb.assertions)}/{len(wb.assertions)} assertions passed.")
        else:
            out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'reads q_0 through q_at() (qou_substrate / q_parameter), which is the proton pin: the stem is not under ideal_muon and QOU_Q0_ANCHOR is unset'})
            print(f"Wrote certified 85-dps witness: {out_path}")


if __name__ == "__main__":
    main()
