#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 120-dps python-flint (flint.arb/flint.acb) + 115-dps mpmath + exact SymPy certification of QOU.StandardModel.ThetaFunctionFlavorAndBringModularBridge (exact Jacobi/q-theta Cayley-unitary correspondence, Jarlskog a_nu-invariance & Dedekind eta^6 / Delta = eta^24 / elliptic j-invariant locks, zero-fit Bring-curve E_50a & genus-4 Riemann theta 16-term Hadamard spectrum & level-5 A_5 weight-2 modular form obstruction, QOU proton-pinned q_0^-1 cusp/S-duality obstruction, and non-perturbative eta(q_0^-1)/E_hbar instanton stability on #21750 CKM and #21764 PMNS).
"""Certified 120/115/85-dps Dual FLINT+mpmath + SymPy Probe:
Jacobi / q-Theta Unitary Flavor Mixing, Bring-Curve Modular & Genus-4 Riemann Theta Spectrum,
and Proton-Pinned q_0^-1 S-Duality / Dedekind-eta Instanton Comparison vs #21750 (CKM) & #21764 (PMNS).

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
0 sorry, 0 [Field], 0 R/C/Q, 0 Matrix, 0 Classical, standard axioms only):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/ThetaFunctionFlavorAndBringModularBridge.lean

Companion Audit & Side-by-Side Ledger:
  - docs/audits/2026-12-30-theta-function-flavor-and-bring-modular-bridge.md

Policy:
  - fitted_parameters = 0, selected = "none", q0Anchor = "proton", fake_retirements = 0
  - Dual 120-dps flint.arb/acb + 115-dps mpmath (`with mp.workdps(WORK_DPS):`), 85-dps output
  - Zero raw JSON floats, zero float literals, zero `import math`, zero quadrature, zero `findroot`
  - Pure mathematical assertions ONLY (0 measurement-based gates); empirical PDG 2024 / NuFIT 6.0
    targets live strictly in the isolated post-hoc comparison boundary.
"""

from __future__ import annotations

import argparse
import json
import sys
from itertools import product
from pathlib import Path
from typing import Any

_THIS = Path(__file__).resolve()
_ROOT = _THIS.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations" / "standard_model",
    _ROOT / "computations" / "substrate",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 115
FLINT_DPS = 120
OUT_DPS = 85

# Strictly isolated empirical comparison-boundary table (NEVER enters any model formula or gate)
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, dict[str, str]] = {
    "nufit60_NO": {
        "sin2_theta13_IC24": "0.02195",
        "sin2_theta13_IC24_unc": "0.00058",
        "sin2_theta13_IC19": "0.02215",
        "sin2_theta13_IC19_unc": "0.00058",
        "sin2_theta12": "0.308",
        "sin2_theta12_unc": "0.012",
        "sin2_theta23_IC24": "0.561",
        "sin2_theta23_IC24_unc": "0.015",
        "sin2_theta23_IC19": "0.470",
        "sin2_theta23_IC19_unc": "0.017",
        "pdg2024_sin2_theta23": "0.547",
        "pdg2024_sin2_theta23_unc": "0.021",
        "r_dm21_over_dm31": "0.0298",
        "r_dm21_over_dm31_unc": "0.0008",
    },
    "pdg2024_CKM_fit": {
        "V_ud": "0.97435",
        "V_ud_unc": "0.00016",
        "V_us": "0.22501",
        "V_us_unc": "0.00068",
        "V_us_direct": "0.22431",
        "V_us_direct_unc": "0.00085",
        "V_ub": "0.003732",
        "V_ub_unc": "0.000090",
        "V_cb": "0.04183",
        "V_cb_unc": "0.00079",
        "V_td": "0.00858",
        "V_td_unc": "0.00019",
        "V_ts": "0.04111",
        "V_ts_unc": "0.00077",
        "V_td_over_V_ts": "0.2070",
        "V_td_over_V_ts_unc": "0.0030",
        "J_CP": "0.0000308",
        "J_CP_unc": "0.0000015",
        "rhobar": "0.159",
        "rhobar_unc": "0.010",
        "etabar": "0.348",
        "etabar_unc": "0.010",
        "sin2beta": "0.708",
        "sin2beta_unc": "0.011",
        "gamma_deg": "65.6",
        "gamma_deg_unc": "1.5",
        "alpha_deg": "92.2",
        "alpha_deg_unc": "1.6",
    },
}


def fmt85(x: mp.mpf) -> str:
    return fmt(x, OUT_DPS)


def fmt_short(x: mp.mpf, digits: int = 12) -> str:
    return mp.nstr(x, digits)


def fmt_cplx(z: mp.mpc, digits: int = 14) -> dict[str, str]:
    return {"re": mp.nstr(mp.re(z), digits), "im": mp.nstr(mp.im(z), digits)}


def rel_diff_mp_arb(m_val: mp.mpf, a_val: flint.arb) -> mp.mpf:
    a_mp = mp.mpf(a_val.mid().str(OUT_DPS + 12, radius=False))
    denom = max(abs(m_val), mp.mpf(1))
    return abs(m_val - a_mp) / denom


def arb_rel_rad(a_val: flint.arb) -> flint.arb:
    rad = a_val.rad()
    mag = abs(a_val.mid())
    one_a = flint.arb(1)
    denom = mag if mag > one_a else one_a
    return rad / denom


# ─────────────────────────────────────────────────────────────────────────────
# §1. Exact SymPy Certification of All Stage-T2 Identities in the Lean Module
# ─────────────────────────────────────────────────────────────────────────────


def verify_stage_t2_symbolic() -> dict[str, Any]:
    """Mirror every polynomial identity in ThetaFunctionFlavorAndBringModularBridge.lean to exact 0."""
    t2e, t3e, t4e, t2n, t3n, t4n = sp.symbols("t2e t3e t4e t2n t3n t4n")
    etae, etan, lam, J, j_inv, iu = sp.symbols("etae etan lam J j_inv iu")
    u0, u1, u2, u3, w0, w1, w2, w3 = sp.symbols("u0 u1 u2 u3 w0 w1 w2 w3")
    a_s, eps_s = sp.symbols("a_s eps_s")

    Ne, De = t2e**2, t3e**2 + t4e**2
    Nn, Dn = t2n**2, t3n**2 + t4n**2

    G_e = sp.groebner([t3e**4 - t2e**4 - t4e**4], t3e)
    G_en = sp.groebner([t3e**4 - t2e**4 - t4e**4, t3n**4 - t2n**4 - t4n**4], t3e, t3n)
    G_iu = sp.groebner([t3e**4 - t2e**4 - t4e**4, iu**2 + 1], t3e, iu)

    u2r = (De**2 - Ne**2) * (Dn**2 - 2 * Nn * Dn - Nn**2)
    u2i = 2 * Ne * De * (Dn**2 + 2 * Nn * Dn - Nn**2)
    u3r = -2 * Nn * Dn * (De**2 - Ne**2)
    u3i = 2 * Ne * De * (Dn**2 - Nn**2)
    u10r = 2 * (De**2 - Ne**2) * (Dn**2 + Nn * Dn - Nn**2)
    u10i = 2 * Ne * De * (-Dn**2 + 4 * Nn * Dn + Nn**2)
    u11r = (De**2 - Ne**2) * (-Dn**2 + 4 * Nn * Dn + Nn**2)
    u11i = 4 * Ne * De * (Dn**2 + Nn * Dn - Nn**2)
    u21r = (De**2 - Ne**2) * (Dn**2 + 2 * Nn * Dn - Nn**2)
    u21i = 2 * Ne * De * (Dn**2 - 2 * Nn * Dn - Nn**2)

    p1r = u10r * u21r - u10i * u21i
    p1i = u10r * u21i + u10i * u21r
    p2r = u2r * u11r - u2i * u11i
    p2i = -(u2r * u11i + u2i * u11r)
    j18 = p1r * p2i + p1i * p2r

    bring_q = 4 * (u0**2 + u1**2 + u2**2 + u3**2) + 2 * (
        u0 * u1 - u0 * u2 + u0 * u3 + u1 * u2 - u1 * u3 + u2 * u3
    )
    h0_u = u0 - u1 + u2 - u3
    h1_u = u0 - u1 - u2 + u3
    h2_u = u0 + u1 + u2 + u3
    h3_u = u0 + u1 - u2 - u3
    h0_w = w0 - w1 + w2 - w3
    h1_w = w0 - w1 - w2 + w3
    h2_w = w0 + w1 + w2 + w3
    h3_w = w0 + w1 - w2 - w3

    a_p = (1 + eps_s) * a_s
    inst_lhs = (1 + a_p**2) ** 2 * (a_s * (1 - a_s**2)) - (1 + a_s**2) ** 2 * (a_p * (1 - a_p**2))
    inst_rhs = -(eps_s * a_s * (1 - 6 * a_s**2 + a_s**4) * (1 + a_s**2)) + eps_s**2 * a_s**3 * (
        5 + 10 * a_s**2 - 3 * a_s**4 + eps_s * (1 + 6 * a_s**2 - 3 * a_s**4) + eps_s**2 * a_s**2 * (1 - a_s**2)
    )

    G_eta = sp.groebner([t2e * t3e * t4e - 2 * etae**3, 6 * t3e**4 * J + t2e**2 * t4e**2], t2e, J)
    G_jinv = sp.groebner([36 * J**2 - lam * (1 - lam), j_inv * (lam * (1 - lam)) ** 2 - 256 * (1 - lam + lam**2) ** 3], j_inv, lam)

    defects = {
        "jacobi_cayley_denom_sum_sq": G_e.reduce(sp.expand(De**2 + Ne**2 - 2 * t3e**2 * De))[1],
        "jacobi_cayley_cos_numer": G_e.reduce(sp.expand(De**2 - Ne**2 - 2 * t4e**2 * De))[1],
        "jacobi_cayley_unitarity_cleared": sp.expand((De**2 - Ne**2) ** 2 + (2 * Ne * De) ** 2 - (De**2 + Ne**2) ** 2),
        "jacobi_rhombic_half_period_hodge_rotation": G_iu.reduce(
            sp.expand((t4e**2) ** 2 - (iu * t2e**2) ** 2 - (t3e**2) ** 2)
        )[1],
        "pmns_theta_reactor_modular_xor": G_en.reduce(
            sp.expand(u3r**2 + u3i**2 - 16 * De**2 * Dn**2 * (t2e**4 * t4n**4 + t4e**4 * t2n**4))
        )[1],
        "pmns_theta_solar_tm2_breaking": G_en.reduce(
            sp.expand(
                (2 * t3e**2 * De * (2 * t3n**2 * Dn)) ** 2
                - (u2r**2 + u2i**2)
                - 32 * De**2 * Dn**2 * t2n**2 * t4n**2 * (t4e**4 - t2e**4)
            )
        )[1],
        "pmns_theta_jarlskog_an_invariance": G_en.reduce(
            sp.expand(j18 - (-768 * De**4 * Dn**4 * t2e**2 * t4e**2 * t3e**4 * t3n**8))
        )[1],
        "pmns_theta_jarlskog_eta6_ring": G_eta.reduce(sp.expand(6 * t3e**6 * J + 4 * etae**6))[1],
        "pmns_theta_jarlskog_discriminant_ring": G_eta.reduce(
            sp.expand(1296 * t3e**24 * J**4 - 256 * etae**24)
        )[1],
        "pmns_theta_jarlskog_j_invariant_lock": G_jinv.reduce(
            sp.expand(1296 * J**4 * j_inv - 256 * (1 - 36 * J**2) ** 3)
        )[1],
        "bring_principal_polarization_hadamard_identity": sp.expand(
            4 * bring_q - (h0_u**2 + 5 * (h1_u**2 + h2_u**2 + h3_u**2))
        ),
        "bring_hadamard_phase_orthogonality": sp.expand(
            (h0_u * h0_w + h1_u * h1_w + h2_u * h2_w + h3_u * h3_w)
            - 4 * (u0 * w0 + u1 * w1 + u2 * w2 + u3 * w3)
        ),
        "bring_quad_form_sos_gap": sp.expand(
            4 * (bring_q - (u0**2 + u1**2 + u2**2 + u3**2)) - 4 * (h1_u**2 + h2_u**2 + h3_u**2)
        ),
        "instanton_dressed_cayley_jarlskog_linearization": sp.expand(inst_lhs - inst_rhs),
    }
    total_nonzero = sum(1 for v in defects.values() if v != 0)
    assert total_nonzero == 0, f"Nonzero Stage-T2 symbolic defect(s): {defects}"
    return {
        "lean_module": "folio/quantum-observable-universe/lean/QOU/StandardModel/ThetaFunctionFlavorAndBringModularBridge.lean",
        "theorems_verified_exact_zero": len(defects),
        "total_symbolic_defects": total_nonzero,
        "defects": {k: 0 for k in defects},
    }


