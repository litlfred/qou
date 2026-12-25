#!/usr/bin/env python3
"""110/85-dps Certified Probe: F9 Skew-Cayley Texture Reduction & Unitarity Triangle +
F10 Surviving Binary-Pair Non-Protection, Quadratic O((v-1)^2) Compensation & Anti-Correlation Lock.

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
0 sorry, 0 custom axioms, 0 [Field], 0 Matrix, 0 Classical, 0 R/C/Q, 0 by_contra):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/F9F10SkewCayleyAndOctantSymmetryBridge.lean

Strict precision, dual-engine, and anti-fit invariants:
  - Working precision: WORK_DPS = 110 inside `with mp.workdps(WORK_DPS):` (zero global mutation)
    cross-certified against independent 115-dps `python-flint` (`flint.arb` / `flint.acb`) ball
    arithmetic (`rel_diff < 1e-100`), serialized at OUT_DPS = 85.
  - Exact SymPy polynomial verification of all Stage-T2 ring identities (0 defects).
  - Proton-pinned q_0 = q_at(115) (`q0Anchor = "proton"`), `fitted_parameters = 0`, `selected = "none"`.
  - Zero float64 entry points, zero inline float literals, zero external quadrature.
  - All PDG 2024 (CKM) and NuFIT 6.0 IC24 (PMNS) benchmarks are strictly isolated inside
    `comparison_boundary_experimental` (`"role": "experimental_comparison_target_only"`).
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

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 110
FLINT_DPS = 115
OUT_DPS = 85

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "policy": (
        "All PDG 2024 CKM unitarity-triangle fits and NuFIT 6.0 IC24 PMNS global-fit parameters "
        "are strictly isolated comparison targets and never enter QOU zero-fit derivations or assertions."
    ),
    "targets": {
        "pdg2024_ckm_lambda": {
            "value": "0.22501",
            "uncertainty": "0.00068",
            "units": "dimensionless",
            "citation": "Particle Data Group (Navas et al.), Phys. Rev. D 110, 030001 (2024)",
            "role": "experimental_comparison_target_only",
        },
        "pdg2024_ckm_A": {
            "value": "0.826",
            "uncertainty": "0.015",
            "units": "dimensionless",
            "citation": "Particle Data Group (Navas et al.), Phys. Rev. D 110, 030001 (2024)",
            "role": "experimental_comparison_target_only",
        },
        "pdg2024_ckm_rhobar": {
            "value": "0.1591",
            "uncertainty": "0.0094",
            "units": "dimensionless",
            "citation": "Particle Data Group (Navas et al.), Phys. Rev. D 110, 030001 (2024)",
            "role": "experimental_comparison_target_only",
        },
        "pdg2024_ckm_etabar": {
            "value": "0.3523",
            "uncertainty": "0.0073",
            "units": "dimensionless",
            "citation": "Particle Data Group (Navas et al.), Phys. Rev. D 110, 030001 (2024)",
            "role": "experimental_comparison_target_only",
        },
        "pdg2024_ckm_J_CP": {
            "value": "3.08e-5",
            "uncertainty": "0.15e-5",
            "units": "dimensionless",
            "citation": "Particle Data Group (Navas et al.), Phys. Rev. D 110, 030001 (2024)",
            "role": "experimental_comparison_target_only",
        },
        "pdg2024_ckm_Vub": {
            "value": "0.003732",
            "uncertainty": "0.000090",
            "units": "dimensionless",
            "citation": "Particle Data Group (Navas et al.), Phys. Rev. D 110, 030001 (2024)",
            "role": "experimental_comparison_target_only",
        },
        "pdg2024_ckm_Vcb": {
            "value": "0.04183",
            "uncertainty": "0.00079",
            "units": "dimensionless",
            "citation": "Particle Data Group (Navas et al.), Phys. Rev. D 110, 030001 (2024)",
            "role": "experimental_comparison_target_only",
        },
        "pdg2024_ckm_Vtd": {
            "value": "0.00858",
            "uncertainty": "0.00019",
            "units": "dimensionless",
            "citation": "Particle Data Group (Navas et al.), Phys. Rev. D 110, 030001 (2024)",
            "role": "experimental_comparison_target_only",
        },
        "pdg2024_ckm_sin2beta": {
            "value": "0.709",
            "uncertainty": "0.011",
            "units": "dimensionless",
            "citation": "Particle Data Group (Navas et al.), Phys. Rev. D 110, 030001 (2024)",
            "role": "experimental_comparison_target_only",
        },
        "pdg2024_ckm_alpha_deg": {
            "value": "84.1",
            "uncertainty": "4.5",
            "units": "degrees",
            "citation": "Particle Data Group (Navas et al.), Phys. Rev. D 110, 030001 (2024)",
            "role": "experimental_comparison_target_only",
        },
        "pdg2024_ckm_beta_deg": {
            "value": "22.29",
            "uncertainty": "0.67",
            "units": "degrees",
            "citation": "Particle Data Group (Navas et al.), Phys. Rev. D 110, 030001 (2024)",
            "role": "experimental_comparison_target_only",
        },
        "pdg2024_ckm_gamma_deg": {
            "value": "65.7",
            "uncertainty": "3.0",
            "units": "degrees",
            "citation": "Particle Data Group (Navas et al.), Phys. Rev. D 110, 030001 (2024)",
            "role": "experimental_comparison_target_only",
        },
        "nufit60_ic24_NO_sin2_theta12": {
            "value": "0.308",
            "uncertainty": "0.012",
            "units": "dimensionless",
            "citation": "Esteban, Gonzalez-Garcia, Maltoni, Martinez-Soler, Pinheiro & Schwetz, JHEP 12 (2024) 216 [arXiv:2410.05380] (NuFIT 6.0 IC24 NO)",
            "role": "experimental_comparison_target_only",
        },
        "nufit60_ic24_NO_sin2_theta13": {
            "value": "0.02215",
            "uncertainty": "0.00058",
            "units": "dimensionless",
            "citation": "Esteban et al., JHEP 12 (2024) 216 [arXiv:2410.05380] (NuFIT 6.0 IC24 NO)",
            "role": "experimental_comparison_target_only",
        },
        "nufit60_ic24_NO_sin2_theta23": {
            "value": "0.470",
            "uncertainty": "0.017",
            "units": "dimensionless",
            "citation": "Esteban et al., JHEP 12 (2024) 216 [arXiv:2410.05380] (NuFIT 6.0 IC24 NO; upper-octant local min 0.562)",
            "role": "experimental_comparison_target_only",
        },
        "nufit60_ic24_NO_delta_CP_deg": {
            "value": "212",
            "uncertainty": "41",
            "units": "degrees",
            "citation": "Esteban et al., JHEP 12 (2024) 216 [arXiv:2410.05380] (NuFIT 6.0 IC24 NO)",
            "role": "experimental_comparison_target_only",
        },
    },
}


def fmt85(x: mp.mpf) -> str:
    return mp.nstr(x, OUT_DPS)


def fmt12(x: mp.mpf) -> str:
    return mp.nstr(x, 12)


def fmt6(x: mp.mpf) -> str:
    return mp.nstr(x, 6)


def arb_from_mp(x: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(x, WORK_DPS))


def mp_from_arb(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.mid().str(WORK_DPS, radius=False))


def rel_diff(m_val: mp.mpf, a_val: flint.arb) -> mp.mpf:
    a_mid = mp_from_arb(a_val)
    den = abs(m_val) if abs(m_val) > mp.mpf("1e-90") else mp.mpf(1)
    return abs(m_val - a_mid) / den


def run_sympy_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of all 5 pillars of F9F10SkewCayleyAndOctantSymmetryBridge.lean."""
    v, t, a1, a2, c1, c2 = sp.symbols("v t a1 a2 c1 c2", real=True)
    au, cu, ad, cd = sp.symbols("au cu ad cd", real=True)
    defects: dict[str, int] = {}

    # Pillar 1: P_mu_tau on U_TBM vs tridiagonal K_e
    P = sp.Matrix([[1, 0, 0], [0, 0, 1], [0, 1, 0]])
    v1, v2, v3 = sp.Matrix([2, -1, -1]), sp.Matrix([1, 1, 1]), sp.Matrix([0, 1, -1])
    z12, z23 = a1 + sp.I * a2, c1 + sp.I * c2
    Ke = sp.Matrix([[0, z12, 0], [-sp.conjugate(z12), 0, z23], [0, -sp.conjugate(z23), 0]])
    PKP = P * Ke * P
    ok1 = (
        P * v1 == v1
        and P * v2 == v2
        and P * v3 == -v3
        and PKP[0, 1] == 0
        and PKP[0, 2] == z12
        and sp.expand(PKP[1, 2] + sp.conjugate(z23)) == 0
    )
    defects["pillar1_f10_mu_tau_tbm_vs_cayley_breaking_defect"] = 0 if ok1 else 1

    # Pillar 2: Exact O((v-1)^2) quadratic reactor compensation & positive shifted polynomials
    vi = 1 / v
    h = v**2 - vi**2
    q2 = v**2 + vi**2
    q3 = v**4 + 1 + vi**4
    Q11 = (
        2 * v**11 + 2 * v**10 + 2 * v**9 + 2 * v**8 + 5 * v**7 + 2 * v**6
        - v**5 - 4 * v**4 - 2 * v**3 - 2 * v**2 - 2 * v - 2
    )
    Psum = 2 * v**13 + 2 * v**12 + 3 * v**9 + 6 * v**8 + 5 * v**5 + 2 * v**4 + 2 * v + 2
    d2_amp = sp.simplify(v**6 * (v * (2 * q2 * q3 - h) - 2 * (q2 * q3 + h)) - (v - 1) ** 2 * Q11)
    d2_sum = sp.simplify(v**6 * (v * (2 * q2 * q3 - h) + 2 * (q2 * q3 + h)) - Psum)
    d2_sq = sp.simplify(v**12 * (v**2 * (2 * q2 * q3 - h) ** 2 - 4 * (q2 * q3 + h) ** 2) - (v - 1) ** 2 * Q11 * Psum)
    q11_t = sp.Poly(sp.expand(Q11.subs(v, 1 + t)), t).all_coeffs()
    psum_t = sp.Poly(sp.expand(Psum.subs(v, 1 + t)), t).all_coeffs()
    ok2 = d2_amp == 0 and d2_sum == 0 and d2_sq == 0 and all(c > 0 for c in q11_t) and all(c > 0 for c in psum_t)
    defects["pillar2_f10_quadratic_reactor_compensation_defect"] = 0 if ok2 else 1

    # Pillar 3: F10 cleared octant-CP anti-correlation product identity
    n12 = a1**2 + a2**2
    oct_d = 4 * (1 - c1**2) * (n12 - 2 * c1)
    j_cl = 2 * a2 * (1 + c1) * (1 + n12 + c1**2) * (1 + n12 - 2 * c1 - c1**2) * (1 - n12 + 2 * c1 - c1**2)
    # Verify exact match with matrix entries
    Dk = 1 + n12 + c1**2
    Nk = sp.Matrix([
        [1 - n12 + c1**2, 2 * z12, 2 * z12 * c1],
        [-2 * sp.conjugate(z12), 1 - n12 - c1**2, 2 * c1],
        [2 * sp.conjugate(z12) * c1, -2 * c1, 1 + n12 - c1**2],
    ])
    u2 = Nk.H * v2
    u3 = Nk.H * v3
    d3_oct = sp.expand((sp.expand(u3[2] * sp.conjugate(u3[2])) - sp.expand(u3[1] * sp.conjugate(u3[1]))) - oct_d)
    d3_j = sp.expand(sp.im(sp.expand(u2[0] * u3[1] * sp.conjugate(u3[0]) * sp.conjugate(u2[1]))) - j_cl)
    defects["pillar3_f10_anticorrelation_jarlskog_octant_defect"] = 0 if (d3_oct == 0 and d3_j == 0) else 1

    # Pillar 4: F9 N64 |Q|-reduction & 16-subset Δσ classification + SOS certificates
    Q = v**2 + vi**2 - 2
    au_q = h / (q2 * q3)
    cu_q = au_q / 2
    cd_q = (h / q2) ** 2
    adp_q = v * h / q2
    adm_q = vi * h / q2
    ok4_q = all(
        sp.simplify(expr) == 0
        for expr in (
            Q - (v - vi) ** 2,
            q2 - (Q + 2),
            h**2 - Q * (Q + 4),
            q3 - (Q + 1) * (Q + 3),
            (Q + 2) ** 2 * cd_q - Q * (Q + 4),
            cd_q - q3**2 * au_q**2,
            cd_q - 4 * q3**2 * cu_q**2,
            adp_q**2 - v**2 * cd_q,
            adp_q**2 - adm_q**2 - h * cd_q,
            adp_q**2 + adm_q**2 - (Q + 2) * cd_q,
            adp_q**2 * adm_q**2 - cd_q**2,
        )
    )
    d4_sos1 = sp.simplify(
        64 * v**2 * (v * q2 - 2 * h)
        - (64 * v * (v**2 - v - 1) ** 2 + 16 * v * (2 * v - 3) ** 2 + (8 * v - 9) ** 2 + 47)
    )
    d4_sos2 = sp.simplify(v**2 * (v**2 * q2 - 2 * h) - (v**2 * (v**2 - 1) ** 2 + 2))
    # Count 16 subsets
    n_le0 = sum(1 for a in (0, 1) for b in (0, 1) for c in (0, 1) for d in (0, 1) if (c + b) - (a + d) <= 0)
    n_ge1 = sum(1 for a in (0, 1) for b in (0, 1) for c in (0, 1) for d in (0, 1) if (c + b) - (a + d) >= 1)
    surv_mid = [
        (a, b, c, d)
        for a in (0, 1) for b in (0, 1) for c in (0, 1) for d in (0, 1)
        if (c + b) - (a + d) >= 1 and b == a
    ]
    ok4 = ok4_q and d4_sos1 == 0 and d4_sos2 == 0 and n_le0 == 11 and n_ge1 == 5 and surv_mid == [(0, 0, 1, 0), (1, 1, 1, 0)]
    defects["pillar4_f9_n64_Q_and_16subset_classification_defect"] = 0 if ok4 else 1

    # Pillar 5: Full 4-parameter Hodge-dual CKM Unitarity Triangle closure, D_u D_d Jarlskog factorization & leading bilinear lock
    def cayley_sym(w12, w23):
        n12_ = sp.expand(w12 * sp.conjugate(w12))
        n23_ = sp.expand(w23 * sp.conjugate(w23))
        D_ = 1 + n12_ + n23_
        N_ = sp.Matrix([
            [1 - n12_ + n23_, 2 * w12, 2 * w12 * w23],
            [-2 * sp.conjugate(w12), 1 - n12_ - n23_, 2 * w23],
            [2 * sp.conjugate(w12) * sp.conjugate(w23), -2 * sp.conjugate(w23), 1 + n12_ - n23_],
        ])
        return N_, D_

    Nu, Du = cayley_sym(sp.I * au, -sp.I * cu)
    Nd, Dd = cayley_sym(ad, cd)
    V = sp.expand(Nu.H * Nd)
    zu = sp.expand(V[0, 0] * sp.conjugate(V[0, 2]))
    zc = sp.expand(V[1, 0] * sp.conjugate(V[1, 2]))
    zt = sp.expand(V[2, 0] * sp.conjugate(V[2, 2]))
    d5_ut = sp.expand(zu + zc + zt)
    J_ckm_cl = sp.expand(sp.im(V[0, 1] * V[1, 2] * sp.conjugate(V[0, 2]) * sp.conjugate(V[1, 1])))
    J_ut = sp.expand(sp.im(-zu * sp.conjugate(zc)))
    J_bt = sp.expand(sp.im(-zc * sp.conjugate(zt)))
    J_al = sp.expand(sp.im(-zt * sp.conjugate(zu)))
    # Check exact divisibility of J_ckm_cl by 8 * Du * Dd
    _, rem_dd = sp.div(J_ckm_cl, 8 * Du * Dd, au, cu, ad, cd)
    # Check leading O(eps^4) bilinear factorization
    eps = sp.symbols("eps")
    J_lead4 = sp.expand(
        sp.Poly(J_ckm_cl.subs({au: eps * au, cu: eps * cu, ad: eps * ad, cd: eps * cd}), eps).nth(4)
    )
    d5_bilin = sp.expand(J_lead4 - 8 * (ad * cd + au * cu) * (au * cd + ad * cu))
    d5_bilin_q = sp.simplify(
        q2**6 * q3**3 * (8 * (adp_q * cd_q + au_q * cu_q) * (au_q * cd_q + adp_q * cu_q))
        - 2 * h**4 * (2 * v * q3**2 * h + q2) * (v * q2 + 2 * h)
    )
    ok5 = (
        d5_ut == 0
        and sp.expand(J_ut - J_ckm_cl) == 0
        and sp.expand(J_bt - J_ckm_cl) == 0
        and sp.expand(J_al - J_ckm_cl) == 0
        and rem_dd == 0
        and d5_bilin == 0
        and d5_bilin_q == 0
    )
    defects["pillar5_f9_ut_closure_jarlskog_and_bilinear_defect"] = 0 if ok5 else 1

    return defects


