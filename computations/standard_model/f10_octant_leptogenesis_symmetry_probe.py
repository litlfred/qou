#!/usr/bin/env python3
"""115/85-dps Certified Probe: F10 Final Binary-Pair Symmetry (A_4 subset S_5, N32, N37)
& Flavored/Unflavored Thermal Leptogenesis (eta_B > 0) Audit.

Companion pure Stage-T2 Lean 4 module (zero sorry, zero custom axioms, zero [Field],
zero Matrix, zero Classical, zero R/C/Q, zero global instances):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/F10OctantLeptogenesisSymmetryBridge.lean

Strict precision, dual-engine, anti-fit, and measurement-boundary invariants:
  - Working precision: WORK_DPS = 115 inside `with mp.workdps(WORK_DPS):` (zero global mutation)
    cross-certified against independent 115-dps `python-flint` (`flint.arb` / `flint.acb`) ball
    arithmetic (`rel_diff < 1e-100`, `arb_rel_rad < 1e-100`), serialized at OUT_DPS = 85.
  - Exact SymPy verification of all Stage-T2 algebraic, Klein V_4, and Casas-Ibarra identities.
  - Proton-pinned q_0 = q_at(115) (`q0Anchor = "proton"`), `fitted_parameters = 0`,
    `selected = "none"`, `fake_retirements = 0`.
  - ZERO measurement-based pass/fail gates (#19239 section 4): every assertion tests pure
    SymPy / algebraic / PMNS-unitarity / FLINT-vs-mpmath / arb-radius identities ONLY.
  - All external benchmarks (Planck 2018, NuFIT 6.0 IC24, KamLAND-Zen 800, LEGEND/nEXO,
    DUNE/Hyper-K/JUNO, CODATA 2022 / PDG 2024) are strictly isolated inside
    `comparison_boundary_experimental` (`"role": "experimental_comparison_target_only"`).
"""

from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path
from typing import Any

import flint
import mpmath as mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
for _p in (
    REPO_ROOT / "tools" / "qou-substrate" / "python",
    REPO_ROOT / "schemas" / "witness-schema" / "python",
    REPO_ROOT / "computations" / "substrate",
    REPO_ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 115
FLINT_DPS = 115
OUT_DPS = 85

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "policy": (
        "Authoritative external experimental values isolated strictly for post-hoc diagnostic "
        "comparison. Zero values below enter any QOU derivation, assertion, or parameter fit."
    ),
    "datasets": {
        "planck2018_baryon_asymmetry": {
            "citation": "Planck Collaboration (2020), A&A 641, A6 (Planck 2018 VI: TT,TE,EE+lowE+lensing)",
            "eta_B_baryon_to_photon": "6.104e-10",
            "eta_B_unc": "0.058e-10",
            "eta_B_pdg2024_alt": "6.12e-10",
            "eta_B_pdg2024_unc": "0.04e-10",
            "role": "experimental_comparison_target_only",
        },
        "nufit60_ic24_NO": {
            "citation": "Esteban, Gonzalez-Garcia, Maltoni, Martinez-Soler, Pinheiro & Schwetz, JHEP 12 (2024) 216 [arXiv:2410.05380] (NuFIT 6.0 IC24 NO, with SK atmospheric)",
            "sin2_theta12": "0.308",
            "sin2_theta12_unc": "0.012",
            "sin2_theta13": "0.02215",
            "sin2_theta13_unc": "0.00058",
            "sin2_theta23": "0.470",
            "sin2_theta23_unc": "0.017",
            "sin2_theta23_upper_local_min": "0.562",
            "delta_CP_deg": "212",
            "delta_CP_deg_unc": "41",
            "dm21_sq_eV2": "7.49e-5",
            "dm31_sq_NO_eV2": "2.513e-3",
            "role": "experimental_comparison_target_only",
        },
        "kamland_zen_800_and_nextgen_0nu2beta": {
            "citation": "KamLAND-Zen Collaboration (2024), arXiv:2406.11438; LEGEND-1000 (2021), arXiv:2107.11462; nEXO (2022), J. Phys. G 49, 015104",
            "kamland_zen_mbb_upper_90CL_meV": ["28", "122"],
            "legend1000_reach_meV": ["9", "21"],
            "nexo_reach_meV": ["4.7", "20.3"],
            "role": "experimental_comparison_target_only",
        },
        "dune_hyperk_juno_sensitivities": {
            "citation": "DUNE TDR Vol. II (2020), arXiv:2002.03005; Hyper-Kamiokande Design Report (2018), arXiv:1805.04163; JUNO Physics & Detector (2022), PPNP 123, 103927",
            "dune_octant_resolution_sigma_for_delta23_0p05": ">5",
            "juno_sin2_theta12_rel_precision_pct": "0.5",
            "role": "experimental_comparison_target_only",
        },
        "codata2022_pdg2024_reference": {
            "citation": "CODATA 2022 (Rev. Mod. Phys. 97, 025002, 2025) & PDG 2024 (Phys. Rev. D 110, 030001)",
            "planck_mass_GeV": "1.220890e19",
            "v_EW_GeV": "246.21965",
            "role": "experimental_comparison_target_only",
        },
    },
}