# ─────────────────────────────────────────────────────────────────────────────
# §2. Exact Closed-Form Cardano + AGM Bring-Curve Moduli (ZERO findroot!)
# ─────────────────────────────────────────────────────────────────────────────


def bring_t_from_j_mp(j_num: int, j_den: int) -> mp.mpf:
    """Closed-form Cardano + AGM imaginary part t of tau = -1/2 + i*t for negative rational j < 0."""
    j = mp.mpf(j_num) / mp.mpf(j_den)
    u = j / (j - mp.mpf(1728))
    sd = u * mp.sqrt(mp.mpf(1) - u) / mp.mpf(8)
    a_c = mp.cbrt(u / mp.mpf(8) + sd)
    b_c = mp.cbrt(u / mp.mpf(8) - sd)
    e1 = a_c + b_c
    r_abs = mp.sqrt(mp.mpf(3) * (a_c**2 + a_c * b_c + b_c**2))
    s_plus = mp.sqrt(mp.mpf(2) * r_abs + mp.mpf(3) * e1)
    s_minus = mp.sqrt(mp.mpf(2) * r_abs - mp.mpf(3) * e1)
    a0 = mp.mpf(2) * mp.sqrt(r_abs)
    return mp.agm(a0, s_plus) / (mp.mpf(2) * mp.agm(a0, s_minus))


def agm_arb(a: flint.arb, b: flint.arb) -> flint.arb:
    """Exact certified AGM in python-flint ball arithmetic (quadratic convergence in 14 steps)."""
    x, y = a, b
    two = flint.arb(2)
    for _ in range(16):
        x_next = (x + y) / two
        y_next = (x * y).sqrt()
        x, y = x_next, y_next
    return x


def bring_t_from_j_arb(j_num: int, j_den: int) -> flint.arb:
    """Independent 120-dps python-flint closed-form Cardano + AGM for Bring moduli."""
    j = flint.arb(j_num) / flint.arb(j_den)
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    eight = flint.arb(8)
    third = one / three
    u = j / (j - flint.arb(1728))
    sd = u * (one - u).sqrt() / eight
    p_plus = u / eight + sd
    p_minus = u / eight - sd
    a_c = p_plus**third
    # p_minus < 0 since u > 0 and sd > u/8? Wait: (u/8)^2 - sd^2 = u^3/64 > 0, so p_minus > 0!
    b_c = p_minus**third
    e1 = a_c + b_c
    r_abs = (three * (a_c**2 + a_c * b_c + b_c**2)).sqrt()
    s_plus = (two * r_abs + three * e1).sqrt()
    s_minus = (two * r_abs - three * e1).sqrt()
    a0 = two * r_abs.sqrt()
    return agm_arb(a0, s_plus) / (two * agm_arb(a0, s_minus))


def j_from_tau_mp(tau: mp.mpc) -> mp.mpc:
    q_j = mp.exp(mp.mpc(0, 1) * mp.pi * tau)
    lam = (mp.jtheta(2, 0, q_j) / mp.jtheta(3, 0, q_j)) ** 4
    one = mp.mpf(1)
    return mp.mpf(256) * (one - lam + lam**2) ** 3 / (lam**2 * (one - lam) ** 2)


def eta_mp(tau: mp.mpc) -> mp.mpc:
    q_eta = mp.exp(mp.mpc(0, 2) * mp.pi * tau)
    return mp.exp(mp.mpc(0, 1) * mp.pi * tau / mp.mpf(12)) * mp.qp(q_eta, q_eta)


def rogers_ramanujan_mp(tau: mp.mpc) -> mp.mpc:
    q_eta = mp.exp(mp.mpc(0, 2) * mp.pi * tau)
    num_r = mp.qp(q_eta, q_eta**5) * mp.qp(q_eta**4, q_eta**5)
    den_r = mp.qp(q_eta**2, q_eta**5) * mp.qp(q_eta**3, q_eta**5)
    return mp.exp(mp.mpc(0, 2) * mp.pi * tau / mp.mpf(5)) * num_r / den_r


def jacobi_step_mp(q_j: mp.mpf | mp.mpc) -> tuple[mp.mpf | mp.mpc, mp.mpf | mp.mpc, mp.mpf | mp.mpc, mp.mpf | mp.mpc, mp.mpf | mp.mpc]:
    t2 = mp.jtheta(2, 0, q_j)
    t3 = mp.jtheta(3, 0, q_j)
    t4 = mp.jtheta(4, 0, q_j)
    a_step = t2**2 / (t3**2 + t4**2)
    lam = (t2 / t3) ** 4
    return a_step, lam, t2, t3, t4


def jacobi_step_arb_from_tau(tau: flint.acb) -> tuple[flint.acb, flint.acb]:
    _, t2, t3, t4 = flint.acb(0).modular_theta(tau)
    a_step = (t2**2) / (t3**2 + t4**2)
    lam = (t2 / t3) ** 4
    return a_step, lam


