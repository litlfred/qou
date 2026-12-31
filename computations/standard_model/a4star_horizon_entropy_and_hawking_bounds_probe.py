#!/usr/bin/env python3
# polynomial_q_not_applicable: exact 115/85-dps dual FLINT+mpmath+SymPy audit of discrete A_4* Voronoi 2-face horizon entropy, Barbero-Immirzi and SU_q(2) quantum-dimension matching, logarithmic area corrections (-3/2 vs -1/2), Kerr-Newman Smarr/Christodoulou identities, Hawking merger ceiling vs GW150914, and photon-sphere graybody spectra at proton-anchored q_0.
"""Certified 115/85-dps Dual FLINT+mpmath+SymPy Probe:
Discrete A_4* Horizon Entropy (Bekenstein-Hawking A/(4 l_Pl^2) Punctured-Face Microstate Count,
Quantum-Group ln[2j+1]_q / Barbero-Immirzi Matching, Logarithmic Corrections, Kerr-Newman
Smarr/First Law, Hawking Merger Ceiling vs GW150914, & Hawking Temperature / Graybody Spectrum).

Companion Stage-T2 Lean v4.35.0 module (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
0 placeholders, 0 custom axioms, field-free, 0 R/C/Q, 0 Matrix, 0 Classical, 0 measured literals):
  - folio/quantum-observable-universe/lean/QOU/Gravity/A4StarHorizonEntropyAndHawkingBoundsBridge.lean

Strict precision, anti-fit & brutal-honesty invariants:
  - Working precision: WORK_DPS = 115 (scoped `with mp.workdps(WORK_DPS):` ONLY),
    FLINT_PREC_BITS = 384 (~115 dps, serialized via `flint.arb.mid().str(OUT_DPS, radius=False)`),
    serialized at OUT_DPS = 85.
  - Independent `python-flint` (`flint.arb`, 384-bit) vs `mpmath` (115 dps) cross-certification
    of all numerical observables (`max rel diff < 1e-100`).
  - Exact SymPy certification of every Stage-T2 Lean identity (`0` defects).
  - ZERO fitted parameters (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`,
    `q0Anchor = "proton"`), zero raw JSON floats, zero float64 literals, zero quadrature.
  - Brutal Honesty: Matching S_micro / A = 1 / (4 l_Pl^2) on A_4* Voronoi 2-faces determines
    the required cell-to-Planck length ratio l_cell / l_Pl (or Barbero-Immirzi parameter gamma)
    for each puncture assignment; it does NOT fix Newton's constant G_N from first principles,
    so F26 remains honestly OPEN (`fake_retirements = 0`).
"""

from __future__ import annotations

import json
import os
import sys
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "115")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 115
OUT_DPS = 85
SHORT_DPS = 12
FLINT_PREC_BITS = 384

# Strictly isolated experimental comparison boundary (NEVER enters QOU derivations or fits).
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "role": "experimental_comparison_target_only",
    "note": (
        "Published CODATA 2022 constants, IAU 2015 nominal solar mass parameter GM_sun, "
        "LIGO/Virgo GW150914 (GWTC-1) black-hole merger parameters, and EHT M87* mass "
        "isolated strictly for post-derivation comparison."
    ),
    "datasets": {
        "codata_2022": {
            "citation": (
                "E. Tiesinga, P. J. Mohr, D. B. Newell, and B. N. Taylor (CODATA 2022), "
                "Rev. Mod. Phys. 97 (2025) 025002"
            ),
            "newton_G_m3_kg_s2": "6.67430e-11",
            "si2019_h_J_s": "6.62607015e-34",
            "si2019_c_m_s": "299792458",
            "si2019_kB_J_K": "1.380649e-23",
            "si2019_e_C": "1.602176634e-19",
            "iau2015_GM_sun_m3_s2": "1.3271244e20",
        },
        "ligo_virgo_gw150914": {
            "citation": (
                "B. P. Abbott et al. (LIGO Scientific & Virgo Collaborations), "
                "Phys. Rev. Lett. 116, 061102 (2016) & GWTC-1 Phys. Rev. X 9, 031040 (2019)"
            ),
            "M1_Msun": "35.6",
            "M2_Msun": "30.6",
            "Mf_Msun": "63.1",
            "chi_f": "0.69",
        },
        "eht_m87_star": {
            "citation": (
                "Event Horizon Telescope Collaboration, Astrophys. J. Lett. 875, L1 (2019)"
            ),
            "M_Msun": "6.5e9",
        },
        "pbh_evaporation_reference": {
            "citation": "S. W. Hawking (1975); D. N. Page, Phys. Rev. D 13, 198 (1976)",
            "M_kg": "5.0e11",
            "page1976_alpha_photon_spin1": "3.3638e-5",
            "page1976_alpha_neutrino_2comp_spin1_2": "8.188e-5",
            "page1976_alpha_graviton_spin2": "3.85e-6",
        },
    },
}


def _arb_str(val: flint.arb, digits: int = OUT_DPS) -> str:
    """Exact radius-free FLINT arb decimal serialization."""
    return val.mid().str(digits, radius=False)


def _arb_from_mpf(val: mp.mpf) -> flint.arb:
    """Exact high-precision string handoff from mpmath to 384-bit FLINT arb."""
    return flint.arb(mp.nstr(val, WORK_DPS))