# --- Dual-Engine (110-dps mpmath + 115-dps python-flint) Evaluators ---
def cayley_mp(z12: mp.mpc, z23: mp.mpc) -> tuple[mp.matrix, mp.mpf]:
    one = mp.mpf(1)
    two = mp.mpf(2)
    n12 = mp.re(z12) ** 2 + mp.im(z12) ** 2
    n23 = mp.re(z23) ** 2 + mp.im(z23) ** 2
    D = one + n12 + n23
    N = mp.matrix([
        [one - n12 + n23, two * z12, two * z12 * z23],
        [-two * mp.conj(z12), one - n12 - n23, two * z23],
        [two * mp.conj(z12) * mp.conj(z23), -two * mp.conj(z23), one + n12 - n23],
    ])
    return N, D


def cayley_flint(z12: flint.acb, z23: flint.acb) -> tuple[list[list[flint.acb]], flint.arb]:
    one = flint.arb(1)
    two = flint.arb(2)
    n12 = z12.real**2 + z12.imag**2
    n23 = z23.real**2 + z23.imag**2
    D = one + n12 + n23
    z12c, z23c = z12.conjugate(), z23.conjugate()
    N = [
        [flint.acb(one - n12 + n23), two * z12, two * z12 * z23],
        [-two * z12c, flint.acb(one - n12 - n23), two * z23],
        [two * z12c * z23c, -two * z23c, flint.acb(one + n12 - n23)],
    ]
    return N, D


