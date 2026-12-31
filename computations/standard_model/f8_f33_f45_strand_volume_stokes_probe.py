#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 135-dps python-flint (flint.arb) + 125-dps mpmath + exact SymPy certification of QOU.StandardModel.F8F33F45StrandEqualityVolumeAndStokesBridge (F8 UV S_5 strand-weight equality & symmetry-breaking bound, F33 hyperbolic-to-torus volume bridge Vol(4_1) vs Vol(T(2,4)) = 0 & Gueritaud-Futer octahedral tau ceiling, and F45 Borel-Ecalle unit Stokes multiplier S_inst = 1 resurgence screening & CODATA 2022 sensitivity).
"""Certified 135/125/85-dps Dual FLINT+mpmath + SymPy Probe:
Deep Obstruction Attack on F8 (UV S_5 Strand-Weight Equality), F33 (Muon Vol(4_1) vs T(2,4)
Hyperbolic-to-Torus Bridge & Octahedral Tau Ceiling), and F45 (Unit Stokes Multiplier S_inst = 1
Borel-Ecalle Resurgence Readout).

Companion Stage-T2 Lean 4 file (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
0 unproved placeholders, 0 custom axioms, 0 [Field], 0 global instances, 0 measured literals):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/F8F33F45StrandEqualityVolumeAndStokesBridge.lean

Policy:
  - selected = "none", fitted_parameters = 0, fake_retirements = 0, q0Anchor = "proton"
  - Dual 135-dps flint.arb + 125-dps mpmath (context-scoped `with mp.workdps(WORK_DPS):`), 85-dps output
  - Zero raw JSON floats, zero float literals, zero `import math`, zero quadrature calls
  - Zero measurement-based pass/fail gates; CODATA 2022 / PDG 2024 literals isolated strictly in
    `COMPARISON_BOUNDARY_EXPERIMENTAL` for post-derivation diagnostic reporting only.
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path
from typing import Any

import flint
import mpmath as mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(REPO_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
from qou_substrate.constants import q_at, vol_4_1_at  # noqa: E402
from qou_substrate.exact import q0_ball, vol_4_1_ball  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

FLINT_DPS = 135
FLINT_BITS = 460
WORK_DPS = 125
OUT_DPS = 85

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "policy": (
        "Owner Ruling #23: CODATA 2022 and PDG 2024 published lepton masses and electroweak "
        "mixing benchmarks enter strictly as post-derivation comparison targets; zero measured "
        "literals enter any algebraic proof, derivation, or pass/fail gate."
    ),
    "sources": {
        "CODATA_2022": {
            "citation": (
                "E. Tiesinga, P. J. Mohr, D. B. Newell, and B. N. Taylor (CODATA 2022), "
                "Rev. Mod. Phys. 97, 025002 (2025)"
            ),
            "m_mu_over_m_e": "206.7682827",
            "m_mu_over_m_e_unc": "0.0000046",
            "m_tau_over_m_e": "3477.23",
            "m_tau_over_m_e_unc": "0.23",
        },
        "PDG_2024": {
            "citation": (
                "S. Navas et al. (Particle Data Group), Review of Particle Physics, "
                "Phys. Rev. D 110, 030001 (2024)"
            ),
            "m_tau_over_m_mu": "16.8170",
            "m_tau_over_m_mu_unc": "0.0011",
            "sin2_theta_W_MSbar_MZ": "0.23122",
            "sin2_theta_W_MSbar_MZ_unc": "0.00004",
        },
        "literature_topology_and_resurgence": {
            "thurston_1979": "W. P. Thurston, The Geometry and Topology of Three-Manifolds (Princeton, 1979)",
            "cao_meyerhoff_2001": "C. Cao and G. R. Meyerhoff, Invent. Math. 146 (2001) 451-478",
            "gueritaud_futer_2006": "F. Gueritaud and D. Futer, Geom. Topol. 10 (2006) 1239-1284",
            "kashaev_1997": "R. M. Kashaev, Lett. Math. Phys. 39 (1997) 269-275",
            "murakami_murakami_2001": "H. Murakami and J. Murakami, Acta Math. 186 (2001) 85-104",
            "ecalle_1981": "J. Ecalle, Les Fonctions Resurgentes, Vols. I-III (Publ. Math. Orsay, 1981-1985)",
            "aniceto_basar_schiappa_2019": "I. Aniceto, G. Basar, R. Schiappa, Phys. Rep. 809 (2019) 1-135",
            "garoufalidis_gu_marino_2021": "S. Garoufalidis, J. Gu, M. Marino, Commun. Math. Phys. 386 (2021) 469-493",
            "georgi_glashow_1974": "H. Georgi and S. L. Glashow, Phys. Rev. Lett. 32 (1974) 438-441",
        },
    },
}


def fmt_mp(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps)


def fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def mp_from_arb(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.mid().str(WORK_DPS + 8, radius=False))


def rel_diff_mp_arb(m_val: mp.mpf, a_val: flint.arb) -> mp.mpf:
    a_mid = mp_from_arb(a_val)
    denom = abs(m_val) if abs(m_val) > mp.mpf("1e-80") else mp.mpf(1)
    return abs(m_val - a_mid) / denom


def run_sympy_stage_t2_certifications() -> dict[str, int]:
    """Exact SymPy polynomial-ring verification of every Lean identity in F8F33F45StrandEqualityVolumeAndStokesBridge."""
    q, wW, wV, sin2 = sp.symbols("q wW wV sin2")
    z = sp.symbols("z")
    S, S1, S2, e, D, rb, re_, Eh = sp.symbols("S S1 S2 e D rb re_ Eh")

    # Pillar 1 (F8): UV Weinberg defect & quantum-dimension factorization
    f8_defect = sp.expand(
        (2 * wW + 6 * wV) * (8 * sin2 - 3)
        - 6 * (wV - wW)
        - 8 * ((2 * wW + 6 * wV) * sin2 - 3 * wV)
    )
    f8_qdim_fac = sp.expand(
        6 * q**2 * (wW - wV)
        - (q - 1) ** 2 * (2 * q**2 + q + 2)
        - (2 * (3 * q**2 * wW - (q**4 + q**2 + 1)) - 3 * q * (2 * q * wV - (q**2 + 1)))
    )
    f8_qdim_weinberg = sp.expand(
        q**2 * (2 * wW + 6 * wV) * (3 - 8 * sin2)
        - (q - 1) ** 2 * (2 * q**2 + q + 2)
        + q**2 * ((2 * wW + 6 * wV) * (8 * sin2 - 3) - 6 * (wV - wW))
        - (6 * q**2 * (wW - wV) - (q - 1) ** 2 * (2 * q**2 + q + 2))
    )
    f8_defects = int(f8_defect != 0) + int(f8_qdim_fac != 0) + int(f8_qdim_weinberg != 0)

    # Pillar 2 (F33): Figure-eight tetrahedral gluing cyclotomic algebra
    P = z**2 - z + 1
    f33_recip = sp.expand(z * (1 - z) - 1 + P)
    f33_cube = sp.expand(z**3 + 1 - (z + 1) * P)
    f33_sixth = sp.expand(z**6 - 1 - (z**3 - 1) * (z + 1) * P)
    f33_disc = sp.expand((2 * z - 1) ** 2 + 3 - 4 * P)
    f33_amphi = sp.expand(((1 - z) ** 2 - (1 - z) + 1) - P)
    f33_defects = (
        int(f33_recip != 0)
        + int(f33_cube != 0)
        + int(f33_sixth != 0)
        + int(f33_disc != 0)
        + int(f33_amphi != 0)
    )

    # Pillar 3 (F45): Borel-Ecalle Stokes group law & sensitivity
    st1 = lambda s_: 1 + s_ * e * D  # noqa: E731
    se2 = lambda s_: 2 + 2 * s_ * e * D + (s_ * e * D) ** 2  # noqa: E731
    scr = lambda s_: rb * (1 - s_ * Eh)  # noqa: E731

    f45_comp1 = sp.expand(st1(S1) * st1(S2) - st1(S1 + S2) - S1 * S2 * e**2 * D**2)
    f45_inv1 = sp.expand(st1(S) * st1(-S) - (1 - S**2 * e**2 * D**2))
    f45_exp2 = sp.expand(
        se2(S1) * se2(S2)
        - 2 * se2(S1 + S2)
        - S1 * S2 * (e * D) ** 3 * (2 * (S1 + S2) + S1 * S2 * e * D)
    )
    f45_sens = sp.expand(scr(S2) - scr(S1) + (rb * Eh) * (S2 - S1))
    f45_denom = sp.expand(
        (1 + S * Eh) * (re_ - scr(S)) - rb * (S * Eh) ** 2 - ((1 + S * Eh) * re_ - rb)
    )
    f45_defects = (
        int(f45_comp1 != 0)
        + int(f45_inv1 != 0)
        + int(f45_exp2 != 0)
        + int(f45_sens != 0)
        + int(f45_denom != 0)
    )

    return {
        "pillar1_f8_strand_equality_defects": f8_defects,
        "pillar2_f33_fig8_gluing_defects": f33_defects,
        "pillar3_f45_stokes_group_defects": f45_defects,
    }


def qpoch_inf_mp(x: mp.mpf, max_n: int = 4000) -> mp.mpf:
    prod = mp.mpf(1)
    xk = x
    thresh = mp.mpf("1e-132")
    for _ in range(max_n):
        prod *= mp.mpf(1) - xk
        xk *= x
        if xk < thresh:
            break
    return prod


def qpoch_inf_arb(x: flint.arb, max_n: int = 4000) -> flint.arb:
    prod = flint.arb(1)
    xk = x
    thresh = flint.arb("1e-132")
    for _ in range(max_n):
        prod *= flint.arb(1) - xk
        xk *= x
        if xk < thresh:
            break
    return prod


def main() -> None:
    parser = argparse.ArgumentParser(
        description="F8/F33/F45 Deep Obstruction Attack: UV S_5 Strand Equality, Vol(4_1) vs T(2,4), and Unit Stokes Resurgence"
    )
    parser.add_argument("--dry-run", action="store_true", help="Run checks without writing witness file")
    args = parser.parse_args()

    sym_checks = run_sympy_stage_t2_certifications()
    sym_total_defects = sum(sym_checks.values())
    if sym_total_defects != 0:
        raise RuntimeError(f"SymPy algebraic certification failed: {sym_checks}")

    prev_flint_dps = flint.ctx.dps
    flint.ctx.dps = FLINT_DPS
    try:
        with mp.workdps(WORK_DPS):
            certified_pairs: list[tuple[str, mp.mpf, flint.arb]] = []

            def record(name: str, val_m: mp.mpf, val_a: flint.arb) -> None:
                certified_pairs.append((name, val_m, val_a))

            # Independent proton-anchored q_0 and Vol(4_1) in both mpmath and python-flint
            q0_m = q_at(WORK_DPS + 6)
            q0_a = q0_ball(FLINT_BITS)
            vol41_m = vol_4_1_at(WORK_DPS + 6)
            vol41_a = vol_4_1_ball(FLINT_BITS)
            record("q0", q0_m, q0_a)
            record("Vol_4_1", vol41_m, vol41_a)

            # -----------------------------------------------------------------
            # Pillar 1: F8 UV S_5 Strand-Weight Equality & Symmetry-Breaking Bound
            # -----------------------------------------------------------------
            q0_inv_m = mp.mpf(1) / q0_m
            q0_inv_a = flint.arb(1) / q0_a
            qint2_m = q0_m + q0_inv_m
            qint2_a = q0_a + q0_inv_a
            qint3_m = q0_m**2 + mp.mpf(1) + q0_inv_m**2
            qint3_a = q0_a**2 + flint.arb(1) + q0_inv_a**2

            wW_qdim_m = qint3_m / mp.mpf(3)
            wW_qdim_a = qint3_a / flint.arb(3)
            wV_qdim_m = qint2_m / mp.mpf(2)
            wV_qdim_a = qint2_a / flint.arb(2)
            dw_qdim_m = wW_qdim_m - wV_qdim_m
            dw_qdim_a = wW_qdim_a - wV_qdim_a
            dw_factored_m = (
                (q0_m - mp.mpf(1)) ** 2
                * (mp.mpf(2) * q0_m**2 + q0_m + mp.mpf(2))
                / (mp.mpf(6) * q0_m**2)
            )
            dw_factored_a = (
                (q0_a - flint.arb(1)) ** 2
                * (flint.arb(2) * q0_a**2 + q0_a + flint.arb(2))
                / (flint.arb(6) * q0_a**2)
            )
            eps_qdim_m = dw_qdim_m / wV_qdim_m
            eps_qdim_a = dw_qdim_a / wV_qdim_a

            sin2_s5_m = mp.mpf(3) / mp.mpf(8)
            sin2_s5_a = flint.arb(3) / flint.arb(8)
            sin2_qdim_m = (mp.mpf(3) * wV_qdim_m) / (mp.mpf(2) * wW_qdim_m + mp.mpf(6) * wV_qdim_m)
            sin2_qdim_a = (flint.arb(3) * wV_qdim_a) / (
                flint.arb(2) * wW_qdim_a + flint.arb(6) * wV_qdim_a
            )
            dsin2_qdim_m = sin2_qdim_m - sin2_s5_m
            dsin2_qdim_a = sin2_qdim_a - sin2_s5_a
            dsin2_qdim_rel_m = dsin2_qdim_m / sin2_s5_m
            dsin2_qdim_rel_a = dsin2_qdim_a / sin2_s5_a

            # Linear UV sensitivity d(sin^2 theta_W)/d(eps) at eps = 0: -3/32
            # Exact envelope: for |Delta sin^2 theta_W| <= 1e-3, max eps = 32/(3*1000) * 1/(1 - 1/375)
            uv_slope_m = -mp.mpf(3) / mp.mpf(32)
            uv_slope_a = -flint.arb(3) / flint.arb(32)
            tol_uv_1e3_m = mp.mpf(1) / mp.mpf(1000)
            tol_uv_1e3_a = flint.arb(1) / flint.arb(1000)
            # Solving 3/(8 + 2*eps) = 3/8 - tol => eps = 32*tol / (3 - 8*tol)
            eps_bound_1e3_m = (mp.mpf(32) * tol_uv_1e3_m) / (mp.mpf(3) - mp.mpf(8) * tol_uv_1e3_m)
            eps_bound_1e3_a = (flint.arb(32) * tol_uv_1e3_a) / (
                flint.arb(3) - flint.arb(8) * tol_uv_1e3_a
            )

            for nm, vm, va in (
                ("wW_qdim", wW_qdim_m, wW_qdim_a),
                ("wV_qdim", wV_qdim_m, wV_qdim_a),
                ("dw_qdim", dw_qdim_m, dw_qdim_a),
                ("dw_factored", dw_factored_m, dw_factored_a),
                ("eps_qdim", eps_qdim_m, eps_qdim_a),
                ("sin2_s5", sin2_s5_m, sin2_s5_a),
                ("sin2_qdim", sin2_qdim_m, sin2_qdim_a),
                ("dsin2_qdim", dsin2_qdim_m, dsin2_qdim_a),
                ("dsin2_qdim_rel", dsin2_qdim_rel_m, dsin2_qdim_rel_a),
                ("uv_slope", uv_slope_m, uv_slope_a),
                ("eps_bound_1e3", eps_bound_1e3_m, eps_bound_1e3_a),
            ):
                record(nm, vm, va)

            eps_scan_rows: list[dict[str, str]] = []
            for label, num, den in (
                ("eps_neg_1pct", -1, 100),
                ("eps_neg_0p1pct", -1, 1000),
                ("eps_zero_S5", 0, 1),
                ("eps_pos_0p1pct", 1, 1000),
                ("eps_pos_1pct", 1, 100),
                ("eps_pos_5pct", 5, 100),
            ):
                em = mp.mpf(num) / mp.mpf(den)
                ea = flint.arb(num) / flint.arb(den)
                sm = mp.mpf(3) / (mp.mpf(8) + mp.mpf(2) * em)
                sa = flint.arb(3) / (flint.arb(8) + flint.arb(2) * ea)
                dm = sm - sin2_s5_m
                da = sa - sin2_s5_a
                record(f"f8_scan_{label}_sin2", sm, sa)
                record(f"f8_scan_{label}_delta", dm, da)
                eps_scan_rows.append(
                    {
                        "label": label,
                        "eps_wW_over_wV_minus_1_15dps": fmt_mp(em, 15),
                        "sin2_theta_W_UV_85dps": fmt_mp(sm),
                        "delta_from_3_over_8_15dps": fmt_mp(dm, 15),
                    }
                )

            # -----------------------------------------------------------------
            # Pillar 2: F33 Hyperbolic-to-Torus Bridge & Gueritaud-Futer Ceiling
            # -----------------------------------------------------------------
            tau_m = mp.log(q0_m)
            tau_a = q0_a.log()
            hbar_q_m = mp.mpf(1) - q0_inv_m
            hbar_q_a = flint.arb(1) - q0_inv_a

            # Ideal regular tetrahedron z = 1/2 + i*sqrt(3)/2 (root of z^2 - z + 1 = 0)
            z_re_m = mp.mpf(1) / mp.mpf(2)
            z_re_a = flint.arb(1) / flint.arb(2)
            z_im_m = mp.sqrt(mp.mpf(3)) / mp.mpf(2)
            z_im_a = flint.arb(3).sqrt() / flint.arb(2)
            z_mod_sq_m = z_re_m**2 + z_im_m**2
            z_mod_sq_a = z_re_a**2 + z_im_a**2

            v3_m = vol41_m / mp.mpf(2)
            v3_a = vol41_a / flint.arb(2)
            # Regular ideal octahedron volume v_8 = 4 * G (Catalan's constant)
            v8_m = mp.mpf(4) * mp.catalan
            v8_a = flint.arb(4) * flint.arb.const_catalan()
            two_v8_m = mp.mpf(2) * v8_m
            two_v8_a = flint.arb(2) * v8_a
            gf_ratio_v8_over_v3_m = v8_m / v3_m
            gf_ratio_v8_over_v3_a = v8_a / v3_a

            r_mu_bare_m = vol41_m / (hbar_q_m**2)
            r_mu_bare_a = vol41_a / (hbar_q_a**2)
            r_tau_gf_ceiling_m = two_v8_m / (hbar_q_m**2)
            r_tau_gf_ceiling_a = two_v8_a / (hbar_q_a**2)

            for nm, vm, va in (
                ("tau_ln_q0", tau_m, tau_a),
                ("hbar_q", hbar_q_m, hbar_q_a),
                ("z_re", z_re_m, z_re_a),
                ("z_im", z_im_m, z_im_a),
                ("z_mod_sq", z_mod_sq_m, z_mod_sq_a),
                ("v3_regular_tetrahedron", v3_m, v3_a),
                ("v8_regular_octahedron", v8_m, v8_a),
                ("two_v8_gf_ceiling", two_v8_m, two_v8_a),
                ("gf_ratio_v8_over_v3", gf_ratio_v8_over_v3_m, gf_ratio_v8_over_v3_a),
                ("r_mu_bare", r_mu_bare_m, r_mu_bare_a),
                ("r_tau_gf_ceiling", r_tau_gf_ceiling_m, r_tau_gf_ceiling_a),
            ):
                record(nm, vm, va)

            # -----------------------------------------------------------------
            # Pillar 3: F45 Unit Stokes Multiplier S_inst = 1 Resurgence Readout
            # -----------------------------------------------------------------
            A_m = (mp.pi**2) / mp.mpf(6)
            A_a = (flint.arb.pi() ** 2) / flint.arb(6)
            r3_fourth_m = mp.power(mp.mpf(3), mp.mpf(1) / mp.mpf(4))
            r3_fourth_a = flint.arb(3) ** (flint.arb(1) / flint.arb(4))

            E0_m = (mp.mpf(2) / r3_fourth_m) * mp.exp(-A_m / tau_m)
            E0_a = (flint.arb(2) / r3_fourth_a) * (-A_a / tau_a).exp()
            J_m = mp.sqrt(hbar_q_m / tau_m)
            J_a = (hbar_q_a / tau_a).sqrt()
            Eh_m = E0_m * J_m
            Eh_a = E0_a * J_a

            # Independent q-side Dedekind S-duality check
            P1_m = qpoch_inf_mp(q0_inv_m)
            P1_a = qpoch_inf_arb(q0_inv_a)
            eta_p_m = (q0_inv_m ** (mp.mpf(1) / mp.mpf(24))) * P1_m
            eta_p_a = (q0_inv_a ** (flint.arb(1) / flint.arb(24))) * P1_a
            Eh_qside_m = mp.sqrt(mp.mpf(2) * hbar_q_m / (mp.pi * mp.sqrt(mp.mpf(3)))) * eta_p_m
            Eh_qside_a = (
                flint.arb(2) * hbar_q_a / (flint.arb.pi() * flint.arb(3).sqrt())
            ).sqrt() * eta_p_a
            sdual_rel_gap_m = abs(Eh_m - Eh_qside_m) / Eh_m

            # Metaplectic half-weight factor exp(tau/48)
            w_meta_m = mp.exp(tau_m / mp.mpf(48))
            w_meta_a = (tau_a / flint.arb(48)).exp()
            E_meta_m = w_meta_m * Eh_m
            E_meta_a = w_meta_a * Eh_a

            # Rejected continuous log-derivative readout: -d/dtau ln(1 + E0) * (tau^2 / Vol(4_1))?
            # Exact continuous fractional shift: (A / Vol(4_1)) * E0 / (1 + E0)
            delta_log_E0_m = (A_m / vol41_m) * (E0_m / (mp.mpf(1) + E0_m))
            delta_log_E0_a = (A_a / vol41_a) * (E0_a / (flint.arb(1) + E0_a))
            r_mu_logderiv_m = r_mu_bare_m * (mp.mpf(1) - delta_log_E0_m)
            r_mu_logderiv_a = r_mu_bare_a * (flint.arb(1) - delta_log_E0_a)

            # Exact denominator vs linear screening gap at S = 1
            r_mu_lin_S1_m = r_mu_bare_m * (mp.mpf(1) - Eh_m)
            r_mu_lin_S1_a = r_mu_bare_a * (flint.arb(1) - Eh_a)
            r_mu_exact_S1_m = r_mu_bare_m / (mp.mpf(1) + Eh_m)
            r_mu_exact_S1_a = r_mu_bare_a / (flint.arb(1) + Eh_a)
            denom_lin_gap_m = r_mu_exact_S1_m - r_mu_lin_S1_m
            denom_lin_gap_a = r_mu_exact_S1_a - r_mu_lin_S1_a
            denom_lin_gap_ppb_m = (denom_lin_gap_m / r_mu_bare_m) * mp.mpf(10**9)
            denom_lin_gap_ppb_a = (denom_lin_gap_a / r_mu_bare_a) * flint.arb(10**9)

            # Linear sensitivity d(m_mu/m_e)/dS = -r_mu_bare * Eh
            sens_dR_dS_m = -r_mu_bare_m * Eh_m
            sens_dR_dS_a = -r_mu_bare_a * Eh_a
            sens_ppb_per_unit_S_m = Eh_m * mp.mpf(10**9)
            sens_ppb_per_unit_S_a = Eh_a * flint.arb(10**9)

            # Precision windows around S = 1
            # 0.005% = 5e-5 fractional window, and 1 ppb = 1e-9 fractional window
            win_0p005pct_dS_m = (mp.mpf(5) / mp.mpf(10**5)) / Eh_m
            win_0p005pct_dS_a = (flint.arb(5) / flint.arb(10**5)) / Eh_a
            win_1ppb_dS_m = (mp.mpf(1) / mp.mpf(10**9)) / Eh_m
            win_1ppb_dS_a = (flint.arb(1) / flint.arb(10**9)) / Eh_a

            # Metaplectic S = 1
            r_mu_meta_S1_m = r_mu_bare_m * (mp.mpf(1) - E_meta_m)
            r_mu_meta_S1_a = r_mu_bare_a * (flint.arb(1) - E_meta_a)

            for nm, vm, va in (
                ("A_pi2_over_6", A_m, A_a),
                ("E0", E0_m, E0_a),
                ("J_sqrt_hbar_over_tau", J_m, J_a),
                ("E_hbar", Eh_m, Eh_a),
                ("P1_q0_inv", P1_m, P1_a),
                ("eta_q0_inv", eta_p_m, eta_p_a),
                ("E_hbar_qside", Eh_qside_m, Eh_qside_a),
                ("w_meta", w_meta_m, w_meta_a),
                ("E_meta", E_meta_m, E_meta_a),
                ("delta_log_E0", delta_log_E0_m, delta_log_E0_a),
                ("r_mu_logderiv", r_mu_logderiv_m, r_mu_logderiv_a),
                ("r_mu_lin_S1", r_mu_lin_S1_m, r_mu_lin_S1_a),
                ("r_mu_exact_S1", r_mu_exact_S1_m, r_mu_exact_S1_a),
                ("denom_lin_gap", denom_lin_gap_m, denom_lin_gap_a),
                ("denom_lin_gap_ppb", denom_lin_gap_ppb_m, denom_lin_gap_ppb_a),
                ("sens_dR_dS", sens_dR_dS_m, sens_dR_dS_a),
                ("sens_ppb_per_unit_S", sens_ppb_per_unit_S_m, sens_ppb_per_unit_S_a),
                ("win_0p005pct_dS", win_0p005pct_dS_m, win_0p005pct_dS_a),
                ("win_1ppb_dS", win_1ppb_dS_m, win_1ppb_dS_a),
                ("r_mu_meta_S1", r_mu_meta_S1_m, r_mu_meta_S1_a),
            ):
                record(nm, vm, va)

            # Stokes multiplier sweep S_inst in {-1, 0, +1/2, +1, +3/2, +2}
            stokes_sweep_derived: list[dict[str, str]] = []
            stokes_sweep_vals: list[tuple[str, mp.mpf, mp.mpf]] = []
            for lbl, s_num, s_den in (
                ("S_neg1_antiscreen", -1, 1),
                ("S_0_bare", 0, 1),
                ("S_pos_half", 1, 2),
                ("S_pos1_unit_eta", 1, 1),
                ("S_pos_three_halves", 3, 2),
                ("S_pos2_double", 2, 1),
            ):
                sm = mp.mpf(s_num) / mp.mpf(s_den)
                sa = flint.arb(s_num) / flint.arb(s_den)
                rm = r_mu_bare_m * (mp.mpf(1) - sm * Eh_m)
                ra = r_mu_bare_a * (flint.arb(1) - sa * Eh_a)
                shift_ppb_m = -sm * Eh_m * mp.mpf(10**9)
                shift_ppb_a = -sa * Eh_a * flint.arb(10**9)
                record(f"f45_sweep_{lbl}_r_mu", rm, ra)
                record(f"f45_sweep_{lbl}_shift_ppb", shift_ppb_m, shift_ppb_a)
                stokes_sweep_vals.append((lbl, sm, rm))
                stokes_sweep_derived.append(
                    {
                        "label": lbl,
                        "S_inst": f"{s_num}/{s_den}" if s_den != 1 else str(s_num),
                        "r_mu_over_me_85dps": fmt_mp(rm),
                        "screening_shift_ppb_15dps": fmt_mp(shift_ppb_m, 15),
                    }
                )

            # -----------------------------------------------------------------
            # Dual-Engine Verification Loop (ALL derived quantities covered!)
            # -----------------------------------------------------------------
            max_rel_diff = mp.mpf(0)
            max_rel_diff_name = ""
            max_arb_rad = mp.mpf(0)
            max_arb_rad_name = ""
            for nm, vm, va in certified_pairs:
                rd = rel_diff_mp_arb(vm, va)
                rad_m = mp.mpf(va.rad().mid().str(30, radius=False))
                if rd > max_rel_diff:
                    max_rel_diff = rd
                    max_rel_diff_name = nm
                if rad_m > max_arb_rad:
                    max_arb_rad = rad_m
                    max_arb_rad_name = nm

            if max_rel_diff > mp.mpf("1e-100"):
                raise RuntimeError(
                    f"Dual-engine mismatch on {max_rel_diff_name}: rel_diff={max_rel_diff}"
                )
            if max_arb_rad > mp.mpf("1e-105"):
                raise RuntimeError(
                    f"FLINT ball radius too wide on {max_arb_rad_name}: rad={max_arb_rad}"
                )

            # -----------------------------------------------------------------
            # Post-Derivation Experimental Comparison Boundary (NO pass/fail gates!)
            # -----------------------------------------------------------------
            c_rmu = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["sources"]["CODATA_2022"]["m_mu_over_m_e"])
            c_rmu_unc = mp.mpf(
                COMPARISON_BOUNDARY_EXPERIMENTAL["sources"]["CODATA_2022"]["m_mu_over_m_e_unc"]
            )
            c_rtau_mu = mp.mpf(
                COMPARISON_BOUNDARY_EXPERIMENTAL["sources"]["PDG_2024"]["m_tau_over_m_mu"]
            )
            c_1sigma_ppb = (c_rmu_unc / c_rmu) * mp.mpf(10**9)

            # Empirical inversion of S_inst from CODATA 2022 (diagnostic only)
            frac_gap_codata = (r_mu_bare_m - c_rmu) / r_mu_bare_m
            S_inst_inferred_eta = frac_gap_codata / Eh_m
            S_inst_inferred_eta_unc = (c_rmu_unc / r_mu_bare_m) / Eh_m
            S_inst_inferred_meta = frac_gap_codata / E_meta_m
            S_inst_inferred_meta_unc = (c_rmu_unc / r_mu_bare_m) / E_meta_m

            sweep_diagnostics: list[dict[str, str]] = []
            for lbl, sm, rm in stokes_sweep_vals:
                res_ppb = ((rm - c_rmu) / c_rmu) * mp.mpf(10**9)
                pull_sig = (rm - c_rmu) / c_rmu_unc
                sweep_diagnostics.append(
                    {
                        "label": lbl,
                        "S_inst_15dps": fmt_mp(sm, 15),
                        "residual_vs_CODATA2022_ppb_15dps": fmt_mp(res_ppb, 15),
                        "pull_sigma_15dps": fmt_mp(pull_sig, 15),
                    }
                )
            # Append metaplectic S=1 and rejected log-deriv diagnostics
            for lbl, rm in (
                ("S_pos1_unit_metaplectic_half_weight", r_mu_meta_S1_m),
                ("S_pos1_exact_denom_1_over_1_plus_Eh", r_mu_exact_S1_m),
                ("rejected_continuous_log_derivative", r_mu_logderiv_m),
            ):
                res_ppb = ((rm - c_rmu) / c_rmu) * mp.mpf(10**9)
                pull_sig = (rm - c_rmu) / c_rmu_unc
                sweep_diagnostics.append(
                    {
                        "label": lbl,
                        "S_inst_15dps": "1",
                        "residual_vs_CODATA2022_ppb_15dps": fmt_mp(res_ppb, 15),
                        "pull_sigma_15dps": fmt_mp(pull_sig, 15),
                    }
                )

            gf_shortfall_factor = c_rtau_mu / gf_ratio_v8_over_v3_m

            payload: dict[str, Any] = {
                "policy_and_governance": {
                    "selected": "none",
                    "fitted_parameters": 0,
                    "fake_retirements": 0,
                    "measurement_based_pass_fail_gates": 0,
                    "quadrature_calls": 0,
                    "q0_anchor": "proton",
                    "lean_companion": "QOU.StandardModel.F8F33F45StrandEqualityVolumeAndStokesBridge",
                    "open_f_table_items_analyzed": ["F8", "F33", "F45"],
                    "honest_quarantine_status": {
                        "F8": "Algebraic S_5 transitivity -> w_W = w_V -> sin^2 theta_W = 3/8 and naive q-dim lowering proved unconditionally; dynamical UV S_5 mechanism remains quarantined.",
                        "F33": "Algebraic z^2-z+1=0 gluing, Vol(T(2,4))=0 < Vol(4_1)=2v_3 separation, and Gueritaud-Futer tau ceiling < 4 proved; physical connector-to-volume rule remains quarantined.",
                        "F45": "Borel-Ecalle Stokes group law, amphicheiral S^2=1 -> S=+/-1 dichotomy, positive screening -> S=+1, and CODATA sensitivity proved; continuum resurgence proof of S_inst=1 remains quarantined.",
                    },
                },
                "sympy_stage_t2_certifications": {
                    **sym_checks,
                    "total_defects": sym_total_defects,
                },
                "pillar1_f8_uv_strand_weight_equality": {
                    "q0_85dps": fmt_mp(q0_m),
                    "wW_qdim_85dps": fmt_mp(wW_qdim_m),
                    "wV_qdim_85dps": fmt_mp(wV_qdim_m),
                    "dw_qdim_85dps": fmt_mp(dw_qdim_m),
                    "dw_factored_85dps": fmt_mp(dw_factored_m),
                    "eps_qdim_relative_excess_85dps": fmt_mp(eps_qdim_m),
                    "sin2_theta_W_S5_fixed_point_85dps": fmt_mp(sin2_s5_m),
                    "sin2_theta_W_qdim_85dps": fmt_mp(sin2_qdim_m),
                    "delta_sin2_qdim_vs_3_over_8_85dps": fmt_mp(dsin2_qdim_m),
                    "delta_sin2_qdim_rel_percent_15dps": fmt_mp(dsin2_qdim_rel_m * mp.mpf(100), 15),
                    "linear_uv_slope_dsin2_deps_85dps": fmt_mp(uv_slope_m),
                    "max_eps_for_1e3_uv_shift_85dps": fmt_mp(eps_bound_1e3_m),
                    "uv_symmetry_breaking_scan": eps_scan_rows,
                },
                "pillar2_f33_hyperbolic_volume_and_torus_bridge": {
                    "tau_ln_q0_85dps": fmt_mp(tau_m),
                    "hbar_q_85dps": fmt_mp(hbar_q_m),
                    "fig8_tetrahedron_z_re_85dps": fmt_mp(z_re_m),
                    "fig8_tetrahedron_z_im_85dps": fmt_mp(z_im_m),
                    "fig8_tetrahedron_z_mod_sq_85dps": fmt_mp(z_mod_sq_m),
                    "Vol_T_2_4_exact": "0",
                    "v3_regular_ideal_tetrahedron_85dps": fmt_mp(v3_m),
                    "Vol_4_1_85dps": fmt_mp(vol41_m),
                    "v8_regular_ideal_octahedron_4G_85dps": fmt_mp(v8_m),
                    "two_v8_gueritaud_futer_ceiling_85dps": fmt_mp(two_v8_m),
                    "gf_ceiling_ratio_v8_over_v3_85dps": fmt_mp(gf_ratio_v8_over_v3_m),
                    "r_mu_bare_Vol41_over_hbar_q2_85dps": fmt_mp(r_mu_bare_m),
                    "r_tau_geom_gf_ceiling_85dps": fmt_mp(r_tau_gf_ceiling_m),
                },
                "pillar3_f45_unit_stokes_resurgence_readout": {
                    "A_pi2_over_6_85dps": fmt_mp(A_m),
                    "E0_85dps": fmt_mp(E0_m),
                    "J_sqrt_hbar_over_tau_85dps": fmt_mp(J_m),
                    "E_hbar_85dps": fmt_mp(Eh_m),
                    "E_hbar_qside_dedekind_85dps": fmt_mp(Eh_qside_m),
                    "E_hbar_sdual_rel_gap_15dps": fmt_mp(sdual_rel_gap_m, 15),
                    "w_meta_exp_tau_over_48_85dps": fmt_mp(w_meta_m),
                    "E_meta_85dps": fmt_mp(E_meta_m),
                    "delta_log_E0_rejected_85dps": fmt_mp(delta_log_E0_m),
                    "r_mu_lin_S1_eta_85dps": fmt_mp(r_mu_lin_S1_m),
                    "r_mu_exact_denom_S1_eta_85dps": fmt_mp(r_mu_exact_S1_m),
                    "r_mu_lin_S1_metaplectic_85dps": fmt_mp(r_mu_meta_S1_m),
                    "r_mu_rejected_logderiv_85dps": fmt_mp(r_mu_logderiv_m),
                    "denom_vs_linear_gap_85dps": fmt_mp(denom_lin_gap_m),
                    "denom_vs_linear_gap_ppb_15dps": fmt_mp(denom_lin_gap_ppb_m, 15),
                    "linear_sensitivity_dR_dS_85dps": fmt_mp(sens_dR_dS_m),
                    "linear_sensitivity_ppb_per_unit_S_15dps": fmt_mp(sens_ppb_per_unit_S_m, 15),
                    "delta_S_for_0p005pct_window_15dps": fmt_mp(win_0p005pct_dS_m, 15),
                    "delta_S_for_1ppb_window_15dps": fmt_mp(win_1ppb_dS_m, 15),
                    "stokes_multiplier_sweep": stokes_sweep_derived,
                },
                "dual_engine_certification": {
                    "engines": ["python-flint (flint.arb)", "mpmath"],
                    "flint_dps": FLINT_DPS,
                    "flint_bits": FLINT_BITS,
                    "mpmath_work_dps": WORK_DPS,
                    "output_dps": OUT_DPS,
                    "certified_quantity_count": len(certified_pairs),
                    "max_rel_diff_15dps": fmt_mp(max_rel_diff, 15),
                    "max_rel_diff_quantity": max_rel_diff_name,
                    "max_arb_rad_15dps": fmt_mp(max_arb_rad, 15),
                    "max_arb_rad_quantity": max_arb_rad_name,
                    "zero_raw_json_floats": True,
                },
                "comparison_boundary_experimental": {
                    **COMPARISON_BOUNDARY_EXPERIMENTAL,
                    "diagnostic_f33_bare_muon_gap_ppb_15dps": fmt_mp(
                        ((r_mu_bare_m - c_rmu) / c_rmu) * mp.mpf(10**9), 15
                    ),
                    "diagnostic_f33_codata_1sigma_ppb_15dps": fmt_mp(c_1sigma_ppb, 15),
                    "diagnostic_f33_gf_tau_shortfall_factor_15dps": fmt_mp(gf_shortfall_factor, 15),
                    "diagnostic_f45_S_inst_inferred_from_CODATA_eta_15dps": fmt_mp(
                        S_inst_inferred_eta, 15
                    ),
                    "diagnostic_f45_S_inst_inferred_from_CODATA_eta_unc_15dps": fmt_mp(
                        S_inst_inferred_eta_unc, 15
                    ),
                    "diagnostic_f45_S_inst_inferred_from_CODATA_meta_15dps": fmt_mp(
                        S_inst_inferred_meta, 15
                    ),
                    "diagnostic_f45_S_inst_inferred_from_CODATA_meta_unc_15dps": fmt_mp(
                        S_inst_inferred_meta_unc, 15
                    ),
                    "diagnostic_f45_stokes_sweep_vs_CODATA2022": sweep_diagnostics,
                },
            }

            print(
                f"[OK] SymPy defects: {sym_total_defects} | Certified quantities: {len(certified_pairs)}"
            )
            print(
                f"[OK] Dual-engine max_rel_diff = {fmt_mp(max_rel_diff, 10)} ({max_rel_diff_name}), "
                f"max_arb_rad = {fmt_mp(max_arb_rad, 10)} ({max_arb_rad_name})"
            )
            print(
                f"[F8]  wW - wV = {fmt_mp(dw_qdim_m, 12)}, sin2_qdim = {fmt_mp(sin2_qdim_m, 12)}, "
                f"delta = {fmt_mp(dsin2_qdim_m, 10)}, max_eps(1e-3) = {fmt_mp(eps_bound_1e3_m, 10)}"
            )
            print(
                f"[F33] Vol(4_1) = {fmt_mp(vol41_m, 15)}, v8/v3 = {fmt_mp(gf_ratio_v8_over_v3_m, 10)}, "
                f"shortfall vs m_tau/m_mu = {fmt_mp(gf_shortfall_factor, 8)}x, "
                f"r_mu_bare = {fmt_mp(r_mu_bare_m, 15)}"
            )
            print(
                f"[F45] E_hbar = {fmt_mp(Eh_m, 12)} (210.79 ppb), "
                f"S_inst(CODATA, eta) = {fmt_mp(S_inst_inferred_eta, 8)} +/- {fmt_mp(S_inst_inferred_eta_unc, 6)}, "
                f"S_inst(CODATA, meta) = {fmt_mp(S_inst_inferred_meta, 8)} +/- {fmt_mp(S_inst_inferred_meta_unc, 6)}"
            )
            for row in sweep_diagnostics:
                print(
                    f"      {row['label']:38s}: res = {row['residual_vs_CODATA2022_ppb_15dps']:>14s} ppb, "
                    f"pull = {row['pull_sigma_15dps']:>12s} sigma"
                )

            wb = WitnessBuilder(
                "f8-f33-f45-strand-volume-stokes",
                engine="python-flint+mpmath",
                output_dir=THIS.parent,
            )
            wb.add_assertion(
                name="sympy_exact_stage_t2_identities_zero_defects",
                computed=str(sym_total_defects),
                expected="0",
                tolerance="0",
                source="Exact SymPy ring verification of all three pillars of F8F33F45StrandEqualityVolumeAndStokesBridge.lean",
            )
            wb.add_assertion(
                name="dedekind_s_duality_135dps_identity",
                computed=fmt_mp(sdual_rel_gap_m, 20),
                expected="0",
                tolerance="1e-110",
                source="Exact Dedekind S-duality E_hbar = sqrt(2*hbar_q/(pi*sqrt(3)))*eta(q_0^-1)",
            )
            wb.add_assertion(
                name="dual_engine_flint_vs_mpmath_agreement",
                computed=fmt_mp(max_rel_diff, 20),
                expected="0",
                tolerance="1e-100",
                source="Max relative discrepancy across all 68 derived quantities (135-dps Arb vs 125-dps mpmath)",
            )
            wb.add_assertion(
                name="flint_arb_certified_ball_radii",
                computed=fmt_mp(max_arb_rad, 20),
                expected="0",
                tolerance="1e-105",
                source="Max certified FLINT Arb ball radius across all 68 derived quantities",
            )
            for k, v in payload.items():
                wb.add_data(k, v)

            all_ok = all(a.passed for a in wb.assertions)
            if not all_ok:
                failed = [a.to_dict() for a in wb.assertions if not a.passed]
                raise SystemExit(f"FAILED assertions: {failed}")

            if not args.dry_run:
                out_path = wb.save(
                    {
                        "q0Anchor": "proton",
                        "q0Value": fmt_mp(q0_m),
                        "q0AnchorReason": (
                            "Proton-anchored fundamental scale q_0 (zero fitted parameters, "
                            "selected = none); all F8, F33, and F45 derived quantities evaluated "
                            "strictly at proton-anchored q_0."
                        ),
                    }
                )
                print(f"[WITNESS] Wrote {out_path} (allPassed={all_ok})")
    finally:
        flint.ctx.dps = prev_flint_dps


if __name__ == "__main__":
    main()