def _rel_diff_arb_mp(a_val: flint.arb, m_val: mp.mpf) -> mp.mpf:
    """Relative discrepancy |flint.arb.mid - mpmath| / max(|mpmath|, 1)."""
    a_mid = mp.mpf(_arb_str(a_val, WORK_DPS))
    denom = abs(m_val) if abs(m_val) > mp.mpf(1) else mp.mpf(1)
    return abs(a_mid - m_val) / denom


def verify_stage_t2_identities_sympy() -> dict[str, Any]:
    """Exact SymPy verification of every Stage-T2 [CommRing R] identity in
    A4StarHorizonEntropyAndHawkingBoundsBridge.lean."""
    a_s, l_p, s_i, s_ii, pi_s, g_s, rc_s = sp.symbols("a_s l_p s_i s_ii pi_s g_s rc_s")
    M, rp, aK, Qe, dM, dRs2, dJ, dQe = sp.symbols("M rp aK Qe dM dRs2 dJ dQe")
    m1, m2, eta, s_k, th, rs, q_s = sp.symbols("m1 m2 eta s_k th rs q_s")

    defects: dict[str, str] = {}
    checked = 0

    def check(name: str, expr: sp.Expr) -> None:
        nonlocal checked
        checked += 1
        s = sp.simplify(sp.expand(expr))
        if s != 0:
            defects[name] = str(s)

    # Section 1: A_4* Voronoi 2-face patch area, ratio, BH matching, & log-rank split
    a_i_star = 3 * sp.sqrt(3) * a_s**2 / 25
    a_ii_star = 2 * a_s**2 / 25
    patch = 2 * a_i_star + 3 * a_ii_star
    check("a4star_voronoi_patch_area", 25 * patch - 6 * (1 + sp.sqrt(3)) * a_s**2)
    check("a4star_voronoi_face_ratio_sq", 4 * a_i_star**2 - 27 * a_ii_star**2)
    bh_a2 = 100 * l_p**2 * (2 * s_i + 3 * s_ii) / (6 * (1 + sp.sqrt(3)))
    check(
        "a4star_bh_matching_cleared",
        (4 * l_p**2 * (2 * s_i + 3 * s_ii) - patch).subs(a_s**2, bh_a2),
    )
    check("log_rank_split_su2_vs_u1", sp.Rational(-3, 2) - sp.Rational(-1, 2) + 1)
    check("barbero_immirzi_cancel", (4 * l_p**2 * (pi_s * g_s * rc_s)) - (4 * pi_s * g_s * l_p**2 * rc_s))

    # Section 2: Kerr-Newman Christodoulou-Ruffini, Smarr, & variational First Law
    # Express M = (rp^2 + aK^2 + Qe^2) / (2 * rp) so horizon quadratic holds identically
    m_expr = (rp**2 + aK**2 + Qe**2) / (2 * rp)
    rs2_expr = rp**2 + aK**2
    mirr2_expr = rs2_expr / 4
    j_expr = m_expr * aK
    check("kn_rs2_plus_q2", rs2_expr + Qe**2 - 2 * m_expr * rp)
    check(
        "kn_christodoulou_ruffini",
        (4 * mirr2_expr + Qe**2) ** 2 + 4 * j_expr**2 - 16 * mirr2_expr * m_expr**2,
    )
    check(
        "kerr_neutral_christodoulou",
        ((16 * mirr2_expr * (m_expr**2 - mirr2_expr) - 4 * j_expr**2).subs(Qe, 0)),
    )
    kap_expr = (rp - m_expr) / rs2_expr
    om_expr = aK / rs2_expr
    phi_expr = Qe * rp / rs2_expr
    check("kn_smarr_identity", kap_expr * rs2_expr + 2 * om_expr * j_expr + phi_expr * Qe - m_expr)
    # Solve linearized Christodoulou-Ruffini constraint for dM and verify First Law
    dm_from_var = (
        -2 * (2 * m_expr**2 - rs2_expr - Qe**2) * dRs2
        + 4 * Qe * (rs2_expr + Qe**2) * dQe
        + 8 * j_expr * dJ
    ) / (8 * m_expr * rs2_expr)
    check(
        "kn_first_law_variational",
        dm_from_var - (kap_expr * dRs2 / 2 + om_expr * dJ + phi_expr * dQe),
    )

    # Section 3: Hawking merger area theorem identity
    check("cauchy_schwarz_merger_gap", 2 * (m1**2 + m2**2) - (m1 + m2) ** 2 - (m1 - m2) ** 2)
    check(
        "equal_mass_saturation",
        (2 * (1 - eta) ** 2 * (2 * m1) ** 2 - 2 * (2 * m1**2)).subs(eta, 1 - 1 / sp.sqrt(2)),
    )

    # Section 4: Kerr Hawking temperature & photon-sphere graybody ratios
    tk_expr = 2 * s_k * th / (1 + s_k)
    check("kerr_temp_extremal", tk_expr.subs(s_k, 0))
    check("kerr_temp_schwarzschild", tk_expr.subs(s_k, 1) - th)
    bc2 = sp.Rational(27, 4) * rs**2
    sig_geo = pi_s * bc2
    ah = 4 * pi_s * rs**2
    check("graybody_sigma_geo_ratio", 16 * sig_geo - 27 * ah)
    check("graybody_aeff_ratio", 4 * (4 * sig_geo) - 27 * ah)

    # Section 5: SU_q(2) area-eigenvalue lift
    q2_e = q_s + 1 / q_s
    q3_e = q_s**2 + 1 + 1 / q_s**2
    h_e = q_s - 1 / q_s
    check("suq2_q2sq_minus1_eq_q3", q2_e**2 - 1 - q3_e)
    check("suq2_spin1_over_spin_half_lift", 3 * (q3_e**2 - 1) - 8 * (q2_e**2 - 1) - h_e**2 * (10 + 3 * h_e**2))

    return {
        "identities_checked": checked,
        "defect_count": len(defects),
        "defects": defects,
    }