def arb_str(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def arb_rel_rad(x: flint.arb) -> flint.arb:
    rad = x.rad()
    mag = abs(x.mid())
    return rad / mag if mag > flint.arb("1e-100") else rad


def mp_from_arb(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.mid().str(WORK_DPS, radius=False))


def arb_from_mp(x: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(x, WORK_DPS))


def rel_diff(a: flint.arb, m: mp.mpf) -> mp.mpf:
    am = mp_from_arb(a)
    den = abs(m) if abs(m) > mp.mpf("1e-95") else mp.mpf(1)
    return abs(am - m) / den


def run_exact_sympy_stage_t2_checks() -> dict[str, bool]:
    """Exact SymPy verification of all Stage-T2 polynomial identities in
    F10OctantLeptogenesisSymmetryBridge.lean (zero numerical approximation)."""
    re2, ie2, re3, ie3 = sp.symbols("re2 ie2 re3 ie3", real=True)
    rm2, im2, rm3, im3 = sp.symbols("rm2 im2 rm3 im3", real=True)
    rt2, it2, rt3, it3 = sp.symbols("rt2 it2 rt3 it3", real=True)
    m2, m3, sm23, r2, r3 = sp.symbols("m2 m3 sm23 r2 r3", real=True)
    x2, y2, x3, y3 = sp.symbols("x2 y2 x3 y3", real=True)
    ue2, ue3, pe, qe = sp.symbols("ue2 ue3 pe qe", real=True)
    um2, um3, pm, qm = sp.symbols("um2 um3 pm qm", real=True)
    ut2, ut3, pt, qt = sp.symbols("ut2 ut3 pt qt", real=True)
    c13, s13, c23, s23, s12, sinD = sp.symbols("c13 s13 c23 s23 s12 sinD", real=True)

    # 1. P_{mu tau} exchange flips both Delta_oct and J_PMNS under unitary column orthogonality
    Ue2, Ue3 = re2 + sp.I * ie2, re3 + sp.I * ie3
    Um2, Um3 = rm2 + sp.I * im2, rm3 + sp.I * im3
    Ut2, Ut3 = rt2 + sp.I * it2, rt3 + sp.I * it3
    orth_re = sp.expand(sp.re(Ue2 * sp.conjugate(Ue3) + Um2 * sp.conjugate(Um3) + Ut2 * sp.conjugate(Ut3)))
    orth_im = sp.expand(sp.im(Ue2 * sp.conjugate(Ue3) + Um2 * sp.conjugate(Um3) + Ut2 * sp.conjugate(Ut3)))
    J_orig = sp.expand(sp.im(Ue2 * Um3 * sp.conjugate(Ue3) * sp.conjugate(Um2)))
    J_swap = sp.expand(sp.im(Ue2 * Ut3 * sp.conjugate(Ue3) * sp.conjugate(Ut2)))
    J_n37 = sp.expand(sp.im(sp.conjugate(Ue2) * sp.conjugate(Um3) * Ue3 * Um2))
    J_ref = sp.expand(sp.im(sp.conjugate(Ue2) * sp.conjugate(Ut3) * Ue3 * Ut2))

    # Exact linear combination proof matching Theorem 1
    comb = sp.expand((J_swap + J_orig) - ((ie2 * re3 - re2 * ie3) * orth_re - (re2 * re3 + ie2 * ie3) * orth_im))
    c1 = comb == 0

    # 2. Complete Klein V_4 action table on J and Delta_oct
    oct_orig = (rm3**2 + im3**2) - (rt3**2 + it3**2)
    oct_swap = (rt3**2 + it3**2) - (rm3**2 + im3**2)
    oct_n37 = (rm3**2 + (-im3) ** 2) - (rt3**2 + (-it3) ** 2)
    oct_ref = (rt3**2 + (-it3) ** 2) - (rm3**2 + (-im3) ** 2)
    c2 = (
        sp.expand(oct_swap + oct_orig) == 0
        and sp.expand(oct_n37 - oct_orig) == 0
        and sp.expand(oct_ref + oct_orig) == 0
        and sp.expand(J_n37 + J_orig) == 0
        and sp.expand((J_ref - J_orig) + ((ie2 * re3 - re2 * ie3) * orth_re - (re2 * re3 + ie2 * ie3) * orth_im)) == 0
    )

    # 3. Casas-Ibarra rank-2 (m1=0) complex R flavored & unflavored numerators
    R12 = x2 + sp.I * y2
    R13 = x3 + sp.I * y3
    N_tot = sp.expand(sp.im(m2**2 * R12**2 + m3**2 * R13**2))
    N_tot_def = 2 * m2**2 * x2 * y2 + 2 * m3**2 * x3 * y3
    # Flavored numerator from Im(m2^2 u2 R12^2 + m3^2 u3 R13^2 + sm23*(m2 (p - i q) + m3 (p + i q)) R12 R13)
    N_flav_exact = sp.expand(
        sp.im(
            m2**2 * ut2 * R12**2
            + m3**2 * ut3 * R13**2
            + sm23 * (m2 * (pt - sp.I * qt) + m3 * (pt + sp.I * qt)) * R12 * R13
        )
    )
    N_flav_def = (
        2 * m2**2 * ut2 * x2 * y2
        + 2 * m3**2 * ut3 * x3 * y3
        + sm23 * (m3 + m2) * pt * (x2 * y3 + y2 * x3)
        + sm23 * (m3 - m2) * qt * (x2 * x3 - y2 * y3)
    )
    c3 = sp.expand(N_tot - N_tot_def) == 0 and sp.expand(N_flav_exact - N_flav_def) == 0

    # 4. R = I_3 vanishing, real-R total vanishing, flavor unitarity sum = 0, and R -> R* flip
    N_real_e = N_flav_def.subs({ut2: ue2, ut3: ue3, pt: pe, qt: qe, y2: 0, y3: 0})
    N_real_m = N_flav_def.subs({ut2: um2, ut3: um3, pt: pm, qt: qm, y2: 0, y3: 0})
    N_real_t = N_flav_def.subs({y2: 0, y3: 0})
    c4 = (
        sp.expand(N_flav_def.subs({y2: 0, y3: 0, x3: 0})) == 0
        and sp.expand(N_flav_def.subs({y2: 0, y3: 0, x2: 0})) == 0
        and sp.expand(N_tot_def.subs({y2: 0, y3: 0})) == 0
        and sp.expand((N_real_e + N_real_m + N_real_t).subs(qe, -qm - qt)) == 0
        and sp.expand(N_tot_def.subs({y2: -y2, y3: -y3}) + N_tot_def) == 0
    )

    # 5. PDG tau-flavor CP imaginary parts & octant-locked washout splitting
    qe_pdg = -(c13 * s12 * s13 * sinD)
    qm_pdg = c13 * s12 * s13 * s23**2 * sinD
    qt_pdg = c13 * s12 * s13 * c23**2 * sinD
    c5 = (
        sp.expand((qe_pdg + qm_pdg + qt_pdg).subs(c23**2, 1 - s23**2)) == 0
        and sp.expand(
            sp.expand((1 - 2 * c13**2 * c23**2) - (c13**2 * (2 * s23**2 - 1) + s13**2)).subs(
                {c23**2: 1 - s23**2, s13**2: 1 - c13**2}
            )
        )
        == 0
    )

    # 6. Washout difference mt1 - 2*mtt & even-in-(r2*r3) interference identity
    mt1 = m2 * r2**2 + m3 * r3**2
    mtt = m2 * r2**2 * ut2 + m3 * r3**2 * ut3 + 2 * sm23 * r2 * r3 * pt
    c6 = (
        sp.expand(
            (mt1 - 2 * mtt)
            - (m2 * r2**2 * (1 - 2 * ut2) + m3 * r3**2 * (1 - 2 * ut3) - 4 * sm23 * r2 * r3 * pt)
        )
        == 0
        and sp.expand(
            r2 * r3 * (mt1 - 2 * mtt)
            - (
                4 * sm23 * (r2 * r3) ** 2 * (-pt)
                + r2 * r3 * (m2 * r2**2 * (1 - 2 * ut2) + m3 * r3**2 * (1 - 2 * ut3))
            )
        )
        == 0
    )

    return {
        "thm1_pmns_P_mu_tau_flips_octant_and_jarlskog": c1,
        "thm2_klein_v4_outer_aut_and_n37_table": c2,
        "thm4a_casas_ibarra_rank2_complex_R_exact_expansion": c3,
        "thm4b_R_eq_I_real_R_sum_zero_and_conjugation_flip": c4,
        "thm5a_pdg_tau_flavor_unitarity_and_octant_washout_identity": c5,
        "thm5b_washout_difference_and_even_interference_identity": c6,
    }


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


def build_pmns_from_cayley_flint(a1: flint.arb, a2: flint.arb, c1: flint.arb) -> list[list[flint.acb]]:
    """Construct exact unitary U_PMNS = U_e(z12, z23)^dagger U_TBM in 115-dps FLINT acb."""
    N, D = cayley_flint(flint.acb(a1, a2), flint.acb(c1, flint.arb(0)))
    N_dag = [[N[j][i].conjugate() / flint.acb(D) for j in range(3)] for i in range(3)]
    s6 = flint.arb(6).sqrt()
    s3 = flint.arb(3).sqrt()
    s2 = flint.arb(2).sqrt()
    U_tbm = [
        [flint.acb(flint.arb(2) / s6), flint.acb(flint.arb(1) / s3), flint.acb(0)],
        [flint.acb(-flint.arb(1) / s6), flint.acb(flint.arb(1) / s3), flint.acb(flint.arb(1) / s2)],
        [flint.acb(-flint.arb(1) / s6), flint.acb(flint.arb(1) / s3), flint.acb(-flint.arb(1) / s2)],
    ]
    return [
        [sum((N_dag[i][k] * U_tbm[k][j] for k in range(3)), flint.acb(0)) for j in range(3)]
        for i in range(3)
    ]


def build_pmns_from_cayley_mp(a1: mp.mpf, a2: mp.mpf, c1: mp.mpf) -> list[list[mp.mpc]]:
    """Independent 115-dps mpmath construction of U_PMNS = U_e(z12, z23)^dagger U_TBM."""
    one, two = mp.mpf(1), mp.mpf(2)
    z12 = mp.mpc(a1, a2)
    z23 = mp.mpc(c1, mp.mpf(0))
    n12 = a1**2 + a2**2
    n23 = c1**2
    D = one + n12 + n23
    N = [
        [mp.mpc(one - n12 + n23), two * z12, two * z12 * z23],
        [-two * mp.conj(z12), mp.mpc(one - n12 - n23), two * z23],
        [two * mp.conj(z12) * mp.conj(z23), -two * mp.conj(z23), mp.mpc(one + n12 - n23)],
    ]
    N_dag = [[mp.conj(N[j][i]) / D for j in range(3)] for i in range(3)]
    s6, s3, s2 = mp.sqrt(mp.mpf(6)), mp.sqrt(mp.mpf(3)), mp.sqrt(mp.mpf(2))
    U_tbm = [
        [mp.mpc(two / s6), mp.mpc(one / s3), mp.mpc(0)],
        [mp.mpc(-one / s6), mp.mpc(one / s3), mp.mpc(one / s2)],
        [mp.mpc(-one / s6), mp.mpc(one / s3), mp.mpc(-one / s2)],
    ]
    return [
        [sum((N_dag[i][k] * U_tbm[k][j] for k in range(3)), mp.mpc(0)) for j in range(3)]
        for i in range(3)
    ]


def pmns_unitarity_err_flint(U: list[list[flint.acb]]) -> flint.arb:
    err = flint.arb(0)
    for i in range(3):
        for j in range(3):
            s = sum((U[k][i].conjugate() * U[k][j] for k in range(3)), flint.acb(0))
            target = flint.acb(1) if i == j else flint.acb(0)
            d = abs(s - target)
            if d > err:
                err = d
    return err


def pmns_extract_pdg_flint(U: list[list[flint.acb]]) -> dict[str, flint.arb]:
    one = flint.arb(1)
    s13_sq = abs(U[0][2]) ** 2
    c13_sq = one - s13_sq
    s12_sq = (abs(U[0][1]) ** 2) / c13_sq
    s23_sq = (abs(U[1][2]) ** 2) / c13_sq
    c12_sq = one - s12_sq
    c23_sq = one - s23_sq
    J = (U[0][1] * U[1][2] * U[0][2].conjugate() * U[1][1].conjugate()).imag
    j_max = (c12_sq * s12_sq * c23_sq * s23_sq * s13_sq).sqrt() * c13_sq
    sin_d = J / j_max
    um1_sq = abs(U[1][0]) ** 2
    cos_d = (um1_sq - (s12_sq * c23_sq + c12_sq * s23_sq * s13_sq)) / (
        flint.arb(2) * (c12_sq * s12_sq * c23_sq * s23_sq * s13_sq).sqrt()
    )
    # Use acb.arg on (cos_d, sin_d) for exact 115-dps quadrant-safe atan2 in FLINT
    d_rad = flint.acb(cos_d, sin_d).arg()
    if d_rad < flint.arb(0):
        d_rad = d_rad + flint.arb(2) * flint.arb.pi()
    d_deg = d_rad * flint.arb(180) / flint.arb.pi()
    delta23 = s23_sq - flint.arb(1) / flint.arb(2)
    oct_raw = abs(U[1][2]) ** 2 - abs(U[2][2]) ** 2
    return {
        "s12_sq": s12_sq,
        "s13_sq": s13_sq,
        "s23_sq": s23_sq,
        "c12_sq": c12_sq,
        "c13_sq": c13_sq,
        "c23_sq": c23_sq,
        "J": J,
        "sin_d": sin_d,
        "cos_d": cos_d,
        "d_deg": d_deg,
        "delta23": delta23,
        "oct_raw": oct_raw,
        "anticorr": delta23 * sin_d,
        "Ue1_sq": abs(U[0][0]) ** 2,
        "Ue2_sq": abs(U[0][1]) ** 2,
        "Ue3_sq": abs(U[0][2]) ** 2,
        "Um3_sq": abs(U[1][2]) ** 2,
        "Ut3_sq": abs(U[2][2]) ** 2,
        "Um2_sq": abs(U[1][1]) ** 2,
        "Ut2_sq": abs(U[2][1]) ** 2,
    }


def pmns_extract_pdg_mp(U: list[list[mp.mpc]]) -> dict[str, mp.mpf]:
    one = mp.mpf(1)
    s13_sq = abs(U[0][2]) ** 2
    c13_sq = one - s13_sq
    s12_sq = (abs(U[0][1]) ** 2) / c13_sq
    s23_sq = (abs(U[1][2]) ** 2) / c13_sq
    c12_sq, c23_sq = one - s12_sq, one - s23_sq
    J = mp.im(U[0][1] * U[1][2] * mp.conj(U[0][2]) * mp.conj(U[1][1]))
    j_max = mp.sqrt(c12_sq * s12_sq * c23_sq * s23_sq * s13_sq) * c13_sq
    sin_d = J / j_max
    um1_sq = abs(U[1][0]) ** 2
    cos_d = (um1_sq - (s12_sq * c23_sq + c12_sq * s23_sq * s13_sq)) / (
        mp.mpf(2) * mp.sqrt(c12_sq * s12_sq * c23_sq * s23_sq * s13_sq)
    )
    d_rad = mp.atan2(sin_d, cos_d)
    if d_rad < mp.mpf(0):
        d_rad += mp.mpf(2) * mp.pi
    d_deg = d_rad * mp.mpf(180) / mp.pi
    delta23 = s23_sq - mp.mpf(1) / mp.mpf(2)
    return {
        "s12_sq": s12_sq,
        "s13_sq": s13_sq,
        "s23_sq": s23_sq,
        "c12_sq": c12_sq,
        "c13_sq": c13_sq,
        "c23_sq": c23_sq,
        "J": J,
        "sin_d": sin_d,
        "cos_d": cos_d,
        "d_deg": d_deg,
        "delta23": delta23,
        "anticorr": delta23 * sin_d,
    }


def pdg_matrix_flint(
    s12_sq: flint.arb,
    s13_sq: flint.arb,
    s23_sq: flint.arb,
    sin_d: flint.arb,
    cos_d: flint.arb,
    alpha32_rad: flint.arb,
) -> tuple[flint.acb, flint.acb, flint.acb, flint.acb, flint.acb, flint.acb]:
    """Return (Ue2, Ue3, Um2, Um3, Ut2, Ut3) in standard PDG convention with Majorana phase
    diag(1, 1, exp(i * alpha32 / 2)) (zero phase ambiguity)."""
    one = flint.arb(1)
    c12, s12 = (one - s12_sq).sqrt(), s12_sq.sqrt()
    c13, s13 = (one - s13_sq).sqrt(), s13_sq.sqrt()
    c23, s23 = (one - s23_sq).sqrt(), s23_sq.sqrt()
    eipd = flint.acb(cos_d, sin_d)
    eimd = flint.acb(cos_d, -sin_d)
    half_a = alpha32_rad / flint.arb(2)
    maj3 = flint.acb(half_a.cos(), half_a.sin())
    Ue2 = flint.acb(c13 * s12)
    Ue3 = flint.acb(s13) * eimd * maj3
    Um2 = flint.acb(c12 * c23) - flint.acb(s12 * s23 * s13) * eipd
    Um3 = flint.acb(c13 * s23) * maj3
    Ut2 = flint.acb(-c12 * s23) - flint.acb(s12 * c23 * s13) * eipd
    Ut3 = flint.acb(c13 * c23) * maj3
    return Ue2, Ue3, Um2, Um3, Ut2, Ut3


def pdg_matrix_mp(
    s12_sq: mp.mpf,
    s13_sq: mp.mpf,
    s23_sq: mp.mpf,
    sin_d: mp.mpf,
    cos_d: mp.mpf,
    alpha32_rad: mp.mpf,
) -> tuple[mp.mpc, mp.mpc, mp.mpc, mp.mpc, mp.mpc, mp.mpc]:
    one = mp.mpf(1)
    c12, s12 = mp.sqrt(one - s12_sq), mp.sqrt(s12_sq)
    c13, s13 = mp.sqrt(one - s13_sq), mp.sqrt(s13_sq)
    c23, s23 = mp.sqrt(one - s23_sq), mp.sqrt(s23_sq)
    eipd = mp.mpc(cos_d, sin_d)
    eimd = mp.mpc(cos_d, -sin_d)
    half_a = alpha32_rad / mp.mpf(2)
    maj3 = mp.mpc(mp.cos(half_a), mp.sin(half_a))
    Ue2 = mp.mpc(c13 * s12)
    Ue3 = s13 * eimd * maj3
    Um2 = c12 * c23 - s12 * s23 * s13 * eipd
    Um3 = c13 * s23 * maj3
    Ut2 = -c12 * s23 - s12 * c23 * s13 * eipd
    Ut3 = c13 * c23 * maj3
    return Ue2, Ue3, Um2, Um3, Ut2, Ut3


def kappa_thermal_flint(K: flint.arb) -> flint.arb:
    """Standard thermal-initial-abundance Boltzmann washout efficiency (Buchmuller-Di Bari-Plumacher
    2005 / Blanchet-Di Bari 2007 / Davidson-Nardi-Nir 2008 Eq. 5.19)."""
    two = flint.arb(2)
    zB = two + flint.arb(4) * (K ** (flint.arb(13) / flint.arb(100))) * ((-flint.arb(5) / (two * K)).exp())
    return (two / (K * zB)) * (flint.arb(1) - (-(K * zB) / two).exp())


def kappa_thermal_mp(K: mp.mpf) -> mp.mpf:
    two = mp.mpf(2)
    zB = two + mp.mpf(4) * (K ** (mp.mpf(13) / mp.mpf(100))) * mp.exp(-mp.mpf(5) / (two * K))
    return (two / (K * zB)) * (mp.mpf(1) - mp.exp(-(K * zB) / two))


def kappa_zero_init_flint(mt_GeV: flint.arb) -> flint.arb:
    """Zero-initial-abundance analytic Boltzmann efficiency (Pascoli-Petcov-Riotto 2007 Eq. 2.18 /
    Abada et al. 2006)."""
    mt_eV = mt_GeV * flint.arb("1e9")
    t1 = (mt_eV / (flint.arb(825) * flint.arb("1e-5"))) ** flint.arb(-1)
    t2 = ((flint.arb(2) * flint.arb("1e-4")) / mt_eV) ** (flint.arb(-116) / flint.arb(100))
    return (t1 + t2) ** flint.arb(-1)


def kappa_zero_init_mp(mt_GeV: mp.mpf) -> mp.mpf:
    mt_eV = mt_GeV * mp.mpf("1e9")
    t1 = (mt_eV / (mp.mpf(825) * mp.mpf("1e-5"))) ** mp.mpf(-1)
    t2 = ((mp.mpf(2) * mp.mpf("1e-4")) / mt_eV) ** (mp.mpf(-116) / mp.mpf(100))
    return (t1 + t2) ** mp.mpf(-1)


def eval_2fl_flint(
    Ut2: flint.acb,
    Ut3: flint.acb,
    r12: flint.acb,
    r13: flint.acb,
    m2: flint.arb,
    m3: flint.arb,
    mstar: flint.arb,
    v0: flint.arb,
    M1: flint.arb,
    d_SM: flint.arb,
) -> dict[str, flint.arb]:
    """Exact 115-dps FLINT 2-flavor (tau vs a = e+mu) leptogenesis evaluation."""
    c_tt = flint.arb(390) / flint.arb(589)
    c_aa = flint.arb(417) / flint.arb(589)
    s2 = m2.sqrt()
    s3 = m3.sqrt()
    mt1 = m2 * (abs(r12) ** 2) + m3 * (abs(r13) ** 2)
    mt_tau = abs(flint.acb(s2) * r12 * Ut2.conjugate() + flint.acb(s3) * r13 * Ut3.conjugate()) ** 2
    mt_a = mt1 - mt_tau
    ms = (m2, m3)
    sms = (s2, s3)
    Us = (Ut2, Ut3)
    rs = (r12, r13)
    S_tau = flint.acb(0)
    S_tot = flint.acb(0)
    for a in range(2):
        S_tot = S_tot + flint.acb(ms[a] ** 2) * (rs[a] ** 2)
        for c in range(2):
            S_tau = S_tau + flint.acb(ms[a] * sms[a] * sms[c]) * Us[a] * Us[c].conjugate() * rs[a] * rs[c]
    pref = (flint.arb(3) * M1) / (flint.arb(16) * flint.arb.pi() * v0 * v0 * mt1)
    eps_tau = pref * S_tau.imag
    eps_tot = pref * S_tot.imag
    eps_a = eps_tot - eps_tau
    K_tau = mt_tau / mstar
    K_a = mt_a / mstar
    eta_th = -d_SM * (eps_tau * kappa_thermal_flint(c_tt * K_tau) + eps_a * kappa_thermal_flint(c_aa * K_a))
    eta_z0 = -d_SM * (eps_tau * kappa_zero_init_flint(c_tt * mt_tau) + eps_a * kappa_zero_init_flint(c_aa * mt_a))
    return {
        "eps_tot": eps_tot,
        "eps_tau": eps_tau,
        "eps_a": eps_a,
        "K_tau": K_tau,
        "K_a": K_a,
        "eta_th": eta_th,
        "eta_z0": eta_z0,
    }


def eval_2fl_mp(
    Ut2: mp.mpc,
    Ut3: mp.mpc,
    r12: mp.mpc,
    r13: mp.mpc,
    m2: mp.mpf,
    m3: mp.mpf,
    mstar: mp.mpf,
    v0: mp.mpf,
    M1: mp.mpf,
    d_SM: mp.mpf,
) -> dict[str, mp.mpf]:
    """Independent 115-dps mpmath 2-flavor leptogenesis evaluation."""
    c_tt = mp.mpf(390) / mp.mpf(589)
    c_aa = mp.mpf(417) / mp.mpf(589)
    s2, s3 = mp.sqrt(m2), mp.sqrt(m3)
    mt1 = m2 * (abs(r12) ** 2) + m3 * (abs(r13) ** 2)
    mt_tau = abs(s2 * r12 * mp.conj(Ut2) + s3 * r13 * mp.conj(Ut3)) ** 2
    mt_a = mt1 - mt_tau
    ms, sms, Us, rs = (m2, m3), (s2, s3), (Ut2, Ut3), (r12, r13)
    S_tau = sum(
        (ms[a] * sms[a] * sms[c]) * Us[a] * mp.conj(Us[c]) * rs[a] * rs[c]
        for a in range(2)
        for c in range(2)
    )
    S_tot = sum((ms[a] ** 2) * (rs[a] ** 2) for a in range(2))
    pref = (mp.mpf(3) * M1) / (mp.mpf(16) * mp.pi * v0 * v0 * mt1)
    eps_tau = pref * mp.im(S_tau)
    eps_tot = pref * mp.im(S_tot)
    eps_a = eps_tot - eps_tau
    K_tau = mt_tau / mstar
    K_a = mt_a / mstar
    eta_th = -d_SM * (eps_tau * kappa_thermal_mp(c_tt * K_tau) + eps_a * kappa_thermal_mp(c_aa * K_a))
    eta_z0 = -d_SM * (eps_tau * kappa_zero_init_mp(c_tt * mt_tau) + eps_a * kappa_zero_init_mp(c_aa * mt_a))
    return {
        "eps_tot": eps_tot,
        "eps_tau": eps_tau,
        "eps_a": eps_a,
        "K_tau": K_tau,
        "K_a": K_a,
        "eta_th": eta_th,
        "eta_z0": eta_z0,
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="F10 final binary-pair symmetry (S_5/A_4, N32, N37) & thermal leptogenesis audit."
    )
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    t0 = time.monotonic()
    prev_flint_dps = flint.ctx.dps
    flint.ctx.dps = FLINT_DPS
    try:
        sym_checks = run_exact_sympy_stage_t2_checks()
        n_sym_ok = sum(1 for v in sym_checks.values() if v)

        # Load QOU's own upstream certified 85-dps seesaw/mass scales (ZERO external fits)
        f610_w = json.loads(
            (REPO_ROOT / "computations" / "standard_model" / "f6-f10-leptogenesis-and-mbb-bridge.witness.json").read_text()
        )["data"]

        with mp.workdps(WORK_DPS):
            max_flint_mp_diff = mp.mpf(0)
            max_arb_rad = flint.arb(0)

            def track(a_val: flint.arb, m_val: mp.mpf) -> None:
                nonlocal max_flint_mp_diff, max_arb_rad
                d = rel_diff(a_val, m_val)
                if d > max_flint_mp_diff:
                    max_flint_mp_diff = d
                r = arb_rel_rad(a_val)
                if r > max_arb_rad:
                    max_arb_rad = r

            # 1. Core QOU substrate invariants at proton-pinned q_0
            q0_m = q_at(WORK_DPS)
            q0_a = arb_from_mp(q0_m)
            qi0_a = flint.arb(1) / q0_a
            qi0_m = mp.mpf(1) / q0_m
            v0_a = q0_a.sqrt()
            v0_m = mp.sqrt(q0_m)
            h0_a = q0_a - qi0_a
            h0_m = q0_m - qi0_m
            q2_a = q0_a + qi0_a
            q2_m = q0_m + qi0_m
            q3_a = q0_a**2 + flint.arb(1) + qi0_a**2
            q3_m = q0_m**2 + mp.mpf(1) + qi0_m**2
            c5_a = (flint.arb(5).sqrt() - flint.arb(1)) / flint.arb(4)
            c5_m = (mp.sqrt(mp.mpf(5)) - mp.mpf(1)) / mp.mpf(4)
            s5_a = (flint.arb(1) - c5_a**2).sqrt()
            s5_m = mp.sqrt(mp.mpf(1) - c5_m**2)
            r_inv_a = (flint.arb(16) * h0_a**2) / (q2_a**2)
            r_inv_m = (mp.mpf(16) * h0_m**2) / (q2_m**2)
            track(q0_a, q0_m)
            track(r_inv_a, r_inv_m)

            # Upstream QOU F3+F6+F18 scales (zero external fits)
            m3_meV_a = flint.arb(f610_w["f10_binary_pair_majorana_mbb_85dps"]["m3_QOU_NO_meV"])
            m3_meV_m = mp.mpf(f610_w["f10_binary_pair_majorana_mbb_85dps"]["m3_QOU_NO_meV"])
            m2_meV_a = r_inv_a * m3_meV_a
            m2_meV_m = r_inv_m * m3_meV_m
            m3_GeV_a = m3_meV_a * flint.arb("1e-12")
            m3_GeV_m = m3_meV_m * mp.mpf("1e-12")
            m2_GeV_a = m2_meV_a * flint.arb("1e-12")
            m2_GeV_m = m2_meV_m * mp.mpf("1e-12")
            mstar_meV_a = flint.arb(f610_w["f6_k_med_15_thermal_leptogenesis_85dps"]["equilibrium_mass_mStar_meV"])
            mstar_meV_m = mp.mpf(f610_w["f6_k_med_15_thermal_leptogenesis_85dps"]["equilibrium_mass_mStar_meV"])
            mstar_GeV_a = mstar_meV_a * flint.arb("1e-12")
            mstar_GeV_m = mstar_meV_m * mp.mpf("1e-12")
            vEW_doublet_a = flint.arb(f610_w["f6_k_med_15_thermal_leptogenesis_85dps"]["v0_doublet_GeV"])
            vEW_doublet_m = mp.mpf(f610_w["f6_k_med_15_thermal_leptogenesis_85dps"]["v0_doublet_GeV"])
            M1_pure_a = flint.arb(f610_w["f6_k_med_15_thermal_leptogenesis_85dps"]["arms"][0]["M1_GeV"])
            M1_pure_m = mp.mpf(f610_w["f6_k_med_15_thermal_leptogenesis_85dps"]["arms"][0]["M1_GeV"])
            M1_2L_a = flint.arb(f610_w["f6_k_med_15_thermal_leptogenesis_85dps"]["arms"][1]["M1_GeV"])
            M1_2L_m = mp.mpf(f610_w["f6_k_med_15_thermal_leptogenesis_85dps"]["arms"][1]["M1_GeV"])
            d_SM_a = flint.arb(3612) / flint.arb(371063)
            d_SM_m = mp.mpf(3612) / mp.mpf(371063)
            etaB_planck_ref = flint.arb(
                COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["planck2018_baryon_asymmetry"]["eta_B_baryon_to_photon"]
            )

            # 2. Part A: Construct BOTH F10 Branches + N32 Opposite Sheet & Verify Klein V_4 Symmetry Table
            ae0_a, ae0_m = h0_a / q2_a, h0_m / q2_m
            ae1_a, ae1_m = v0_a * ae0_a, v0_m * ae0_m
            ce_full_a, ce_full_m = h0_a / (q2_a * q3_a), h0_m / (q2_m * q3_m)
            ce_half_a, ce_half_m = ce_full_a / flint.arb(2), ce_full_m / mp.mpf(2)

            branch_specs = (
                ("branch_A_upper_octant_ke0_eps_plus1", ae0_a * c5_a, -ae0_a * s5_a, ce_full_a, ae0_m * c5_m, -ae0_m * s5_m, ce_full_m),
                ("branch_B_lower_octant_ke1_eps_minus1", ae1_a * c5_a, -ae1_a * s5_a, -ce_half_a, ae1_m * c5_m, -ae1_m * s5_m, -ce_half_m),
            )

            max_unitarity_err = flint.arb(0)
            max_klein_v4_err = flint.arb(0)
            max_flavor_unit_err = flint.arb(0)
            max_R_eq_I_err = flint.arb(0)
            max_real_R_tot_err = flint.arb(0)
            max_conj_R_flip_err = flint.arb(0)

            branches_data: dict[str, Any] = {}
            branches_pdg: dict[str, dict[str, flint.arb]] = {}

            for bname, a1a, a2a, c1a, a1m, a2m, c1m in branch_specs:
                U_a = build_pmns_from_cayley_flint(a1a, a2a, c1a)
                U_m = build_pmns_from_cayley_mp(a1m, a2m, c1m)
                u_err = pmns_unitarity_err_flint(U_a)
                if u_err > max_unitarity_err:
                    max_unitarity_err = u_err

                p_a = pmns_extract_pdg_flint(U_a)
                p_m = pmns_extract_pdg_mp(U_m)
                branches_pdg[bname] = p_a
                for k in ("s12_sq", "s13_sq", "s23_sq", "J", "sin_d", "cos_d", "d_deg", "delta23", "anticorr"):
                    track(p_a[k], p_m[k])

                # Klein V_4 action directly on U_a
                U_pmt = [U_a[0], U_a[2], U_a[1]]
                U_n37 = [[U_a[i][j].conjugate() for j in range(3)] for i in range(3)]
                U_ref = [[U_pmt[i][j].conjugate() for j in range(3)] for i in range(3)]
                p_pmt = pmns_extract_pdg_flint(U_pmt)
                p_n37 = pmns_extract_pdg_flint(U_n37)
                p_ref = pmns_extract_pdg_flint(U_ref)

                # Verify exact Klein V_4 identities to 115 dps
                v4_err = max(
                    abs(p_pmt["delta23"] + p_a["delta23"]),
                    abs(p_pmt["J"] + p_a["J"]),
                    abs(p_pmt["s13_sq"] - p_a["s13_sq"]),
                    abs(p_pmt["s12_sq"] - p_a["s12_sq"]),
                    abs(p_n37["delta23"] - p_a["delta23"]),
                    abs(p_n37["J"] + p_a["J"]),
                    abs(p_ref["delta23"] + p_a["delta23"]),
                    abs(p_ref["J"] - p_a["J"]),
                    abs(p_ref["cos_d"] + p_a["cos_d"]),
                )
                if v4_err > max_klein_v4_err:
                    max_klein_v4_err = v4_err

                # N32 deck involution (-a1, -a2, -c1)
                U_n32 = build_pmns_from_cayley_flint(-a1a, -a2a, -c1a)
                p_n32 = pmns_extract_pdg_flint(U_n32)

                # PDG flavor couplings (alpha32 = 0) in FLINT + mpmath
                Ue2_a, Ue3_a, Um2_a, Um3_a, Ut2_a, Ut3_a = pdg_matrix_flint(
                    p_a["s12_sq"], p_a["s13_sq"], p_a["s23_sq"], p_a["sin_d"], p_a["cos_d"], flint.arb(0)
                )
                Ue2_m, Ue3_m, Um2_m, Um3_m, Ut2_m, Ut3_m = pdg_matrix_mp(
                    p_m["s12_sq"], p_m["s13_sq"], p_m["s23_sq"], p_m["sin_d"], p_m["cos_d"], mp.mpf(0)
                )

                z_e_a = Ue2_a.conjugate() * Ue3_a
                z_m_a = Um2_a.conjugate() * Um3_a
                z_t_a = Ut2_a.conjugate() * Ut3_a
                z_t_m = mp.conj(Ut2_m) * Ut3_m
                track(z_t_a.real, mp.re(z_t_m))
                track(z_t_a.imag, mp.im(z_t_m))

                # Unitarity check: q_e + q_m + q_t = 0 and 1 - 2|Ut3|^2 = c13^2(2 s23^2 - 1) + s13^2
                f_unit_err = max(
                    abs(z_e_a.imag + z_m_a.imag + z_t_a.imag),
                    abs(
                        (flint.arb(1) - flint.arb(2) * (abs(Ut3_a) ** 2))
                        - (p_a["c13_sq"] * (flint.arb(2) * p_a["s23_sq"] - flint.arb(1)) + p_a["s13_sq"])
                    ),
                )
                if f_unit_err > max_flavor_unit_err:
                    max_flavor_unit_err = f_unit_err

                # Part B: Flavored & Unflavored Leptogenesis Benchmarks (115-dps Dual FLINT + mpmath)
                # Regime 0: R = I_3 (r12 = 1, r13 = 0)
                rI_res = eval_2fl_flint(
                    Ut2_a, Ut3_a, flint.acb(1), flint.acb(0), m2_GeV_a, m3_GeV_a, mstar_GeV_a, vEW_doublet_a, M1_2L_a, d_SM_a
                )
                if max(abs(rI_res["eps_tot"]), abs(rI_res["eps_tau"]), abs(rI_res["eta_th"])) > max_R_eq_I_err:
                    max_R_eq_I_err = max(abs(rI_res["eps_tot"]), abs(rI_res["eps_tau"]), abs(rI_res["eta_th"]))

                # Regime 1: Pure Dirac (alpha32 = 0), Real R (canonical benchmarks theta_R = 25, 45, 135 deg)
                real_R_benchmarks: dict[str, Any] = {}
                for deg_val in (25, 45, 135):
                    th_a = flint.arb(deg_val) * flint.arb.pi() / flint.arb(180)
                    th_m = mp.mpf(deg_val) * mp.pi / mp.mpf(180)
                    res_a = eval_2fl_flint(
                        Ut2_a, Ut3_a, flint.acb(th_a.cos()), flint.acb(th_a.sin()),
                        m2_GeV_a, m3_GeV_a, mstar_GeV_a, vEW_doublet_a, M1_2L_a, d_SM_a,
                    )
                    res_m = eval_2fl_mp(
                        Ut2_m, Ut3_m, mp.mpc(mp.cos(th_m)), mp.mpc(mp.sin(th_m)),
                        m2_GeV_m, m3_GeV_m, mstar_GeV_m, vEW_doublet_m, M1_2L_m, d_SM_m,
                    )
                    if abs(res_a["eps_tot"]) > max_real_R_tot_err:
                        max_real_R_tot_err = abs(res_a["eps_tot"])
                    for kk in ("eps_tau", "K_tau", "K_a", "eta_th", "eta_z0"):
                        track(res_a[kk], res_m[kk])
                    real_R_benchmarks[f"theta_R_{deg_val}deg"] = {
                        "eps_tot_unflavored": "0",
                        "eps_1tau_2L": arb_str(res_a["eps_tau"], 25),
                        "K_1tau": arb_str(res_a["K_tau"], 20),
                        "K_1a": arb_str(res_a["K_a"], 20),
                        "eta_B_thermal_init_2L": arb_str(res_a["eta_th"], 25),
                        "eta_B_zero_init_2L": arb_str(res_a["eta_z0"], 25),
                    }

                # Dense real-R scan (1..179 deg) at 2L M1 and pure-ladder M1 (plus N32-flipped sheet)
                _, _, _, _, Ut2_n32_a, Ut3_n32_a = pdg_matrix_flint(
                    p_n32["s12_sq"], p_n32["s13_sq"], p_n32["s23_sq"], p_n32["sin_d"], p_n32["cos_d"], flint.arb(0)
                )
                r1_th_pos_max = flint.arb("-1")
                r1_th_neg_min = flint.arb("1")
                r1_q1_min = flint.arb("1")
                r1_z0_pos_max = flint.arb("-1")
                r1_z0_neg_min = flint.arb("1")
                r1_n32_min = flint.arb("1")
                r1_n32_max = flint.arb("-1")
                for deg_val in range(1, 180):
                    th_a = flint.arb(deg_val) * flint.arb.pi() / flint.arb(180)
                    r12_a, r13_a = flint.acb(th_a.cos()), flint.acb(th_a.sin())
                    res_a = eval_2fl_flint(
                        Ut2_a, Ut3_a, r12_a, r13_a, m2_GeV_a, m3_GeV_a, mstar_GeV_a, vEW_doublet_a, M1_2L_a, d_SM_a
                    )
                    if res_a["eta_th"] > r1_th_pos_max:
                        r1_th_pos_max = res_a["eta_th"]
                    if res_a["eta_th"] < r1_th_neg_min:
                        r1_th_neg_min = res_a["eta_th"]
                    if deg_val < 90 and res_a["eta_th"] < r1_q1_min:
                        r1_q1_min = res_a["eta_th"]
                    if res_a["eta_z0"] > r1_z0_pos_max:
                        r1_z0_pos_max = res_a["eta_z0"]
                    if res_a["eta_z0"] < r1_z0_neg_min:
                        r1_z0_neg_min = res_a["eta_z0"]
                    res_n32 = eval_2fl_flint(
                        Ut2_n32_a, Ut3_n32_a, r12_a, r13_a, m2_GeV_a, m3_GeV_a, mstar_GeV_a, vEW_doublet_a, M1_2L_a, d_SM_a
                    )
                    if res_n32["eta_th"] < r1_n32_min:
                        r1_n32_min = res_n32["eta_th"]
                    if res_n32["eta_th"] > r1_n32_max:
                        r1_n32_max = res_n32["eta_th"]

                # Regime 2: Real R + Low-Energy Majorana Phase alpha32 in {0..345 deg step 15}
                maj_pos_max = flint.arb("-1")
                maj_neg_min = flint.arb("1")
                maj_benchmarks: dict[str, Any] = {}
                for a_deg in (90, 180, 270):
                    a_rad_a = flint.arb(a_deg) * flint.arb.pi() / flint.arb(180)
                    a_rad_m = mp.mpf(a_deg) * mp.pi / mp.mpf(180)
                    _, _, _, _, Ut2_ma, Ut3_ma = pdg_matrix_flint(
                        p_a["s12_sq"], p_a["s13_sq"], p_a["s23_sq"], p_a["sin_d"], p_a["cos_d"], a_rad_a
                    )
                    _, _, _, _, Ut2_mm, Ut3_mm = pdg_matrix_mp(
                        p_m["s12_sq"], p_m["s13_sq"], p_m["s23_sq"], p_m["sin_d"], p_m["cos_d"], a_rad_m
                    )
                    th_a = flint.arb(45) * flint.arb.pi() / flint.arb(180)
                    th_m = mp.mpf(45) * mp.pi / mp.mpf(180)
                    ra = eval_2fl_flint(
                        Ut2_ma, Ut3_ma, flint.acb(th_a.cos()), flint.acb(th_a.sin()),
                        m2_GeV_a, m3_GeV_a, mstar_GeV_a, vEW_doublet_a, M1_2L_a, d_SM_a,
                    )
                    rm = eval_2fl_mp(
                        Ut2_mm, Ut3_mm, mp.mpc(mp.cos(th_m)), mp.mpc(mp.sin(th_m)),
                        m2_GeV_m, m3_GeV_m, mstar_GeV_m, vEW_doublet_m, M1_2L_m, d_SM_m,
                    )
                    track(ra["eta_th"], rm["eta_th"])
                    maj_benchmarks[f"alpha32_{a_deg}deg_thetaR_45deg"] = {
                        "eps_1tau_2L": arb_str(ra["eps_tau"], 20),
                        "eta_B_thermal_init_2L": arb_str(ra["eta_th"], 20),
                    }
                for a_deg in range(0, 360, 15):
                    a_rad_a = flint.arb(a_deg) * flint.arb.pi() / flint.arb(180)
                    _, _, _, _, Ut2_ma, Ut3_ma = pdg_matrix_flint(
                        p_a["s12_sq"], p_a["s13_sq"], p_a["s23_sq"], p_a["sin_d"], p_a["cos_d"], a_rad_a
                    )
                    for deg_val in range(5, 180, 5):
                        th_a = flint.arb(deg_val) * flint.arb.pi() / flint.arb(180)
                        ra = eval_2fl_flint(
                            Ut2_ma, Ut3_ma, flint.acb(th_a.cos()), flint.acb(th_a.sin()),
                            m2_GeV_a, m3_GeV_a, mstar_GeV_a, vEW_doublet_a, M1_2L_a, d_SM_a,
                        )
                        if ra["eta_th"] > maj_pos_max:
                            maj_pos_max = ra["eta_th"]
                        if ra["eta_th"] < maj_neg_min:
                            maj_neg_min = ra["eta_th"]

                # Regime 3: General Complex Casas-Ibarra R (z = x +/- i*y, alpha32 = 0)
                complex_R_benchmarks: dict[str, Any] = {}
                for x_deg, y_num in ((45, 5), (15, 5)):
                    x_a = flint.arb(x_deg) * flint.arb.pi() / flint.arb(180)
                    x_m = mp.mpf(x_deg) * mp.pi / mp.mpf(180)
                    y_a = flint.arb(y_num) / flint.arb(10)
                    y_m = mp.mpf(y_num) / mp.mpf(10)
                    zp_a, zm_a = flint.acb(x_a, y_a), flint.acb(x_a, -y_a)
                    zp_m, zm_m = mp.mpc(x_m, y_m), mp.mpc(x_m, -y_m)
                    rp_a = eval_2fl_flint(
                        Ut2_a, Ut3_a, zp_a.cos(), zp_a.sin(),
                        m2_GeV_a, m3_GeV_a, mstar_GeV_a, vEW_doublet_a, M1_2L_a, d_SM_a,
                    )
                    rm_a = eval_2fl_flint(
                        Ut2_a, Ut3_a, zm_a.cos(), zm_a.sin(),
                        m2_GeV_a, m3_GeV_a, mstar_GeV_a, vEW_doublet_a, M1_2L_a, d_SM_a,
                    )
                    rp_m = eval_2fl_mp(
                        Ut2_m, Ut3_m, mp.cos(zp_m), mp.sin(zp_m),
                        m2_GeV_m, m3_GeV_m, mstar_GeV_m, vEW_doublet_m, M1_2L_m, d_SM_m,
                    )
                    rm_m = eval_2fl_mp(
                        Ut2_m, Ut3_m, mp.cos(zm_m), mp.sin(zm_m),
                        m2_GeV_m, m3_GeV_m, mstar_GeV_m, vEW_doublet_m, M1_2L_m, d_SM_m,
                    )
                    track(rp_a["eps_tot"], rp_m["eps_tot"])
                    track(rp_a["eta_th"], rp_m["eta_th"])
                    track(rm_a["eta_th"], rm_m["eta_th"])
                    # Exact conjugation flip check: eps_tot(z*) = -eps_tot(z)
                    cflip_err = abs(rp_a["eps_tot"] + rm_a["eps_tot"]) / abs(rp_a["eps_tot"])
                    if cflip_err > max_conj_R_flip_err:
                        max_conj_R_flip_err = cflip_err
                    complex_R_benchmarks[f"z_x{x_deg}deg_pm_0p{y_num}i"] = {
                        "eps_tot_plus_iy": arb_str(rp_a["eps_tot"], 20),
                        "eps_tot_minus_iy": arb_str(rm_a["eps_tot"], 20),
                        "eta_B_plus_iy_2L": arb_str(rp_a["eta_th"], 20),
                        "eta_B_minus_iy_2L": arb_str(rm_a["eta_th"], 20),
                        "eta_B_minus_iy_over_planck2018_post_hoc": arb_str(rm_a["eta_th"] / etaB_planck_ref, 8),
                    }

                # Part C: Pre-registered DUNE / Hyper-K / JUNO / 0nu2beta / KATRIN falsifier observables
                A2_a = p_a["Ue2_sq"] * m2_meV_a
                A3_a = p_a["Ue3_sq"] * m3_meV_a
                mbb_min_a = A2_a - A3_a
                mbb_max_a = A2_a + A3_a
                m_beta_a = (p_a["Ue2_sq"] * m2_meV_a**2 + p_a["Ue3_sq"] * m3_meV_a**2).sqrt()
                sigma_mnu_a = m2_meV_a + m3_meV_a
                sin2_2th13_a = flint.arb(4) * p_a["s13_sq"] * p_a["c13_sq"]
                dune_app_amp_a = p_a["s23_sq"] * sin2_2th13_a
                M1_ratio_pure_over_2L = M1_pure_a / M1_2L_a

                branches_data[bname] = {
                    "octant": "upper" if p_a["delta23"] > flint.arb(0) else "lower",
                    "pmns_observables_85dps": {
                        "sin2_theta12": arb_str(p_a["s12_sq"]),
                        "sin2_theta13": arb_str(p_a["s13_sq"]),
                        "sin2_theta23": arb_str(p_a["s23_sq"]),
                        "delta23_s23sq_minus_half": arb_str(p_a["delta23"]),
                        "J_PMNS": arb_str(p_a["J"]),
                        "sin_delta_CP": arb_str(p_a["sin_d"]),
                        "cos_delta_CP": arb_str(p_a["cos_d"]),
                        "delta_CP_deg": arb_str(p_a["d_deg"], 25),
                        "anticorr_delta23_times_sin_delta": arb_str(p_a["anticorr"]),
                        "dune_appearance_amp_s23sq_sin2_2th13": arb_str(dune_app_amp_a, 25),
                    },
                    "neutrino_mass_and_0nu2beta_85dps": {
                        "m1_NO_meV": "0",
                        "m2_NO_meV": arb_str(m2_meV_a, 30),
                        "m3_NO_meV": arb_str(m3_meV_a, 30),
                        "sum_m_nu_NO_meV": arb_str(sigma_mnu_a, 30),
                        "m_beta_KATRIN_meV": arb_str(m_beta_a, 25),
                        "m_bb_NO_min_destructive_meV": arb_str(mbb_min_a, 30),
                        "m_bb_NO_max_constructive_meV": arb_str(mbb_max_a, 30),
                    },
                    "klein_v4_and_n32_images": {
                        "P_mu_tau_delta23": arb_str(p_pmt["delta23"], 20),
                        "P_mu_tau_J": arb_str(p_pmt["J"], 20),
                        "N37_delta23": arb_str(p_n37["delta23"], 20),
                        "N37_J": arb_str(p_n37["J"], 20),
                        "mu_tau_reflection_delta23": arb_str(p_ref["delta23"], 20),
                        "mu_tau_reflection_J": arb_str(p_ref["J"], 20),
                        "mu_tau_reflection_cos_delta": arb_str(p_ref["cos_d"], 20),
                        "N32_flipped_sin2_theta12": arb_str(p_n32["s12_sq"], 20),
                        "N32_flipped_delta23": arb_str(p_n32["delta23"], 20),
                        "N32_flipped_J": arb_str(p_n32["J"], 20),
                    },
                    "leptogenesis_flavor_invariants": {
                        "U_tau3_sq": arb_str(abs(Ut3_a) ** 2, 25),
                        "U_mu3_sq": arb_str(abs(Um3_a) ** 2, 25),
                        "U_tau2_sq": arb_str(abs(Ut2_a) ** 2, 25),
                        "one_minus_2_U_tau3_sq": arb_str(flint.arb(1) - flint.arb(2) * (abs(Ut3_a) ** 2), 25),
                        "one_minus_2_U_tau2_sq": arb_str(flint.arb(1) - flint.arb(2) * (abs(Ut2_a) ** 2), 25),
                        "Re_Utau2star_Utau3": arb_str(z_t_a.real, 25),
                        "Im_Utau2star_Utau3_alpha0": arb_str(z_t_a.imag, 25),
                        "Im_Umu2star_Umu3_alpha0": arb_str(z_m_a.imag, 25),
                        "Im_Ue2star_Ue3_alpha0": arb_str(z_e_a.imag, 25),
                    },
                    "leptogenesis_regimes_at_k_med_15": {
                        "M1_2loop_GeV": arb_str(M1_2L_a, 20),
                        "M1_pure_ladder_GeV": arb_str(M1_pure_a, 20),
                        "regime0_R_eq_I3_eps_1alpha": "0",
                        "regime1_real_R_pure_dirac_alpha0": {
                            "benchmarks_115dps": real_R_benchmarks,
                            "thermal_init_2L_min_eta_B": arb_str(r1_th_neg_min, 15),
                            "thermal_init_2L_max_eta_B": arb_str(r1_th_pos_max, 15),
                            "thermal_init_2L_first_quadrant_min_eta_B": arb_str(r1_q1_min, 15),
                            "thermal_init_pure_ladder_max_eta_B": arb_str(r1_th_pos_max * M1_ratio_pure_over_2L, 15),
                            "zero_init_2L_max_eta_B": arb_str(r1_z0_pos_max, 15),
                            "N32_opposite_sheet_2L_min_eta_B": arb_str(r1_n32_min, 15),
                            "N32_opposite_sheet_2L_max_eta_B": arb_str(r1_n32_max, 15),
                            "post_hoc_max_2L_over_planck2018": arb_str(r1_th_pos_max / etaB_planck_ref, 8),
                            "post_hoc_zero_init_2L_over_planck2018": arb_str(r1_z0_pos_max / etaB_planck_ref, 8),
                        },
                        "regime2_real_R_low_energy_majorana_alpha32": {
                            "benchmarks_115dps": maj_benchmarks,
                            "thermal_init_2L_min_eta_B": arb_str(maj_neg_min, 15),
                            "thermal_init_2L_max_eta_B": arb_str(maj_pos_max, 15),
                            "post_hoc_max_2L_over_planck2018": arb_str(maj_pos_max / etaB_planck_ref, 8),
                        },
                        "regime3_complex_casas_ibarra_R_alpha0": complex_R_benchmarks,
                    },
                }

            # Cross-branch comparison invariants (purely mathematical, zero measurement gates)
            pA = branches_pdg["branch_A_upper_octant_ke0_eps_plus1"]
            pB = branches_pdg["branch_B_lower_octant_ke1_eps_minus1"]
            bA_d = branches_data["branch_A_upper_octant_ke0_eps_plus1"]
            bB_d = branches_data["branch_B_lower_octant_ke1_eps_minus1"]

            dune_rate_ratio = flint.arb(bA_d["pmns_observables_85dps"]["dune_appearance_amp_s23sq_sin2_2th13"]) / flint.arb(
                bB_d["pmns_observables_85dps"]["dune_appearance_amp_s23sq_sin2_2th13"]
            )
            tau_cp_ratio_B_over_A = abs(flint.arb(bB_d["leptogenesis_flavor_invariants"]["Im_Utau2star_Utau3_alpha0"])) / abs(
                flint.arb(bA_d["leptogenesis_flavor_invariants"]["Im_Utau2star_Utau3_alpha0"])
            )
            r1_peak_ratio_B_over_A = flint.arb(
                bB_d["leptogenesis_regimes_at_k_med_15"]["regime1_real_R_pure_dirac_alpha0"]["thermal_init_2L_max_eta_B"]
            ) / flint.arb(
                bA_d["leptogenesis_regimes_at_k_med_15"]["regime1_real_R_pure_dirac_alpha0"]["thermal_init_2L_max_eta_B"]
            )

            non_iso_ok = bool(
                pA["delta23"] > flint.arb(0)
                and pB["delta23"] < flint.arb(0)
                and pA["J"] < flint.arb(0)
                and pB["J"] < flint.arb(0)
                and pA["cos_d"] < flint.arb(0)
                and pB["cos_d"] < flint.arb(0)
                and pA["s13_sq"] < pB["s13_sq"]
                and pB["s12_sq"] < pA["s12_sq"]
                and pA["anticorr"] < flint.arb(0)
                and pB["anticorr"] > flint.arb(0)
            )
            # Algebraic leptogenesis sign invariants (pure mathematics, zero external data):
            # Branch A 1-2|Ut3|^2 > 0 & q1_min > 0; Branch B 1-2|Ut3|^2 < 0 & q1_min < 0; both Majorana & complex R span (-, +)
            lepto_struct_ok = bool(
                flint.arb(bA_d["leptogenesis_flavor_invariants"]["one_minus_2_U_tau3_sq"]) > flint.arb(0)
                and flint.arb(bB_d["leptogenesis_flavor_invariants"]["one_minus_2_U_tau3_sq"]) < flint.arb(0)
                and flint.arb(bA_d["leptogenesis_regimes_at_k_med_15"]["regime1_real_R_pure_dirac_alpha0"]["thermal_init_2L_first_quadrant_min_eta_B"])
                > flint.arb(0)
                and flint.arb(bB_d["leptogenesis_regimes_at_k_med_15"]["regime1_real_R_pure_dirac_alpha0"]["thermal_init_2L_first_quadrant_min_eta_B"])
                < flint.arb(0)
                and flint.arb(bA_d["leptogenesis_regimes_at_k_med_15"]["regime2_real_R_low_energy_majorana_alpha32"]["thermal_init_2L_min_eta_B"])
                < flint.arb(0)
                and flint.arb(bA_d["leptogenesis_regimes_at_k_med_15"]["regime2_real_R_low_energy_majorana_alpha32"]["thermal_init_2L_max_eta_B"])
                > flint.arb(0)
                and flint.arb(bB_d["leptogenesis_regimes_at_k_med_15"]["regime2_real_R_low_energy_majorana_alpha32"]["thermal_init_2L_min_eta_B"])
                < flint.arb(0)
                and flint.arb(bB_d["leptogenesis_regimes_at_k_med_15"]["regime2_real_R_low_energy_majorana_alpha32"]["thermal_init_2L_max_eta_B"])
                > flint.arb(0)
            )

            # 3. Assemble Certified Witness (100% pure-math assertions, ZERO measurement gates!)
            wb = WitnessBuilder(
                "f10-octant-leptogenesis-symmetry",
                engine="python-flint",
                output_dir=REPO_ROOT / "computations" / "standard_model",
            )
            wb.add_parameter("work_dps", WORK_DPS)
            wb.add_parameter("flint_dps", FLINT_DPS)
            wb.add_parameter("output_dps", OUT_DPS)
            wb.add_parameter("fitted_parameters", 0)
            wb.add_parameter("selected", "none")

            wb.add_assertion(
                "sympy_exact_6_stage_t2_klein_v4_and_casas_ibarra_identities",
                computed=str(n_sym_ok),
                expected=str(len(sym_checks)),
                tolerance="0",
                source="F10OctantLeptogenesisSymmetryBridge (exact SymPy ring & polynomial checks)",
            )
            wb.add_assertion(
                "pmns_unitarity_klein_v4_and_flavor_unitarity_below_1e_100",
                computed=arb_str(max(max_unitarity_err, max_klein_v4_err, max_flavor_unit_err), 10),
                expected="0",
                tolerance="1e-100",
                source="F10OctantLeptogenesisSymmetryBridge.pmns_klein_v4_outer_aut_and_n37_table",
            )
            wb.add_assertion(
                "casas_ibarra_R_eq_I_real_R_total_zero_and_conjugation_flip_below_1e_100",
                computed=arb_str(max(max_R_eq_I_err, max_real_R_tot_err, max_conj_R_flip_err), 10),
                expected="0",
                tolerance="1e-100",
                source="F10OctantLeptogenesisSymmetryBridge.casas_ibarra_rank2_flavoured_and_unflavoured_identities",
            )
            wb.add_assertion(
                "f10_binary_pair_strict_non_isomorphism_and_leptogenesis_sign_structure",
                computed="1" if (non_iso_ok and lepto_struct_ok) else "0",
                expected="1",
                tolerance="0",
                source="F10OctantLeptogenesisSymmetryBridge.f10_octant_leptogenesis_master_capstone",
            )
            wb.add_assertion(
                "flint_vs_mpmath_cross_engine_rel_diff_below_1e_100",
                computed=mp.nstr(max_flint_mp_diff, 12),
                expected="0",
                tolerance="1e-100",
                source="Dual-engine 115-dps FLINT arb/acb vs 115-dps mpmath across PMNS & 2-flavor leptogenesis",
            )
            wb.add_assertion(
                "max_flint_arb_rel_radius_below_1e_100",
                computed=arb_str(max_arb_rad, 10),
                expected="0",
                tolerance="1e-100",
                source="python-flint 115-dps rigorous interval radius across all certified observables",
            )

            wb.add_data("fitted_parameters", 0)
            wb.add_data("selected", "none")
            wb.add_data("fake_retirements", 0)
            wb.add_data("lean_module", "QOU.StandardModel.F10OctantLeptogenesisSymmetryBridge")
            wb.add_data(
                "honest_verdict",
                {
                    "F10_symmetry_status": "UNPROTECTED_NON_ISOMORPHIC_BINARY_PAIR_UNDER_S5_A4_N32_N37",
                    "F10_leptogenesis_status": "ETA_B_GT_0_DOES_NOT_SPLIT_OCTANT_PAIR_ALIGNS_WITH_N32_SIN_DELTA_LT_0",
                    "F10_root_status": "OPEN_SINGLE_DUNE_HYPERK_DECIDABLE_OCTANT_BIT",
                    "summary": (
                        "1. Algebraic symmetry: Pure mu <-> tau exchange P_{mu tau} in S_5 \\ A_4 (outer "
                        "automorphism of A_4) flips BOTH Delta_23 -> -Delta_23 AND J_PMNS -> -J_PMNS (preserving "
                        "Delta_23 * J), N37 (U -> U*) preserves Delta_23 and flips J -> -J, mu-tau reflection "
                        "P_{mu tau} o N37 flips Delta_23 and preserves J while flipping cos(delta_CP) and fixing "
                        "|U_e3|^2, |U_e2|^2, and N32 flips all 4 PMNS signatures. NONE maps Branch A to Branch B. "
                        "2. Thermal leptogenesis (k_med=15 M_1 in [1.61, 3.57]e10 GeV sits cleanly in the 2-flavor "
                        "tau-equilibrated regime): at R = I_3, eps_{1alpha} = 0 identically; for real R in SO(3,R) "
                        "total eps_1 = 0 while flavored 2-flavor eta_B > 0 aligns with QOU's N32-locked sin(delta) < 0 "
                        "on BOTH Branch A (unconditionally positive on R_12 R_13 > 0; peak +4.82e-10 = 0.789x Planck "
                        "at thermal init / +2.69e-11 = 0.044x at zero init) and Branch B (peak +5.77e-10 = 0.945x "
                        "Planck, +19.7% higher due to larger c_23^2, with a tiny negative sliver near theta_R -> 90 deg "
                        "from 1-2|U_tau3|^2 = -0.0674 < 0). Flipping N32 negates the entire pure-Dirac real-R peak "
                        "to antimatter (-4.82..-5.77e-10). Once low-energy Majorana alpha_32 != 0 (real R, peak "
                        "+/-2.3e-9 = 3.8x Planck) or complex Casas-Ibarra R (peak +/-3.1e-9 = 5.0x Planck) is nonzero, "
                        "BOTH branches achieve BOTH signs and exact Planck 6.104e-10. Thus F10's binary pair remains "
                        "genuinely open for DUNE & Hyper-Kamiokande (+22.6% nu_e appearance rate shift, opposite-sign "
                        "Delta_23 * sin(delta_CP) = -0.0562 vs +0.0452) and JUNO (sin^2 theta_12 = 0.2991 vs 0.2963)."
                    ),
                },
            )
            wb.add_data("sympy_exact_checks", sym_checks)
            wb.add_data(
                "cross_branch_discriminators",
                {
                    "reactor_diff_B_minus_A_85dps": arb_str(pB["s13_sq"] - pA["s13_sq"]),
                    "solar_diff_A_minus_B_85dps": arb_str(pA["s12_sq"] - pB["s12_sq"]),
                    "octant_mirror_defect_s23A_plus_s23B_minus_1_85dps": arb_str(
                        pA["s23_sq"] + pB["s23_sq"] - flint.arb(1)
                    ),
                    "dune_appearance_rate_ratio_A_over_B": arb_str(dune_rate_ratio, 20),
                    "tau_cp_asymmetry_ratio_B_over_A_alpha0": arb_str(tau_cp_ratio_B_over_A, 20),
                    "pure_dirac_real_R_peak_etaB_ratio_B_over_A": arb_str(r1_peak_ratio_B_over_A, 20),
                },
            )
            wb.add_data("branches", branches_data)
            wb.add_data(
                "precision",
                {
                    "work_dps": WORK_DPS,
                    "flint_dps": FLINT_DPS,
                    "output_dps": OUT_DPS,
                    "max_pmns_unitarity_err": arb_str(max_unitarity_err, 10),
                    "max_klein_v4_err": arb_str(max_klein_v4_err, 10),
                    "max_flavor_unitarity_err": arb_str(max_flavor_unit_err, 10),
                    "max_R_eq_I3_err": arb_str(max_R_eq_I_err, 10),
                    "max_real_R_total_eps_err": arb_str(max_real_R_tot_err, 10),
                    "max_complex_R_conjugation_flip_err": arb_str(max_conj_R_flip_err, 10),
                    "max_flint_vs_mpmath_rel_diff": mp.nstr(max_flint_mp_diff, 12),
                    "max_arb_rel_radius": arb_str(max_arb_rad, 10),
                },
            )
            wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

            all_ok = all(a.passed for a in wb.assertions)
            if not args.no_write_witness:
                out_path = wb.save({"q0Anchor": "proton", "q0Value": arb_str(q0_a)})
                print(f"Wrote certified witness: {out_path}")

        elapsed_ms = int((time.monotonic() - t0) * 1000)
        print(
            f"=== F10 Octant Symmetry & Thermal Leptogenesis Audit ({elapsed_ms} ms) ===\n"
            f"allPassed={all_ok} ({len(wb.assertions)} pure-math assertions; sympy={n_sym_ok}/{len(sym_checks)}, "
            f"flint_mp={mp.nstr(max_flint_mp_diff, 6)}, max_rad={arb_str(max_arb_rad, 6)})\n"
            f"Branch A (upper): s23^2={bA_d['pmns_observables_85dps']['sin2_theta23'][:8]}, "
            f"dCP={bA_d['pmns_observables_85dps']['delta_CP_deg'][:7]} deg, "
            f"1-2|Ut3|^2={bA_d['leptogenesis_flavor_invariants']['one_minus_2_U_tau3_sq'][:9]}, "
            f"realR_Dirac_max={bA_d['leptogenesis_regimes_at_k_med_15']['regime1_real_R_pure_dirac_alpha0']['thermal_init_2L_max_eta_B'][:11]} "
            f"({bA_d['leptogenesis_regimes_at_k_med_15']['regime1_real_R_pure_dirac_alpha0']['post_hoc_max_2L_over_planck2018'][:5]}x Planck), "
            f"Maj_max={bA_d['leptogenesis_regimes_at_k_med_15']['regime2_real_R_low_energy_majorana_alpha32']['thermal_init_2L_max_eta_B'][:11]}\n"
            f"Branch B (lower): s23^2={bB_d['pmns_observables_85dps']['sin2_theta23'][:8]}, "
            f"dCP={bB_d['pmns_observables_85dps']['delta_CP_deg'][:7]} deg, "
            f"1-2|Ut3|^2={bB_d['leptogenesis_flavor_invariants']['one_minus_2_U_tau3_sq'][:9]}, "
            f"realR_Dirac_max={bB_d['leptogenesis_regimes_at_k_med_15']['regime1_real_R_pure_dirac_alpha0']['thermal_init_2L_max_eta_B'][:11]} "
            f"({bB_d['leptogenesis_regimes_at_k_med_15']['regime1_real_R_pure_dirac_alpha0']['post_hoc_max_2L_over_planck2018'][:5]}x Planck), "
            f"Maj_max={bB_d['leptogenesis_regimes_at_k_med_15']['regime2_real_R_low_energy_majorana_alpha32']['thermal_init_2L_max_eta_B'][:11]}\n"
            f"DUNE nu_e appearance rate ratio A/B = {arb_str(dune_rate_ratio, 6)} | "
            f"|Im(Ut2* Ut3)| B/A = {arb_str(tau_cp_ratio_B_over_A, 6)}"
        )
        return 0 if all_ok else 1
    finally:
        flint.ctx.dps = prev_flint_dps


if __name__ == "__main__":
    raise SystemExit(main())
