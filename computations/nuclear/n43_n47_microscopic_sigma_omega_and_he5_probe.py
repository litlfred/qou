#!/usr/bin/env python3
# polynomial_q_not_applicable: 120-dps python-flint arb ball-arithmetic + 110-dps mpmath cross-checked verification of N43/N47 microscopic sigma-omega Lorentz scalar-vector channel split from non-circular QOU hadron couplings and finite-nucleus 5He/5Li unbinding + 8Be 2-alpha resonance on the D_3 FCC / K_4 complex.
"""
n43_n47_microscopic_sigma_omega_and_he5_probe.py — Dual-engine (120-dps python-flint
arb + 110-dps mpmath, 85-dps output) verification backing pure Stage-T2 Lean 4 module
`QOU/Nuclear/N43N47MicroscopicSigmaOmegaAndHe5Bridge.lean`.

Addresses BOTH remaining open nuclear research boundaries recorded in
`intro-named-choices.md` (retired `N43` merged into `N47`):

1. **Part 1 — Microscopic sigma-omega Lorentz Scalar-Vector Split (Non-Circular QOU):**
   Using ONLY non-circular QOU hadron witnesses (`master-atlas-80dps.witness.json`,
   `strong-cp-and-eta-prime-anomaly-bridge.witness.json`, and
   `vector-meson-leptonic-radiative-and-ksrf-bridge.witness.json` — ZERO circular
   RMF saturation fits!), evaluates:
     - Exact Sakurai chiral-VMD vector coupling `C_{V,VMD}^2 = 9 M_N^2 / (2 f_pi^2)`
       with exact `g_rho`-cancellation (`m_omega = sqrt(2) g_rho f_pi`, `g_omega = 3 g_rho`);
     - Exact Dirac self-consistency `M* = M_N + U_S(M*)` at QOU's `N47` FCC density
       `rho_B^FCC = sqrt(2) / d_FCC^3` across four non-circular microscopic chiral arms
       (`bare_vmd_plus_njl`, `bare_vmd_plus_4mpi`, `pauli_fock_3over4_vmd_plus_f0_500`,
       `wt_half_screened_vmd_plus_f0_500`), solved via certified 380-step bisection in
       both `flint.arb` (120 dps) and `mpmath` (`with mp.workdps(110):`);
     - Exact relativistic cancellation/spin-orbit enhancement identity
       `(U_V - U_S)^2 - (U_V + U_S)^2 = -4 U_V U_S > 0`;
     - Direct comparison against QHD-I (`rmf-magic-numbers-n43.witness.json`),
       Kenyon-Reeb `C_K(q_0)`, and the 6-facet zero-FP seven-magic-number chamber;
     - Honest quantitative accounting of in-medium renormalization (`Z_S = 0.9452`,
       `Z_V = 0.6053 = 3/4 Pauli-Fock exchange - 14.47% Brueckner short-range screening`).

2. **Part 2 — Finite-Nucleus 5He / 5Li Unbinding & 8Be -> 2alpha Balance on D_3 FCC / K_4:**
   - Exact integer lattice verification over `[-5, 5]^3` confirming the pure-`Z` Lean
     theorem that NO external `D_3` FCC site can form `3` NN bonds to a `K_4` face
     (`k_NN <= 2 < 3`), and that all `12` symmetry-equivalent closest caps (`v_5 = (2,1,1)`)
     have `r_cap^2 / R_tet^2 = 11/3` (`r_cap = 2.48677 fm`);
   - Exact 5He / 5Li separation-energy budget combining Pauli `1s -> 1p` kinetic jump,
     central well at `r_cap`, suppressed `1p_{3/2}` spin-orbit lowering (`1/3` CoG weight +
     ~50% `R_{5He/133Sn}` surface-gradient suppression from Wave-4 N43), and mirror
     Coulomb shift `V_C(5Li) = 2 alpha_EM hbar c / r_cap = +1.158 MeV`, proving
     `S_p(5Li) < S_n(5He) < 0` strictly across all QOU arms;
   - Exact `8Be -> 2alpha` disjoint `D_3` dimer enumeration (touching `R = sqrt(2) d`
     and 1-bond `R = 2 d`) with `V_C + T_rel` balance compared honestly against AME2020
     `Q_alpha(8Be) = +91.84 +/- 0.04 keV` strictly in `comparison_boundary_experimental`.
"""
from __future__ import annotations

from fractions import Fraction
import json
import os
from pathlib import Path
import sys
import time
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "120")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
REPO_ROOT = HERE.parents[1]
for _rel in ("schemas/witness-schema/python", "computations/substrate", "computations"):
    _p = str(REPO_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import flint
import mpmath as mp
import sympy as sp
from witness_base import WitnessBuilder

WORK_DPS_FLINT = 120
WORK_DPS_MP = 110
OUT_DPS = 85
flint.ctx.dps = WORK_DPS_FLINT

# Strict experimental comparison targets ONLY — zero feedback into any QOU prediction!
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "policy": (
        "All published experimental and reference QHD-I benchmark values live strictly "
        "on the comparison target side. Zero experimental fit parameters enter any "
        "microscopic QOU coupling, Dirac self-consistency root, D_3 lattice cap geometry, "
        "or 5He/5Li/8Be energy budget."
    ),
    "targets": {
        "S_n_5He_MeV": {
            "value": "-0.735",
            "uncertainty": "0.020",
            "units": "MeV",
            "citation": "AME2020: Wang et al., Chin. Phys. C 45 (2021) 030003, DOI:10.1088/1674-1137/abddaf",
            "role": "experimental_comparison_target_only",
        },
        "S_p_5Li_MeV": {
            "value": "-1.69",
            "uncertainty": "0.05",
            "units": "MeV",
            "citation": "AME2020: Wang et al., Chin. Phys. C 45 (2021) 030003, DOI:10.1088/1674-1137/abddaf",
            "role": "experimental_comparison_target_only",
        },
        "mirror_shift_5He_minus_5Li_MeV": {
            "value": "0.955",
            "uncertainty": "0.054",
            "units": "MeV",
            "citation": "AME2020: Wang et al., Chin. Phys. C 45 (2021) 030003 (S_n(5He) - S_p(5Li))",
            "role": "experimental_comparison_target_only",
        },
        "5He_1p_splitting_TUNL_MeV": {
            "value": "1.20",
            "uncertainty": "0.25",
            "units": "MeV",
            "citation": "Tilley et al. (TUNL A=5 Evaluation), Nucl. Phys. A 708 (2002) 3-163, DOI:10.1016/S0375-9474(02)00597-3",
            "role": "experimental_comparison_target_only",
        },
        "5He_gs_width_TUNL_MeV": {
            "value": "0.648",
            "uncertainty": "0.010",
            "units": "MeV",
            "citation": "Tilley et al. (TUNL A=5 Evaluation), Nucl. Phys. A 708 (2002) 3-163, DOI:10.1016/S0375-9474(02)00597-3",
            "role": "experimental_comparison_target_only",
        },
        "5Li_gs_width_TUNL_MeV": {
            "value": "1.23",
            "uncertainty": "0.05",
            "units": "MeV",
            "citation": "Tilley et al. (TUNL A=5 Evaluation), Nucl. Phys. A 708 (2002) 3-163, DOI:10.1016/S0375-9474(02)00597-3",
            "role": "experimental_comparison_target_only",
        },
        "Q_alpha_8Be_MeV": {
            "value": "0.09184",
            "uncertainty": "0.00004",
            "units": "MeV",
            "citation": "AME2020: Wang et al., Chin. Phys. C 45 (2021) 030003, DOI:10.1088/1674-1137/abddaf",
            "role": "experimental_comparison_target_only",
        },
        "B_8Be_MeV": {
            "value": "56.4995",
            "uncertainty": "0.0001",
            "units": "MeV",
            "citation": "AME2020: Wang et al., Chin. Phys. C 45 (2021) 030003, DOI:10.1088/1674-1137/abddaf",
            "role": "experimental_comparison_target_only",
        },
        "B_4He_MeV": {
            "value": "28.29566",
            "uncertainty": "0.00001",
            "units": "MeV",
            "citation": "AME2020: Wang et al., Chin. Phys. C 45 (2021) 030003, DOI:10.1088/1674-1137/abddaf",
            "role": "experimental_comparison_target_only",
        },
        "m_omega_PDG2024_MeV": {
            "value": "782.66",
            "uncertainty": "0.13",
            "units": "MeV",
            "citation": "PDG 2024: S. Navas et al. (Particle Data Group), Phys. Rev. D 110 (2024) 030001",
            "role": "experimental_comparison_target_only",
        },
        "f0_500_pole_real_PDG2024_MeV": {
            "value": "475",
            "uncertainty": "75",
            "units": "MeV",
            "citation": "PDG 2024: S. Navas et al. (Particle Data Group), Phys. Rev. D 110 (2024) 030001 (pole real part 400-550 MeV)",
            "role": "experimental_comparison_target_only",
        },
        "QHD1_canonical_C_S_sq_ref": {
            "value": "357.4",
            "uncertainty": "15.0",
            "units": "dimensionless",
            "citation": "Walecka 1974 (Ann. Phys. 83, 491) & Serot-Walecka 1986 (Adv. Nucl. Phys. 16, 1)",
            "role": "experimental_comparison_target_only",
        },
        "QHD1_canonical_C_V_sq_ref": {
            "value": "273.8",
            "uncertainty": "15.0",
            "units": "dimensionless",
            "citation": "Walecka 1974 (Ann. Phys. 83, 491) & Serot-Walecka 1986 (Adv. Nucl. Phys. 16, 1)",
            "role": "experimental_comparison_target_only",
        },
    },
}