def _solve_lqg_immirzi_mp(mode: str, n_terms: int = 360) -> tuple[mp.mpf, mp.mpf]:
    """Exact 115-dps solution of the Meissner/DL (m_k = 2) and Ghosh-Mitra (m_k = k + 1) SU(2)
    spin-spectrum equation sum_{k>=1} m_k * exp(-pi * gamma * sqrt(k*(k+2))) = 1 via 36 fixed
    analytic contraction steps (tail bound < 1e-114 at k = 360)."""
    sq_list = [mp.sqrt(mp.mpf(k * (k + 2))) for k in range(1, n_terms + 1)]
    wt_list = [mp.mpf(k + 1) if mode == "GM" else mp.mpf(2) for k in range(1, n_terms + 1)]
    g = mp.mpf("0.27") if mode == "GM" else mp.mpf("0.24")
    for _ in range(36):
        val = mp.mpf(0)
        dval = mp.mpf(0)
        for wt, sq in zip(wt_list, sq_list):
            term = wt * mp.exp(-mp.pi * g * sq)
            val += term
            dval -= mp.pi * sq * term
        g = g - (val - mp.mpf(1)) / dval
    val_fin = sum((wt * mp.exp(-mp.pi * g * sq) for wt, sq in zip(wt_list, sq_list)), mp.mpf(0))
    tail_est = wt_list[-1] * mp.exp(-mp.pi * g * sq_list[-1]) / (mp.mpf(1) - mp.exp(-mp.pi * g))
    return g, abs(val_fin - mp.mpf(1)) + tail_est


def _solve_lqg_immirzi_arb(mode: str, n_terms: int = 360) -> tuple[flint.arb, flint.arb]:
    """Independent 384-bit FLINT arb solution of the Meissner/DL and Ghosh-Mitra Immirzi equations."""
    pi_a = flint.arb.pi()
    sq_list = [flint.arb(k * (k + 2)).sqrt() for k in range(1, n_terms + 1)]
    wt_list = [flint.arb(k + 1) if mode == "GM" else flint.arb(2) for k in range(1, n_terms + 1)]
    g = flint.arb("0.27") if mode == "GM" else flint.arb("0.24")
    for _ in range(36):
        val = flint.arb(0)
        dval = flint.arb(0)
        for wt, sq in zip(wt_list, sq_list):
            term = wt * (-pi_a * g * sq).exp()
            val = val + term
            dval = dval - pi_a * sq * term
        g = (g - (val - flint.arb(1)) / dval).mid()
    val_fin = sum((wt * (-pi_a * g * sq).exp() for wt, sq in zip(wt_list, sq_list)), flint.arb(0))
    return g, abs(val_fin - flint.arb(1))