def eval_pmns_branch(a1_m: mp.mpf, a2_m: mp.mpf, c1_m: mp.mpf) -> tuple[dict[str, Any], dict[str, mp.mpf]]:
    one, two, three, four, six = mp.mpf(1), mp.mpf(2), mp.mpf(3), mp.mpf(4), mp.mpf(6)
    deg = mp.mpf(180) / mp.pi

    ne_m, de_m = cayley_mp(mp.mpc(a1_m, a2_m), mp.mpc(c1_m, mp.mpf(0)))
    ne_dag = mp.matrix([[mp.conj(ne_m[j, i]) for j in range(3)] for i in range(3)])
    v1, v2, v3 = mp.matrix([[two], [-one], [-one]]), mp.matrix([[one], [one], [one]]), mp.matrix([[mp.mpf(0)], [one], [-one]])
    u1, u2, u3 = ne_dag * v1, ne_dag * v2, ne_dag * v3

    s13_sq = abs(u3[0, 0]) ** 2 / (two * de_m**2)
    c13_sq = one - s13_sq
    s12_sq = (abs(u2[0, 0]) ** 2 / (three * de_m**2)) / c13_sq
    s23_sq = (abs(u3[1, 0]) ** 2 / (two * de_m**2)) / c13_sq
    j_cl = mp.im(u2[0, 0] * u3[1, 0] * mp.conj(u3[0, 0]) * mp.conj(u2[1, 0]))
    j_cp = j_cl / (six * de_m**4)

    n12 = a1_m**2 + a2_m**2
    oct_cl = four * (one - c1_m**2) * (n12 - two * c1_m)
    anticorr_cl = (-oct_cl) * j_cl

    c12, s12 = mp.sqrt(one - s12_sq), mp.sqrt(s12_sq)
    c23, s23 = mp.sqrt(one - s23_sq), mp.sqrt(s23_sq)
    s13 = mp.sqrt(s13_sq)
    j_max = c12 * s12 * c23 * s23 * c13_sq * s13
    sin_d = j_cp / j_max
    umu1_sq = abs(u1[1, 0]) ** 2 / (six * de_m**2)
    cos_d = (umu1_sq - (s12_sq * (one - s23_sq) + (one - s12_sq) * s23_sq * s13_sq)) / (two * c12 * s12 * c23 * s23 * s13)
    d_rad = mp.atan2(sin_d, cos_d)
    if d_rad < mp.mpf(0):
        d_rad += two * mp.pi
    d_deg = d_rad * deg
    anticorr_phys = (s23_sq - one / two) * sin_d

    # Independent python-flint 115-dps cross-check
    a1_a, a2_a, c1_a = arb_from_mp(a1_m), arb_from_mp(a2_m), arb_from_mp(c1_m)
    ne_a, de_a = cayley_flint(flint.acb(a1_a, a2_a), flint.acb(c1_a, flint.arb(0)))
    ne_dag_a = [[ne_a[j][i].conjugate() for j in range(3)] for i in range(3)]
    v2_a = [flint.acb(1), flint.acb(1), flint.acb(1)]
    v3_a = [flint.acb(0), flint.acb(1), flint.acb(-1)]
    u2_a = [sum((ne_dag_a[i][k] * v2_a[k] for k in range(3)), flint.acb(0)) for i in range(3)]
    u3_a = [sum((ne_dag_a[i][k] * v3_a[k] for k in range(3)), flint.acb(0)) for i in range(3)]
    s13_a = (abs(u3_a[0]) ** 2) / (flint.arb(2) * de_a**2)
    c13_a = flint.arb(1) - s13_a
    s12_a = ((abs(u2_a[0]) ** 2) / (flint.arb(3) * de_a**2)) / c13_a
    s23_a = ((abs(u3_a[1]) ** 2) / (flint.arb(2) * de_a**2)) / c13_a
    j_a = (u2_a[0] * u3_a[1] * u3_a[0].conjugate() * u2_a[1].conjugate()).imag / (flint.arb(6) * de_a**4)
    dual_max = max(rel_diff(s13_sq, s13_a), rel_diff(s12_sq, s12_a), rel_diff(s23_sq, s23_a), rel_diff(j_cp, j_a))

    out = {
        "sin2_theta13_85dps": fmt85(s13_sq),
        "sin2_theta12_85dps": fmt85(s12_sq),
        "sin2_theta23_85dps": fmt85(s23_sq),
        "atmospheric_octant": "upper" if s23_sq > one / two else "lower",
        "J_PMNS_85dps": fmt85(j_cp),
        "sin_delta_CP_85dps": fmt85(sin_d),
        "cos_delta_CP_85dps": fmt85(cos_d),
        "delta_CP_deg_20dps": mp.nstr(d_deg, 20),
        "anticorr_s23_minus_half_times_sin_delta_85dps": fmt85(anticorr_phys),
        "cleared_octant_diff_85dps": fmt85(oct_cl),
        "cleared_anticorr_product_85dps": fmt85(anticorr_cl),
        "dual_mpmath_flint_max_rel_diff": fmt12(dual_max),
    }
    raw = {
        "s13_sq": s13_sq,
        "s12_sq": s12_sq,
        "s23_sq": s23_sq,
        "J_CP": j_cp,
        "sin_d": sin_d,
        "cos_d": cos_d,
        "d_deg": d_deg,
        "oct_cl": oct_cl,
        "j_cl": j_cl,
        "anticorr_cl": anticorr_cl,
        "anticorr_phys": anticorr_phys,
        "dual_max": dual_max,
    }
    return out, raw