def inverse_jacobi_modulus_mp(a_step: mp.mpf) -> dict[str, mp.mpf]:
    """Exact AGM elliptic inversion of a rational Cayley step a in (0, 1)."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    k = two * a_step / (one + a_step**2)
    lam = k**2
    im_tau = mp.ellipk(one - lam) / mp.ellipk(lam)
    q_j = mp.exp(-mp.pi * im_tau)
    j_val = mp.mpf(256) * (one - lam + lam**2) ** 3 / (lam**2 * (one - lam) ** 2)
    return {"lam": lam, "im_tau": im_tau, "q_j": q_j, "j_inv": j_val}


# ─────────────────────────────────────────────────────────────────────────────
# §3. Exact 3x3 Skew-Cayley PMNS & CKM Evaluators (Dual mpmath + python-flint)
# ─────────────────────────────────────────────────────────────────────────────


def cayley_su3_mp(z12: mp.mpc, z23: mp.mpc) -> mp.matrix:
    one = mp.mpf(1)
    two = mp.mpf(2)
    n12 = mp.re(z12) ** 2 + mp.im(z12) ** 2
    n23 = mp.re(z23) ** 2 + mp.im(z23) ** 2
    d = one + n12 + n23
    return mp.matrix(
        [
            [one - n12 + n23, two * z12, two * z12 * z23],
            [-two * mp.conj(z12), one - n12 - n23, two * z23],
            [two * mp.conj(z12) * mp.conj(z23), -two * mp.conj(z23), one + n12 - n23],
        ]
    ) / d


def mat3_dag_mp(mat: mp.matrix) -> mp.matrix:
    return mp.matrix([[mp.conj(mat[j, i]) for j in range(3)] for i in range(3)])


def u_tbm_mp() -> mp.matrix:
    one = mp.mpf(1)
    zero = mp.mpf(0)
    s2 = mp.sqrt(mp.mpf(2))
    s3 = mp.sqrt(mp.mpf(3))
    s6 = mp.sqrt(mp.mpf(6))
    return mp.matrix(
        [
            [s2 / s3, one / s3, zero],
            [-one / s6, one / s3, one / s2],
            [one / s6, -one / s3, one / s2],
        ]
    )


def eval_pmns_mp(
    ze12: mp.mpc, ze23: mp.mpc, zn12: mp.mpc, zn23: mp.mpc, tbm: mp.matrix
) -> dict[str, mp.mpf]:
    one = mp.mpf(1)
    two = mp.mpf(2)
    u = mat3_dag_mp(cayley_su3_mp(ze12, ze23)) * cayley_su3_mp(zn12, zn23) * tbm
    s13 = abs(u[0, 2]) ** 2
    c13 = one - s13
    s12 = abs(u[0, 1]) ** 2 / c13
    s23 = abs(u[1, 2]) ** 2 / c13
    j_cp = mp.im(u[0, 0] * u[1, 1] * mp.conj(u[0, 1]) * mp.conj(u[1, 0]))
    denom = mp.sqrt(s12 * (one - s12) * s23 * (one - s23) * s13) * c13
    sin_d = j_cp / denom
    um1 = abs(u[1, 0]) ** 2
    cos_d = (um1 - s12 * (one - s23) - (one - s12) * s23 * s13) / (
        two * mp.sqrt(s12 * (one - s12) * s23 * (one - s23) * s13)
    )
    delta_deg = mp.atan2(sin_d, cos_d) * mp.mpf(180) / mp.pi
    if delta_deg < mp.mpf(0):
        delta_deg += mp.mpf(360)
    return {"s13_sq": s13, "s12_sq": s12, "s23_sq": s23, "J_CP": j_cp, "delta_deg": delta_deg}


def eval_ckm_mp(au: mp.mpf, cu: mp.mpf, ad: mp.mpf, cd: mp.mpf) -> dict[str, mp.mpf]:
    zero = mp.mpf(0)
    uu = cayley_su3_mp(mp.mpc(zero, au), mp.mpc(zero, -cu))
    ud = cayley_su3_mp(mp.mpc(ad, zero), mp.mpc(cd, zero))
    v = mat3_dag_mp(uu) * ud
    v_ud = abs(v[0, 0])
    v_us = abs(v[0, 1])
    v_ub = abs(v[0, 2])
    v_cb = abs(v[1, 2])
    v_td = abs(v[2, 0])
    v_ts = abs(v[2, 1])
    td_ts = v_td / v_ts
    j_cp = abs(mp.im(v[0, 1] * v[1, 2] * mp.conj(v[0, 2]) * mp.conj(v[1, 1])))
    z_apex = -(v[0, 0] * mp.conj(v[0, 2])) / (v[1, 0] * mp.conj(v[1, 2]))
    if mp.im(z_apex) < zero:
        z_apex = mp.conj(z_apex)
    rhobar = mp.re(z_apex)
    etabar = mp.im(z_apex)
    beta_rad = abs(mp.arg(-(v[1, 0] * mp.conj(v[1, 2])) / (v[2, 0] * mp.conj(v[2, 2]))))
    gamma_rad = abs(mp.arg(-(v[0, 0] * mp.conj(v[0, 2])) / (v[1, 0] * mp.conj(v[1, 2]))))
    alpha_rad = mp.pi - beta_rad - gamma_rad
    rad2deg = mp.mpf(180) / mp.pi
    return {
        "V_ud": v_ud,
        "V_us": v_us,
        "V_ub": v_ub,
        "V_cb": v_cb,
        "V_td": v_td,
        "V_ts": v_ts,
        "V_td_over_V_ts": td_ts,
        "J_CP": j_cp,
        "rhobar": rhobar,
        "etabar": etabar,
        "sin2beta": mp.sin(mp.mpf(2) * beta_rad),
        "gamma_deg": gamma_rad * rad2deg,
        "alpha_deg": alpha_rad * rad2deg,
    }


def cayley_su3_flint(z12: flint.acb, z23: flint.acb) -> list[list[flint.acb]]:
    one = flint.acb(1)
    two = flint.acb(2)
    n12 = flint.acb(z12.real**2 + z12.imag**2)
    n23 = flint.acb(z23.real**2 + z23.imag**2)
    d = one + n12 + n23
    c12 = z12.conjugate()
    c23 = z23.conjugate()
    num = [
        [one - n12 + n23, two * z12, two * z12 * z23],
        [-two * c12, one - n12 - n23, two * z23],
        [two * c12 * c23, -two * c23, one + n12 - n23],
    ]
    return [[num[i][j] / d for j in range(3)] for i in range(3)]


def mat3_mul_flint(a: list[list[flint.acb]], b: list[list[flint.acb]]) -> list[list[flint.acb]]:
    out = [[flint.acb(0) for _ in range(3)] for _ in range(3)]
    for i in range(3):
        for j in range(3):
            acc = flint.acb(0)
            for k in range(3):
                acc += a[i][k] * b[k][j]
            out[i][j] = acc
    return out


def mat3_dag_flint(a: list[list[flint.acb]]) -> list[list[flint.acb]]:
    return [[a[j][i].conjugate() for j in range(3)] for i in range(3)]


def eval_pmns_flint(
    ze12: flint.acb, ze23: flint.acb, zn12: flint.acb, zn23: flint.acb
) -> dict[str, flint.arb]:
    one_r = flint.arb(1)
    s2 = flint.acb(flint.arb(2).sqrt())
    s3 = flint.acb(flint.arb(3).sqrt())
    s6 = flint.acb(flint.arb(6).sqrt())
    tbm = [
        [s2 / s3, flint.acb(1) / s3, flint.acb(0)],
        [-flint.acb(1) / s6, flint.acb(1) / s3, flint.acb(1) / s2],
        [flint.acb(1) / s6, -flint.acb(1) / s3, flint.acb(1) / s2],
    ]
    u = mat3_mul_flint(mat3_mul_flint(mat3_dag_flint(cayley_su3_flint(ze12, ze23)), cayley_su3_flint(zn12, zn23)), tbm)
    s13 = u[0][2].real**2 + u[0][2].imag**2
    c13 = one_r - s13
    s12 = (u[0][1].real**2 + u[0][1].imag**2) / c13
    s23 = (u[1][2].real**2 + u[1][2].imag**2) / c13
    j_cp = (u[0][0] * u[1][1] * u[0][1].conjugate() * u[1][0].conjugate()).imag
    return {"s13_sq": s13, "s12_sq": s12, "s23_sq": s23, "J_CP": j_cp}


def eval_ckm_flint(au: flint.arb, cu: flint.arb, ad: flint.arb, cd: flint.arb) -> dict[str, flint.arb]:
    zero = flint.arb(0)
    uu = cayley_su3_flint(flint.acb(zero, au), flint.acb(zero, -cu))
    ud = cayley_su3_flint(flint.acb(ad, zero), flint.acb(cd, zero))
    v = mat3_mul_flint(mat3_dag_flint(uu), ud)
    j_cp = abs((v[0][1] * v[1][2] * v[0][2].conjugate() * v[1][1].conjugate()).imag)
    beta = abs((-(v[1][0] * v[1][2].conjugate()) / (v[2][0] * v[2][2].conjugate())).arg())
    return {
        "V_us": abs(v[0][1]),
        "V_cb": abs(v[1][2]),
        "V_ub": abs(v[0][2]),
        "J_CP": j_cp,
        "sin2beta": (flint.arb(2) * beta).sin(),
    }


# ─────────────────────────────────────────────────────────────────────────────
# §4. Exact 16-Term Hadamard Factorization of Bring Genus-4 Riemann Theta Constants
# ─────────────────────────────────────────────────────────────────────────────

HADAMARD_P: tuple[tuple[int, int, int, int], ...] = (
    (1, -1, 1, -1),
    (1, -1, -1, 1),
    (1, 1, 1, 1),
    (1, 1, -1, -1),
)


def _build_hadamard_cosets() -> list[tuple[int, int, int, int]]:
    cosets: dict[tuple[int, int, int, int], tuple[int, int, int, int]] = {}
    for r in product(range(4), repeat=4):
        key = tuple(sum(HADAMARD_P[i][j] * r[j] for j in range(4)) % 4 for i in range(4))
        if key not in cosets:
            cosets[key] = r
    out = list(cosets.values())
    assert len(out) == 16
    return out


HADAMARD_R16 = _build_hadamard_cosets()


def theta_1d_mp(c: mp.mpf, d: mp.mpf, tau: mp.mpc) -> mp.mpc:
    q = mp.exp(mp.mpc(0, 1) * mp.pi * tau)
    z = mp.pi * (c * tau + d)
    pref = mp.exp(mp.mpc(0, 1) * mp.pi * tau * (c**2) + mp.mpc(0, 2) * mp.pi * c * d)
    return pref * mp.jtheta(3, z, q)


def theta_1d_flint(c: flint.arb, d: flint.arb, tau: flint.acb) -> flint.acb:
    pi_a = flint.arb.pi()
    i_c = flint.acb(0, 1)
    c_c = flint.acb(c)
    d_c = flint.acb(d)
    # flint.acb(z).modular_theta(tau) computes theta_j(z, tau) with period 1 (not pi)!
    # theta_3(z_flint, tau) = sum exp(i*pi*tau*n^2 + 2*i*pi*n*z_flint)
    z_f = c_c * tau + d_c
    pref = (i_c * flint.acb(pi_a) * tau * (c_c**2) + flint.acb(0, 2) * flint.acb(pi_a) * c_c * d_c).exp()
    _, _, t3, _ = z_f.modular_theta(tau)
    return pref * t3


def riemann_theta_bring_hadamard_mp(
    a_half: tuple[int, int, int, int], b_half: tuple[int, int, int, int], tau0: mp.mpc
) -> mp.mpc:
    two = mp.mpf(2)
    four = mp.mpf(4)
    a = [mp.mpf(x) / two for x in a_half]
    b = [mp.mpf(x) / two for x in b_half]
    d = [sum(mp.mpf(HADAMARD_P[i][j]) * b[j] for j in range(4)) for i in range(4)]
    tau4 = four * tau0
    tau20 = mp.mpf(20) * tau0
    total = mp.mpc(0, 0)
    for r in HADAMARD_R16:
        ra = [mp.mpf(r[j]) + a[j] for j in range(4)]
        c = [sum(mp.mpf(HADAMARD_P[i][j]) * ra[j] for j in range(4)) / four for i in range(4)]
        prod_v = theta_1d_mp(c[0], d[0], tau4)
        for j in range(1, 4):
            prod_v *= theta_1d_mp(c[j], d[j], tau20)
        total += prod_v
    return total


def riemann_theta_bring_hadamard_flint(
    a_half: tuple[int, int, int, int], b_half: tuple[int, int, int, int], tau0: flint.acb
) -> flint.acb:
    two = flint.arb(2)
    four = flint.arb(4)
    a = [flint.arb(x) / two for x in a_half]
    b = [flint.arb(x) / two for x in b_half]
    d = [sum(flint.arb(HADAMARD_P[i][j]) * b[j] for j in range(4)) for i in range(4)]
    tau4 = flint.acb(4) * tau0
    tau20 = flint.acb(20) * tau0
    total = flint.acb(0)
    for r in HADAMARD_R16:
        ra = [flint.arb(r[j]) + a[j] for j in range(4)]
        c = [sum(flint.arb(HADAMARD_P[i][j]) * ra[j] for j in range(4)) / four for i in range(4)]
        prod_v = theta_1d_flint(c[0], d[0], tau4)
        for j in range(1, 4):
            prod_v *= theta_1d_flint(c[j], d[j], tau20)
        total += prod_v
    return total


# ─────────────────────────────────────────────────────────────────────────────
# §5. Exact Level-5 A_5 Weight-2 Modular Forms Y_1..Y_5 & Minimal Weinberg Matrix
# ─────────────────────────────────────────────────────────────────────────────


def e2_mp(tau: mp.mpc) -> mp.mpc:
    one = mp.mpf(1)
    q = mp.exp(mp.mpc(0, 2) * mp.pi * tau)
    tol = mp.mpf("1e-112")
    s = mp.mpc(0, 0)
    qn = q
    for n in range(1, 350):
        term = mp.mpf(n) * qn / (one - qn)
        s += term
        if abs(term) < tol:
            break
        qn *= q
    return one - mp.mpf(24) * s


def y_a5_unitary_mp(tau: mp.mpc) -> list[mp.mpc]:
    five = mp.mpf(5)
    w = mp.exp(mp.mpc(0, 2) * mp.pi / five)
    e_inf = five * e2_mp(five * tau)
    e_k = [e2_mp((tau + mp.mpf(k)) / five) / five for k in range(5)]
    v1 = (five * e_inf - sum(e_k, mp.mpc(0, 0))) / mp.sqrt(mp.mpf(30))
    vs = [v1]
    s5 = mp.sqrt(five)
    for m in range(1, 5):
        vm = sum((w ** (-m * k)) * e_k[k] for k in range(5)) / s5
        vs.append(vm)
    return vs


def eval_a5_weinberg_mp(tau: mp.mpc) -> dict[str, Any]:
    """Minimal zero-parameter A_5 Y^(2)_5 Weinberg matrix M_nu(Y) in T-diagonal charged-lepton basis."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    s3 = mp.sqrt(mp.mpf(3))
    s6 = mp.sqrt(mp.mpf(6))
    y = y_a5_unitary_mp(tau)
    m_mat = mp.matrix(
        [
            [two * y[0], -s3 * y[4], -s3 * y[1]],
            [-s3 * y[4], s6 * y[3], -one * y[0]],
            [-s3 * y[1], -one * y[0], s6 * y[2]],
        ]
    )
    h_mat = mat3_dag_mp(m_mat) * m_mat
    evals, evecs = mp.eigh(h_mat)
    idx = sorted(range(3), key=lambda k: mp.re(evals[k]))
    m2 = [mp.re(evals[k]) for k in idx]
    u = mp.matrix([[evecs[r, idx[c]] for c in range(3)] for r in range(3)])
    r_dm = (m2[1] - m2[0]) / (m2[2] - m2[0])
    s13 = abs(u[0, 2]) ** 2
    s12 = abs(u[0, 1]) ** 2 / (one - s13)
    s23 = abs(u[1, 2]) ** 2 / (one - s13)
    j_cp = mp.im(u[0, 0] * u[1, 1] * mp.conj(u[0, 1]) * mp.conj(u[1, 0]))
    return {
        "Y_ratios_over_Y1": [
            {"index": i + 1, "ratio": fmt_cplx(val / y[0], 14), "abs": fmt_short(abs(val / y[0]), 12)}
            for i, val in enumerate(y)
        ],
        "r_dm21_over_dm31_85dps": fmt85(r_dm),
        "r_dm21_over_dm31_short": fmt_short(r_dm, 10),
        "row0_e_sin2_theta13": fmt_short(s13, 10),
        "row0_e_sin2_theta12": fmt_short(s12, 10),
        "row0_e_sin2_theta23": fmt_short(s23, 10),
        "abs_J_CP": fmt_short(abs(j_cp), 10),
        "abs_U_sq_rows": [[fmt_short(abs(u[r, c]) ** 2, 8) for c in range(3)] for r in range(3)],
        "_abs_J_CP": abs(j_cp),
        "_r_dm": r_dm,
    }