def run_probe() -> dict[str, Any]:
    flint.ctx.prec = FLINT_PREC_BITS
    sympy_res = verify_stage_t2_identities_sympy()

    with mp.workdps(WORK_DPS):
        q0 = q_at(WORK_DPS)
        qi0 = mp.mpf(1) / q0
        q2 = q0 + qi0
        q3 = q0**2 + mp.mpf(1) + qi0**2
        hbar_q0 = (q0 - mp.mpf(1)) * qi0
        hbar_q0_sq = hbar_q0**2
        S_cell4 = (q0 - mp.mpf(1)) ** 2 * qi0**3

        q0_a = _arb_from_mpf(q0)
        qi0_a = flint.arb(1) / q0_a
        q2_a = q0_a + qi0_a
        q3_a = q0_a**2 + flint.arb(1) + qi0_a**2
        hbar_q0_sq_a = ((q0_a - flint.arb(1)) * qi0_a) ** 2
        S_cell4_a = (q0_a - flint.arb(1)) ** 2 * qi0_a**3
        pi_a = flint.arb.pi()
        s3 = mp.sqrt(mp.mpf(3))
        s5 = mp.sqrt(mp.mpf(5))
        s3_a = flint.arb(3).sqrt()
        s5_a = flint.arb(5).sqrt()

        max_flint_mp_diff = mp.mpf(0)

        def track(a_v: flint.arb, m_v: mp.mpf) -> None:
            nonlocal max_flint_mp_diff
            rd = _rel_diff_arb_mp(a_v, m_v)
            if rd > max_flint_mp_diff:
                max_flint_mp_diff = rd

        # Exact A_4* Voronoi 2-face dimensionless areas (unit a = 1; V_cell = 1/sqrt(5))
        A_I_star = mp.mpf(3) * s3 / mp.mpf(25)
        A_II_star = mp.mpf(2) / mp.mpf(25)
        A_patch_23 = mp.mpf(2) * A_I_star + mp.mpf(3) * A_II_star
        A_mean_23 = A_patch_23 / mp.mpf(5)
        cell_factor = s5 ** (mp.mpf(-1) / mp.mpf(4))  # l_cell / a = V_cell^(1/4) = 5^(-1/8)

        A_I_star_a = flint.arb(3) * s3_a / flint.arb(25)
        A_II_star_a = flint.arb(2) / flint.arb(25)
        A_patch_23_a = flint.arb(2) * A_I_star_a + flint.arb(3) * A_II_star_a
        A_mean_23_a = A_patch_23_a / flint.arb(5)
        cell_factor_a = s5_a ** (flint.arb(-1) / flint.arb(4))

        track(A_I_star_a, A_I_star)
        track(A_patch_23_a, A_patch_23)
        track(cell_factor_a, cell_factor)

        # ── PART 1: Barbero-Immirzi & SU_q(2) Area-Quantization Census (selected = "none") ──
        gamma_su2_half = mp.log(mp.mpf(2)) / (mp.pi * s3)
        gamma_su2_half_a = flint.arb(2).log() / (pi_a * s3_a)
        gamma_su2_one = mp.log(mp.mpf(3)) / (mp.mpf(2) * mp.pi * mp.sqrt(mp.mpf(2)))
        gamma_su2_one_a = flint.arb(3).log() / (flint.arb(2) * pi_a * flint.arb(2).sqrt())

        gamma_meiss, meiss_res = _solve_lqg_immirzi_mp("Meissner")
        gamma_meiss_a, _ = _solve_lqg_immirzi_arb("Meissner")
        gamma_gm, gm_res = _solve_lqg_immirzi_mp("GM")
        gamma_gm_a, _ = _solve_lqg_immirzi_arb("GM")
        max_immirzi_res = gm_res if gm_res > meiss_res else meiss_res

        # QOU SU_q(2) quantum-dimension spin-1/2 ([2]_q) and spin-1 ([3]_q)
        cas_half_q = q2**2 - mp.mpf(1)  # = [3]_q
        cas_one_q = q3**2 - mp.mpf(1)
        cas_half_q_a = q2_a**2 - flint.arb(1)
        cas_one_q_a = q3_a**2 - flint.arb(1)
        gamma_q_half = mp.log(q2) / (mp.pi * mp.sqrt(cas_half_q))
        gamma_q_half_a = q2_a.log() / (pi_a * cas_half_q_a.sqrt())
        gamma_q_one = mp.log(q3) / (mp.pi * mp.sqrt(cas_one_q))
        gamma_q_one_a = q3_a.log() / (pi_a * cas_one_q_a.sqrt())

        # SU_q(2) spectroscopic area-squared ratio lift above classical 8/3
        spec_ratio_q = cas_one_q / cas_half_q
        spec_ratio_q_a = cas_one_q_a / cas_half_q_a
        spec_lift_pct = (spec_ratio_q / (mp.mpf(8) / mp.mpf(3)) - mp.mpf(1)) * mp.mpf(100)

        for av, mv in (
            (gamma_su2_half_a, gamma_su2_half),
            (gamma_su2_one_a, gamma_su2_one),
            (gamma_meiss_a, gamma_meiss),
            (gamma_gm_a, gamma_gm),
            (gamma_q_half_a, gamma_q_half),
            (gamma_q_one_a, gamma_q_one),
            (spec_ratio_q_a, spec_ratio_q),
        ):
            track(av, mv)

        immirzi_arms = [
            {
                "arm_id": "BI1_LQG_classical_SU2_j_half",
                "formula": "ln(2) / (pi * sqrt(3))",
                "gamma_85dps": _arb_str(gamma_su2_half_a, OUT_DPS),
                "gamma_short": fmt(gamma_su2_half, SHORT_DPS),
                "shift_vs_classical_j_half_pct": "0",
            },
            {
                "arm_id": "BI2_LQG_classical_SU2_j_one",
                "formula": "ln(3) / (2 * pi * sqrt(2))",
                "gamma_85dps": _arb_str(gamma_su2_one_a, OUT_DPS),
                "gamma_short": fmt(gamma_su2_one, SHORT_DPS),
                "shift_vs_classical_j_half_pct": fmt(
                    (gamma_su2_one / gamma_su2_half - mp.mpf(1)) * mp.mpf(100), SHORT_DPS
                ),
            },
            {
                "arm_id": "BI3_Meissner_DomagalaLewandowski_2004",
                "formula": "2 * sum_{k>=1} exp(-pi * gamma * sqrt(k(k+2))) = 1",
                "gamma_85dps": _arb_str(gamma_meiss_a, OUT_DPS),
                "gamma_short": fmt(gamma_meiss, SHORT_DPS),
                "shift_vs_classical_j_half_pct": fmt(
                    (gamma_meiss / gamma_su2_half - mp.mpf(1)) * mp.mpf(100), SHORT_DPS
                ),
            },
            {
                "arm_id": "BI4_GhoshMitra_2005_full_2j_plus_1",
                "formula": "sum_{k>=1} (k+1) exp(-pi * gamma * sqrt(k(k+2))) = 1",
                "gamma_85dps": _arb_str(gamma_gm_a, OUT_DPS),
                "gamma_short": fmt(gamma_gm, SHORT_DPS),
                "shift_vs_classical_j_half_pct": fmt(
                    (gamma_gm / gamma_su2_half - mp.mpf(1)) * mp.mpf(100), SHORT_DPS
                ),
            },
            {
                "arm_id": "BI5_QOU_SUq2_j_half_q2",
                "formula": "ln([2]_{q_0}) / (pi * sqrt([2]_{q_0}^2 - 1))",
                "gamma_85dps": _arb_str(gamma_q_half_a, OUT_DPS),
                "gamma_short": fmt(gamma_q_half, SHORT_DPS),
                "shift_vs_classical_j_half_pct": fmt(
                    (gamma_q_half / gamma_su2_half - mp.mpf(1)) * mp.mpf(100), SHORT_DPS
                ),
            },
            {
                "arm_id": "BI6_QOU_SUq2_j_one_q3",
                "formula": "ln([3]_{q_0}) / (pi * sqrt([3]_{q_0}^2 - 1))",
                "gamma_85dps": _arb_str(gamma_q_one_a, OUT_DPS),
                "gamma_short": fmt(gamma_q_one, SHORT_DPS),
                "shift_vs_classical_j_one_pct": fmt(
                    (gamma_q_one / gamma_su2_one - mp.mpf(1)) * mp.mpf(100), SHORT_DPS
                ),
            },
        ]

        # ── PART 2: A_4* Voronoi 2-Face Punctured-Horizon Microstate Census (selected = "none") ──
        def eval_voronoi_arm(
            arm_id: str,
            desc: str,
            s_patch: mp.mpf,
            s_patch_a: flint.arb,
            a_patch: mp.mpf,
            a_patch_a: flint.arb,
        ) -> dict[str, Any]:
            # S_micro / A = (s_patch / a_patch) / a^2 = 1 / (4 l_Pl^2)
            # => a / l_Pl = sqrt(4 * s_patch / a_patch), l_cell / l_Pl = cell_factor * (a / l_Pl)
            a_over_lpl = mp.sqrt(mp.mpf(4) * s_patch / a_patch)
            a_over_lpl_a = (flint.arb(4) * s_patch_a / a_patch_a).sqrt()
            lcell_over_lpl = cell_factor * a_over_lpl
            lcell_over_lpl_a = cell_factor_a * a_over_lpl_a
            s_density_at_a_eq_lpl = s_patch / a_patch
            s_density_a = s_patch_a / a_patch_a
            bh_ratio_at_a_eq_lpl = mp.mpf(4) * s_density_at_a_eq_lpl
            track(a_over_lpl_a, a_over_lpl)
            track(lcell_over_lpl_a, lcell_over_lpl)
            track(s_density_a, s_density_at_a_eq_lpl)
            return {
                "arm_id": arm_id,
                "description": desc,
                "entropy_per_unit_a2_short": fmt(s_density_at_a_eq_lpl, SHORT_DPS),
                "ratio_to_BH_quarter_at_a_eq_lPl_short": fmt(bh_ratio_at_a_eq_lpl, SHORT_DPS),
                "required_a_over_lPl_85dps": _arb_str(a_over_lpl_a, OUT_DPS),
                "required_a_over_lPl_short": fmt(a_over_lpl, SHORT_DPS),
                "required_l_cell_over_lPl_85dps": _arb_str(lcell_over_lpl_a, OUT_DPS),
                "required_l_cell_over_lPl_short": fmt(lcell_over_lpl, SHORT_DPS),
            }

        voronoi_arms = [
            eval_voronoi_arm(
                "V1_A4star_2to3_uniform_q2",
                "2:3 bulk Voronoi faces (20 hex + 30 sq), uniform spin-1/2 [2]_{q_0} puncture",
                mp.mpf(5) * mp.log(q2),
                flint.arb(5) * q2_a.log(),
                A_patch_23,
                A_patch_23_a,
            ),
            eval_voronoi_arm(
                "V2_A4star_2to3_orbit_q3_hex_q2_sq",
                "2:3 bulk Voronoi faces, orbit-matched [3]_{q_0} on hexagons & [2]_{q_0} on squares",
                mp.mpf(2) * mp.log(q3) + mp.mpf(3) * mp.log(q2),
                flint.arb(2) * q3_a.log() + flint.arb(3) * q2_a.log(),
                A_patch_23,
                A_patch_23_a,
            ),
            eval_voronoi_arm(
                "V3_A4star_2to3_classical_3_hex_2_sq",
                "Classical q=1 2:3 Voronoi faces with d_I = 3 (hexagons) & d_II = 2 (squares)",
                mp.mpf(2) * mp.log(mp.mpf(3)) + mp.mpf(3) * mp.log(mp.mpf(2)),
                flint.arb(2) * flint.arb(3).log() + flint.arb(3) * flint.arb(2).log(),
                A_patch_23,
                A_patch_23_a,
            ),
            eval_voronoi_arm(
                "V4_A4star_pure_hex_q3",
                "Pure Orbit-I hexagon slice with spin-1 [3]_{q_0} punctures",
                mp.log(q3),
                q3_a.log(),
                A_I_star,
                A_I_star_a,
            ),
            eval_voronoi_arm(
                "V5_A4star_pure_sq_q2",
                "Pure Orbit-II square slice with spin-1/2 [2]_{q_0} punctures",
                mp.log(q2),
                q2_a.log(),
                A_II_star,
                A_II_star_a,
            ),
            eval_voronoi_arm(
                "V6_A4star_2to3_aether_S_cell4_per_face",
                "2:3 Voronoi faces carrying QOU S_{cell,4}(q_0) = 0.0088445 nats per face",
                mp.mpf(5) * S_cell4,
                flint.arb(5) * S_cell4_a,
                A_patch_23,
                A_patch_23_a,
            ),
            eval_voronoi_arm(
                "V7_A4star_2to3_aether_hbar_q0_sq_per_face",
                "2:3 Voronoi faces carrying QOU hbar_{q_0}^2 = 0.0098172 nats per face",
                mp.mpf(5) * hbar_q0_sq,
                flint.arb(5) * hbar_q0_sq_a,
                A_patch_23,
                A_patch_23_a,
            ),
        ]

        # ── PART 3: LIGO/Virgo GW150914 Hawking Merger Area-Theorem & Irreducible-Mass Audit ──
        cd = COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["codata_2022"]
        gw = COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["ligo_virgo_gw150914"]
        G_N = mp.mpf(cd["newton_G_m3_kg_s2"])
        h_SI = mp.mpf(cd["si2019_h_J_s"])
        c_SI = mp.mpf(cd["si2019_c_m_s"])
        kB_SI = mp.mpf(cd["si2019_kB_J_K"])
        GM_sun = mp.mpf(cd["iau2015_GM_sun_m3_s2"])
        hbar_SI = h_SI / (mp.mpf(2) * mp.pi)
        M_sun_kg = GM_sun / G_N
        l_Pl_m = mp.sqrt(hbar_SI * G_N / (c_SI**3))
        M_Pl_kg = mp.sqrt(hbar_SI * c_SI / G_N)
        sigma_SB = (mp.pi**2 * kB_SI**4) / (mp.mpf(60) * hbar_SI**3 * c_SI**2)

        G_N_a = flint.arb(cd["newton_G_m3_kg_s2"])
        h_SI_a = flint.arb(cd["si2019_h_J_s"])
        c_SI_a = flint.arb(cd["si2019_c_m_s"])
        kB_SI_a = flint.arb(cd["si2019_kB_J_K"])
        GM_sun_a = flint.arb(cd["iau2015_GM_sun_m3_s2"])
        hbar_SI_a = h_SI_a / (flint.arb(2) * pi_a)
        l_Pl_m_a = (hbar_SI_a * G_N_a / (c_SI_a**3)).sqrt()
        M_Pl_kg_a = (hbar_SI_a * c_SI_a / G_N_a).sqrt()
        track(l_Pl_m_a, l_Pl_m)
        track(M_Pl_kg_a, M_Pl_kg)

        M1 = mp.mpf(gw["M1_Msun"])
        M2 = mp.mpf(gw["M2_Msun"])
        Mf = mp.mpf(gw["Mf_Msun"])
        chi_f = mp.mpf(gw["chi_f"])
        s_f = mp.sqrt(mp.mpf(1) - chi_f**2)

        M1_a = flint.arb(gw["M1_Msun"])
        M2_a = flint.arb(gw["M2_Msun"])
        Mf_a = flint.arb(gw["Mf_Msun"])
        chi_f_a = flint.arb(gw["chi_f"])
        s_f_a = (flint.arb(1) - chi_f_a**2).sqrt()

        eta_gw150914 = (M1 + M2 - Mf) / (M1 + M2)
        eta_gw150914_a = (M1_a + M2_a - Mf_a) / (M1_a + M2_a)
        eta_hawking_eq = mp.mpf(1) - mp.mpf(1) / mp.sqrt(mp.mpf(2))
        eta_hawking_eq_a = flint.arb(1) - flint.arb(1) / flint.arb(2).sqrt()
        eta_hawking_gw150914_schw = mp.mpf(1) - mp.sqrt(M1**2 + M2**2) / (M1 + M2)
        eta_hawking_gw150914_schw_a = flint.arb(1) - (M1_a**2 + M2_a**2).sqrt() / (M1_a + M2_a)

        area_ratio_schw = Mf**2 / (M1**2 + M2**2)
        area_ratio_schw_a = Mf_a**2 / (M1_a**2 + M2_a**2)
        area_ratio_kerr = area_ratio_schw * (mp.mpf(1) + s_f) / mp.mpf(2)
        area_ratio_kerr_a = area_ratio_schw_a * (flint.arb(1) + s_f_a) / flint.arb(2)
        M_irr_f = Mf * mp.sqrt((mp.mpf(1) + s_f) / mp.mpf(2))
        M_irr_f_a = Mf_a * ((flint.arb(1) + s_f_a) / flint.arb(2)).sqrt()
        E_rot_f = Mf - M_irr_f
        T_K_over_T_H_f = mp.mpf(2) * s_f / (mp.mpf(1) + s_f)
        T_K_over_T_H_f_a = flint.arb(2) * s_f_a / (flint.arb(1) + s_f_a)

        for av, mv in (
            (eta_gw150914_a, eta_gw150914),
            (eta_hawking_eq_a, eta_hawking_eq),
            (eta_hawking_gw150914_schw_a, eta_hawking_gw150914_schw),
            (area_ratio_kerr_a, area_ratio_kerr),
            (M_irr_f_a, M_irr_f),
            (T_K_over_T_H_f_a, T_K_over_T_H_f),
        ):
            track(av, mv)

        # ── PART 4: Four-Benchmark Hawking Temperature, Log-Correction & Graybody Table ──
        bh_benchmarks = [
            ("Planck_10_MPl", mp.mpf(10) * M_Pl_kg, mp.mpf(0), "Planck-scale 10 M_Pl Schwarzschild"),
            ("PBH_5e11kg", mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["pbh_evaporation_reference"]["M_kg"]), mp.mpf(0), "Primordial BH evaporation benchmark (5e11 kg)"),
            ("GW150914_remnant", Mf * M_sun_kg, chi_f, "LIGO/Virgo GW150914 Kerr remnant (63.1 M_sun, chi=0.69)"),
            ("EHT_M87_star", mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["eht_m87_star"]["M_Msun"]) * M_sun_kg, mp.mpf(0), "EHT M87* supermassive BH (6.5e9 M_sun)"),
        ]
        bh_table: list[dict[str, Any]] = []
        for label, m_kg, chi_v, desc in bh_benchmarks:
            s_v = mp.sqrt(mp.mpf(1) - chi_v**2)
            R_s = mp.mpf(2) * G_N * m_kg / (c_SI**2)
            A_H_m2 = mp.mpf(8) * mp.pi * (G_N * m_kg / (c_SI**2)) ** 2 * (mp.mpf(1) + s_v)
            A_over_lPl2 = A_H_m2 / (l_Pl_m**2)
            S_BH = A_over_lPl2 / mp.mpf(4)
            dS_SU2 = -(mp.mpf(3) / mp.mpf(2)) * mp.log(A_over_lPl2)
            dS_U1 = -(mp.mpf(1) / mp.mpf(2)) * mp.log(A_over_lPl2)
            T_H_K = hbar_SI * (c_SI**3) / (mp.mpf(8) * mp.pi * G_N * m_kg * kB_SI)
            T_K_K = T_H_K * (mp.mpf(2) * s_v / (mp.mpf(1) + s_v))
            # Geometric-optics high-frequency graybody power for 1 massless spin-1/boson pair (A_eff = (27/4) A_H_schw)
            A_schw_m2 = mp.mpf(4) * mp.pi * (R_s**2)
            A_eff_geo_m2 = (mp.mpf(27) / mp.mpf(4)) * A_schw_m2
            P_geo_W = sigma_SB * A_eff_geo_m2 * (T_K_K**4)

            # FLINT cross-check on S_BH and T_K_K
            m_kg_a = _arb_from_mpf(m_kg)
            s_v_a = (flint.arb(1) - _arb_from_mpf(chi_v) ** 2).sqrt()
            A_over_lPl2_a = (
                flint.arb(8) * pi_a * (G_N_a * m_kg_a / (c_SI_a**2)) ** 2 * (flint.arb(1) + s_v_a)
            ) / (l_Pl_m_a**2)
            S_BH_a = A_over_lPl2_a / flint.arb(4)
            T_K_K_a = (
                hbar_SI_a * (c_SI_a**3) / (flint.arb(8) * pi_a * G_N_a * m_kg_a * kB_SI_a)
            ) * (flint.arb(2) * s_v_a / (flint.arb(1) + s_v_a))
            track(S_BH_a, S_BH)
            track(T_K_K_a, T_K_K)

            bh_table.append(
                {
                    "benchmark": label,
                    "description": desc,
                    "mass_kg_short": fmt(m_kg, SHORT_DPS),
                    "chi": fmt(chi_v, SHORT_DPS),
                    "A_H_over_lPl2_short": fmt(A_over_lPl2, SHORT_DPS),
                    "S_BH_85dps": _arb_str(S_BH_a, OUT_DPS),
                    "S_BH_short": fmt(S_BH, SHORT_DPS),
                    "log_corr_SU2_minus_3_2_short": fmt(dS_SU2, SHORT_DPS),
                    "log_corr_U1_minus_1_2_short": fmt(dS_U1, SHORT_DPS),
                    "rel_log_corr_SU2_over_SBH_short": fmt(dS_SU2 / S_BH, SHORT_DPS),
                    "T_Hawking_K_85dps": _arb_str(T_K_K_a, OUT_DPS),
                    "T_Hawking_K_short": fmt(T_K_K, SHORT_DPS),
                    "P_graybody_geo_1boson_W_short": fmt(P_geo_W, SHORT_DPS),
                }
            )

        wb = WitnessBuilder(
            "a4star-horizon-entropy-and-hawking-bounds",
            engine="flint+mpmath+sympy",
            output_dir=_HERE,
        )
        wb.set_output_dps(OUT_DPS)

        wb.add_assertion(
            "sympy_stage_t2_zero_defects",
            computed=str(sympy_res["defect_count"]),
            expected="0",
            tolerance="0",
            source="A4StarHorizonEntropyAndHawkingBoundsBridge.lean (18 exact SymPy identities)",
        )
        wb.add_assertion(
            "max_flint_384bit_vs_mpmath_115dps_rel_diff",
            computed=fmt(max_flint_mp_diff, OUT_DPS),
            expected="0",
            tolerance="1e-100",
            source="Independent python-flint arb (384-bit) vs mpmath (115-dps) cross-certification",
        )
        wb.add_assertion(
            "lqg_immirzi_dl_and_meissner_sum_residual",
            computed=fmt(max_immirzi_res, OUT_DPS),
            expected="0",
            tolerance="1e-100",
            source="Exact 240-term tail-certified Domagala-Lewandowski & Meissner Immirzi solutions",
        )
        wb.add_assertion(
            "gw150914_satisfies_hawking_area_law_and_efficiency_ceiling",
            computed="1"
            if (area_ratio_kerr > mp.mpf(1) and eta_gw150914 < eta_hawking_eq)
            else "0",
            expected="1",
            tolerance="0",
            source="GW150914 Kerr area ratio 1.557 > 1 and eta = 4.68% < Hawking ceiling 29.29%",
        )
        wb.add_assertion(
            "suq2_area_eigenvalue_lift_strictly_positive",
            computed="1" if spec_ratio_q > mp.mpf(8) / mp.mpf(3) else "0",
            expected="1",
            tolerance="0",
            source="SU_q(2) spectroscopic area-squared ratio ([3]_q^2 - 1)/([2]_q^2 - 1) > 8/3 at q_0",
        )

        payload: dict[str, Any] = {
            "description": (
                "Discrete A_4* Voronoi 2-face horizon entropy (Bekenstein-Hawking A/(4 l_Pl^2) "
                "punctured-face microstate census across QOU [2]_q, [3]_q, S_{cell,4}, hbar_{q_0}^2, "
                "and Barbero-Immirzi matching), logarithmic area corrections (-3/2 vs -1/2), "
                "Kerr-Newman Smarr/Christodoulou/First-Law algebra, Hawking binary merger ceiling "
                "vs GW150914, and Hawking temperature / photon-sphere graybody spectrum."
            ),
            "q0Anchor": "proton",
            "q0AnchorReason": "Standard QOU proton-mass-ratio anchor m_p/m_e (CODATA 2022).",
            "q0Value": fmt(q0, OUT_DPS),
            "selected": "none",
            "fitted_parameters": 0,
            "fake_retirements": 0,
            "f26_verdict": "OPEN",
            "policy": {
                "selected": "none",
                "fitted_parameters": 0,
                "fake_retirements": 0,
                "uses_float64": False,
                "flint_prec_bits": FLINT_PREC_BITS,
                "mpmath_work_dps": WORK_DPS,
                "output_dps": OUT_DPS,
            },
            "leanModule": "QOU.Gravity.A4StarHorizonEntropyAndHawkingBoundsBridge",
            "sympy_exact_verification": sympy_res,
            "a4star_voronoi_horizon_geometry_85dps": {
                "A_I_star_hex_85dps": _arb_str(A_I_star_a, OUT_DPS),
                "A_II_star_sq_85dps": _arb_str(A_II_star_a, OUT_DPS),
                "A_patch_2hex_3sq_85dps": _arb_str(A_patch_23_a, OUT_DPS),
                "A_mean_voronoi_face_85dps": _arb_str(A_mean_23_a, OUT_DPS),
                "l_cell_over_a_5_pow_minus1_8_85dps": _arb_str(cell_factor_a, OUT_DPS),
                "A_I_star_over_A_II_star_short": fmt(A_I_star / A_II_star, SHORT_DPS),
                "suq2_area_sq_ratio_85dps": _arb_str(spec_ratio_q_a, OUT_DPS),
                "suq2_area_sq_lift_above_8_3_pct_short": fmt(spec_lift_pct, SHORT_DPS),
            },
            "barbero_immirzi_census_85dps": immirzi_arms,
            "a4star_voronoi_microstate_census_85dps": voronoi_arms,
            "gw150914_hawking_merger_audit": {
                "M1_Msun": gw["M1_Msun"],
                "M2_Msun": gw["M2_Msun"],
                "Mf_Msun": gw["Mf_Msun"],
                "chi_f": gw["chi_f"],
                "E_rad_Msun": fmt(M1 + M2 - Mf, SHORT_DPS),
                "eta_GW150914_pct_85dps": _arb_str(eta_gw150914_a * flint.arb(100), OUT_DPS),
                "eta_GW150914_pct_short": fmt(eta_gw150914 * mp.mpf(100), SHORT_DPS),
                "hawking_ceiling_equal_mass_pct_85dps": _arb_str(
                    eta_hawking_eq_a * flint.arb(100), OUT_DPS
                ),
                "hawking_ceiling_equal_mass_pct_short": fmt(
                    eta_hawking_eq * mp.mpf(100), SHORT_DPS
                ),
                "hawking_ceiling_gw150914_unequal_schw_pct_short": fmt(
                    eta_hawking_gw150914_schw * mp.mpf(100), SHORT_DPS
                ),
                "area_ratio_Af_over_A1_plus_A2_schw_short": fmt(area_ratio_schw, SHORT_DPS),
                "area_ratio_Af_over_A1_plus_A2_kerr_85dps": _arb_str(area_ratio_kerr_a, OUT_DPS),
                "area_ratio_Af_over_A1_plus_A2_kerr_short": fmt(area_ratio_kerr, SHORT_DPS),
                "M_irr_final_Msun_short": fmt(M_irr_f, SHORT_DPS),
                "E_rot_final_Msun_short": fmt(E_rot_f, SHORT_DPS),
                "T_K_over_T_H_remnant_short": fmt(T_K_over_T_H_f, SHORT_DPS),
            },
            "hawking_graybody_and_log_correction_benchmarks": bh_table,
            "cross_engine_max_rel_diff_85dps": fmt(max_flint_mp_diff, OUT_DPS),
            "max_immirzi_sum_res_85dps": fmt(max_immirzi_res, OUT_DPS),
            "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
        }

        out_path = Path(wb.save(extra=payload))
        doc = json.loads(out_path.read_text(encoding="utf-8"))
        doc["scriptFile"] = f"standard_model/{Path(__file__).name}"
        env_block = doc.get("environment")
        if isinstance(env_block, dict) and env_block.get("cvxpy") == "absent":
            env_block.pop("cvxpy", None)
        out_path.write_text(json.dumps(doc, indent=2) + "\n", encoding="utf-8")
        return {
            "witness_path": str(out_path),
            "max_rel_diff": fmt(max_flint_mp_diff, 6),
            "all_passed": all(a.passed for a in wb.assertions),
        }


def main() -> None:
    res = run_probe()
    print(
        f"Wrote {res['witness_path']} "
        f"(all_passed={res['all_passed']}, max |FLINT - mpmath| = {res['max_rel_diff']})"
    )


if __name__ == "__main__":
    main()