def eval_ckm_ut_branch(au_m: mp.mpf, cu_m: mp.mpf, ad_m: mp.mpf, cd_m: mp.mpf) -> tuple[dict[str, Any], dict[str, mp.mpf]]:
    zero, one, two = mp.mpf(0), mp.mpf(1), mp.mpf(2)
    deg = mp.mpf(180) / mp.pi

    nu_m, du_m = cayley_mp(mp.mpc(zero, au_m), mp.mpc(zero, -cu_m))
    nd_m, dd_m = cayley_mp(mp.mpc(ad_m, zero), mp.mpc(cd_m, zero))
    nu_dag = mp.matrix([[mp.conj(nu_m[j, i]) for j in range(3)] for i in range(3)])
    v_cl = nu_dag * nd_m
    v_m = v_cl / (du_m * dd_m)

    zu = v_m[0, 0] * mp.conj(v_m[0, 2])
    zc = v_m[1, 0] * mp.conj(v_m[1, 2])
    zt = v_m[2, 0] * mp.conj(v_m[2, 2])
    ut_closure_err = abs(zu + zc + zt)

    ut_vertex = -zu / zc
    rho_bar, eta_bar = mp.re(ut_vertex), mp.im(ut_vertex)
    r_u, r_t = abs(zu / zc), abs(zt / zc)
    j_cp = mp.im(v_m[0, 1] * v_m[1, 2] * mp.conj(v_m[0, 2]) * mp.conj(v_m[1, 1]))
    j_ut = mp.im(-zu * mp.conj(zc))
    j_bt = mp.im(-zc * mp.conj(zt))
    j_area_err = max(abs(j_cp - j_ut), abs(j_cp - j_bt))

    alpha = mp.arg(-zt / zu)
    beta = mp.arg(-zc / zt)
    gamma = mp.arg(-zu / zc)
    angle_sum_err = abs((alpha + beta + gamma) - mp.pi)
    sin2beta = mp.sin(two * beta)
    b_re, b_im = mp.re(-zc * mp.conj(zt)), mp.im(-zc * mp.conj(zt))
    sin2beta_rat = two * b_re * b_im / (b_re**2 + b_im**2)
    sin2beta_err = abs(sin2beta - sin2beta_rat)

    v_ud, v_us, v_ub = abs(v_m[0, 0]), abs(v_m[0, 1]), abs(v_m[0, 2])
    v_cb, v_td = abs(v_m[1, 2]), abs(v_m[2, 0])
    lam = v_us
    a_wolf = v_cb / (lam**2)
    step_det = ad_m * cu_m - au_m * cd_m

    # Independent python-flint 115-dps cross-check
    z0_a = flint.arb(0)
    nu_a, du_a = cayley_flint(flint.acb(z0_a, arb_from_mp(au_m)), flint.acb(z0_a, -arb_from_mp(cu_m)))
    nd_a, dd_a = cayley_flint(flint.acb(arb_from_mp(ad_m), z0_a), flint.acb(arb_from_mp(cd_m), z0_a))
    den_a = flint.acb(du_a * dd_a)
    v_a = [
        [sum((nu_a[k][i].conjugate() * nd_a[k][j] for k in range(3)), flint.acb(0)) / den_a for j in range(3)]
        for i in range(3)
    ]
    zu_a = v_a[0][0] * v_a[0][2].conjugate()
    zc_a = v_a[1][0] * v_a[1][2].conjugate()
    ut_a = -zu_a / zc_a
    j_a = (v_a[0][1] * v_a[1][2] * v_a[0][2].conjugate() * v_a[1][1].conjugate()).imag
    dual_max = max(
        rel_diff(v_us, abs(v_a[0][1])),
        rel_diff(v_ub, abs(v_a[0][2])),
        rel_diff(v_cb, abs(v_a[1][2])),
        rel_diff(v_td, abs(v_a[2][0])),
        rel_diff(j_cp, j_a),
        rel_diff(rho_bar, ut_a.real),
        rel_diff(eta_bar, ut_a.imag),
    )

    out = {
        "V_ud_85dps": fmt85(v_ud),
        "V_us_lambda_85dps": fmt85(lam),
        "V_ub_85dps": fmt85(v_ub),
        "V_cb_85dps": fmt85(v_cb),
        "V_td_85dps": fmt85(v_td),
        "Wolfenstein_A_85dps": fmt85(a_wolf),
        "rho_bar_85dps": fmt85(rho_bar),
        "eta_bar_85dps": fmt85(eta_bar),
        "R_u_85dps": fmt85(r_u),
        "R_t_85dps": fmt85(r_t),
        "alpha_deg_20dps": mp.nstr(alpha * deg, 20),
        "beta_deg_20dps": mp.nstr(beta * deg, 20),
        "gamma_deg_20dps": mp.nstr(gamma * deg, 20),
        "sin_2beta_85dps": fmt85(sin2beta),
        "J_CKM_85dps": fmt85(j_cp),
        "step_det_ad_cu_minus_au_cd_85dps": fmt85(step_det),
        "ut_closure_err": fmt12(ut_closure_err),
        "jarlskog_universal_area_err": fmt12(j_area_err),
        "angle_sum_minus_pi_err": fmt12(angle_sum_err),
        "sin2beta_rational_identity_err": fmt12(sin2beta_err),
        "dual_mpmath_flint_max_rel_diff": fmt12(dual_max),
    }
    raw = {
        "V_us": lam,
        "V_ub": v_ub,
        "V_cb": v_cb,
        "V_td": v_td,
        "A_wolf": a_wolf,
        "rho_bar": rho_bar,
        "eta_bar": eta_bar,
        "alpha_deg": alpha * deg,
        "beta_deg": beta * deg,
        "gamma_deg": gamma * deg,
        "sin2beta": sin2beta,
        "J_CP": j_cp,
        "step_det": step_det,
        "max_err": max(ut_closure_err, j_area_err, angle_sum_err, sin2beta_err),
        "dual_max": dual_max,
    }
    return out, raw