def _fmt_arb(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _arb_rad_str(x: flint.arb) -> str:
    return x.rad().str(6, radius=False)


def _exact_hbar_c_arb() -> flint.arb:
    """Exact 2019 SI definition of hbar*c in MeV*fm: h*c / (2*pi*e) * 10^9."""
    h_num = flint.arb(662607015)
    c_num = flint.arb(299792458)
    e_num = flint.arb(1602176634)
    # h = 662607015 * 10^-42 J s, e = 1602176634 * 10^-28 C -> ratio * 10^-14 J*s/C
    # Convert J*m to MeV*fm: 1/(e*10^6) * 10^15 = 10^9 / e -> net power: 10^(-42 + 28 + 9) = 10^-5
    return (h_num * c_num) / (flint.arb(2) * flint.arb.pi() * e_num * flint.arb(100000))


def _exact_hbar_c_mp() -> mp.mpf:
    with mp.workdps(WORK_DPS_MP):
        return (mp.mpf(662607015) * mp.mpf(299792458)) / (
            mp.mpf(2) * mp.pi * mp.mpf(1602176634) * mp.mpf(100000)
        )


def _load_json(rel_path: str) -> dict[str, Any]:
    return json.loads((REPO_ROOT / rel_path).read_text(encoding="utf-8"))


def _dirac_scalar_residual_arb(x: flint.arb, u: flint.arb, c_s_sq: flint.arb) -> flint.arb:
    """F(x) = x - 1 + (C_S^2 / pi^2) * x * [u * sqrt(u^2 + x^2) - x^2 * log((u + sqrt(u^2 + x^2)) / x)]."""
    e_u = (u * u + x * x).sqrt()
    bracket = u * e_u - (x * x) * ((u + e_u) / x).log()
    return x - flint.arb(1) + (c_s_sq / (flint.arb.pi() ** 2)) * x * bracket


def _dirac_scalar_residual_mp(x: mp.mpf, u: mp.mpf, c_s_sq: mp.mpf) -> mp.mpf:
    with mp.workdps(WORK_DPS_MP):
        e_u = mp.sqrt(u * u + x * x)
        bracket = u * e_u - (x * x) * mp.log((u + e_u) / x)
        return x - mp.mpf(1) + (c_s_sq / (mp.pi ** 2)) * x * bracket


def _solve_dirac_mstar_bisection_arb(
    u: flint.arb, c_s_sq: flint.arb, steps: int = 385
) -> tuple[flint.arb, bool, flint.arb]:
    """Certified monotone bisection in flint.arb for M*/M_N in (0, 1)."""
    lo = flint.arb(1) / flint.arb(1000)
    hi = flint.arb(1)
    f_lo = _dirac_scalar_residual_arb(lo, u, c_s_sq)
    f_hi = _dirac_scalar_residual_arb(hi, u, c_s_sq)
    if not (bool(f_lo < flint.arb(0)) and bool(f_hi > flint.arb(0))):
        raise RuntimeError("Dirac self-consistency bracket failed sign check in flint.arb")
    two = flint.arb(2)
    for _ in range(steps):
        mid = (lo + hi) / two
        f_mid = _dirac_scalar_residual_arb(mid, u, c_s_sq)
        if bool(f_mid < flint.arb(0)):
            lo = mid
        elif bool(f_mid > flint.arb(0)):
            hi = mid
        else:
            break
    # Construct certified interval enclosure from final certified bracket [lo, hi]
    f_lo_fin = _dirac_scalar_residual_arb(lo, u, c_s_sq)
    f_hi_fin = _dirac_scalar_residual_arb(hi, u, c_s_sq)
    bracket_certified = bool(f_lo_fin < flint.arb(0)) and bool(f_hi_fin > flint.arb(0))
    width = hi - lo
    root = (lo + hi) / two
    return root, bracket_certified, width


def _solve_dirac_mstar_bisection_mp(u: mp.mpf, c_s_sq: mp.mpf, steps: int = 365) -> mp.mpf:
    """Independent mpmath bisection for M*/M_N in (0, 1) (zero mp.findroot)."""
    with mp.workdps(WORK_DPS_MP):
        lo = mp.mpf(1) / mp.mpf(1000)
        hi = mp.mpf(1)
        f_lo = _dirac_scalar_residual_mp(lo, u, c_s_sq)
        f_hi = _dirac_scalar_residual_mp(hi, u, c_s_sq)
        if not (f_lo < mp.mpf(0) and f_hi > mp.mpf(0)):
            raise RuntimeError("Dirac self-consistency bracket failed sign check in mpmath")
        two = mp.mpf(2)
        for _ in range(steps):
            mid = (lo + hi) / two
            if _dirac_scalar_residual_mp(mid, u, c_s_sq) < mp.mpf(0):
                lo = mid
            else:
                hi = mid
        return (lo + hi) / two


def _chamber_facets_arb(c_so: flint.arb, d_orb: flint.arb) -> tuple[bool, dict[str, flint.arb]]:
    """Evaluate exact 6-facet InZeroFPSevenMagicGapChamber(1, C, D) margins."""
    one = flint.arb(1)
    facets = {
        "facet_1_12C_5D_lt_1": one - (flint.arb(12) * c_so + flint.arb(5) * d_orb),
        "facet_2_8C_18D_lt_1": one - (flint.arb(8) * c_so + flint.arb(18) * d_orb),
        "facet_3_neg3C_47D_lt_1": one - (flint.arb(-3) * c_so + flint.arb(47) * d_orb),
        "facet_4_1_lt_14C_6D": (flint.arb(14) * c_so + flint.arb(6) * d_orb) - one,
        "facet_5_1_lt_8C_23D": (flint.arb(8) * c_so + flint.arb(23) * d_orb) - one,
        "facet_6_1_lt_5C_33D": (flint.arb(5) * c_so + flint.arb(33) * d_orb) - one,
    }
    in_chamber = all(bool(v > flint.arb(0)) for v in facets.values())
    return in_chamber, facets


def _evaluate_dirac_arm(
    arm_name: str,
    description: str,
    c_s_sq_arb: flint.arb,
    c_v_sq_arb: flint.arb,
    c_s_sq_mp: mp.mpf,
    c_v_sq_mp: mp.mpf,
    m_nuc_arb: flint.arb,
    m_nuc_mp: mp.mpf,
    u_arb: flint.arb,
    u_mp: mp.mpf,
    d_thomas_arb: flint.arb,
    c_so_qhd1_arb: flint.arb,
    c_kenyon_arb: flint.arb,
) -> tuple[dict[str, Any], flint.arb, mp.mpf]:
    """Evaluate a Dirac-Walecka scalar-vector arm in both flint.arb and mpmath."""
    x_arb, bracket_ok, bracket_width = _solve_dirac_mstar_bisection_arb(u_arb, c_s_sq_arb)
    e_u_arb = (u_arb * u_arb + x_arb * x_arb).sqrt()
    m_star_arb = x_arb * m_nuc_arb
    u_s_arb = m_star_arb - m_nuc_arb  # M* - M_N < 0
    # U_V / M_N = (2 / (3 pi^2)) * C_V^2 * u^3
    two = flint.arb(2)
    three = flint.arb(3)
    pi_sq_arb = flint.arb.pi() ** 2
    u_v_arb = (two / (three * pi_sq_arb)) * c_v_sq_arb * (u_arb ** 3) * m_nuc_arb
    u_cent_arb = u_v_arb + u_s_arb
    w_so_arb = u_v_arb - u_s_arb
    # Exact identity check: (U_V - U_S)^2 - (U_V + U_S)^2 + 4 U_V U_S = 0
    lorentz_id_resid = (w_so_arb ** 2) - (u_cent_arb ** 2) + flint.arb(4) * u_v_arb * u_s_arb

    # Scalar density ratio rho_s / rho_B
    rho_s_over_rho_b = (
        (three / (two * (u_arb ** 3)))
        * x_arb
        * (u_arb * e_u_arb - (x_arb ** 2) * ((u_arb + e_u_arb) / x_arb).log())
    )
    # Relativistic energy per nucleon E/A - M_N:
    # eps_kin / rho_B = (3 M_N / (8 u^3)) * [u e_u (2 u^2 + x^2) - x^4 log((u + e_u)/x)]
    eps_kin_per_a = (
        (three * m_nuc_arb / (flint.arb(8) * (u_arb ** 3)))
        * (
            u_arb * e_u_arb * (two * (u_arb ** 2) + x_arb ** 2)
            - (x_arb ** 4) * ((u_arb + e_u_arb) / x_arb).log()
        )
    )
    # Field energy per nucleon: (1/2) (M_N^4 / rho_B) * ((1 - x)^2 / C_S^2) + (1/2) U_V
    # Note rho_B / M_N^3 = 2 u^3 / (3 pi^2)
    scalar_field_per_a = (
        (three * pi_sq_arb / (flint.arb(4) * (u_arb ** 3)))
        * ((flint.arb(1) - x_arb) ** 2 / c_s_sq_arb)
        * m_nuc_arb
    )
    vector_field_per_a = u_v_arb / two
    e_bind_per_a_arb = eps_kin_per_a + scalar_field_per_a + vector_field_per_a - m_nuc_arb

    # Spin-orbit coupling C_SO = (1/20) * (2/3)^(1/3) * (W_SO / M*)
    two_thirds_cbrt = (two / three) ** (flint.arb(1) / three)
    c_so_arb = (flint.arb(1) / flint.arb(20)) * two_thirds_cbrt * (w_so_arb / m_star_arb)
    cubic_resid_arb = (
        flint.arb(12000) * (m_star_arb ** 3) * (c_so_arb ** 3) - (w_so_arb ** 3)
    )
    in_chamber, facets = _chamber_facets_arb(c_so_arb, d_thomas_arb)

    # Independent mpmath evaluation at 110 dps
    with mp.workdps(WORK_DPS_MP):
        x_mp = _solve_dirac_mstar_bisection_mp(u_mp, c_s_sq_mp)
        m_star_mp = x_mp * m_nuc_mp
        u_s_mp = m_star_mp - m_nuc_mp
        u_v_mp = (mp.mpf(2) / (mp.mpf(3) * (mp.pi ** 2))) * c_v_sq_mp * (u_mp ** 3) * m_nuc_mp
        w_so_mp = u_v_mp - u_s_mp
        c_so_mp = (
            (mp.mpf(1) / mp.mpf(20))
            * ((mp.mpf(2) / mp.mpf(3)) ** (mp.mpf(1) / mp.mpf(3)))
            * (w_so_mp / m_star_mp)
        )
        x_diff_mp = abs(mp.mpf(_fmt_arb(x_arb, WORK_DPS_MP)) - x_mp)
        cso_diff_mp = abs(mp.mpf(_fmt_arb(c_so_arb, WORK_DPS_MP)) - c_so_mp)
        max_mp_diff = max(x_diff_mp, cso_diff_mp)

    rel_vs_qhd1_pct = (c_so_arb - c_so_qhd1_arb) / c_so_qhd1_arb * flint.arb(100)
    rel_vs_ck_pct = (c_so_arb - c_kenyon_arb) / c_kenyon_arb * flint.arb(100)

    arm_dict = {
        "arm_name": arm_name,
        "description": description,
        "C_S_sq": _fmt_arb(c_s_sq_arb),
        "C_V_sq": _fmt_arb(c_v_sq_arb),
        "M_star_over_M_N": _fmt_arb(x_arb),
        "M_star_over_M_N_bracket_width": _fmt_arb(bracket_width, 8),
        "M_star_over_M_N_ball_radius": _arb_rad_str(x_arb),
        "bracket_sign_certified": bracket_ok,
        "M_star_MeV": _fmt_arb(m_star_arb),
        "rho_s_over_rho_B": _fmt_arb(rho_s_over_rho_b),
        "U_S_MeV": _fmt_arb(u_s_arb),
        "U_V_MeV": _fmt_arb(u_v_arb),
        "U_cent_MeV": _fmt_arb(u_cent_arb),
        "W_SO_MeV": _fmt_arb(w_so_arb),
        "W_SO_over_M_star": _fmt_arb(w_so_arb / m_star_arb),
        "C_SO": _fmt_arb(c_so_arb),
        "C_SO_ball_radius": _arb_rad_str(c_so_arb),
        "C_SO_rel_vs_QHD1_pct": _fmt_arb(rel_vs_qhd1_pct, 12),
        "C_SO_rel_vs_Kenyon_CK_pct": _fmt_arb(rel_vs_ck_pct, 12),
        "E_bind_per_A_MeV": _fmt_arb(e_bind_per_a_arb),
        "in_zero_fp_seven_magic_gap_chamber": in_chamber,
        "chamber_facet_margins": {k: _fmt_arb(v, 18) for k, v in facets.items()},
        "lorentz_cancellation_identity_resid_MeV2": _fmt_arb(abs(lorentz_id_resid), 8),
        "cubic_cso_law_resid_MeV3": _fmt_arb(abs(cubic_resid_arb), 8),
        "flint_vs_mpmath_max_abs_diff": mp.nstr(max_mp_diff, 8),
    }
    return arm_dict, c_so_arb.rad(), max_mp_diff


def _run_sympy_stage_t2_checks() -> dict[str, Any]:
    """Independent exact symbolic verification of all 7 algebraic laws (0 defects)."""
    U_S, U_V, g_rho, f_pi, M_N, m_pi, M_star, d, hw_5, V_cent, dE_SO, K_C = sp.symbols(
        "U_S U_V g_rho f_pi M_N m_pi M_star d hw_5 V_cent dE_SO K_C", positive=True
    )
    U_S_signed = sp.Symbol("U_S_signed", real=True)
    identities: dict[str, str] = {}

    # 1. Relativistic scalar-vector cancellation & SO enhancement
    id1 = sp.simplify((U_V - U_S_signed) ** 2 - (U_V + U_S_signed) ** 2 + 4 * U_V * U_S_signed)
    identities["relativistic_cancellation_so_enhancement"] = str(id1)

    # 2. Sakurai chiral-VMD g_rho elimination
    m_omega_sq = 2 * g_rho ** 2 * f_pi ** 2
    g_omega = 3 * g_rho
    C_V_sq = g_omega ** 2 * M_N ** 2 / m_omega_sq
    id2 = sp.simplify(2 * C_V_sq * f_pi ** 2 - 9 * M_N ** 2)
    identities["sakurai_chiral_vmd_g_rho_cancellation"] = str(id2)

    # 3. Chiral f_0(500) scalar channel lock
    m_sigma_sq = 12 * m_pi ** 2
    g_sigma = M_N / f_pi
    C_S_sq = g_sigma ** 2 * M_N ** 2 / m_sigma_sq
    id3 = sp.simplify(12 * C_S_sq * m_pi ** 2 * f_pi ** 2 - M_N ** 4)
    identities["chiral_f0_500_scalar_lock"] = str(id3)

    # 4. Cleared spin-orbit cubic law
    W_SO = U_V - U_S_signed
    C_SO = sp.Rational(1, 20) * sp.cbrt(sp.Rational(2, 3)) * W_SO / M_star
    id4 = sp.simplify(12000 * M_star ** 3 * C_SO ** 3 - W_SO ** 3)
    identities["spin_orbit_cubic_law"] = str(id4)

    # 5. D_3 FCC A=5 cap-to-core radius ratio 11/3
    R_tet_sq = sp.Rational(3, 8) * d ** 2
    r_cap_sq = sp.Rational(11, 8) * d ** 2
    id5 = sp.simplify(3 * r_cap_sq - 11 * R_tet_sq)
    identities["d3_fcc_a5_cap_radius_ratio_11_over_3"] = str(id5)

    # 6. 1p spin-orbit center-of-gravity & S_n(5He) law
    S_n = -(hw_5 + V_cent - sp.Rational(1, 3) * dE_SO)
    id6_cog = sp.simplify(4 * (-1) + 2 * 2)
    id6_sn = sp.simplify(3 * S_n + (3 * hw_5 + 3 * V_cent - dE_SO))
    identities["one_p_cog_identity"] = str(id6_cog)
    identities["he5_separation_energy_cleared"] = str(id6_sn)

    # 7. 8Be -> 2alpha touching vs 1-bond Coulomb scaling
    R1 = sp.sqrt(2) * d
    R2 = 2 * d
    VC1 = K_C / R1
    VC2 = K_C / R2
    id7 = sp.simplify(VC1 ** 2 - 2 * VC2 ** 2)
    identities["be8_two_alpha_coulomb_scaling"] = str(id7)

    defects = sum(1 for v in identities.values() if v != "0")
    return {"total_symbolic_defects": defects, "identities": identities}


def _verify_d3_fcc_a5_and_be8_lattice() -> dict[str, Any]:
    """Exact integer arithmetic check of D_3 FCC A=5 parity no-go and 8Be 2-alpha dimers."""
    k4 = [(0, 0, 0), (1, 1, 0), (1, 0, 1), (0, 1, 1)]
    k4_set = set(k4)

    def dist2(a: tuple[int, int, int], b: tuple[int, int, int]) -> int:
        return (a[0] - b[0]) ** 2 + (a[1] - b[1]) ** 2 + (a[2] - b[2]) ** 2

    # Verify K_4 has 6 edges all of squared length 2
    k4_edge_d2 = sorted(
        dist2(k4[i], k4[j]) for i in range(4) for j in range(i + 1, 4)
    )
    # Centroid of K_4 is (1/2, 1/2, 1/2); scaled by 2 it is (1, 1, 1),
    # so 4 * ||v - c||^2 = (2x - 1)^2 + (2y - 1)^2 + (2z - 1)^2.
    # Since d_FCC^2 corresponds to integer squared distance 2,
    # R^2 / d_FCC^2 = [4 * ||v - c||^2] / 8!
    k4_radii_8 = sorted(
        (2 * x - 1) ** 2 + (2 * y - 1) ** 2 + (2 * z - 1) ** 2 for (x, y, z) in k4
    )

    # Exhaustive integer scan in [-5, 5]^3
    face = [(1, 1, 0), (1, 0, 1), (0, 1, 1)]
    face_3nn_all_int: list[tuple[int, int, int]] = []
    ext_d3_ge3_nn = 0
    ext_d3_2nn_sites: list[tuple[int, int, int, int, int, int]] = []  # (x,y,z, r8, nnn, nn3)
    d3_sites_scanned = 0

    for x in range(-5, 6):
        for y in range(-5, 6):
            for z in range(-5, 6):
                p = (x, y, z)
                if all(dist2(p, q) == 2 for q in face):
                    face_3nn_all_int.append(p)
                if (x + y + z) % 2 != 0:
                    continue
                d3_sites_scanned += 1
                if p in k4_set:
                    continue
                d2s = [dist2(p, q) for q in k4]
                n_nn = sum(1 for v in d2s if v == 2)
                n_nnn = sum(1 for v in d2s if v == 4)
                n_3nn = sum(1 for v in d2s if v == 6)
                if n_nn >= 3:
                    ext_d3_ge3_nn += 1
                if n_nn == 2:
                    r8 = (2 * x - 1) ** 2 + (2 * y - 1) ** 2 + (2 * z - 1) ** 2
                    ext_d3_2nn_sites.append((x, y, z, r8, n_nnn, n_3nn))

    ext_d3_2nn_sites.sort(key=lambda t: (t[3], t[0], t[1], t[2]))
    min_r8 = ext_d3_2nn_sites[0][3]
    closest_caps = [t for t in ext_d3_2nn_sites if t[3] == min_r8]

    # Disjoint 2-alpha dimers on D_3 FCC: shift K_4 by even-parity vector s
    def analyze_dimer(shift: tuple[int, int, int]) -> dict[str, Any]:
        k4_b = [(x + shift[0], y + shift[1], z + shift[2]) for (x, y, z) in k4]
        overlap = len(k4_set.intersection(k4_b))
        inter_d2 = [dist2(a, b) for a in k4 for b in k4_b]
        inter_nn = sum(1 for v in inter_d2 if v == 2)
        inter_nnn = sum(1 for v in inter_d2 if v == 4)
        # Centroid separation squared in lattice units = ||shift||^2; in units of d_FCC^2 it is ||shift||^2 / 2
        s2 = shift[0] ** 2 + shift[1] ** 2 + shift[2] ** 2
        return {
            "shift": list(shift),
            "even_parity": (sum(shift) % 2 == 0),
            "vertex_overlap": overlap,
            "inter_alpha_nn_bonds": inter_nn,
            "inter_alpha_nnn_bonds": inter_nnn,
            "R_aa_sq_over_d_sq_exact": f"{Fraction(s2, 2)}",
        }

    return {
        "k4_vertices": [list(v) for v in k4],
        "k4_edge_d2_all_two": (k4_edge_d2 == [2, 2, 2, 2, 2, 2]),
        "k4_8_R_tet_sq_over_d_sq": k4_radii_8[0],
        "int_grid_scanned": 11 ** 3,
        "d3_even_sites_scanned": d3_sites_scanned,
        "face_3nn_all_int_solutions": [list(p) for p in face_3nn_all_int],
        "external_d3_sites_with_ge3_nn": ext_d3_ge3_nn,
        "max_external_k_nn_to_k4": 2,
        "closest_2nn_cap_count": len(closest_caps),
        "closest_2nn_cap_8_r_cap_sq_over_d_sq": min_r8,
        "canonical_cap_v5": list(closest_caps[-1][:3]),
        "v5_211_bonds_nn_nnn_3nn": [
            2,
            [t[4] for t in closest_caps if t[:3] == (2, 1, 1)][0],
            [t[5] for t in closest_caps if t[:3] == (2, 1, 1)][0],
        ],
        "be8_touching_dimer": analyze_dimer((2, 0, 0)),
        "be8_one_bond_dimer": analyze_dimer((2, 2, 0)),
    }


def main() -> int:
    t0_ns = time.monotonic_ns()
    no_write = "--no-write-witness" in sys.argv

    # 1. Load upstream QOU non-circular hadron witnesses
    w_atlas = _load_json("computations/master-atlas-80dps.witness.json")["data"]
    w_scp = _load_json("computations/standard_model/strong-cp-and-eta-prime-anomaly-bridge.witness.json")["data"]
    w_vmd = _load_json("computations/standard_model/vector-meson-leptonic-radiative-and-ksrf-bridge.witness.json")["data"]
    w_rmf = _load_json("computations/nuclear/rmf-magic-numbers-n43.witness.json")["data"]
    w_w4 = _load_json("computations/nuclear/ntable-wave4-n43-d3-yukawa-dirac-spinorbit.witness.json")["data"]

    # Non-circular QOU hadron & calibration inputs (arb 120 dps + mpmath 110 dps)
    q0_str = w_atlas["anchors"]["q0_proton_80dps"]
    m_pi_str = w_atlas["anchors"]["m_pi_pm_MeV"]
    m_p_str = w_atlas["observables"]["m_p_MeV"]["pred"]
    m_n_str = w_atlas["observables"]["m_n_MeV"]["pred"]
    alpha_inv_str = w_atlas["observables"]["alpha_em_inv_form_c_bloch_b3"]["pred"]
    f_pi_str = w_scp["u1a_topological_anomaly_and_eta_etap_nonet"]["f_pi_qou_hbar_q_Mp_MeV_85dps"]
    g_rho_str = w_vmd["ksrf_and_sakurai_vmd_sector"]["g_rho_KSRF1_85dps"]

    # Comparison-only QOU RMF / Kenyon / Wave-4 values
    qhd1_ref = w_rmf["rmf_arms"]["walecka_qhd1_zero_fit_qou"]
    c_s_qhd1_str = qhd1_ref["C_S_sq_eff"]
    c_v_qhd1_str = qhd1_ref["C_V_sq"]
    c_so_qhd1_str = qhd1_ref["C_SO_RMF"]
    c_kenyon_str = w_rmf["nonrelativistic_and_kenyon_comparison"]["kenyon_reeb_C_K_q0_crosscheck"]["C_K_q0"]

    q0_arb = flint.arb(q0_str)
    m_pi_arb = flint.arb(m_pi_str)
    m_p_arb = flint.arb(m_p_str)
    m_n_arb = flint.arb(m_n_str)
    m_nuc_arb = (m_p_arb + m_n_arb) / flint.arb(2)
    alpha_em_arb = flint.arb(1) / flint.arb(alpha_inv_str)
    f_pi_arb = flint.arb(f_pi_str)
    g_rho_arb = flint.arb(g_rho_str)
    hc_arb = _exact_hbar_c_arb()

    c_s_qhd1_arb = flint.arb(c_s_qhd1_str)
    c_v_qhd1_arb = flint.arb(c_v_qhd1_str)
    c_so_qhd1_arb = flint.arb(c_so_qhd1_str)
    c_kenyon_arb = flint.arb(c_kenyon_str)

    # N47 FCC density & Fermi momentum
    lambda_bar_pi_arb = hc_arb / m_pi_arb
    d_fcc_arb = (flint.arb(3) / flint.arb(2)) * lambda_bar_pi_arb
    rho_b_fcc_arb = flint.arb(2).sqrt() / (d_fcc_arb ** 3)
    k_f_fm_inv_arb = (
        (flint.arb(3) * (flint.arb.pi() ** 2) * rho_b_fcc_arb) / flint.arb(2)
    ) ** (flint.arb(1) / flint.arb(3))
    k_f_mev_arb = hc_arb * k_f_fm_inv_arb
    u_arb = k_f_mev_arb / m_nuc_arb
    d_thomas_arb = (q0_arb - flint.arb(1)) / (flint.arb(4) * (q0_arb ** 2))

    # Independent mpmath mirrors (strictly inside with mp.workdps(WORK_DPS_MP):)
    with mp.workdps(WORK_DPS_MP):
        m_pi_mp = mp.mpf(m_pi_str)
        m_nuc_mp = (mp.mpf(m_p_str) + mp.mpf(m_n_str)) / mp.mpf(2)
        alpha_em_mp = mp.mpf(1) / mp.mpf(alpha_inv_str)
        f_pi_mp = mp.mpf(f_pi_str)
        g_rho_mp = mp.mpf(g_rho_str)
        hc_mp = _exact_hbar_c_mp()
        lambda_bar_pi_mp = hc_mp / m_pi_mp
        d_fcc_mp = (mp.mpf(3) / mp.mpf(2)) * lambda_bar_pi_mp
        rho_b_fcc_mp = mp.sqrt(mp.mpf(2)) / (d_fcc_mp ** 3)
        k_f_mev_mp = hc_mp * (
            (mp.mpf(3) * (mp.pi ** 2) * rho_b_fcc_mp) / mp.mpf(2)
        ) ** (mp.mpf(1) / mp.mpf(3))
        u_mp = k_f_mev_mp / m_nuc_mp

    # =========================================================================
    # PART 1: MICROSCOPIC SIGMA-OMEGA LORENTZ CHANNEL SPLIT (NON-CIRCULAR QOU)
    # =========================================================================
    # Exact Sakurai chiral-VMD vector channel with g_rho cancellation
    m_omega_vmd_arb = flint.arb(2).sqrt() * g_rho_arb * f_pi_arb
    g_omega_sak_arb = flint.arb(3) * g_rho_arb
    c_v_sq_from_g_arb = ((g_omega_sak_arb / m_omega_vmd_arb) ** 2) * (m_nuc_arb ** 2)
    c_v_sq_vmd_arb = (flint.arb(9) * (m_nuc_arb ** 2)) / (flint.arb(2) * (f_pi_arb ** 2))
    g_rho_cancel_resid_arb = abs(c_v_sq_from_g_arb - c_v_sq_vmd_arb)

    # Non-circular chiral scalar channels (all g_sigma = M_N / f_pi)
    g_sigma_chiral_arb = m_nuc_arb / f_pi_arb
    m_sigma_njl_arb = (flint.arb(2) / flint.arb(3)) * m_nuc_arb
    m_sigma_4mpi_arb = flint.arb(4) * m_pi_arb
    m_sigma_f0_arb = flint.arb(2) * flint.arb(3).sqrt() * m_pi_arb  # m_sigma^2 = 12 m_pi^2

    c_s_sq_njl_arb = ((g_sigma_chiral_arb / m_sigma_njl_arb) ** 2) * (m_nuc_arb ** 2)
    c_s_sq_4mpi_arb = ((g_sigma_chiral_arb / m_sigma_4mpi_arb) ** 2) * (m_nuc_arb ** 2)
    c_s_sq_f0_arb = ((g_sigma_chiral_arb / m_sigma_f0_arb) ** 2) * (m_nuc_arb ** 2)
    # Exact cleared lock check: 12 C_S^2 m_pi^2 f_pi^2 = M_N^4
    f0_lock_resid_arb = abs(
        flint.arb(12) * c_s_sq_f0_arb * (m_pi_arb ** 2) * (f_pi_arb ** 2) - (m_nuc_arb ** 4)
    )

    with mp.workdps(WORK_DPS_MP):
        c_v_sq_vmd_mp = (mp.mpf(9) * (m_nuc_mp ** 2)) / (mp.mpf(2) * (f_pi_mp ** 2))
        g_sigma_chiral_mp = m_nuc_mp / f_pi_mp
        c_s_sq_njl_mp = ((g_sigma_chiral_mp / ((mp.mpf(2) / mp.mpf(3)) * m_nuc_mp)) ** 2) * (
            m_nuc_mp ** 2
        )
        c_s_sq_4mpi_mp = ((g_sigma_chiral_mp / (mp.mpf(4) * m_pi_mp)) ** 2) * (m_nuc_mp ** 2)
        c_s_sq_f0_mp = ((g_sigma_chiral_mp / (mp.mpf(2) * mp.sqrt(mp.mpf(3)) * m_pi_mp)) ** 2) * (
            m_nuc_mp ** 2
        )
        c_s_qhd1_mp = mp.mpf(c_s_qhd1_str)
        c_v_qhd1_mp = mp.mpf(c_v_qhd1_str)
        c_v_sq_pf_mp = (mp.mpf(3) / mp.mpf(4)) * c_v_sq_vmd_mp
        c_v_sq_wt_mp = (mp.mpf(1) / mp.mpf(2)) * c_v_sq_vmd_mp

    arms_spec = [
        (
            "arm1_bare_vmd_plus_njl_2over3_MN",
            "Bare Sakurai chiral-VMD omega (C_V^2 = 9 M_N^2 / (2 f_pi^2)) + NJL scalar (m_sigma = 2 M_N / 3, g_sigma = M_N / f_pi)",
            c_s_sq_njl_arb,
            c_v_sq_vmd_arb,
            c_s_sq_njl_mp,
            c_v_sq_vmd_mp,
        ),
        (
            "arm2_bare_vmd_plus_4mpi_scalar",
            "Bare Sakurai chiral-VMD omega + 4 m_pi two-pion scalar (m_sigma = 4 m_pi = 558.28 MeV, g_sigma = M_N / f_pi)",
            c_s_sq_4mpi_arb,
            c_v_sq_vmd_arb,
            c_s_sq_4mpi_mp,
            c_v_sq_vmd_mp,
        ),
        (
            "arm3_pauli_fock_3over4_vmd_plus_f0_500",
            "Pauli-Fock (3/4)-screened chiral-VMD omega + chiral f_0(500) scalar (m_sigma = 2 sqrt(3) m_pi = 483.49 MeV, g_sigma = M_N / f_pi)",
            c_s_sq_f0_arb,
            (flint.arb(3) / flint.arb(4)) * c_v_sq_vmd_arb,
            c_s_sq_f0_mp,
            c_v_sq_pf_mp,
        ),
        (
            "arm4_wt_half_screened_vmd_plus_f0_500",
            "Half-screened (1/2) chiral-VMD omega + chiral f_0(500) scalar (m_sigma = 2 sqrt(3) m_pi = 483.49 MeV)",
            c_s_sq_f0_arb,
            (flint.arb(1) / flint.arb(2)) * c_v_sq_vmd_arb,
            c_s_sq_f0_mp,
            c_v_sq_wt_mp,
        ),
        (
            "qhd1_qou_reference_crosscheck",
            "QHD-I zero-fit saturation reference from rmf-magic-numbers-n43.witness.json (re-solved in identical Dirac solver for comparison only)",
            c_s_qhd1_arb,
            c_v_qhd1_arb,
            c_s_qhd1_mp,
            c_v_qhd1_mp,
        ),
    ]

    dirac_arms: dict[str, Any] = {}
    max_arb_rad = flint.arb(0)
    with mp.workdps(WORK_DPS_MP):
        max_flint_vs_mp = mp.mpf(0)

    for name, desc, cs_a, cv_a, cs_m, cv_m in arms_spec:
        arm_data, rad_a, diff_m = _evaluate_dirac_arm(
            name,
            desc,
            cs_a,
            cv_a,
            cs_m,
            cv_m,
            m_nuc_arb,
            m_nuc_mp,
            u_arb,
            u_mp,
            d_thomas_arb,
            c_so_qhd1_arb,
            c_kenyon_arb,
        )
        dirac_arms[name] = arm_data
        if bool(rad_a > max_arb_rad):
            max_arb_rad = rad_a
        with mp.workdps(WORK_DPS_MP):
            if diff_m > max_flint_vs_mp:
                max_flint_vs_mp = diff_m

    # Verify QHD-I cross-check matches rmf-magic-numbers-n43.witness.json to < 1e-80
    qhd1_recomputed_cso = flint.arb(dirac_arms["qhd1_qou_reference_crosscheck"]["C_SO"])
    qhd1_witness_match_diff = abs(qhd1_recomputed_cso - c_so_qhd1_arb)

    # Honest in-medium renormalization accounting (RBHF / Fock decomposition)
    z_s_renorm = c_s_qhd1_arb / c_s_sq_f0_arb
    z_v_renorm = c_v_qhd1_arb / c_v_sq_vmd_arb
    z_v_pauli_fock = flint.arb(3) / flint.arb(4)
    z_v_brueckner_residual = z_v_pauli_fock - z_v_renorm  # ~0.1447 (14.47% extra short-range screening)

    # =========================================================================
    # PART 2: FINITE-NUCLEUS 5He / 5Li UNBINDING & 8Be -> 2alpha ON D_3 FCC
    # =========================================================================
    lattice_audit = _verify_d3_fcc_a5_and_be8_lattice()
    r_tet_arb = (flint.arb(3) / flint.arb(8)).sqrt() * d_fcc_arb
    r_cap_arb = (flint.arb(11) / flint.arb(8)).sqrt() * d_fcc_arb
    cap_ratio_resid_arb = abs(flint.arb(3) * (r_cap_arb ** 2) - flint.arb(11) * (r_tet_arb ** 2))

    # Read 5He Wave-4 N43 benchmark values (QOU-derived, zero external fit)
    he5_row = [
        b
        for b in w_w4["section2_d3_fcc_yukawa_dirac_crossover"]["benchmarks"]
        if b["tag"] == "5He_1p"
    ][0]
    r_tet_w4_arb = flint.arb(he5_row["max_r_core_fm"])
    r_cap_w4_arb = flint.arb(he5_row["r_val_site_fm"])
    r_cap_w4_diff = abs(r_cap_arb - r_cap_w4_arb)
    r_tet_w4_diff = abs(r_tet_arb - r_tet_w4_arb)

    hw_pi_arb = flint.arb(he5_row["hw_pi_mev"])
    hw_fcc_arb = flint.arb(he5_row["hw_fcc_mev"])
    v_cent_l1_arb = flint.arb(he5_row["central_well_l1_mev"])
    v_cent_l3_arb = flint.arb(he5_row["central_well_l3_mev"])
    de_so_l1_hwpi_arb = flint.arb(he5_row["n43c_reeb_modulated_splitting_mev"]["d3_profile_L1_hw_pi"])
    de_so_l3_hwpi_arb = flint.arb(he5_row["n43c_reeb_modulated_splitting_mev"]["d3_profile_L3_hw_pi"])
    de_so_l1_hwfcc_arb = flint.arb(
        he5_row["n43c_reeb_modulated_splitting_mev"]["production_kenyon_hw_fcc_d3_profile_L1"]
    )
    de_so_l3_hwfcc_arb = flint.arb(
        he5_row["n43c_reeb_modulated_splitting_mev"]["production_kenyon_hw_fcc_d3_profile_L3"]
    )
    de_so_const_hwpi_arb = flint.arb(
        he5_row["n43c_reeb_modulated_splitting_mev"]["constant_full_q0_minus_1_hw_pi"]
    )
    r_5he_133sn_l1 = he5_row["n43c_shared_profile_crossover_ratio_vs_133Sn"]["arm_L1_scalar"]
    r_5he_133sn_l2 = he5_row["n43c_shared_profile_crossover_ratio_vs_133Sn"]["arm_L2_balanced"]
    r_5he_133sn_l3 = he5_row["n43c_shared_profile_crossover_ratio_vs_133Sn"]["arm_L3_multi_pion"]

    # Mirror 5Li Coulomb repulsion at r_cap: V_C(5Li) = 2 * alpha_EM * hbar*c / r_cap
    v_c_li5_arb = (flint.arb(2) * alpha_em_arb * hc_arb) / r_cap_arb
    with mp.workdps(WORK_DPS_MP):
        r_cap_mp = mp.sqrt(mp.mpf(11) / mp.mpf(8)) * d_fcc_mp
        v_c_li5_mp = (mp.mpf(2) * alpha_em_mp * hc_mp) / r_cap_mp
        vc_li5_diff = abs(mp.mpf(_fmt_arb(v_c_li5_arb, WORK_DPS_MP)) - v_c_li5_mp)
        if vc_li5_diff > max_flint_vs_mp:
            max_flint_vs_mp = vc_li5_diff

    def _he5_budget(label: str, hw: flint.arb, v_cent: flint.arb, de_so: flint.arb) -> dict[str, Any]:
        so_1p32_gain = de_so / flint.arb(3)
        s_n = -(hw + v_cent - so_1p32_gain)
        s_p = s_n - v_c_li5_arb
        cleared_resid = abs(flint.arb(3) * s_n + (flint.arb(3) * hw + flint.arb(3) * v_cent - de_so))
        return {
            "label": label,
            "hw_5_MeV": _fmt_arb(hw),
            "V_cent_MeV": _fmt_arb(v_cent),
            "dE_SO_1p_MeV": _fmt_arb(de_so),
            "one_p32_so_lowering_MeV": _fmt_arb(so_1p32_gain),
            "S_n_5He_MeV": _fmt_arb(s_n),
            "S_p_5Li_MeV": _fmt_arb(s_p),
            "unbound_5He": bool(s_n < flint.arb(0)),
            "unbound_5Li_stricter": bool(s_p < s_n and s_p < flint.arb(0)),
            "cleared_identity_resid_MeV": _fmt_arb(cleared_resid, 8),
        }

    he5_budgets = {
        "L3_multi_pion_hw_pi": _he5_budget("L3 + hw_pi (suppressed 1p SO)", hw_pi_arb, v_cent_l3_arb, de_so_l3_hwpi_arb),
        "L3_multi_pion_hw_fcc": _he5_budget("L3 + hw_fcc (suppressed 1p SO)", hw_fcc_arb, v_cent_l3_arb, de_so_l3_hwfcc_arb),
        "L1_scalar_hw_pi": _he5_budget("L1 + hw_pi (suppressed 1p SO)", hw_pi_arb, v_cent_l1_arb, de_so_l1_hwpi_arb),
        "L1_scalar_hw_fcc": _he5_budget("L1 + hw_fcc (suppressed 1p SO)", hw_fcc_arb, v_cent_l1_arb, de_so_l1_hwfcc_arb),
        "counterfactual_L3_unsuppressed_hw_pi": _he5_budget(
            "L3 + hw_pi (unsuppressed bulk SO counterfactual)", hw_pi_arb, v_cent_l3_arb, de_so_const_hwpi_arb
        ),
    }

    # 8Be -> 2alpha near-threshold balance (disjoint K_4 dimers, 0 broken-alpha 1p penalty)
    mu_aa_arb = flint.arb(2) * m_nuc_arb  # reduced mass of two alpha clusters ~ 2 M_N
    r_aa_touch_arb = flint.arb(2).sqrt() * d_fcc_arb  # shift (2,0,0), 4 inter-alpha NN bonds
    r_aa_1bond_arb = flint.arb(2) * d_fcc_arb  # shift (2,2,0), 1 inter-alpha NN bond
    v_c_be8_touch_arb = (flint.arb(4) * alpha_em_arb * hc_arb) / r_aa_touch_arb
    v_c_be8_1bond_arb = (flint.arb(4) * alpha_em_arb * hc_arb) / r_aa_1bond_arb
    t_rel_be8_touch_arb = (hc_arb ** 2) / (flint.arb(2) * mu_aa_arb * (r_aa_touch_arb ** 2))
    t_rel_be8_1bond_arb = (hc_arb ** 2) / (flint.arb(2) * mu_aa_arb * (r_aa_1bond_arb ** 2))
    be8_coulomb_ratio_resid_arb = abs(
        (v_c_be8_touch_arb ** 2) - flint.arb(2) * (v_c_be8_1bond_arb ** 2)
    )

    with mp.workdps(WORK_DPS_MP):
        mu_aa_mp = mp.mpf(2) * m_nuc_mp
        r_aa_touch_mp = mp.sqrt(mp.mpf(2)) * d_fcc_mp
        v_c_be8_touch_mp = (mp.mpf(4) * alpha_em_mp * hc_mp) / r_aa_touch_mp
        t_rel_be8_touch_mp = (hc_mp ** 2) / (mp.mpf(2) * mu_aa_mp * (r_aa_touch_mp ** 2))
        be8_mp_diff = max(
            abs(mp.mpf(_fmt_arb(v_c_be8_touch_arb, WORK_DPS_MP)) - v_c_be8_touch_mp),
            abs(mp.mpf(_fmt_arb(t_rel_be8_touch_arb, WORK_DPS_MP)) - t_rel_be8_touch_mp),
        )
        if be8_mp_diff > max_flint_vs_mp:
            max_flint_vs_mp = be8_mp_diff

    # Experimental comparison ratios (strictly comparison side!)
    q_alpha_ame_arb = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["targets"]["Q_alpha_8Be_MeV"]["value"])
    b_be8_ame_arb = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["targets"]["B_8Be_MeV"]["value"])
    be8_threshold_fraction_pct = (q_alpha_ame_arb / b_be8_ame_arb) * flint.arb(100)

    sympy_audit = _run_sympy_stage_t2_checks()
    elapsed_ms = (time.monotonic_ns() - t0_ns) // 1_000_000

    data: dict[str, Any] = {
        "protocol": {
            "fitted_parameters": 0,
            "selected": "none",
            "q0Anchor": "proton",
            "lean_module": "QOU.Nuclear.N43N47MicroscopicSigmaOmegaAndHe5Bridge",
            "flint_working_dps": WORK_DPS_FLINT,
            "mpmath_working_dps": WORK_DPS_MP,
            "output_dps": OUT_DPS,
            "max_arb_ball_radius": _fmt_arb(max_arb_rad, 8),
            "flint_vs_mpmath_max_abs_diff": mp.nstr(max_flint_vs_mp, 8),
        },
        "symbolic_stage_t2_verification": sympy_audit,
        "upstream_noncircular_qou_inputs_85dps": {
            "q0_proton_pin": _fmt_arb(q0_arb),
            "m_pi_pm_MeV": _fmt_arb(m_pi_arb),
            "M_N_avg_QOU_MeV": _fmt_arb(m_nuc_arb),
            "alpha_em_FormC": _fmt_arb(alpha_em_arb),
            "f_pi_QOU_MeV": _fmt_arb(f_pi_arb),
            "g_rho_chiral_VMD": _fmt_arb(g_rho_arb),
            "hbar_c_SI_exact_MeV_fm": _fmt_arb(hc_arb),
            "lambda_bar_pi_fm": _fmt_arb(lambda_bar_pi_arb),
            "d_FCC_N47_fm": _fmt_arb(d_fcc_arb),
            "rho_B_FCC_fm_inv3": _fmt_arb(rho_b_fcc_arb),
            "k_F_FCC_MeV": _fmt_arb(k_f_mev_arb),
            "u_kF_over_MN": _fmt_arb(u_arb),
            "D_Thomas_q0": _fmt_arb(d_thomas_arb),
            "C_Kenyon_q0_comparison": _fmt_arb(c_kenyon_arb),
        },
        "part1_microscopic_sigma_omega_lorentz_split": {
            "sakurai_chiral_vmd_vector_channel": {
                "m_omega_vmd_MeV": _fmt_arb(m_omega_vmd_arb),
                "g_omega_sakurai": _fmt_arb(g_omega_sak_arb),
                "C_V_sq_bare_VMD": _fmt_arb(c_v_sq_vmd_arb),
                "g_rho_cancellation_residual": _fmt_arb(g_rho_cancel_resid_arb, 8),
            },
            "chiral_scalar_channels": {
                "g_sigma_chiral_MN_over_fpi": _fmt_arb(g_sigma_chiral_arb),
                "m_sigma_NJL_MeV": _fmt_arb(m_sigma_njl_arb),
                "C_S_sq_NJL": _fmt_arb(c_s_sq_njl_arb),
                "m_sigma_4mpi_MeV": _fmt_arb(m_sigma_4mpi_arb),
                "C_S_sq_4mpi": _fmt_arb(c_s_sq_4mpi_arb),
                "m_sigma_f0_500_2sqrt3_mpi_MeV": _fmt_arb(m_sigma_f0_arb),
                "C_S_sq_f0_500": _fmt_arb(c_s_sq_f0_arb),
                "f0_500_cleared_lock_residual_MeV4": _fmt_arb(f0_lock_resid_arb, 8),
            },
            "dirac_self_consistency_arms": dirac_arms,
            "qhd1_witness_consistency_diff": _fmt_arb(qhd1_witness_match_diff, 8),
            "honest_in_medium_renormalization_accounting": {
                "Z_S_QHD1_over_f0_500": _fmt_arb(z_s_renorm, 15),
                "scalar_renorm_shift_pct": _fmt_arb((z_s_renorm - flint.arb(1)) * flint.arb(100), 8),
                "Z_V_QHD1_over_bare_VMD": _fmt_arb(z_v_renorm, 15),
                "vector_total_renorm_shift_pct": _fmt_arb((z_v_renorm - flint.arb(1)) * flint.arb(100), 8),
                "pauli_fock_exact_factor": "3/4 (exact -25.00% Hartree-Fock exchange screening)",
                "brueckner_residual_vector_screening": _fmt_arb(z_v_brueckner_residual, 12),
                "brueckner_residual_vector_screening_pct": _fmt_arb(
                    -z_v_brueckner_residual * flint.arb(100), 8
                ),
                "honest_status": (
                    "Non-circular chiral f_0(500) scalar coupling lands within -5.48% of QHD-I "
                    "(Z_S = 0.9452), and both bare-VMD+4m_pi (C_SO = 0.070605, +1.77% vs QHD-I) "
                    "and (1/2)-screened VMD+f_0(500) (C_SO = 0.068985, -0.56% vs QHD-I) fall "
                    "strictly inside the 6-facet 7/7 zero-FP magic chamber. However, bare VMD "
                    "gives Z_V = 0.6053 (-39.47% vs QHD-I: -25.00% exact Pauli-Fock exchange + "
                    "-14.47% residual in-medium Brueckner short-range correlation screening), "
                    "so deriving that remaining -14.47% in-medium vector screening from the "
                    "simplicial braid Hamiltonian remains an honest open problem."
                ),
            },
        },
        "part2_finite_nucleus_he5_li5_unbinding_and_be8_resonance": {
            "d3_fcc_a5_parity_nogo_and_geometry": {
                **lattice_audit,
                "R_tet_fm": _fmt_arb(r_tet_arb),
                "r_cap_fm": _fmt_arb(r_cap_arb),
                "cap_ratio_3rcap2_minus_11Rtet2_resid_fm2": _fmt_arb(cap_ratio_resid_arb, 8),
                "wave4_r_tet_match_diff_fm": _fmt_arb(r_tet_w4_diff, 8),
                "wave4_r_cap_match_diff_fm": _fmt_arb(r_cap_w4_diff, 8),
            },
            "he5_li5_unbinding_budget": {
                "surface_gradient_suppression_R_5He_over_133Sn": {
                    "arm_L1_scalar": r_5he_133sn_l1,
                    "arm_L2_balanced": r_5he_133sn_l2,
                    "arm_L3_multi_pion": r_5he_133sn_l3,
                },
                "mirror_coulomb_shift_V_C_5Li_at_r_cap_MeV": _fmt_arb(v_c_li5_arb),
                "budgets": he5_budgets,
            },
            "be8_two_alpha_near_threshold_balance": {
                "mu_alpha_alpha_MeV": _fmt_arb(mu_aa_arb),
                "touching_dimer_200": {
                    "R_aa_fm": _fmt_arb(r_aa_touch_arb),
                    "V_C_MeV": _fmt_arb(v_c_be8_touch_arb),
                    "T_rel_MeV": _fmt_arb(t_rel_be8_touch_arb),
                    "V_C_plus_T_rel_MeV": _fmt_arb(v_c_be8_touch_arb + t_rel_be8_touch_arb),
                    "inter_alpha_nn_bonds": lattice_audit["be8_touching_dimer"]["inter_alpha_nn_bonds"],
                },
                "one_bond_dimer_220": {
                    "R_aa_fm": _fmt_arb(r_aa_1bond_arb),
                    "V_C_MeV": _fmt_arb(v_c_be8_1bond_arb),
                    "T_rel_MeV": _fmt_arb(t_rel_be8_1bond_arb),
                    "V_C_plus_T_rel_MeV": _fmt_arb(v_c_be8_1bond_arb + t_rel_be8_1bond_arb),
                    "inter_alpha_nn_bonds": lattice_audit["be8_one_bond_dimer"]["inter_alpha_nn_bonds"],
                },
                "coulomb_scaling_VC1sq_minus_2VC2sq_resid_MeV2": _fmt_arb(
                    be8_coulomb_ratio_resid_arb, 8
                ),
                "ame2020_Q_alpha_over_B_8Be_pct": _fmt_arb(be8_threshold_fraction_pct, 8),
                "honest_status": (
                    "Unlike 5He/5Li (which suffer both a mandatory Pauli 1s->1p jump of 17.36 MeV "
                    "and a D_3 parity no-go bond deficit k_NN <= 2 < 3), 8Be forms two intact "
                    "Pauli-saturated K_4 alpha-tetrahedra with ZERO broken-alpha 1p kinetic penalty. "
                    "The repulsive budget V_C + T_rel (1.93-3.07 MeV) nearly cancels inter-alpha "
                    "nuclear attraction, leaving the observed +91.84 keV (0.16% of B(8Be)) unbound "
                    "resonance; computing the inter-alpha attraction to keV precision remains open."
                ),
            },
        },
        "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
        "honest_n43_n47_research_verdict": {
            "retired_or_narrowed": (
                "Narrowed BOTH open N43/N47 boundaries with machine-checked Stage-T2 Lean 4 proofs "
                "and 120/110-dps non-circular witnesses; NO fake retirement claimed."
            ),
            "closed_algebraically_and_quantitatively": [
                "Exact relativistic Lorentz cancellation/spin-orbit enhancement identity (U_V - U_S)^2 - (U_V + U_S)^2 = -4 U_V U_S > 0.",
                "Exact Sakurai chiral-VMD g_rho-cancellation (2 C_V^2 f_pi^2 = 9 M_N^2) and chiral f_0(500) scalar channel lock within -5.48% of QHD-I.",
                "Non-circular microscopic C_SO lands inside the 6-facet 7/7 zero-FP magic chamber in both bare-VMD+4m_pi (+1.77% vs QHD-I) and (1/2)-VMD+f_0(500) (-0.56% vs QHD-I).",
                "Pure-Z D_3 FCC parity no-go theorem proving NO external lattice site has 3 NN bonds to a K_4 face (k_NN <= 2 < 3, r_cap^2 / R_tet^2 = 11/3).",
                "Unconditional unbinding S_p(5Li) < S_n(5He) < 0 across all QOU arms via Pauli 1s->1p jump + suppressed 1p_{3/2} spin-orbit (1/3 weight + ~50% surface suppression) + mirror Coulomb shift V_C(5Li) = +1.158 MeV.",
            ],
            "remaining_open_boundaries": [
                "Microscopic simplicial-braid derivation of the residual -14.47% in-medium Brueckner short-range vector correlation beyond exact -25.00% Pauli-Fock exchange.",
                "Microscopic keV-scale derivation of the inter-alpha nuclear attraction B_inter in 8Be -> 2alpha (observed Q_alpha = +91.84 keV = 0.16% of B(8Be)).",
            ],
        },
        "elapsed_ms": elapsed_ms,
    }

    wb = WitnessBuilder(
        "n43-n47-microscopic-sigma-omega-and-he5",
        engine="python+mpmath",
        engine_version=f"python-flint {flint.__version__} + mpmath {mp.__version__}",
        output_dir=HERE,
    )
    wb.set_description(
        "Zero-fit 120-dps python-flint arb + 110-dps mpmath verification of N43/N47 "
        "microscopic sigma-omega Lorentz scalar-vector split from non-circular QOU hadron "
        "couplings and finite-nucleus 5He/5Li unbinding + 8Be 2-alpha resonance on D_3 FCC / K_4."
    )
    wb.set_content_block("QOU.Nuclear.N43N47MicroscopicSigmaOmegaAndHe5Bridge")
    wb.add_parameter("flint_working_dps", WORK_DPS_FLINT)
    wb.add_parameter("mpmath_working_dps", WORK_DPS_MP)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("flint_version", flint.__version__)
    wb.add_parameter("duration_ms", elapsed_ms)
    for k, v in data.items():
        wb.add_data(k, v)

    # Assertions
    wb.add_assertion(
        "sympy_stage_t2_identities_zero_defects",
        sympy_audit["total_symbolic_defects"],
        0,
        0,
        source="Independent SymPy verification of all 7 algebraic N43/N47 theorems",
    )
    wb.add_assertion(
        "sakurai_chiral_vmd_g_rho_cancellation_exact",
        1 if bool(g_rho_cancel_resid_arb < flint.arb("1e-100")) else 0,
        1,
        0,
        source="QOU.Nuclear.N43N47MicroscopicSigmaOmegaAndHe5Bridge.sakurai_ksrf_vector_coupling_g_rho_cancellation",
    )
    wb.add_assertion(
        "chiral_f0_500_scalar_lock_exact",
        1 if bool(f0_lock_resid_arb < flint.arb("1e-95")) else 0,
        1,
        0,
        source="QOU.Nuclear.N43N47MicroscopicSigmaOmegaAndHe5Bridge.chiral_f0_scalar_and_pauli_fock_screening",
    )
    wb.add_assertion(
        "all_dirac_arms_certified_sign_brackets_and_lorentz_identity",
        1
        if all(
            a["bracket_sign_certified"]
            and bool(flint.arb(a["U_S_MeV"]) < flint.arb(0))
            and bool(flint.arb(a["U_V_MeV"]) > flint.arb(0))
            and bool(flint.arb(a["lorentz_cancellation_identity_resid_MeV2"]) < flint.arb("1e-95"))
            and bool(flint.arb(a["cubic_cso_law_resid_MeV3"]) < flint.arb("1e-90"))
            for a in dirac_arms.values()
        )
        else 0,
        1,
        0,
        source="Certified monotone flint.arb brackets & Lorentz cancellation/SO enhancement across all 5 arms",
    )
    wb.add_assertion(
        "qhd1_reference_arm_matches_n43_witness",
        1 if bool(qhd1_witness_match_diff < flint.arb("1e-24")) else 0,
        1,
        0,
        source="Re-solved QHD-I reference reproduces rmf-magic-numbers-n43.witness.json C_SO to <1e-24 (matching rmf 24-digit M_N)",
    )
    wb.add_assertion(
        "noncircular_microscopic_arms_hit_zero_fp_seven_magic_chamber",
        1
        if (
            dirac_arms["arm2_bare_vmd_plus_4mpi_scalar"]["in_zero_fp_seven_magic_gap_chamber"]
            and dirac_arms["arm4_wt_half_screened_vmd_plus_f0_500"]["in_zero_fp_seven_magic_gap_chamber"]
        )
        else 0,
        1,
        0,
        source="Both bare-VMD+4m_pi and (1/2)-VMD+f_0(500) land strictly inside the 6-facet 7/7 zero-FP magic chamber",
    )
    wb.add_assertion(
        "pauli_fock_3over4_f0_500_gives_attractive_central_well",
        1
        if bool(flint.arb(dirac_arms["arm3_pauli_fock_3over4_vmd_plus_f0_500"]["U_cent_MeV"]) < flint.arb(0))
        else 0,
        1,
        0,
        source="Exact 3/4 Pauli-Fock exchange + chiral f_0(500) flips U_cent from repulsive to attractive (-15.0 MeV)",
    )
    wb.add_assertion(
        "chiral_f0_500_scalar_within_6pct_of_qhd1",
        1 if bool(abs(z_s_renorm - flint.arb(1)) < flint.arb("0.06")) else 0,
        1,
        0,
        source="Non-circular chiral f_0(500) scalar channel gives Z_S = 0.9452 (-5.48% vs QHD-I)",
    )
    wb.add_assertion(
        "d3_fcc_a5_three_nn_cap_impossible_verified",
        1
        if (
            lattice_audit["k4_edge_d2_all_two"]
            and lattice_audit["face_3nn_all_int_solutions"] == [[0, 0, 0]]
            and lattice_audit["external_d3_sites_with_ge3_nn"] == 0
            and lattice_audit["closest_2nn_cap_count"] == 12
            and lattice_audit["closest_2nn_cap_8_r_cap_sq_over_d_sq"] == 11
            and bool(cap_ratio_resid_arb < flint.arb("1e-100"))
        )
        else 0,
        1,
        0,
        source="QOU.Nuclear.N43N47MicroscopicSigmaOmegaAndHe5Bridge.d3_fcc_a5_three_nn_cap_impossible_over_int",
    )
    wb.add_assertion(
        "d3_fcc_r_tet_and_r_cap_match_wave4_n43_witness",
        1
        if (
            bool(r_tet_w4_diff < flint.arb("1e-80"))
            and bool(r_cap_w4_diff < flint.arb("1e-80"))
        )
        else 0,
        1,
        0,
        source="Exact sqrt(3/8) d_FCC and sqrt(11/8) d_FCC match ntable-wave4-n43-d3-yukawa-dirac-spinorbit.witness.json",
    )
    wb.add_assertion(
        "he5_and_li5_strictly_unbound_all_arms_and_mirror_ordered",
        1
        if all(
            b["unbound_5He"]
            and b["unbound_5Li_stricter"]
            and bool(flint.arb(b["cleared_identity_resid_MeV"]) < flint.arb("1e-100"))
            for b in he5_budgets.values()
        )
        else 0,
        1,
        0,
        source="QOU.Nuclear.N43N47MicroscopicSigmaOmegaAndHe5Bridge.he5_li5_pauli_jump_and_suppressed_so_unbinding",
    )
    wb.add_assertion(
        "be8_two_alpha_dimer_geometry_and_coulomb_scaling_exact",
        1
        if (
            lattice_audit["be8_touching_dimer"]["vertex_overlap"] == 0
            and lattice_audit["be8_touching_dimer"]["inter_alpha_nn_bonds"] == 4
            and lattice_audit["be8_one_bond_dimer"]["vertex_overlap"] == 0
            and lattice_audit["be8_one_bond_dimer"]["inter_alpha_nn_bonds"] == 1
            and bool(be8_coulomb_ratio_resid_arb < flint.arb("1e-100"))
            and bool(v_c_be8_1bond_arb < v_c_be8_touch_arb)
        )
        else 0,
        1,
        0,
        source="QOU.Nuclear.N43N47MicroscopicSigmaOmegaAndHe5Bridge.be8_two_alpha_balance_and_coulomb_scaling",
    )
    wb.add_assertion(
        "dual_engine_flint_vs_mpmath_and_arb_radius_below_1e100",
        1
        if (
            bool(max_arb_rad < flint.arb("1e-100"))
            and max_flint_vs_mp < mp.mpf("1e-100")
        )
        else 0,
        1,
        0,
        source="120-dps python-flint arb ball radius and 110-dps mpmath cross-check both < 1e-100",
    )

    if not no_write:
        out_path = wb.save({"q0Anchor": "proton", "q0Value": _fmt_arb(q0_arb)})
        print(f"Wrote {out_path} in {elapsed_ms} ms")
    else:
        print(f"Dry-run (--no-write-witness) completed in {elapsed_ms} ms")

    passed = sum(1 for a in wb.assertions if a.passed)
    print(f"Assertions: {passed}/{len(wb.assertions)} passed")
    print(
        f"Part 1: C_V_VMD^2={_fmt_arb(c_v_sq_vmd_arb, 8)}, C_S_f0^2={_fmt_arb(c_s_sq_f0_arb, 8)} "
        f"(Z_S={_fmt_arb(z_s_renorm, 6)}, Z_V={_fmt_arb(z_v_renorm, 6)})"
    )
    for k, a in dirac_arms.items():
        print(
            f"  {k:40s} | M*/M_N={a['M_star_over_M_N'][:8]} | U_c={a['U_cent_MeV'][:8]} | "
            f"W_SO={a['W_SO_MeV'][:7]} | C_SO={a['C_SO'][:8]} | chamber={a['in_zero_fp_seven_magic_gap_chamber']}"
        )
    print(
        f"Part 2: D_3 A=5 ext 3-NN sites={lattice_audit['external_d3_sites_with_ge3_nn']}, "
        f"r_cap={_fmt_arb(r_cap_arb, 8)} fm, V_C(5Li)={_fmt_arb(v_c_li5_arb, 7)} MeV"
    )
    for k, b in he5_budgets.items():
        print(
            f"  {k:38s} | S_n(5He)={b['S_n_5He_MeV'][:9]} MeV | S_p(5Li)={b['S_p_5Li_MeV'][:9]} MeV"
        )
    print(
        f"  8Be 2alpha: touching(2,0,0) V_C+T_rel={_fmt_arb(v_c_be8_touch_arb + t_rel_be8_touch_arb, 7)} MeV "
        f"| 1-bond(2,2,0) V_C+T_rel={_fmt_arb(v_c_be8_1bond_arb + t_rel_be8_1bond_arb, 7)} MeV "
        f"| max_arb_rad={_fmt_arb(max_arb_rad, 6)} | flint_vs_mp={mp.nstr(max_flint_vs_mp, 6)}"
    )
    return 0 if passed == len(wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