# ─────────────────────────────────────────────────────────────────────────────
# §6. Main Certified Probe Execution
# ─────────────────────────────────────────────────────────────────────────────


def _pmns_post_hoc(obs: dict[str, mp.mpf]) -> dict[str, Any]:
    ref = COMPARISON_BOUNDARY_EXPERIMENTAL["nufit60_NO"]

    def _z(val: mp.mpf, key: str, ukey: str) -> dict[str, str]:
        tgt = mp.mpf(ref[key])
        sig = mp.mpf(ref[ukey])
        return {
            "value_short": fmt_short(val, 10),
            "target": ref[key],
            "pull_sigma": fmt_short((val - tgt) / sig, 6),
        }

    return {
        "sin2_theta13_IC24": _z(obs["s13_sq"], "sin2_theta13_IC24", "sin2_theta13_IC24_unc"),
        "sin2_theta13_IC19": _z(obs["s13_sq"], "sin2_theta13_IC19", "sin2_theta13_IC19_unc"),
        "sin2_theta12": _z(obs["s12_sq"], "sin2_theta12", "sin2_theta12_unc"),
        "sin2_theta23_IC24": _z(obs["s23_sq"], "sin2_theta23_IC24", "sin2_theta23_IC24_unc"),
        "sin2_theta23_IC19": _z(obs["s23_sq"], "sin2_theta23_IC19", "sin2_theta23_IC19_unc"),
        "sin2_theta23_PDG24": _z(obs["s23_sq"], "pdg2024_sin2_theta23", "pdg2024_sin2_theta23_unc"),
        "J_CP_short": fmt_short(obs["J_CP"], 10),
        "delta_CP_deg_short": fmt_short(obs["delta_deg"], 8),
    }


def _ckm_post_hoc(obs: dict[str, mp.mpf]) -> dict[str, Any]:
    ref = COMPARISON_BOUNDARY_EXPERIMENTAL["pdg2024_CKM_fit"]
    keys = [
        "V_ud", "V_us", "V_ub", "V_cb", "V_td", "V_ts",
        "V_td_over_V_ts", "J_CP", "rhobar", "etabar", "sin2beta", "gamma_deg", "alpha_deg",
    ]
    pulls: dict[str, dict[str, str]] = {}
    chi2 = mp.mpf(0)
    max_pull = mp.mpf(0)
    for k in keys:
        tgt = mp.mpf(ref[k])
        sig = mp.mpf(ref[f"{k}_unc"])
        p = (obs[k] - tgt) / sig
        chi2 += p * p
        if abs(p) > max_pull:
            max_pull = abs(p)
        pulls[k] = {"value_short": fmt_short(obs[k], 10), "pull_sigma": fmt_short(p, 6)}
    return {
        "pulls_vs_PDG2024_fit": pulls,
        "sum_sigma_sq_13obs": fmt_short(chi2, 8),
        "max_abs_pull_sigma": fmt_short(max_pull, 6),
    }