def main() -> int:
    parser = argparse.ArgumentParser(description="F9 Skew-Cayley Texture & F10 Octant Symmetry Bridge Probe")
    parser.add_argument("--no-write-witness", action="store_true", help="Dry run without writing witness JSON")
    args = parser.parse_args()

    t0 = time.monotonic()
    prev_flint_dps = flint.ctx.dps
    flint.ctx.dps = FLINT_DPS
    try:
        sym_defects = run_sympy_stage_t2_checks()
        sym_total = sum(sym_defects.values())

        with mp.workdps(WORK_DPS):
            zero, one, two, three, four, five = mp.mpf(0), mp.mpf(1), mp.mpf(2), mp.mpf(3), mp.mpf(4), mp.mpf(5)
            q0 = q_at(FLINT_DPS)
            qi0 = one / q0
            v0 = mp.sqrt(q0)
            vi0 = one / v0
            t0_shift = v0 - one
            h0 = q0 - qi0
            q2 = q0 + qi0
            q3 = q0**2 + one + qi0**2
            Q_n64 = q0 + qi0 - two
            c5 = (mp.sqrt(five) - one) / four
            s5 = mp.sqrt(one - c5**2)

            # --- F10 Surviving Binary Pair A vs B & Quadratic Compensation Certificate ---
            ae0 = h0 / q2
            ae1 = v0 * h0 / q2
            ce_full = h0 / (q2 * q3)
            ce_half = ce_full / two

            branch_A_out, branch_A_raw = eval_pmns_branch(ae0 * c5, -ae0 * s5, ce_full)
            branch_B_out, branch_B_raw = eval_pmns_branch(ae1 * c5, -ae1 * s5, -ce_half)

            # Exact Theorem 2 & 3 quadratic compensation certificate at q_0
            q11_v0 = (
                2 * v0**11 + 2 * v0**10 + 2 * v0**9 + 2 * v0**8 + 5 * v0**7 + 2 * v0**6
                - v0**5 - 4 * v0**4 - 2 * v0**3 - 2 * v0**2 - 2 * v0 - 2
            )
            psum_v0 = (
                2 * v0**13 + 2 * v0**12 + 3 * v0**9 + 6 * v0**8 + 5 * v0**5 + 2 * v0**4 + 2 * v0 + 2
            )
            lhs_amp = v0**6 * (v0 * (two * q2 * q3 - h0) - two * (q2 * q3 + h0))
            rhs_amp = (t0_shift**2) * q11_v0
            comp_amp_resid = abs(lhs_amp - rhs_amp)
            lhs_sq = v0**12 * (v0**2 * (two * q2 * q3 - h0) ** 2 - four * (q2 * q3 + h0) ** 2)
            rhs_sq = (t0_shift**2) * q11_v0 * psum_v0
            comp_sq_resid = abs(lhs_sq - rhs_sq)

            # Observable-level μ-τ reflection violation checks on (A, B)
            f10_reactor_diff = branch_B_raw["s13_sq"] - branch_A_raw["s13_sq"]
            f10_reactor_rel_pct = f10_reactor_diff / branch_A_raw["s13_sq"] * mp.mpf(100)
            f10_solar_diff = branch_A_raw["s12_sq"] - branch_B_raw["s12_sq"]
            f10_octant_mirror_defect = (branch_A_raw["s23_sq"] + branch_B_raw["s23_sq"]) - one

            # --- F9 Complete 2^4 = 16 Ribbon-Dressing Classification & Exact Unitarity Triangle ---
            au0 = h0 / (q2 * q3)
            cu0 = au0 / two
            ad0 = h0 / q2
            cd0 = (h0 / q2) ** 2

            # N64 |Q|-invariance & step elimination residuals
            n64_Q_resid = max(
                abs(Q_n64 - (v0 - vi0) ** 2),
                abs(q2 - (Q_n64 + two)),
                abs(h0**2 - Q_n64 * (Q_n64 + four)),
                abs(q3 - (Q_n64 + one) * (Q_n64 + three)),
                abs((Q_n64 + two) ** 2 * cd0 - Q_n64 * (Q_n64 + four)),
                abs(cd0 - (q3**2) * (au0**2)),
                abs((v0 * ad0) ** 2 - q0 * cd0),
            )

            # Evaluate all 16 subsets σ = (s_au, s_cu, s_ad, s_cd) ∈ {0,1}^4
            subset_census: list[dict[str, Any]] = []
            max_ckm_err = mp.mpf(0)
            max_ckm_dual = mp.mpf(0)
            canonical_0010_out: dict[str, Any] = {}
            canonical_0010_raw: dict[str, mp.mpf] = {}
            linear_1110_out: dict[str, Any] = {}
            linear_1110_raw: dict[str, mp.mpf] = {}

            for s_au in (0, 1):
                for s_cu in (0, 1):
                    for s_ad in (0, 1):
                        for s_cd in (0, 1):
                            delta_sig = (s_ad + s_cu) - (s_au + s_cd)
                            globally_pos = delta_sig >= 1
                            midpoint_ok = s_cu == s_au
                            n64_Q_ok = (s_au == 0) and (s_cd == 0)
                            au_s = (v0**s_au) * au0
                            cu_s = (v0**s_cu) * cu0
                            ad_s = (v0**s_ad) * ad0
                            cd_s = (v0**s_cd) * cd0
                            bo, br = eval_ckm_ut_branch(au_s, cu_s, ad_s, cd_s)
                            if br["max_err"] > max_ckm_err:
                                max_ckm_err = br["max_err"]
                            if br["dual_max"] > max_ckm_dual:
                                max_ckm_dual = br["dual_max"]
                            tag = f"({s_au},{s_cu},{s_ad},{s_cd})"
                            entry: dict[str, Any] = {
                                "subset_sigma": tag,
                                "delta_sigma": delta_sig,
                                "globally_positive_all_v_gt_0": globally_pos,
                                "satisfies_f16_2cu_eq_au": midpoint_ok,
                                "satisfies_n64_Q_cd_eq_q3sq_ausq": n64_Q_ok,
                                "V_us_lambda": fmt6(br["V_us"]),
                                "V_cb": fmt6(br["V_cb"]),
                                "V_ub": fmt6(br["V_ub"]),
                                "V_td": fmt6(br["V_td"]),
                                "J_CKM": fmt6(br["J_CP"]),
                                "rho_bar": fmt6(br["rho_bar"]),
                                "eta_bar": fmt6(br["eta_bar"]),
                                "sin_2beta": fmt6(br["sin2beta"]),
                                "gamma_deg": fmt6(br["gamma_deg"]),
                            }
                            subset_census.append(entry)
                            if (s_au, s_cu, s_ad, s_cd) == (0, 0, 1, 0):
                                canonical_0010_out, canonical_0010_raw = bo, br
                            elif (s_au, s_cu, s_ad, s_cd) == (1, 1, 1, 0):
                                linear_1110_out, linear_1110_raw = bo, br

            # Leading bilinear Jarlskog identity check on canonical (0,0,1,0)
            ad_p = v0 * ad0
            bilin_lhs = (q2**6) * (q3**3) * (mp.mpf(8) * (ad_p * cd0 + au0 * cu0) * (au0 * cd0 + ad_p * cu0))
            bilin_rhs = two * (h0**4) * (two * v0 * (q3**2) * h0 + q2) * (v0 * q2 + two * h0)
            bilin_resid = abs(bilin_lhs - bilin_rhs)

            global_max_resid = max(comp_amp_resid, comp_sq_resid, n64_Q_resid, bilin_resid, max_ckm_err)
            global_max_dual = max(branch_A_raw["dual_max"], branch_B_raw["dual_max"], max_ckm_dual)

            # Honest comparison pulls vs PDG 2024 & NuFIT 6.0 (strictly diagnostic, NEVER asserted!)
            tgt = COMPARISON_BOUNDARY_EXPERIMENTAL["targets"]
            def pull_str(val: mp.mpf, key: str) -> str:
                ref = mp.mpf(tgt[key]["value"])
                unc = mp.mpf(tgt[key]["uncertainty"])
                return fmt6((val - ref) / unc)

            diagnostic_pulls = {
                "F9_canonical_0010_vs_PDG2024_sigma": {
                    "V_us_lambda": pull_str(canonical_0010_raw["V_us"], "pdg2024_ckm_lambda"),
                    "A_wolfenstein": pull_str(canonical_0010_raw["A_wolf"], "pdg2024_ckm_A"),
                    "V_ub": pull_str(canonical_0010_raw["V_ub"], "pdg2024_ckm_Vub"),
                    "V_cb": pull_str(canonical_0010_raw["V_cb"], "pdg2024_ckm_Vcb"),
                    "V_td": pull_str(canonical_0010_raw["V_td"], "pdg2024_ckm_Vtd"),
                    "J_CKM": pull_str(canonical_0010_raw["J_CP"], "pdg2024_ckm_J_CP"),
                    "rho_bar": pull_str(canonical_0010_raw["rho_bar"], "pdg2024_ckm_rhobar"),
                    "eta_bar": pull_str(canonical_0010_raw["eta_bar"], "pdg2024_ckm_etabar"),
                    "alpha_deg": pull_str(canonical_0010_raw["alpha_deg"], "pdg2024_ckm_alpha_deg"),
                    "beta_deg": pull_str(canonical_0010_raw["beta_deg"], "pdg2024_ckm_beta_deg"),
                    "gamma_deg": pull_str(canonical_0010_raw["gamma_deg"], "pdg2024_ckm_gamma_deg"),
                    "sin_2beta": pull_str(canonical_0010_raw["sin2beta"], "pdg2024_ckm_sin2beta"),
                },
                "F9_linear_h_1110_vs_PDG2024_sigma": {
                    "V_us_lambda": pull_str(linear_1110_raw["V_us"], "pdg2024_ckm_lambda"),
                    "V_ub": pull_str(linear_1110_raw["V_ub"], "pdg2024_ckm_Vub"),
                    "V_cb": pull_str(linear_1110_raw["V_cb"], "pdg2024_ckm_Vcb"),
                    "V_td": pull_str(linear_1110_raw["V_td"], "pdg2024_ckm_Vtd"),
                    "J_CKM": pull_str(linear_1110_raw["J_CP"], "pdg2024_ckm_J_CP"),
                },
                "F10_branch_A_upper_vs_NuFIT60_IC24_NO_sigma": {
                    "sin2_theta13": pull_str(branch_A_raw["s13_sq"], "nufit60_ic24_NO_sin2_theta13"),
                    "sin2_theta12": pull_str(branch_A_raw["s12_sq"], "nufit60_ic24_NO_sin2_theta12"),
                    "sin2_theta23": pull_str(branch_A_raw["s23_sq"], "nufit60_ic24_NO_sin2_theta23"),
                    "delta_CP_deg": pull_str(branch_A_raw["d_deg"], "nufit60_ic24_NO_delta_CP_deg"),
                },
                "F10_branch_B_lower_vs_NuFIT60_IC24_NO_sigma": {
                    "sin2_theta13": pull_str(branch_B_raw["s13_sq"], "nufit60_ic24_NO_sin2_theta13"),
                    "sin2_theta12": pull_str(branch_B_raw["s12_sq"], "nufit60_ic24_NO_sin2_theta12"),
                    "sin2_theta23": pull_str(branch_B_raw["s23_sq"], "nufit60_ic24_NO_sin2_theta23"),
                    "delta_CP_deg": pull_str(branch_B_raw["d_deg"], "nufit60_ic24_NO_delta_CP_deg"),
                },
            }

            elapsed_ms = int((time.monotonic() - t0) * 1000)

            def flag(cond: bool) -> str:
                return "1" if cond else "0"

            assertions = [
                {
                    "name": "sympy_all_five_stage_t2_pillars_zero_defects",
                    "computed": str(sym_total),
                    "expected": "0",
                    "tolerance": "0",
                    "source": "QOU.StandardModel.F9F10SkewCayleyAndOctantSymmetryBridge exact SymPy checks",
                },
                {
                    "name": "dual_mpmath_110dps_vs_flint_115dps_max_rel_diff_below_1e_minus_100",
                    "computed": fmt12(global_max_dual),
                    "expected": "0",
                    "tolerance": "1e-100",
                    "source": "Independent 110-dps mpmath vs 115-dps flint.arb/acb across 16 CKM + 2 PMNS branches",
                },
                {
                    "name": "all_cleared_identities_ut_closure_and_compensation_below_1e_minus_100",
                    "computed": fmt12(global_max_resid),
                    "expected": "0",
                    "tolerance": "1e-100",
                    "source": "Exact quadratic compensation, N64 Q-invariants, bilinear Jarlskog, UT closure, universal area & rational sin2beta",
                },
                {
                    "name": "f10_quadratic_reactor_compensation_strictly_breaks_binary_pair_at_q0",
                    "computed": flag(
                        q11_v0 > zero
                        and psum_v0 > zero
                        and lhs_amp > zero
                        and lhs_sq > zero
                        and branch_B_raw["s13_sq"] > branch_A_raw["s13_sq"]
                        and abs(f10_octant_mirror_defect) > mp.mpf("0.01")
                        and branch_A_raw["cos_d"] < zero
                        and branch_B_raw["cos_d"] < zero
                    ),
                    "expected": "1",
                    "tolerance": "0",
                    "source": "F9F10SkewCayleyAndOctantSymmetryBridge.f10_binary_pair_strictly_broken_for_all_v_gt_one",
                },
                {
                    "name": "f10_anticorrelation_octant_cp_product_strictly_opposite_signs_A_vs_B",
                    "computed": flag(
                        branch_A_raw["oct_cl"] < zero
                        and branch_A_raw["j_cl"] < zero
                        and branch_A_raw["anticorr_cl"] < zero
                        and branch_A_raw["anticorr_phys"] < zero
                        and branch_B_raw["oct_cl"] > zero
                        and branch_B_raw["j_cl"] < zero
                        and branch_B_raw["anticorr_cl"] > zero
                        and branch_B_raw["anticorr_phys"] > zero
                    ),
                    "expected": "1",
                    "tolerance": "0",
                    "source": "F9F10SkewCayleyAndOctantSymmetryBridge.f10_anticorrelation_octant_cp_sign_lock",
                },
                {
                    "name": "f9_sixteen_subset_census_11_excluded_5_pos_2_midpoint_1_Q_invariant",
                    "computed": flag(
                        sum(1 for e in subset_census if not e["globally_positive_all_v_gt_0"]) == 11
                        and sum(1 for e in subset_census if e["globally_positive_all_v_gt_0"]) == 5
                        and [e["subset_sigma"] for e in subset_census if e["globally_positive_all_v_gt_0"] and e["satisfies_f16_2cu_eq_au"]]
                        == ["(0,0,1,0)", "(1,1,1,0)"]
                        and [
                            e["subset_sigma"]
                            for e in subset_census
                            if e["globally_positive_all_v_gt_0"]
                            and e["satisfies_f16_2cu_eq_au"]
                            and e["satisfies_n64_Q_cd_eq_q3sq_ausq"]
                        ]
                        == ["(0,0,1,0)"]
                    ),
                    "expected": "1",
                    "tolerance": "0",
                    "source": "F9F10SkewCayleyAndOctantSymmetryBridge.f9_sixteen_subset_ribbon_dressing_classification",
                },
                {
                    "name": "f9_leading_bilinear_jarlskog_and_unitarity_triangle_signs_positive",
                    "computed": flag(
                        bilin_lhs > zero
                        and canonical_0010_raw["J_CP"] > zero
                        and canonical_0010_raw["rho_bar"] > zero
                        and canonical_0010_raw["eta_bar"] > zero
                        and canonical_0010_raw["sin2beta"] > zero
                        and canonical_0010_raw["V_td"] > canonical_0010_raw["V_ub"]
                        and canonical_0010_raw["step_det"] > zero
                    ),
                    "expected": "1",
                    "tolerance": "0",
                    "source": "F9F10SkewCayleyAndOctantSymmetryBridge.f9_leading_bilinear_jarlskog_lock",
                },
            ]

            data: dict[str, Any] = {
                "metadata": {
                    "title": "F9 Skew-Cayley Texture Reduction & Unitarity Triangle + F10 Surviving Binary-Pair Non-Protection & Quadratic Compensation Bridge",
                    "q0_anchor": "proton",
                    "fitted_parameters": 0,
                    "selected": "none",
                    "work_dps": WORK_DPS,
                    "flint_dps": FLINT_DPS,
                    "out_dps": OUT_DPS,
                    "lean_module": "QOU.StandardModel.F9F10SkewCayleyAndOctantSymmetryBridge",
                    "elapsed_ms": elapsed_ms,
                },
                "sympy_stage_t2_defects": sym_defects,
                "qou_substrate_invariants_85dps": {
                    "q0_proton": fmt85(q0),
                    "v0_sqrt_q0": fmt85(v0),
                    "h0": fmt85(h0),
                    "q2_bracket": fmt85(q2),
                    "q3_bracket": fmt85(q3),
                    "N64_abs_Q": fmt85(Q_n64),
                    "c5_pentagonal": fmt85(c5),
                },
                "f10_binary_pair_symmetry_and_compensation_analysis": {
                    "verdict": (
                        "HYPOTHESIS (a) FALSIFIED — NO exact Z_2 S_5 / A_4 / mu-tau reflection symmetry maps "
                        "Branch A <-> Branch B. Tridiagonal K_e breaks P_mu_tau whenever z_12 != 0, and for "
                        "EVERY v > 1 the cleared reactor difference v^6(v(2[2][3]-h)-2([2][3]+h)) = (v-1)^2 Q_11(v) > 0 "
                        "strictly separates them. The 0.21% reactor near-degeneracy is a proven O((v-1)^2) quadratic "
                        "accidental compensation between ribbon lift v = 1 + t and 2-3 octant-flip drop 1 - t + O(t^2)."
                    ),
                    "Q11_at_v0_85dps": fmt85(q11_v0),
                    "Psum_at_v0_85dps": fmt85(psum_v0),
                    "reactor_diff_B_minus_A_85dps": fmt85(f10_reactor_diff),
                    "reactor_rel_diff_pct": fmt6(f10_reactor_rel_pct),
                    "solar_diff_A_minus_B_85dps": fmt85(f10_solar_diff),
                    "octant_mirror_defect_s23A_plus_s23B_minus_1_85dps": fmt85(f10_octant_mirror_defect),
                    "branch_A_ke0_eps_plus1_full_upper": branch_A_out,
                    "branch_B_ke1_eps_minus1_half_lower": branch_B_out,
                    "dune_hyperk_discriminator": (
                        "Both branches pre-register third-quadrant delta_CP in [258.29, 259.06] deg (cos delta_CP < 0, "
                        "J_PMNS ~ -0.0327 to -0.0328) while carrying strictly opposite signs of (sin^2 theta_23 - 1/2) sin delta_CP: "
                        "-0.05619 (Branch A, sin^2 theta_23 = 0.5574) vs +0.04523 (Branch B, sin^2 theta_23 = 0.4539)."
                    ),
                },
                "f9_skew_cayley_reduction_and_unitarity_triangle": {
                    "classification_summary": {
                        "continuous_parameters_compressed": "4 -> 0 via F16 H_5(q) Jucys-Murphy + N64 |Q| reduction",
                        "total_ribbon_dressing_subsets": 16,
                        "globally_excluded_delta_sigma_le_0": 11,
                        "globally_positive_delta_sigma_ge_1": 5,
                        "surviving_f16_midpoint_2cu_eq_au": ["(0,0,1,0)", "(1,1,1,0)"],
                        "unique_n64_Q_invariant_cd_eq_q3sq_ausq": "(0,0,1,0)",
                    },
                    "canonical_0010_unitarity_triangle_85dps": canonical_0010_out,
                    "linear_h_1110_unitarity_triangle_85dps": linear_1110_out,
                    "all_16_ribbon_dressing_subsets": subset_census,
                },
                "honest_status_classification": {
                    "F9": (
                        "Open (narrowed further): all 4 continuous parameters collapse to 0 via H_5(q) + N64 |Q|; "
                        "out of 2^4=16 ribbon-dressing subsets, global positivity kills 11/16 (including uniform, "
                        "up-only, down-only, 1-2-only, 2-3-only, and unframed); F16's 2c_u=a_u lock uniquely forces "
                        "sigma_ad=1 and sigma_cd=0 (leaving only (0,0,1,0) and (1,1,1,0)); N64 |Q|-invariance of "
                        "c_d=[3]_q^2 a_u^2 uniquely isolates (0,0,1,0). Dynamical derivation of the single remaining "
                        "binary choice sigma_au in {0,1} remains open."
                    ),
                    "F10": (
                        "Open (symmetry-protection question resolved): exact mu-tau / S_5 / A_4 symmetry protection "
                        "of the surviving binary pair (A, B) is formally falsified (strict O((v-1)^2) reactor split "
                        "for all v > 1, octant-mirror defect +0.0113, same-sign cos delta_CP < 0 on both). "
                        "Dynamical selection between (k_e=0, +full) and (k_e=+1, -half) remains open and pre-registered "
                        "as an opposite-sign (sin^2 theta_23 - 1/2) sin delta_CP falsifier for DUNE & Hyper-K."
                    ),
                },
                "diagnostic_pulls_vs_comparison_boundary": diagnostic_pulls,
                "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
                "dual_engine_verification": {
                    "max_algebraic_and_ut_residual": fmt12(global_max_resid),
                    "max_mpmath_vs_flint_rel_diff": fmt12(global_max_dual),
                },
            }

            print(f"=== F9 Skew-Cayley & F10 Octant Symmetry Bridge Probe ({elapsed_ms} ms) ===")
            print(f"SymPy Stage-T2 defects : {sym_total} / {len(sym_defects)}")
            print(f"Max algebraic residual : {fmt12(global_max_resid)} | dual mpmath-vs-flint: {fmt12(global_max_dual)}")
            print(
                f"F10 Binary Pair (A vs B): s13^2={fmt6(branch_A_raw['s13_sq'])} vs {fmt6(branch_B_raw['s13_sq'])} "
                f"(+{fmt6(f10_reactor_rel_pct)}% O((v-1)^2) split) | s23^2={fmt6(branch_A_raw['s23_sq'])} vs {fmt6(branch_B_raw['s23_sq'])} "
                f"(sum-1={fmt6(f10_octant_mirror_defect)}) | (s23^2-1/2)sin(d)={fmt6(branch_A_raw['anticorr_phys'])} vs {fmt6(branch_B_raw['anticorr_phys'])}"
            )
            print(
                f"F9 Canonical (0,0,1,0) : lambda={fmt6(canonical_0010_raw['V_us'])}, A={fmt6(canonical_0010_raw['A_wolf'])}, "
                f"rho_bar={fmt6(canonical_0010_raw['rho_bar'])}, eta_bar={fmt6(canonical_0010_raw['eta_bar'])}, "
                f"gamma={fmt6(canonical_0010_raw['gamma_deg'])} deg, sin2beta={fmt6(canonical_0010_raw['sin2beta'])}, J={fmt6(canonical_0010_raw['J_CP'])}"
            )
            print(
                f"F9 Linear-h  (1,1,1,0) : lambda={fmt6(linear_1110_raw['V_us'])}, Vcb={fmt6(linear_1110_raw['V_cb'])}, "
                f"Vtd={fmt6(linear_1110_raw['V_td'])}, Vub={fmt6(linear_1110_raw['V_ub'])}, J={fmt6(linear_1110_raw['J_CP'])}"
            )

            if not args.no_write_witness:
                wb = WitnessBuilder(
                    "f9-f10-skew-cayley-and-octant-symmetry",
                    engine="python-flint+mpmath",
                    output_dir=_HERE.parent,
                )
                wb.set_description(
                    "110/85-dps dual-engine (mpmath + 115-dps python-flint) & SymPy witness certifying "
                    "QOU.StandardModel.F9F10SkewCayleyAndOctantSymmetryBridge: F10 mu-tau non-protection, "
                    "exact O((v-1)^2) quadratic reactor-compensation strict breaking for all v > 1, "
                    "opposite-sign (sin^2 theta_23 - 1/2) sin delta_CP DUNE/Hyper-K discriminator, "
                    "F9 N64 |Q|-reduction, complete 2^4=16 ribbon-dressing classification, leading bilinear "
                    "Jarlskog lock, and exact cleared Unitarity Triangle closure (free_parameters=0, selected='none')."
                )
                wb.add_parameter("work_dps", WORK_DPS)
                wb.add_parameter("flint_dps", FLINT_DPS)
                wb.add_parameter("out_dps", OUT_DPS)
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
                out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt85(q0)})
                all_ok = all(a.passed for a in wb.assertions)
                print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)} (allPassed={all_ok}, {len(wb.assertions)} assertions)")
                return 0 if all_ok else 1

            return 0 if sym_total == 0 else 1
    finally:
        flint.ctx.dps = prev_flint_dps


if __name__ == "__main__":
    raise SystemExit(main())