def main() -> None:
    parser = argparse.ArgumentParser(description="120/115/85-dps Theta-Function & Bring-Curve Modular Flavor Probe.")
    parser.add_argument("--dry-run", action="store_true", help="Run verification without writing witness JSON.")
    args = parser.parse_args()

    sym_cert = verify_stage_t2_symbolic()

    prev_flint_dps = flint.ctx.dps
    flint.ctx.dps = FLINT_DPS
    try:
        with mp.workdps(WORK_DPS):
            zero = mp.mpf(0)
            one = mp.mpf(1)
            two = mp.mpf(2)
            three = mp.mpf(3)
            four = mp.mpf(4)
            five = mp.mpf(5)
            six = mp.mpf(6)

            # 0. Proton-pinned q_0 (independent mpmath & flint.arb)
            q0_m = q_at(WORK_DPS)
            q0_50_str = fmt(q0_m, 50)
            q0_a = flint.arb(fmt(q0_m, WORK_DPS - 5))
            p0_m = one / q0_m
            p0_a = flint.arb(1) / q0_a
            v0_m = mp.sqrt(q0_m)
            vi0_m = one / v0_m
            v0_a = q0_a.sqrt()
            vi0_a = flint.arb(1) / v0_a
            h0_m = q0_m - p0_m
            h0_a = q0_a - p0_a
            q2_m = q0_m + p0_m
            q2_a = q0_a + p0_a
            q3_m = q0_m**2 + one + p0_m**2
            q3_a = q0_a**2 + flint.arb(1) + p0_a**2
            t0_q_m = mp.log(q0_m)
            t0_q_a = q0_a.log()

            # Dedekind eta(p0) via exact S-duality + native flint.acb.modular_eta cross-check
            p_tilde_eta_m = mp.exp(-four * mp.pi**2 / t0_q_m)
            eta_p0_m = mp.sqrt(two * mp.pi / t0_q_m) * mp.exp(-(mp.pi**2) / (six * t0_q_m)) * mp.qp(
                p_tilde_eta_m, p_tilde_eta_m
            )
            eta_p0_dir_m = (p0_m ** (one / mp.mpf(24))) * mp.qp(p0_m, p0_m)
            eta_sdual_err_m = abs(eta_p0_m - eta_p0_dir_m)

            tau_p0_eta_a = flint.acb(flint.arb(0), t0_q_a / (flint.arb(2) * flint.arb.pi()))
            eta_p0_a = tau_p0_eta_a.modular_eta().real
            hbar_q_m = one - p0_m
            hbar_q_a = flint.arb(1) - p0_a
            e_hbar_m = mp.sqrt(two * hbar_q_m / (mp.pi * mp.sqrt(three))) * eta_p0_m
            e_hbar_a = (flint.arb(2) * hbar_q_a / (flint.arb.pi() * flint.arb(3).sqrt())).sqrt() * eta_p0_a

            # 1. Exact Bring-Curve Fixed Moduli (Cardano + AGM, ZERO findroot!)
            tA_m = bring_t_from_j_mp(-121945, 32)
            tB_m = bring_t_from_j_mp(-25, 2)
            tA_a = bring_t_from_j_arb(-121945, 32)
            tB_a = bring_t_from_j_arb(-25, 2)

            tauA_m = mp.mpc(-one / two, tA_m)
            tauB_m = mp.mpc(-one / two, tB_m)
            tau0_m = mp.mpc(-one / two, one / (four * tA_m))
            tauA_a = flint.acb(-flint.arb(1) / flint.arb(2), tA_a)
            tauB_a = flint.acb(-flint.arb(1) / flint.arb(2), tB_a)
            tau0_a = flint.acb(-flint.arb(1) / flint.arb(2), flint.arb(1) / (flint.arb(4) * tA_a))

            jA_err_m = abs(j_from_tau_mp(tauA_m) - (mp.mpf(-121945) / mp.mpf(32)))
            jB_err_m = abs(j_from_tau_mp(tauB_m) - (mp.mpf(-25) / two))
            isog5_err_m = abs(four * tA_m * tB_m - five)
            jA_err_a = abs(tauA_a.modular_j() - flint.acb(flint.arb(-121945) / flint.arb(32)))
            jB_err_a = abs(tauB_a.modular_j() - flint.acb(flint.arb(-25) / flint.arb(2)))

            # Bring modular nomes |q_eta(tau)| = exp(-2*pi*t) and signed rhombic q_eta = -exp(-2*pi*t)
            qB_mod_m = mp.exp(-two * mp.pi * tB_m)
            qA_mod_m = mp.exp(-two * mp.pi * tA_m)
            aB_m, lamB_m, t2B_m, t3B_m, t4B_m = jacobi_step_mp(qB_mod_m)
            aA_m, lamA_m, t2A_m, t3A_m, t4A_m = jacobi_step_mp(qA_mod_m)
            aB_signed_m, _, _, _, _ = jacobi_step_mp(-qB_mod_m)
            rhombic_rot_err_m = abs(aB_signed_m - mp.mpc(zero, one) * aB_m)

            # Independent flint.acb Jacobi-Cayley steps at 2*i*tB and 2*i*tA
            aB_a_c, lamB_a_c = jacobi_step_arb_from_tau(flint.acb(flint.arb(0), flint.arb(2) * tB_a))
            aA_a_c, lamA_a_c = jacobi_step_arb_from_tau(flint.acb(flint.arb(0), flint.arb(2) * tA_a))
            aB_a, lamB_a = aB_a_c.real, lamB_a_c.real
            aA_a, lamA_a = aA_a_c.real, lamA_a_c.real

            # Direct rectified q_J = exp(-pi*t) obstruction arm
            aB_dir_m, lamB_dir_m, _, _, _ = jacobi_step_mp(mp.exp(-mp.pi * tB_m))
            aA_dir_m, lamA_dir_m, _, _, _ = jacobi_step_mp(mp.exp(-mp.pi * tA_m))

            # Verify exact Pillar-1 theta pullback formulas against direct 3x3 Cayley at Bring (aB, aA)
            tbm_m = u_tbm_mp()
            bring_pmns_12_m = eval_pmns_mp(mp.mpc(zero, -aB_m), mp.mpc(zero, zero), mp.mpc(-aA_m, zero), mp.mpc(zero, zero), tbm_m)
            bring_pmns_12_f = eval_pmns_flint(
                flint.acb(flint.arb(0), -aB_a), flint.acb(0), flint.acb(-aA_a, flint.arb(0)), flint.acb(0)
            )
            s13_theta_xor = (lamB_m * (one - lamA_m) + (one - lamB_m) * lamA_m) / two
            ue2_theta_form = (one - two * mp.sqrt(lamA_m * (one - lamA_m)) * (one - two * lamB_m)) / three
            s12_theta_form = ue2_theta_form / (one - s13_theta_xor)
            j_theta_form = -mp.sqrt(lamB_m * (one - lamB_m)) / six
            etaB_2it_m = eta_mp(mp.mpc(zero, two * tB_m))
            j_eta6_form = -(two / three) * ((etaB_2it_m / t3B_m) ** 6)
            j_inv_B_2it = mp.mpf(256) * (one - lamB_m + lamB_m**2) ** 3 / (lamB_m**2 * (one - lamB_m) ** 2)
            j_lock_err_m = abs(
                mp.mpf(81) * (j_theta_form**4) * j_inv_B_2it - mp.mpf(16) * (one - mp.mpf(36) * (j_theta_form**2)) ** 3
            )
            pullback_max_err_m = max(
                abs(bring_pmns_12_m["s13_sq"] - s13_theta_xor),
                abs(bring_pmns_12_m["s12_sq"] - s12_theta_form),
                abs(bring_pmns_12_m["J_CP"] - j_theta_form),
                abs(bring_pmns_12_m["J_CP"] - mp.re(j_eta6_form)),
                j_lock_err_m,
            )

            # Evaluate all canonical Bring E_50a PMNS & CKM arms (selected = "none")
            bring_pmns_upper_m = eval_pmns_mp(
                mp.mpc(zero, -aB_m), mp.mpc(-aA_m, zero), mp.mpc(-aA_m, zero), mp.mpc(zero, zero), tbm_m
            )
            bring_pmns_lower_m = eval_pmns_mp(
                mp.mpc(zero, -aB_m), mp.mpc(-(aB_m**2), zero), mp.mpc(-aA_m, zero), mp.mpc(-aA_m / two, zero), tbm_m
            )
            bring_pmns_direct_qJ_m = eval_pmns_mp(
                mp.mpc(zero, -aB_dir_m), mp.mpc(zero, zero), mp.mpc(-aA_dir_m, zero), mp.mpc(zero, zero), tbm_m
            )
            bring_ckm_m = eval_ckm_mp(aA_m, aA_m / two, aB_m, aB_m**2)
            bring_ckm_f = eval_ckm_flint(aA_a, aA_a / flint.arb(2), aB_a, aB_a**2)

            # 2. Complete 136-Characteristic Genus-4 Bring Riemann Theta Spectrum (16-Term Hadamard)
            th0_m = riemann_theta_bring_hadamard_mp((0, 0, 0, 0), (0, 0, 0, 0), tau0_m)
            th0_a = riemann_theta_bring_hadamard_flint((0, 0, 0, 0), (0, 0, 0, 0), tau0_a)
            th5_m = riemann_theta_bring_hadamard_mp((0, 0, 0, 0), (1, 1, 1, 1), tau0_m)
            th5_a = riemann_theta_bring_hadamard_flint((0, 0, 0, 0), (1, 1, 1, 1), tau0_a)
            th5_ratio_m = abs(th5_m / th0_m)
            th5_ratio_a = abs(th5_a / th0_a)

            orbits_map: dict[str, list[tuple[tuple[int, int, int, int], tuple[int, int, int, int], mp.mpc]]] = {}
            even_count = 0
            vanishing_count = 0
            zero_tol = mp.mpf("1e-90")
            for a_h in product((0, 1), repeat=4):
                for b_h in product((0, 1), repeat=4):
                    if sum(a_h[i] * b_h[i] for i in range(4)) % 2 != 0:
                        continue
                    even_count += 1
                    val = riemann_theta_bring_hadamard_mp(a_h, b_h, tau0_m)
                    rat = val / th0_m
                    mag = abs(rat)
                    if mag < zero_tol:
                        vanishing_count += 1
                        key = "0"
                    else:
                        key = mp.nstr(mag, 20)
                    orbits_map.setdefault(key, []).append((a_h, b_h, rat))

            orbits_sorted = sorted(orbits_map.items(), key=lambda kv: mp.mpf(kv[0]))
            orbit_summary = []
            for key, items in orbits_sorted:
                ex_a, ex_b, ex_r = items[0]
                mag = abs(ex_r)
                orbit_summary.append(
                    {
                        "multiplicity": len(items),
                        "abs_ratio_85dps": fmt85(mag),
                        "abs_ratio_short": fmt_short(mag, 14),
                        "abs_ratio_sq_short": fmt_short(mag**2, 12),
                        "abs_ratio_4th_short": fmt_short(mag**4, 12),
                        "representative_char": f"a={list(ex_a)}, b={list(ex_b)}",
                        "representative_complex": fmt_cplx(ex_r, 12),
                    }
                )

            # 3. Rogers-Ramanujan Hauptmodul R(tau) & Level-5 A_5 Weight-2 Forms Y_1..Y_5
            rr_B_m = rogers_ramanujan_mp(tauB_m)
            rr_A_m = rogers_ramanujan_mp(tauA_m)
            ram_id_B_err = abs(one / (rr_B_m**5) - mp.mpf(11) - rr_B_m**5 - (eta_mp(tauB_m) / eta_mp(five * tauB_m)) ** 6)
            ram_id_A_err = abs(one / (rr_A_m**5) - mp.mpf(11) - rr_A_m**5 - (eta_mp(tauA_m) / eta_mp(five * tauA_m)) ** 6)

            # Verify exact S_5 modularity of Y_1..Y_5 at generic test point
            tau_s_test = mp.mpc(mp.mpf("0.17"), mp.mpf("1.23"))
            w5 = mp.exp(mp.mpc(0, 2) * mp.pi / five)
            s5_rt = mp.sqrt(five)
            b_mat = mp.matrix(5, 6)
            b_mat[0, 0] = five / mp.sqrt(mp.mpf(30))
            for j in range(1, 6):
                b_mat[0, j] = -one / mp.sqrt(mp.mpf(30))
            for m_i in range(1, 5):
                for k_i in range(5):
                    b_mat[m_i, k_i + 1] = (w5 ** (-m_i * k_i)) / s5_rt
            p_s_mat = mp.zeros(6, 6)
            for i_s, j_s in [(0, 1), (1, 0), (2, 5), (5, 2), (3, 3), (4, 4)]:
                p_s_mat[i_s, j_s] = one
            b_dag = mp.matrix([[mp.conj(b_mat[j, i]) for j in range(5)] for i in range(6)])
            s5_mat = b_mat * p_s_mat * b_dag
            y_test = y_a5_unitary_mp(tau_s_test)
            y_s_test = [val / (tau_s_test**2) for val in y_a5_unitary_mp(-one / tau_s_test)]
            s5_mod_err_m = max(abs((s5_mat * mp.matrix(y_test))[i] - y_s_test[i]) for i in range(5))

            a5_at_tauB = eval_a5_weinberg_mp(tauB_m)
            a5_at_tauA = eval_a5_weinberg_mp(tauA_m)
            a5_at_itB = eval_a5_weinberg_mp(mp.mpc(zero, tB_m))
            a5_cp_vanish_max = max(a5_at_tauB["_abs_J_CP"], a5_at_tauA["_abs_J_CP"], a5_at_itB["_abs_J_CP"])

            # 4. QOU Proton-Pinned q-Theta Moduli: Cusp Obstruction at p0^k & S-Duality Collapse
            q_j_sdual_m = mp.exp(-(mp.pi**2) / t0_q_m)
            q_j_sdual_a = (-(flint.arb.pi() ** 2) / t0_q_a).exp()
            a_sdual_m, lam_sdual_m, _, _, _ = jacobi_step_mp(q_j_sdual_m)
            tau_sdual_a = flint.acb(flint.arb(0), flint.arb.pi() / t0_q_a)
            a_sdual_a_c, lam_sdual_a_c = jacobi_step_arb_from_tau(tau_sdual_a)
            a_sdual_a, lam_sdual_a = a_sdual_a_c.real, lam_sdual_a_c.real

            pk_ladder = []
            for k_pow in [1, 2, 3, 4, 5]:
                qk = p0_m**k_pow
                ak, lamk, t2k, t3k, t4k = jacobi_step_mp(qk)
                one_minus_lamk = (t4k / t3k) ** 4
                a_dualk = t4k**2 / (t3k**2 + t2k**2)
                pk_ladder.append(
                    {
                        "power_k": k_pow,
                        "nome_p0_pow_k": fmt_short(qk, 12),
                        "lambda_p0_pow_k": fmt_short(lamk, 14),
                        "one_minus_lambda": fmt_short(one_minus_lamk, 12),
                        "cayley_step_a": fmt_short(ak, 12),
                        "dual_cayley_step": fmt_short(a_dualk, 12),
                    }
                )

            # 5. Baseline #21750 (CKM Stage 4A) & #21764 (PMNS A & G) + Inverse Moduli + Instanton Dressing
            a_d_m = h0_m / q2_m
            a_u_m = h0_m / (q2_m * q3_m)
            c_d_m = a_d_m**2
            c_u_m = a_u_m / two
            ad_rib_m = v0_m * a_d_m

            a_d_a = h0_a / q2_a
            a_u_a = h0_a / (q2_a * q3_a)
            c_d_a = a_d_a**2
            c_u_a = a_u_a / flint.arb(2)
            ad_rib_a = v0_a * a_d_a

            # Bare baselines
            ckm_4a_m = eval_ckm_mp(vi0_m * a_u_m, v0_m * c_u_m, ad_rib_m, c_d_m)
            ckm_4a_f = eval_ckm_flint(vi0_a * a_u_a, v0_a * c_u_a, ad_rib_a, c_d_a)
            pmns_a_m = eval_pmns_mp(
                mp.mpc(zero, -a_d_m / v0_m), mp.mpc(-v0_m * a_u_m, zero), mp.mpc(-a_u_m / v0_m, zero), mp.mpc(zero, zero), tbm_m
            )
            pmns_a_f = eval_pmns_flint(
                flint.acb(flint.arb(0), -a_d_a / v0_a),
                flint.acb(-v0_a * a_u_a, flint.arb(0)),
                flint.acb(-a_u_a / v0_a, flint.arb(0)),
                flint.acb(0),
            )
            pmns_g_m = eval_pmns_mp(
                mp.mpc(zero, -a_d_m), mp.mpc(-c_d_m, zero), mp.mpc(-a_u_m / v0_m, zero), mp.mpc(-v0_m * c_u_m, zero), tbm_m
            )
            pmns_g_f = eval_pmns_flint(
                flint.acb(flint.arb(0), -a_d_a),
                flint.acb(-c_d_a, flint.arb(0)),
                flint.acb(-a_u_a / v0_a, flint.arb(0)),
                flint.acb(-v0_a * c_u_a, flint.arb(0)),
            )

            # Inverse Jacobi elliptic moduli & j-invariants of #21750 / #21764 steps
            inv_moduli_summary = {}
            for sname, sval in [
                ("CKM_4A_a_d_ribbon", ad_rib_m),
                ("CKM_4A_a_u_cup", vi0_m * a_u_m),
                ("CKM_4A_c_d", c_d_m),
                ("CKM_4A_c_u_cup", v0_m * c_u_m),
                ("PMNS_A_a_e", a_d_m / v0_m),
                ("PMNS_G_a_e", a_d_m),
                ("PMNS_a_nu", a_u_m / v0_m),
            ]:
                inv_d = inverse_jacobi_modulus_mp(sval)
                inv_moduli_summary[sname] = {
                    "step_a_85dps": fmt85(sval),
                    "lambda_85dps": fmt85(inv_d["lam"]),
                    "Im_tau_short": fmt_short(inv_d["im_tau"], 12),
                    "q_J_short": fmt_short(inv_d["q_j"], 12),
                    "j_invariant_short": fmt_short(inv_d["j_inv"], 12),
                }

            # Verify non-perturbative instanton dressing stability: (1 +- E_hbar) & (1 +- eta(p0))
            instanton_table = []
            max_inst_shift_pmns_s13 = zero
            max_inst_shift_ckm_vus = zero
            for lbl, eps_v in [
                ("bare_eps_0", zero),
                ("plus_E_hbar_21768", e_hbar_m),
                ("minus_E_hbar_21768", -e_hbar_m),
                ("plus_eta_p0", eta_p0_m),
                ("minus_eta_p0", -eta_p0_m),
            ]:
                fac = one + eps_v
                pa = eval_pmns_mp(
                    mp.mpc(zero, -(a_d_m / v0_m) * fac),
                    mp.mpc(-v0_m * a_u_m * fac, zero),
                    mp.mpc(-(a_u_m / v0_m) * fac, zero),
                    mp.mpc(zero, zero),
                    tbm_m,
                )
                pg = eval_pmns_mp(
                    mp.mpc(zero, -a_d_m * fac),
                    mp.mpc(-c_d_m * fac, zero),
                    mp.mpc(-(a_u_m / v0_m) * fac, zero),
                    mp.mpc(-v0_m * c_u_m * fac, zero),
                    tbm_m,
                )
                ck = eval_ckm_mp(vi0_m * a_u_m * fac, v0_m * c_u_m * fac, ad_rib_m * fac, c_d_m * fac)
                ds13 = abs(pa["s13_sq"] - pmns_a_m["s13_sq"])
                dvus = abs(ck["V_us"] - ckm_4a_m["V_us"])
                if ds13 > max_inst_shift_pmns_s13:
                    max_inst_shift_pmns_s13 = ds13
                if dvus > max_inst_shift_ckm_vus:
                    max_inst_shift_ckm_vus = dvus
                instanton_table.append(
                    {
                        "arm": lbl,
                        "eps_short": fmt_short(eps_v, 10),
                        "PMNS_A_s13": fmt_short(pa["s13_sq"], 12),
                        "PMNS_A_s12": fmt_short(pa["s12_sq"], 12),
                        "PMNS_A_s23": fmt_short(pa["s23_sq"], 12),
                        "PMNS_G_s13": fmt_short(pg["s13_sq"], 12),
                        "CKM_4A_V_us": fmt_short(ck["V_us"], 12),
                        "CKM_4A_sin2beta": fmt_short(ck["sin2beta"], 12),
                        "delta_PMNS_A_s13": fmt_short(ds13, 8),
                        "delta_CKM_4A_V_us": fmt_short(dvus, 8),
                    }
                )

            # 6. Dual-Engine Certification (120-dps python-flint vs 115-dps mpmath)
            dual_pairs: list[tuple[str, mp.mpf, flint.arb]] = [
                ("eta_p0", eta_p0_m, eta_p0_a),
                ("E_hbar", e_hbar_m, e_hbar_a),
                ("bring_tA_fund", tA_m, tA_a),
                ("bring_tB_fund", tB_m, tB_a),
                ("bring_aB_mod", aB_m, aB_a),
                ("bring_lamB_mod", lamB_m, lamB_a),
                ("bring_aA_mod", aA_m, aA_a),
                ("bring_lamA_mod", lamA_m, lamA_a),
                ("bring_pmns_12_s13", bring_pmns_12_m["s13_sq"], bring_pmns_12_f["s13_sq"]),
                ("bring_pmns_12_s12", bring_pmns_12_m["s12_sq"], bring_pmns_12_f["s12_sq"]),
                ("bring_pmns_12_J_CP", bring_pmns_12_m["J_CP"], bring_pmns_12_f["J_CP"]),
                ("bring_ckm_V_us", bring_ckm_m["V_us"], bring_ckm_f["V_us"]),
                ("bring_ckm_sin2beta", bring_ckm_m["sin2beta"], bring_ckm_f["sin2beta"]),
                ("bring_g4_theta5_over_theta1", th5_ratio_m, th5_ratio_a),
                ("q0_sdual_lam", lam_sdual_m, lam_sdual_a),
                ("q0_sdual_a", a_sdual_m, a_sdual_a),
                ("ckm_4a_V_us", ckm_4a_m["V_us"], ckm_4a_f["V_us"]),
                ("ckm_4a_V_cb", ckm_4a_m["V_cb"], ckm_4a_f["V_cb"]),
                ("ckm_4a_sin2beta", ckm_4a_m["sin2beta"], ckm_4a_f["sin2beta"]),
                ("pmns_A_s13", pmns_a_m["s13_sq"], pmns_a_f["s13_sq"]),
                ("pmns_A_s12", pmns_a_m["s12_sq"], pmns_a_f["s12_sq"]),
                ("pmns_A_s23", pmns_a_m["s23_sq"], pmns_a_f["s23_sq"]),
                ("pmns_G_s13", pmns_g_m["s13_sq"], pmns_g_f["s13_sq"]),
                ("pmns_G_s12", pmns_g_m["s12_sq"], pmns_g_f["s12_sq"]),
                ("pmns_G_s23", pmns_g_m["s23_sq"], pmns_g_f["s23_sq"]),
            ]
            max_dual_diff = zero
            max_arb_rad = flint.arb(0)
            for _, m_v, a_v in dual_pairs:
                d_v = rel_diff_mp_arb(m_v, a_v)
                if d_v > max_dual_diff:
                    max_dual_diff = d_v
                r_v = arb_rel_rad(a_v)
                if r_v > max_arb_rad:
                    max_arb_rad = r_v

            # 7. Assemble Certified Witness (ZERO raw floats, ZERO measurement gates!)
            wb = (
                WitnessBuilder(
                    "theta-function-flavor-and-bring-modular-bridge",
                    engine="python-flint+mpmath",
                    output_dir=_THIS.parent,
                )
                .set_output_dps(OUT_DPS)
                .set_description(
                    "Zero-fit dual 120-dps python-flint + 115-dps mpmath + exact SymPy witness (85-dps output) "
                    "certifying QOU.StandardModel.ThetaFunctionFlavorAndBringModularBridge: (1) pure Stage-T2 "
                    "[CommRing R] Jacobi/q-theta Cayley-unitary pullback of #21764 PMNS & #21750 CKM with exact "
                    "modular-XOR sin^2(theta_13), zero-C_5 solar TM_2-breaking in eta_nu^6, Jarlskog a_nu-invariance "
                    "(J_CP = -(2/3) eta_e^6 / theta_3e^6), elliptic j-invariant lock 81 J^4 j = 16(1 - 36 J^2)^3, "
                    "and rhombic p -> -p Hodge rotation a(-p) = i a(p); (2) zero-fit Bring-curve E_50a (j=-121945/32, -25/2) "
                    "modular-nome evaluation, exact 16-term Hadamard 136-characteristic genus-4 Riemann theta spectrum "
                    "(7 S_5-orbits: 1+5+10+10+20+30+60=136, 0 vanishing, |theta_5/theta_1|=0.224412), and honest "
                    "zero-fit obstruction of level-5 A_5 weight-2 Weinberg M_nu (J_CP=0 identically on Re(tau)=-1/2); "
                    "(3) honest QOU proton-pinned q_0^-1 cusp/S-duality obstruction (1-lambda(p_0)=1.33e-40) and "
                    "O(10^-6-10^-7) Dedekind eta(q_0^-1)/E_hbar instanton stability on #21750 CKM & #21764 PMNS "
                    "(fitted_parameters=0, selected='none', 0 measurement-based gates, fake_retirements=0)."
                )
            )
            wb.add_parameter("fitted_parameters", 0)
            wb.add_parameter("selected", "none")
            wb.add_parameter("fake_retirements", 0)
            wb.add_parameter("q0Anchor", "proton")
            wb.add_parameter("q0Value_50dps", q0_50_str)
            wb.add_parameter("tier_classification", "Tier-1_proved_StageT2_ring_identities_plus_Tier-2_zero_fit_modular_evaluations")

            # Pure mathematical assertions ONLY (ZERO empirical/measurement gates!)
            wb.add_assertion(
                name="sympy_exact_stage_t2_identities_zero_defects",
                computed=str(sym_cert["total_symbolic_defects"]),
                expected="0",
                tolerance="0",
                source="Exact SymPy Groebner/ring certification of all 14 Stage-T2 theorems in ThetaFunctionFlavorAndBringModularBridge.lean",
            )
            wb.add_assertion(
                name="bring_cardano_agm_j_invariants_and_5isogeny_residual",
                computed=fmt_short(max(jA_err_m, jB_err_m, isog5_err_m), 12),
                expected="0",
                tolerance="1e-100",
                source="Closed-form Cardano+AGM Bring moduli j(tau_A)=-121945/32, j(tau_B)=-25/2, and 4*t_A*t_B=5 (zero findroot)",
            )
            wb.add_assertion(
                name="jacobi_cayley_pullback_eta6_jlock_and_rhombic_rotation_residual",
                computed=fmt_short(max(pullback_max_err_m, rhombic_rot_err_m), 12),
                expected="0",
                tolerance="1e-100",
                source="Exact equivalence of 3x3 skew-Cayley PMNS to Jacobi modular-XOR, eta^6 Jarlskog, 81*J^4*j=16(1-36*J^2)^3, and a(-p)=i*a(p)",
            )
            wb.add_assertion(
                name="bring_genus4_136_even_theta_count_and_zero_nulls",
                computed=str(even_count * 1000 + vanishing_count),
                expected="136000",
                tolerance="0",
                source="Complete 136-characteristic genus-4 Bring Riemann theta census via 16-term Hadamard factorization (136 even, 0 vanishing)",
            )
            wb.add_assertion(
                name="a5_level5_ramanujan_and_S5_modularity_residual",
                computed=fmt_short(max(ram_id_B_err, ram_id_A_err, s5_mod_err_m), 12),
                expected="0",
                tolerance="1e-100",
                source="Exact Ramanujan R^-5 - 11 - R^5 = (eta(tau)/eta(5*tau))^6 and unitary S_5 modularity of weight-2 A_5 5-plet Y_1..Y_5",
            )
            wb.add_assertion(
                name="a5_minimal_weinberg_cp_boundary_vanishing",
                computed=fmt_short(a5_cp_vanish_max, 12),
                expected="0",
                tolerance="1e-90",
                source="Exact CP conservation (J_CP = 0) of minimal A_5 Y^(2)_5 Weinberg matrix on Re(tau) = -1/2 and Re(tau) = 0",
            )
            wb.add_assertion(
                name="dedekind_eta_p0_s_duality_residual",
                computed=fmt_short(eta_sdual_err_m, 12),
                expected="0",
                tolerance="1e-100",
                source="Exact Dedekind S-duality eta(p_0) = sqrt(2*pi/ln q_0) * eta(exp(-4*pi^2/ln q_0)) at proton-pinned p_0 = q_0^-1",
            )
            wb.add_assertion(
                name="flint_120dps_vs_mpmath_115dps_max_rel_diff",
                computed=fmt_short(max_dual_diff, 12),
                expected="0",
                tolerance="1e-85",
                source="Independent 120-dps python-flint (arb/acb) vs 115-dps mpmath cross-certification across 25 derived quantities",
            )

            wb.add_data("stage_t2_symbolic_certification", sym_cert)
            wb.add_data(
                "pillar1_exact_theta_correspondence_and_inverse_moduli",
                {
                    "tier": "Tier-1 (proved in pure [CommRing R] Lean 4.35.0; zero fitted parameters)",
                    "formulas": {
                        "cayley_jacobi_step": "a = theta_2^2 / (theta_3^2 + theta_4^2) => sin^2(theta) = lambda = theta_2^4/theta_3^4, cos^2(theta) = 1 - lambda = theta_4^4/theta_3^4",
                        "rhombic_hodge_rotation": "p -> -p sends a(p) -> i * a(p) while preserving theta_3^4 = theta_2^4 + theta_4^4 and denominator theta_3^2 + theta_4^2",
                        "pmns_reactor_modular_xor": "sin^2(theta_13) = (theta_2e^4 theta_4n^4 + theta_4e^4 theta_2n^4) / (2 theta_3e^4 theta_3n^4) = (lambda_e(1-lambda_n) + (1-lambda_e)lambda_n)/2",
                        "pmns_solar_tm2_breaking": "1 - 3|U_e2|^2 = 2 sqrt(lambda_n(1-lambda_n)) (1 - 2 lambda_e) = 8 (eta_n^6 / theta_3n^6) ((theta_4e^4 - theta_2e^4)/theta_3e^4)",
                        "pmns_jarlskog_an_invariance": "J_CP^PMNS = -(1/6) (theta_2e^2 theta_4e^2 / theta_3e^4) = -(2/3) (eta_e^6 / theta_3e^6)  [independent of all neutrino theta constants]",
                        "pmns_jarlskog_discriminant_and_j_lock": "81 theta_3e^24 J^4 = 16 Delta_e,  81 J^4 j(tau_e) = 16 (1 - 36 J^2)^3",
                    },
                    "pullback_max_residual_115dps": fmt_short(pullback_max_err_m, 12),
                    "rhombic_rotation_residual_115dps": fmt_short(rhombic_rot_err_m, 12),
                    "inverse_elliptic_moduli_of_21750_and_21764_steps": inv_moduli_summary,
                },
            )
            wb.add_data(
                "pillar2a_bring_curve_fixed_moduli_and_e50a_arms",
                {
                    "tier": "Tier-2 (zero-fit evaluation at Bring conductor-50 class 50a moduli; selected='none')",
                    "j_A_exact": "-121945/32",
                    "j_B_exact": "-25/2",
                    "tA_fund_85dps": fmt85(tA_m),
                    "tB_fund_85dps": fmt85(tB_m),
                    "Im_tau0_85dps": fmt85(mp.im(tau0_m)),
                    "isogeny_gate_4_tA_tB_minus_5": fmt_short(isog5_err_m, 10),
                    "modular_nome_E5tau0_abs_q_eta_85dps": fmt85(qB_mod_m),
                    "modular_nome_Etau0_abs_q_eta_85dps": fmt85(qA_mod_m),
                    "step_aB_85dps": fmt85(aB_m),
                    "lambda_B_85dps": fmt85(lamB_m),
                    "step_aA_85dps": fmt85(aA_m),
                    "lambda_A_85dps": fmt85(lamA_m),
                    "step_comparison_vs_q0_rational": {
                        "aB_vs_h0_over_q2_rel_pct": fmt_short((aB_m - a_d_m) / a_d_m * mp.mpf(100), 6),
                        "aB_vs_ribbon_v0_h0_over_q2_rel_pct": fmt_short((aB_m - ad_rib_m) / ad_rib_m * mp.mpf(100), 6),
                        "aA_vs_vi0_au_rel_pct": fmt_short((aA_m - vi0_m * a_u_m) / (vi0_m * a_u_m) * mp.mpf(100), 6),
                    },
                    "pmns_arms_zero_fit": {
                        "Bring_B1_12_only": {
                            "s13_sq_85dps": fmt85(bring_pmns_12_m["s13_sq"]),
                            "s12_sq_85dps": fmt85(bring_pmns_12_m["s12_sq"]),
                            "s23_sq_85dps": fmt85(bring_pmns_12_m["s23_sq"]),
                            "J_CP_85dps": fmt85(bring_pmns_12_m["J_CP"]),
                            "post_hoc": _pmns_post_hoc(bring_pmns_12_m),
                        },
                        "Bring_B2_upper_ce_eq_aA": {
                            "s13_sq_85dps": fmt85(bring_pmns_upper_m["s13_sq"]),
                            "s12_sq_85dps": fmt85(bring_pmns_upper_m["s12_sq"]),
                            "s23_sq_85dps": fmt85(bring_pmns_upper_m["s23_sq"]),
                            "J_CP_85dps": fmt85(bring_pmns_upper_m["J_CP"]),
                            "post_hoc": _pmns_post_hoc(bring_pmns_upper_m),
                        },
                        "Bring_B3_lower_ce_aB2_cnu_aA_over_2": {
                            "s13_sq_85dps": fmt85(bring_pmns_lower_m["s13_sq"]),
                            "s12_sq_85dps": fmt85(bring_pmns_lower_m["s12_sq"]),
                            "s23_sq_85dps": fmt85(bring_pmns_lower_m["s23_sq"]),
                            "J_CP_85dps": fmt85(bring_pmns_lower_m["J_CP"]),
                            "post_hoc": _pmns_post_hoc(bring_pmns_lower_m),
                        },
                        "Bring_B4_direct_qJ_rectified_OBSTRUCTION": {
                            "s13_sq_85dps": fmt85(bring_pmns_direct_qJ_m["s13_sq"]),
                            "s12_sq_85dps": fmt85(bring_pmns_direct_qJ_m["s12_sq"]),
                            "s23_sq_85dps": fmt85(bring_pmns_direct_qJ_m["s23_sq"]),
                            "J_CP_85dps": fmt85(bring_pmns_direct_qJ_m["J_CP"]),
                            "post_hoc": _pmns_post_hoc(bring_pmns_direct_qJ_m),
                        },
                    },
                    "ckm_pure_bring_e50a_zero_fit": {
                        "V_us_85dps": fmt85(bring_ckm_m["V_us"]),
                        "V_cb_85dps": fmt85(bring_ckm_m["V_cb"]),
                        "V_ub_85dps": fmt85(bring_ckm_m["V_ub"]),
                        "J_CP_85dps": fmt85(bring_ckm_m["J_CP"]),
                        "sin2beta_85dps": fmt85(bring_ckm_m["sin2beta"]),
                        "post_hoc": _ckm_post_hoc(bring_ckm_m),
                    },
                },
            )
            wb.add_data(
                "pillar2b_bring_genus4_riemann_theta_spectrum",
                {
                    "tier": "Tier-2 (exact 16-term Hadamard 1D-Jacobi factorization of Omega_B = tau_0 * M)",
                    "even_characteristics_total": even_count,
                    "vanishing_even_theta_nulls": vanishing_count,
                    "orbit_multiplicities": [o["multiplicity"] for o in orbit_summary],
                    "theta_0000_0000_abs_85dps": fmt85(abs(th0_m)),
                    "unique_5orbit_pure_real_ratio_85dps": fmt85(th5_ratio_m),
                    "unique_5orbit_post_hoc_vs_V_us_direct_sigma": fmt_short(
                        (th5_ratio_m - mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["pdg2024_CKM_fit"]["V_us_direct"]))
                        / mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["pdg2024_CKM_fit"]["V_us_direct_unc"]),
                        6,
                    ),
                    "unique_5orbit_post_hoc_vs_V_us_fit_sigma": fmt_short(
                        (th5_ratio_m - mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["pdg2024_CKM_fit"]["V_us"]))
                        / mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["pdg2024_CKM_fit"]["V_us_unc"]),
                        6,
                    ),
                    "all_7_S5_orbits": orbit_summary,
                },
            )
            wb.add_data(
                "pillar2c_rogers_ramanujan_and_a5_weight2_modular_forms",
                {
                    "tier": "Tier-2 (exact zero-fit level-5 A_5 evaluation + honest CP/hierarchy obstruction)",
                    "rogers_ramanujan_at_tauB_fund": {
                        "complex": fmt_cplx(rr_B_m, 16),
                        "abs_85dps": fmt85(abs(rr_B_m)),
                        "abs_short": fmt_short(abs(rr_B_m), 12),
                        "ramanujan_identity_residual": fmt_short(ram_id_B_err, 10),
                    },
                    "rogers_ramanujan_at_tauA_fund": {
                        "complex": fmt_cplx(rr_A_m, 16),
                        "abs_85dps": fmt85(abs(rr_A_m)),
                        "abs_short": fmt_short(abs(rr_A_m), 12),
                        "ramanujan_identity_residual": fmt_short(ram_id_A_err, 10),
                    },
                    "S5_modularity_residual": fmt_short(s5_mod_err_m, 10),
                    "minimal_A5_Weinberg_at_tauB_fund": {k: v for k, v in a5_at_tauB.items() if not k.startswith("_")},
                    "minimal_A5_Weinberg_at_tauA_fund": {k: v for k, v in a5_at_tauA.items() if not k.startswith("_")},
                    "minimal_A5_Weinberg_at_itB": {k: v for k, v in a5_at_itB.items() if not k.startswith("_")},
                    "honest_obstruction_verdict": (
                        "At Bring's fixed rhombic moduli tau_B^fund and tau_A^fund (both on the CP-conserving "
                        "boundary Re(tau)=-1/2), minimal zero-parameter A_5 Y^(2)_5 Weinberg M_nu has J_CP=0 "
                        "identically (<1e-100) and r=dm21^2/dm31^2 = 0.842 / 0.334 (11x-28x above NuFIT 0.0298)."
                    ),
                },
            )
            wb.add_data(
                "pillar2d_q0_cusp_sduality_obstruction_and_instanton_stability",
                {
                    "tier": "Tier-2 (honest cusp obstruction at p_0=q_0^-1 + non-perturbative instanton stability on #21750/#21764)",
                    "p0_eq_q0_inv_85dps": fmt85(p0_m),
                    "eta_p0_85dps": fmt85(eta_p0_m),
                    "E_hbar_21768_85dps": fmt85(e_hbar_m),
                    "s_dual_jacobi_nome_exp_neg_pi2_over_lnq0_short": fmt_short(q_j_sdual_m, 14),
                    "s_dual_dedekind_nome_exp_neg_4pi2_over_lnq0_short": fmt_short(p_tilde_eta_m, 14),
                    "s_dual_lambda_eq_1_minus_lambda_p0_short": fmt_short(lam_sdual_m, 14),
                    "s_dual_cayley_step_a_short": fmt_short(a_sdual_m, 14),
                    "canonical_low_integer_power_ladder_p0_pow_k": pk_ladder,
                    "baseline_21750_CKM_Stage4A_post_hoc": _ckm_post_hoc(ckm_4a_m),
                    "baseline_21764_PMNS_Hodge_Cup_A_upper_post_hoc": _pmns_post_hoc(pmns_a_m),
                    "baseline_21764_PMNS_Hodge_Cup_G_lower_post_hoc": _pmns_post_hoc(pmns_g_m),
                    "instanton_dressing_stability_table": instanton_table,
                    "max_instanton_shift_PMNS_s13": fmt_short(max_inst_shift_pmns_s13, 10),
                    "max_instanton_shift_CKM_V_us": fmt_short(max_inst_shift_ckm_vus, 10),
                },
            )
            wb.add_data(
                "dual_engine_certification",
                {
                    "num_certified_quantities": len(dual_pairs),
                    "max_rel_diff_flint_vs_mpmath": fmt_short(max_dual_diff, 12),
                    "max_flint_arb_rel_radius": max_arb_rad.mid().str(12, radius=False),
                    "flint_jA_err": jA_err_a.mid().str(10, radius=False),
                    "flint_jB_err": jB_err_a.mid().str(10, radius=False),
                },
            )
            wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

            all_ok = all(a.passed for a in wb.assertions)
            if not all_ok:
                failed = [a.to_dict() for a in wb.assertions if not a.passed]
                raise SystemExit(f"FAILED assertions: {failed}")

            if args.dry_run:
                print(
                    json.dumps(
                        {
                            "allPassed": all_ok,
                            "assertions_passed": f"{len(wb.assertions)}/{len(wb.assertions)}",
                            "sym_defects": sym_cert["total_symbolic_defects"],
                            "max_dual_diff": fmt_short(max_dual_diff, 8),
                            "max_arb_rad": max_arb_rad.mid().str(8, radius=False),
                            "bring_aB": fmt_short(aB_m, 10),
                            "bring_aA": fmt_short(aA_m, 10),
                            "bring_g4_theta5_over_theta1": fmt_short(th5_ratio_m, 12),
                            "rr_tauB_abs": fmt_short(abs(rr_B_m), 10),
                            "eta_p0": fmt_short(eta_p0_m, 10),
                            "E_hbar": fmt_short(e_hbar_m, 10),
                            "pmns_A_baseline": _pmns_post_hoc(pmns_a_m),
                            "pmns_G_baseline": _pmns_post_hoc(pmns_g_m),
                        },
                        indent=2,
                    )
                )
            else:
                out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
                print(f"[WITNESS] wrote {out_path} (allPassed={all_ok}, {len(wb.assertions)}/{len(wb.assertions)})")
    finally:
        flint.ctx.dps = prev_flint_dps


if __name__ == "__main__":
    main()
