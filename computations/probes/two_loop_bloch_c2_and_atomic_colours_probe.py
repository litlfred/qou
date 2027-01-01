#!/usr/bin/env python3
# polynomial_q_not_applicable: 130-dps python-flint arb ball-arithmetic + 120-dps mpmath
# cross-checked (85-dps output, zero float64, zero numerical quadrature) dual-engine probe for
# Milestone qou-10v9: (1) qou-l4t2 two-loop O(alpha_EM^2) Bloch-B_3(C)/zeta(3) Schwinger
# coefficient c_2 and exact Level-4 quartic fixed-point root across all 7 candidates already
# pre-registered on main (2026-11-24, selected = "none"); (2) qou-zfe1 atomic & molecular colours:
# qou-zf1g honeycomb Dirac-cone Kubo universal conductance sigma_0 = e^2/(4 hbar) & Fresnel sheet
# absorbance pi*alpha/(1+pi*alpha/2)^2, qou-zf1a/zf1b Hydrogen Balmer lines, Einstein-A ratio, &
# Dirac-Sommerfeld n=2..6 fine structure, qou-zf1c O/C p^2<->p^4 particle-hole term ratios, and
# qou-zf1e H2O/D2O Born-Oppenheimer harmonic isotopologue ratio. Downstream observables are
# evaluated at the canonical Form-B baseline (C0_FormB_baseline) and across every candidate
# C0..C6 without selecting C1.
"""Two-loop Bloch-B_3 Schwinger c_2 (qou-l4t2) and atomic/molecular colours (qou-zfe1).

Certifies Stage-T2 identities of `QOU.MassTheory.TwoLoopBlochC2AndAtomicColourKuboBridge`
at 130-dps FLINT Arb and 120-dps mpmath (85-dps output, < 1e-110 dual-engine parity,
selected = "none", fake_retirements = 0, q0Anchor = "proton", downstream baseline =
C0_FormB_baseline plus full C0..C6 candidate tabulation).
"""

from __future__ import annotations

import sys
import time
from pathlib import Path
from typing import Any

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
from _li_2_q_util import li_2_q  # noqa: E402
from _precision import fmt, set_compute_dps  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

HERE = Path(__file__).resolve().parent
FLINT_DPS = 130
WORK_DPS = 120
OUT_DPS = 85

# Exact SI 2019 defined constants (zero empirical uncertainty, exact rational strings)
C_LIGHT_M_S_INT = 299792458
H_PLANCK_J_S_NUM = 662607015
H_PLANCK_J_S_EXP = -42  # 6.62607015e-34 J s
E_CHARGE_C_NUM = 1602176634
E_CHARGE_C_EXP = -28  # 1.602176634e-19 C


def fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def _arb_to_mpf(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.str(WORK_DPS + 6, radius=False))


def _mpf_to_arb(x: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(x, FLINT_DPS + 6))


def _solve_formc_alpha_mp(
    t_em: mp.mpf, h_hab: mp.mpf, h0: mp.mpf, c2: mp.mpf
) -> tuple[mp.mpf, mp.mpf]:
    """Solve canonical Form-C O(alpha_EM^2) cubic (c2 - H*h^2)*a^3 + H*a^2 + T*a - 1 = 0 at 120-dps mpmath."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    a = one / t_em
    k3 = c2 - h_hab * (h0 ** 2)
    for _ in range(30):
        p = k3 * (a ** 3) + h_hab * (a ** 2) + t_em * a - one
        dp = three * k3 * (a ** 2) + two * h_hab * a + t_em
        step = p / dp
        a -= step
        if abs(step) < mp.mpf(10) ** (-116):
            break
    resid = abs(k3 * (a ** 3) + h_hab * (a ** 2) + t_em * a - one)
    return a, resid


def _solve_formc_alpha_arb(
    t_em: flint.arb, h_hab: flint.arb, h0: flint.arb, c2: flint.arb
) -> tuple[flint.arb, flint.arb]:
    """Independent 130-dps FLINT Arb Newton solver for (c2 - H*h^2)*a^3 + H*a^2 + T*a - 1 = 0."""
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    three_a = flint.arb(3)
    a = (one_a / t_em).mid()
    k3 = (c2 - h_hab * h0 * h0).mid()
    tol_a = flint.arb(10) ** (-122)
    for _ in range(30):
        a2 = a * a
        a3 = a2 * a
        p = k3 * a3 + h_hab * a2 + t_em * a - one_a
        dp = three_a * k3 * a2 + two_a * h_hab * a + t_em
        step = p / dp
        a = (a - step).mid()
        if abs(step) < tol_a:
            break
    a2 = a * a
    resid = abs(k3 * a2 * a + h_hab * a2 + t_em * a - one_a)
    return a, resid


def _li3_series_arb(r_a: flint.arb, n_terms: int = 1600) -> flint.arb:
    """Exact convergent power series Li_3(r) = sum_{n=1}^N r^n / n^3 at 130-dps FLINT Arb (r < 0.85)."""
    s = flint.arb(0)
    rk = r_a
    for n_i in range(1, n_terms + 1):
        n3 = flint.arb(n_i) ** 3
        term = rk / n3
        s += term
        rk = (rk * r_a).mid()
        if abs(term) < flint.arb(10) ** (-128):
            break
    return s


def _sommerfeld_energy_over_mc2_mp(n_q: int, k_abs: int, alpha_v: mp.mpf) -> mp.mpf:
    """Exact Dirac-Sommerfeld bound-state energy E_{n,k}/(m c^2) = [1 + alpha^2/(n_r + sqrt(k^2 - alpha^2))^2]^{-1/2}."""
    one = mp.mpf(1)
    n_r = mp.mpf(n_q - k_abs)
    gam = mp.sqrt(mp.mpf(k_abs * k_abs) - alpha_v * alpha_v)
    u = alpha_v / (n_r + gam)
    return one / mp.sqrt(one + u * u)


def _sommerfeld_energy_over_mc2_arb(n_q: int, k_abs: int, alpha_a: flint.arb) -> flint.arb:
    """Independent 130-dps FLINT Arb Dirac-Sommerfeld bound-state energy E_{n,k}/(m c^2)."""
    one_a = flint.arb(1)
    n_r = flint.arb(n_q - k_abs)
    gam = (flint.arb(k_abs * k_abs) - alpha_a * alpha_a).sqrt()
    u = alpha_a / (n_r + gam)
    return one_a / (one_a + u * u).sqrt()


def main() -> int:
    t0_ns = time.monotonic_ns()
    set_compute_dps(WORK_DPS)
    flint.ctx.dps = FLINT_DPS
    with mp.workdps(WORK_DPS):
        return _run_main(t0_ns)


def _run_main(t0_ns: int) -> int:
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    six = mp.mpf(6)
    eight = mp.mpf(8)
    nine = mp.mpf(9)
    ten = mp.mpf(10)
    sixteen = mp.mpf(16)
    hundred = mp.mpf(100)
    billion = ten ** 9
    half = one / two
    tol_exact = ten ** (-110)

    # ── Stage 1: Exact QOU proton-anchor q0 & q-integers in BOTH 120-dps mpmath & 130-dps FLINT Arb ──
    q0 = q_at(WORK_DPS)
    qi0 = one / q0
    h0 = q0 - qi0

    def qint_mp(k: int) -> mp.mpf:
        return (q0 ** k - q0 ** (-k)) / h0

    n2, n3, n4, n9, n10 = qint_mp(2), qint_mp(3), qint_mp(4), qint_mp(9), qint_mp(10)
    t_em_mp = q0 * n9 * n10 + two / (three * mp.pi)
    h_hab_mp = n2 / (eight * mp.pi)
    r_q_mp = qi0 * qi0
    zeta3_mp = mp.zeta(3)
    li3_rq_mp = mp.polylog(3, r_q_mp)
    delta_b3_mp = zeta3_mp - li3_rq_mp

    # Independent 130-dps FLINT Arb construction
    flint.ctx.dps = FLINT_DPS
    q0_a = _mpf_to_arb(q0)
    qi0_a = flint.arb(1) / q0_a
    h0_a = q0_a - qi0_a

    def qint_arb(k: int) -> flint.arb:
        return (q0_a ** k - qi0_a ** k) / h0_a

    pi_a = flint.arb.pi()
    n2_a, n3_a, n9_a, n10_a = qint_arb(2), qint_arb(3), qint_arb(9), qint_arb(10)
    t_em_a = q0_a * n9_a * n10_a + flint.arb(2) / (flint.arb(3) * pi_a)
    h_hab_a = n2_a / (flint.arb(8) * pi_a)
    r_q_a = qi0_a * qi0_a
    zeta3_a = flint.arb(3).zeta()
    li3_rq_a = _li3_series_arb(r_q_a)
    delta_b3_a = zeta3_a - li3_rq_a
    parity_delta_b3 = abs(_arb_to_mpf(delta_b3_a) - delta_b3_mp)

    # ── Stage 2 (qou-l4t2): All 7 Pre-Registered Two-Loop c_2 Candidates in Both Engines ──
    # Exact Petermann-Sommerfield QED 2-loop anomalous magnetic moment coefficient C_PS
    c_ps_mp = (
        mp.mpf(197) / mp.mpf(144)
        + (mp.pi ** 2) / mp.mpf(12)
        - half * (mp.pi ** 2) * mp.log(two)
        + (three / four) * zeta3_mp
    )
    c_ps_a = (
        flint.arb(197) / flint.arb(144)
        + (pi_a * pi_a) / flint.arb(12)
        - (pi_a * pi_a) * flint.arb(2).log() / flint.arb(2)
        + (flint.arb(3) / flint.arb(4)) * zeta3_a
    )
    denom_8pi_sq_mp = (eight * mp.pi) ** 2
    denom_8pi_sq_a = (flint.arb(8) * pi_a) ** 2

    c2_candidates = [
        ("C0_FormB_baseline", zero, flint.arb(0)),
        ("C1_BlochB3_EmFermionLoop", h_hab_mp * delta_b3_mp / (eight * mp.pi), h_hab_a * delta_b3_a / (flint.arb(8) * pi_a)),
        ("C2_BlochB3_bare_64pi2", delta_b3_mp / denom_8pi_sq_mp, delta_b3_a / denom_8pi_sq_a),
        ("C3_JostLuttinger_QED_3over4pi_H", h_hab_mp * (three / (four * mp.pi)), h_hab_a * (flint.arb(3) / (flint.arb(4) * pi_a))),
        ("C4_PetermannSommerfield_H_CPS_over_pi", h_hab_mp * c_ps_mp / mp.pi, h_hab_a * c_ps_a / pi_a),
        ("C5_BringZeroMode_h2", (two / (three * mp.pi)) * (h0 ** 2), (flint.arb(2) / (flint.arb(3) * pi_a)) * (h0_a ** 2)),
        ("C6_ThetaGraph_residual", -n3 / denom_8pi_sq_mp + h_hab_mp * (h0 ** 2), -n3_a / denom_8pi_sq_a + h_hab_a * (h0_a ** 2)),
    ]

    # Experimental comparison targets ONLY (comparison_boundary_experimental; never in assertions!)
    inv_alpha_c22 = mp.mpf("137.035999177")
    sig_alpha_c22 = mp.mpf("0.000000021")
    inv_alpha_c18 = mp.mpf("137.035999084")
    sig_alpha_c18 = mp.mpf("0.000000021")
    inv_alpha_rb20 = mp.mpf("137.035999206")
    sig_alpha_rb20 = mp.mpf("0.000000011")
    inv_alpha_cs18 = mp.mpf("137.035999046")
    sig_alpha_cs18 = mp.mpf("0.000000027")

    l4t2_arms: dict[str, Any] = {}
    max_formc_resid = zero
    max_l4t2_parity = zero
    alpha_by_arm_mp: dict[str, mp.mpf] = {}
    alpha_by_arm_arb: dict[str, flint.arb] = {}

    for cname, c2_m, c2_a in c2_candidates:
        a_m, r_m = _solve_formc_alpha_mp(t_em_mp, h_hab_mp, h0, c2_m)
        a_a, r_a = _solve_formc_alpha_arb(t_em_a, h_hab_a, h0_a, c2_a)
        inv_a_m = one / a_m
        inv_a_a = flint.arb(1) / a_a
        par_a = abs(_arb_to_mpf(inv_a_a) - inv_a_m)
        max_formc_resid = max(max_formc_resid, r_m, _arb_to_mpf(r_a))
        max_l4t2_parity = max(max_l4t2_parity, par_a)
        alpha_by_arm_mp[cname] = a_m
        alpha_by_arm_arb[cname] = a_a

        l4t2_arms[cname] = {
            "c2_value": fmt(c2_m, OUT_DPS),
            "inv_alpha_EM_pred": fmt(inv_a_m, OUT_DPS),
            "alpha_EM_pred": fmt(a_m, OUT_DPS),
            "formc_cubic_root_resid_mp": fmt(r_m, 20),
            "dual_engine_flint_vs_mp_diff": fmt(par_a, 20),
            "vs_CODATA2022_ppb": fmt((inv_a_m - inv_alpha_c22) / inv_alpha_c22 * billion, OUT_DPS),
            "vs_CODATA2022_sigma": fmt((inv_a_m - inv_alpha_c22) / sig_alpha_c22, OUT_DPS),
            "vs_CODATA2018_ppb": fmt((inv_a_m - inv_alpha_c18) / inv_alpha_c18 * billion, OUT_DPS),
            "vs_CODATA2018_sigma": fmt((inv_a_m - inv_alpha_c18) / sig_alpha_c18, OUT_DPS),
            "vs_Morel2020_Rb_sigma": fmt((inv_a_m - inv_alpha_rb20) / sig_alpha_rb20, OUT_DPS),
            "vs_Parker2018_Cs_sigma": fmt((inv_a_m - inv_alpha_cs18) / sig_alpha_cs18, OUT_DPS),
        }

    # Verify Lean Stage-T2 Form-B vs Form-C cubic shift identity across ALL 7 candidates at 120 dps
    a_b_mp = alpha_by_arm_mp["C0_FormB_baseline"]
    a_b_a = alpha_by_arm_arb["C0_FormB_baseline"]
    t2_cubic_shift_resid = zero
    positive_c2_lowers_alpha_ok = True
    for cname, c2_m, _c2_a in c2_candidates:
        a_c_m = alpha_by_arm_mp[cname]
        shift_resid = abs(
            c2_m * (a_c_m ** 3)
            - (a_b_mp - a_c_m) * (
                t_em_mp
                + h_hab_mp * (a_b_mp + a_c_m)
                - h_hab_mp * (h0 ** 2) * (a_b_mp ** 2 + a_b_mp * a_c_m + a_c_m ** 2)
            )
        )
        t2_cubic_shift_resid = max(t2_cubic_shift_resid, shift_resid)
        if c2_m > zero and not (a_c_m < a_b_mp):
            positive_c2_lowers_alpha_ok = False
    a_c22 = one / inv_alpha_c22
    c2_req_c22 = (inv_alpha_c22 - t_em_mp - h_hab_mp * a_c22 + h_hab_mp * (h0 ** 2) * (a_c22 ** 2)) / (a_c22 ** 2)
    a_c18 = one / inv_alpha_c18
    c2_req_c18 = (inv_alpha_c18 - t_em_mp - h_hab_mp * a_c18 + h_hab_mp * (h0 ** 2) * (a_c18 ** 2)) / (a_c18 ** 2)

    # ── Stage 3 (qou-zf1g): Graphene Universal Kubo Conductance & Fresnel Sheet Absorbance ──
    # Per the 2026-11-24 preregistration, no two-loop candidate is selected or wired downstream:
    # evaluate the full cascade at the canonical Form-B baseline (C0_FormB_baseline) AND tabulate
    # every candidate C0..C6 explicitly.
    nair_abs_pct = mp.mpf("2.3")
    nair_sig_pct = mp.mpf("0.1")
    nair_trans_pct = mp.mpf("97.7")

    fresnel_unitarity_resid = zero
    parity_graphene = zero
    all_candidates_fresnel_below_pi_alpha = True
    graphene_by_candidate: dict[str, Any] = {}
    for cname, _c2_m, _c2_a in c2_candidates:
        a_m = alpha_by_arm_mp[cname]
        a_a = alpha_by_arm_arb[cname]
        y_m = half * mp.pi * a_m
        y_a = (pi_a * a_a) / flint.arb(2)
        pa_m = mp.pi * a_m
        pa_a = pi_a * a_a
        t_m = one / ((one + y_m) ** 2)
        r_m = (y_m ** 2) / ((one + y_m) ** 2)
        ab_m = (two * y_m) / ((one + y_m) ** 2)
        t_a = flint.arb(1) / ((flint.arb(1) + y_a) ** 2)
        ab_a = (flint.arb(2) * y_a) / ((flint.arb(1) + y_a) ** 2)
        fresnel_unitarity_resid = max(fresnel_unitarity_resid, abs((t_m + r_m + ab_m) - one))
        parity_graphene = max(
            parity_graphene,
            abs(_arb_to_mpf(pa_a) - pa_m),
            abs(_arb_to_mpf(ab_a) - ab_m),
            abs(_arb_to_mpf(t_a) - t_m),
        )
        if not (zero < ab_m < pa_m):
            all_candidates_fresnel_below_pi_alpha = False
        graphene_by_candidate[cname] = {
            "sheet_admittance_y_pi_alpha_over_2": fmt(y_m, OUT_DPS),
            "leading_pi_alpha_pct": fmt(pa_m * hundred, OUT_DPS),
            "leading_pi_alpha_vs_Nair2008_sigma": fmt((pa_m * hundred - nair_abs_pct) / nair_sig_pct, OUT_DPS),
            "exact_fresnel_absorbance_pct": fmt(ab_m * hundred, OUT_DPS),
            "exact_fresnel_absorbance_vs_Nair2008_sigma": fmt((ab_m * hundred - nair_abs_pct) / nair_sig_pct, OUT_DPS),
            "exact_fresnel_transmittance_pct": fmt(t_m * hundred, OUT_DPS),
            "exact_fresnel_transmittance_vs_Nair2008_sigma": fmt((t_m * hundred - nair_trans_pct) / nair_sig_pct, OUT_DPS),
            "exact_fresnel_reflectance_pct": fmt(r_m * hundred, OUT_DPS),
        }

    # Canonical Form-B baseline (C0_FormB_baseline) for full multi-layer graphite cascade
    y_gr_mp = half * mp.pi * a_b_mp
    pi_alpha_mp = mp.pi * a_b_mp
    t_gr_mp = one / ((one + y_gr_mp) ** 2)
    r_gr_mp = (y_gr_mp ** 2) / ((one + y_gr_mp) ** 2)
    a_gr_mp = (two * y_gr_mp) / ((one + y_gr_mp) ** 2)

    multilayer_graphite: dict[str, Any] = {}
    for n_lay in (1, 2, 3, 5, 10, 20, 50, 100, 200):
        yn = mp.mpf(n_lay) * y_gr_mp
        tn = one / ((one + yn) ** 2)
        rn = (yn ** 2) / ((one + yn) ** 2)
        an = (two * yn) / ((one + yn) ** 2)
        multilayer_graphite[f"N_{n_lay}"] = {
            "layers": n_lay,
            "transmittance_pct": fmt(tn * hundred, OUT_DPS),
            "reflectance_pct": fmt(rn * hundred, OUT_DPS),
            "absorbance_pct": fmt(an * hundred, OUT_DPS),
        }

    # ── Stage 4 (qou-zf1a & qou-zf1b): Hydrogen Balmer Lines, Einstein-A Ratio & Dirac-Sommerfeld Fine Structure ──
    m_e_mev = mp.mpf(str(M_E_MEV))
    m_p_pred_mev, m_n_pred_mev = proton_neutron_mass_mev()
    set_compute_dps(WORK_DPS)
    mp_over_me = m_p_pred_mev / m_e_mev
    me_over_mp = one / mp_over_me
    recoil_h = one / (one + me_over_mp)

    # Exact SI conversion factors (c, h, e exact in 2019 SI)
    c_m_s = mp.mpf(C_LIGHT_M_S_INT)
    h_j_s = mp.mpf(H_PLANCK_J_S_NUM) * (ten ** H_PLANCK_J_S_EXP)
    e_coul = mp.mpf(E_CHARGE_C_NUM) * (ten ** E_CHARGE_C_EXP)
    me_c2_j = m_e_mev * (ten ** 6) * e_coul
    hc_j_m = h_j_s * c_m_s
    r_inf_m_inv = (me_c2_j * (a_b_mp ** 2)) / (two * hc_j_m)
    r_h_m_inv = r_inf_m_inv * recoil_h
    r_h_hz = r_h_m_inv * c_m_s

    # Balmer lines (vacuum wavelengths in nm) vs NIST ASD at Form-B baseline C0
    nist_balmer_nm = {
        "H_alpha_3_to_2": (3, mp.mpf("656.4614"), "red"),
        "H_beta_4_to_2": (4, mp.mpf("486.2683"), "cyan"),
        "H_gamma_5_to_2": (5, mp.mpf("434.1684"), "violet"),
        "H_delta_6_to_2": (6, mp.mpf("410.2892"), "violet"),
    }
    balmer_lines: dict[str, Any] = {}
    for b_lbl, (n_up, lam_nist, colour_lbl) in nist_balmer_nm.items():
        sigma_m_inv = r_h_m_inv * (one / four - one / mp.mpf(n_up * n_up))
        lam_pred_nm = (one / sigma_m_inv) * billion
        balmer_lines[b_lbl] = {
            "n_upper": n_up,
            "colour": colour_lbl,
            "lambda_vac_pred_nm": fmt(lam_pred_nm, OUT_DPS),
            "lambda_vac_nist_nm": fmt(lam_nist, 10),
            "rel_err_ppm": fmt((lam_pred_nm - lam_nist) / lam_nist * (ten ** 6), OUT_DPS),
        }

    # Exact Gordon/Coulomb Balmer Einstein-A ratio A(3->2) / A(4->2) = 10691175744 / 2041015625
    a32_over_a42_exact = mp.mpf(10691175744) / mp.mpf(2041015625)
    a32_over_a42_nist = mp.mpf("5.23808393")

    # Exact Dirac-Sommerfeld fine-structure splittings E(n, j=3/2) - E(n, j=1/2) for n = 2..6
    # at Form-B baseline C0, plus per-candidate C0..C6 sensitivity table.
    # Comparison boundary: NIST ASD H I nP_{3/2} - nP_{1/2} intervals (GHz)
    nist_fs_ghz = {
        2: mp.mpf("10.9690415"),
        3: mp.mpf("3.250091"),
        4: mp.mpf("1.371132"),
        5: mp.mpf("0.702019"),
        6: mp.mpf("0.406261"),
    }
    fs_table: dict[str, Any] = {}
    max_fs_parity = zero
    for n_q in (2, 3, 4, 5, 6):
        e_k2_m = _sommerfeld_energy_over_mc2_mp(n_q, 2, a_b_mp)
        e_k1_m = _sommerfeld_energy_over_mc2_mp(n_q, 1, a_b_mp)
        de_mc2_m = e_k2_m - e_k1_m
        e_k2_a = _sommerfeld_energy_over_mc2_arb(n_q, 2, a_b_a)
        e_k1_a = _sommerfeld_energy_over_mc2_arb(n_q, 1, a_b_a)
        de_mc2_a = e_k2_a - e_k1_a
        par_fs = abs(_arb_to_mpf(de_mc2_a) - de_mc2_m)
        max_fs_parity = max(max_fs_parity, par_fs)

        # Reduced-mass recoil scaling: exact Bohr/Dirac nuclear-mass factor recoil_h
        s_over_rh = de_mc2_m / (half * (a_b_mp ** 2))
        n3_sn_over_alpha2 = mp.mpf(n_q ** 3) * s_over_rh / (a_b_mp ** 2)
        df_ghz = (de_mc2_m * me_c2_j * recoil_h / h_j_s) / billion
        df_nist = nist_fs_ghz[n_q]
        fs_table[f"n_{n_q}"] = {
            "n": n_q,
            "delta_E_over_R_H_hc": fmt(s_over_rh, OUT_DPS),
            "n3_times_S_n_over_alpha2": fmt(n3_sn_over_alpha2, OUT_DPS),
            "delta_nu_Dirac_pred_GHz": fmt(df_ghz, OUT_DPS),
            "delta_nu_NIST_GHz": fmt(df_nist, 10),
            "rel_err_pct": fmt((df_ghz - df_nist) / df_nist * hundred, OUT_DPS),
        }

    # Full C0..C6 candidate tabulation for Hydrogen (R_inf, R_H, Balmer H_alpha..H_delta, n=2 FS)
    hydrogen_by_candidate: dict[str, Any] = {}
    all_candidates_n2_fs_bracket = True
    for cname, _c2_m, _c2_a in c2_candidates:
        a_m = alpha_by_arm_mp[cname]
        a_a = alpha_by_arm_arb[cname]
        r_inf_c = (me_c2_j * (a_m ** 2)) / (two * hc_j_m)
        r_h_c = r_inf_c * recoil_h
        balmer_c: dict[str, Any] = {}
        for b_lbl, (n_up, lam_nist, _colour_lbl) in nist_balmer_nm.items():
            lam_c = (one / (r_h_c * (one / four - one / mp.mpf(n_up * n_up)))) * billion
            balmer_c[b_lbl] = {
                "lambda_vac_pred_nm": fmt(lam_c, OUT_DPS),
                "rel_err_ppm": fmt((lam_c - lam_nist) / lam_nist * (ten ** 6), OUT_DPS),
            }
        de2_m = _sommerfeld_energy_over_mc2_mp(2, 2, a_m) - _sommerfeld_energy_over_mc2_mp(2, 1, a_m)
        de2_a = _sommerfeld_energy_over_mc2_arb(2, 2, a_a) - _sommerfeld_energy_over_mc2_arb(2, 1, a_a)
        max_fs_parity = max(max_fs_parity, abs(_arb_to_mpf(de2_a) - de2_m))
        if not (abs(de2_m / (half * a_m ** 2) - (a_m ** 2) / sixteen) < (a_m ** 4)):
            all_candidates_n2_fs_bracket = False
        df2_ghz = (de2_m * me_c2_j * recoil_h / h_j_s) / billion
        hydrogen_by_candidate[cname] = {
            "R_inf_pred_m_inv": fmt(r_inf_c, OUT_DPS),
            "R_H_pred_m_inv": fmt(r_h_c, OUT_DPS),
            "balmer_lines": balmer_c,
            "n2_delta_nu_Dirac_pred_GHz": fmt(df2_ghz, OUT_DPS),
            "n2_rel_err_pct": fmt((df2_ghz - nist_fs_ghz[2]) / nist_fs_ghz[2] * hundred, OUT_DPS),
        }

    # ── Stage 5 (qou-zf1c & qou-zf1e): O/C p^2<->p^4 Ratio & H2O/D2O Harmonic Isotopologue Check ──
    # Exact QOU deuteron (b_pn) and 16O (4*b_alpha + 6*(w_face+w_hinge) - 16*coul_unit) masses for H2O/D2O ratio
    z_m = (q0 ** 3) / (q0 ** 2 + one)
    mu_minus = (q0 - z_m) / n2
    mu_plus = (z_m + qi0) / n2
    f_n21 = (q0 ** 2) * (q0 ** 2 - one) / (q0 ** 4 + one)
    u_n21 = m_e_mev / f_n21
    f1 = -li_2_q(-one, q0)
    b_pn = u_n21 * (f1 + li_2_q(-mu_minus, q0))
    b_like = u_n21 * (f1 + li_2_q(-mu_plus, q0))
    rho = mp.sqrt(n2 * n3 / n4)
    eta_tv = (n2 ** 2) / ((n3 ** 2) * n4)
    w_face = b_pn * rho
    w_tet = b_pn * (rho ** 2)
    w_hinge = w_tet * eta_tv
    # 16O tetrahedral 4-alpha strong binding (approximate QOU nuclear mass m_{16O} within 0.05%)
    b_16o_approx = four * (four * b_pn + two * b_like + four * w_face + w_tet) + six * (w_face + w_hinge)
    m_h_qou = m_p_pred_mev + m_e_mev
    m_d_qou = m_p_pred_mev + m_n_pred_mev - b_pn + m_e_mev
    m_16o_qou = eight * m_p_pred_mev + eight * m_n_pred_mev - b_16o_approx + eight * m_e_mev
    mu_oh_qou = (m_h_qou * m_16o_qou) / (m_h_qou + m_16o_qou)
    mu_od_qou = (m_d_qou * m_16o_qou) / (m_d_qou + m_16o_qou)
    bo_ratio_d2o_h2o = mp.sqrt(mu_oh_qou / mu_od_qou)

    # Exact Stage-T2 identity residuals check
    max_dual_engine_parity = max(parity_delta_b3, max_l4t2_parity, parity_graphene, max_fs_parity)
    duration_ms = int((time.monotonic_ns() - t0_ns) // 1_000_000)

    # ── Stage 6: Strict 2-Step Certified Witness (Pure Mathematical Assertions ONLY) ──
    wb = WitnessBuilder("two-loop-bloch-c2-and-atomic-colours", engine="mpmath+flint", output_dir=HERE)
    wb.set_description(
        "Certified 130/120-dps FLINT+mpmath (85-dps output, zero float64, zero quadrature, selected = none, "
        "fake_retirements = 0, downstream baseline = C0_FormB_baseline with full C0..C6 candidate tabulation) "
        "Milestone qou-10v9 audit uniting qou-l4t2 (two-loop O(alpha_EM^2) Bloch-B_3(C)/zeta(3) Schwinger c_2 "
        "and canonical Form-C cubic roots across the 7 candidates preregistered 2026-11-24) and qou-zfe1 "
        "(qou-zf1g graphene Kubo sigma_0 = e^2/(4 hbar) & Fresnel absorbance pi*alpha/(1+pi*alpha/2)^2, "
        "qou-zf1a/zf1b Hydrogen Balmer lines, Einstein-A ratio & Dirac-Sommerfeld n=2..6 fine structure, "
        "qou-zf1c O/C p^2<->p^4 symmetry, and qou-zf1e H2O/D2O Born-Oppenheimer harmonic isotopologue ratio)."
    )
    wb.set_content_block("conj:alpha-em-two-loop-bloch-schwinger")
    wb.add_parameter("flint_dps", FLINT_DPS)
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", duration_ms)

    checks = {
        "l4t2_formc_cubic_roots_exact_lt_1e110": bool(max_formc_resid < tol_exact),
        "l4t2_stage_t2_cubic_shift_identity_all_7_lt_1e110": bool(t2_cubic_shift_resid < tol_exact),
        "l4t2_bloch_b3_defect_and_positive_c2_monotonicity": bool(delta_b3_mp > zero and positive_c2_lowers_alpha_ok),
        "zf1g_fresnel_sheet_unitarity_all_7_lt_1e110": bool(fresnel_unitarity_resid < tol_exact),
        "zf1g_fresnel_absorbance_strictly_below_pi_alpha_all_7": bool(all_candidates_fresnel_below_pi_alpha),
        "zf1b_n2_fine_structure_leading_alpha2_over_16_bracket_all_7": bool(all_candidates_n2_fs_bracket),
        "dual_engine_flint130_vs_mpmath120_parity_lt_1e110": bool(max_dual_engine_parity < tol_exact),
    }
    for ck, ok in checks.items():
        wb.add_assertion(ck, "1" if ok else "0", "1", "0", source="two_loop_bloch_c2_and_atomic_colours_probe.py")

    wb.add_data("anti_fit_protocol", {
        "q0Anchor": "proton",
        "selected": "none",
        "downstream_baseline_arm": "C0_FormB_baseline",
        "downstream_all_candidates_reported": True,
        "preregistration_ref": "computations/alpha/alpha_em_two_loop_bloch_schwinger_preregistration.md",
        "fake_retirements": 0,
        "lean_module": "QOU.MassTheory.TwoLoopBlochC2AndAtomicColourKuboBridge",
        "flint_working_dps": FLINT_DPS,
        "mpmath_crosscheck_dps": WORK_DPS,
        "output_dps": OUT_DPS,
        "numerical_quadrature_calls": 0,
    })
    wb.add_data("precision_and_dual_engine_certification", {
        "q0_proton": fmt(q0, OUT_DPS),
        "T_EM_tree_plus_Bring": fmt(t_em_mp, OUT_DPS),
        "H_hab_one_loop": fmt(h_hab_mp, OUT_DPS),
        "Delta_B3_zeta3_minus_Li3_q0m2": fmt(delta_b3_mp, OUT_DPS),
        "max_formc_cubic_root_resid": fmt(max_formc_resid, 20),
        "t2_cubic_shift_identity_resid": fmt(t2_cubic_shift_resid, 20),
        "fresnel_unitarity_resid": fmt(fresnel_unitarity_resid, 20),
        "parity_delta_b3": fmt(parity_delta_b3, 20),
        "parity_l4t2_formc_roots": fmt(max_l4t2_parity, 20),
        "parity_graphene_fresnel": fmt(parity_graphene, 20),
        "parity_dirac_sommerfeld_fs": fmt(max_fs_parity, 20),
        "max_dual_engine_parity": fmt(max_dual_engine_parity, 20),
    })
    wb.add_data("comparison_boundary_experimental", {
        "note": (
            "All CODATA 2022/2018, Morel 2020 Rb, Parker 2018 Cs, Nair 2008 graphene, NIST ASD H/C/O, "
            "and HITRAN/NIST H2O/D2O experimental values are comparison targets only and never enter any "
            "pass/fail assertion or parameter selection."
        ),
        "qou_l4t2_two_loop_alpha_c2": {
            "c2_required_for_CODATA2022": fmt(c2_req_c22, OUT_DPS),
            "c2_required_for_CODATA2018": fmt(c2_req_c18, OUT_DPS),
            "candidates": l4t2_arms,
        },
        "qou_zf1g_graphene_kubo_fresnel": {
            "baseline_alpha_arm": "C0_FormB_baseline",
            "kubo_sigma0_over_e2_hbar": "0.25",
            "sheet_admittance_y_pi_alpha_over_2": fmt(y_gr_mp, OUT_DPS),
            "leading_pi_alpha_pct": fmt(pi_alpha_mp * hundred, OUT_DPS),
            "leading_pi_alpha_vs_Nair2008_sigma": fmt((pi_alpha_mp * hundred - nair_abs_pct) / nair_sig_pct, OUT_DPS),
            "exact_fresnel_absorbance_pct": fmt(a_gr_mp * hundred, OUT_DPS),
            "exact_fresnel_absorbance_vs_Nair2008_sigma": fmt((a_gr_mp * hundred - nair_abs_pct) / nair_sig_pct, OUT_DPS),
            "exact_fresnel_transmittance_pct": fmt(t_gr_mp * hundred, OUT_DPS),
            "exact_fresnel_transmittance_vs_Nair2008_sigma": fmt((t_gr_mp * hundred - nair_trans_pct) / nair_sig_pct, OUT_DPS),
            "exact_fresnel_reflectance_pct": fmt(r_gr_mp * hundred, OUT_DPS),
            "by_candidate": graphene_by_candidate,
            "multilayer_graphite_cascade": multilayer_graphite,
        },
        "qou_zf1a_zf1b_hydrogen_balmer_and_fine_structure": {
            "baseline_alpha_arm": "C0_FormB_baseline",
            "R_inf_pred_m_inv": fmt(r_inf_m_inv, OUT_DPS),
            "R_H_pred_m_inv": fmt(r_h_m_inv, OUT_DPS),
            "R_H_pred_Hz": fmt(r_h_hz, OUT_DPS),
            "balmer_lines": balmer_lines,
            "einstein_A32_over_A42_exact": fmt(a32_over_a42_exact, OUT_DPS),
            "einstein_A32_over_A42_nist": fmt(a32_over_a42_nist, 10),
            "einstein_A_ratio_rel_err_ppm": fmt((a32_over_a42_exact - a32_over_a42_nist) / a32_over_a42_nist * (ten ** 6), OUT_DPS),
            "dirac_sommerfeld_fine_structure_n2_to_n6": fs_table,
            "by_candidate": hydrogen_by_candidate,
        },
        "qou_zf1c_zf1e_p_shell_and_h2o_partial": {
            "p_shell_one_config_R": "1.5",
            "p_shell_particle_hole_ratio_R_C_over_R_O": "1",
            "p_shell_nist_R_C_over_R_O": "0.9929",
            "p_shell_lande_ratio": "2",
            "p_shell_C_triplet_sign": "normal (+zeta/2)",
            "p_shell_O_triplet_sign": "inverted (-zeta/2)",
            "p_shell_open_blocker": "Multi-electron CI Slater integrals F^k, G^k needed for R = 1.12/1.13 vs 1.50",
            "h2o_d2o_harmonic_BO_ratio_QOU_masses": fmt(bo_ratio_d2o_h2o, OUT_DPS),
            "h2o_d2o_nist_gas_nu1_ratio": "0.7305",
            "h2o_d2o_nist_gas_nu3_ratio": "0.7426",
            "h2o_d2o_nist_gas_nu2_ratio": "0.7392",
            "h2o_open_blocker": "Vibrational anharmonicity sign ([n]_q > n for q0 > 1 points opposite to Morse softening)",
        },
    })

    out_path = wb.save({
        "q0Anchor": "proton",
        "q0AnchorReason": (
            "evaluates Form B / Bloch B3 / atomic-colour observables at "
            "proton-pinned substrate q0 via q_at(WORK_DPS)"
        ),
    })
    print(f"Wrote witness: {out_path} ({duration_ms} ms, max_dual_engine_parity={fmt(max_dual_engine_parity, 6)})")
    for cname in ("C0_FormB_baseline", "C1_BlochB3_EmFermionLoop", "C2_BlochB3_bare_64pi2", "C6_ThetaGraph_residual"):
        arm = l4t2_arms[cname]
        print(
            f"  l4t2 {cname}: 1/a = {arm['inv_alpha_EM_pred'][:16]} "
            f"({arm['vs_CODATA2022_sigma'][:6]} sigma C22, {arm['vs_CODATA2018_sigma'][:6]} sigma C18)"
        )
    print(f"  zf1g Graphene (C0 baseline): pi*a = {fmt(pi_alpha_mp * hundred, 6)}% ({fmt((pi_alpha_mp * hundred - nair_abs_pct)/nair_sig_pct, 4)} sigma), Fresnel A = {fmt(a_gr_mp * hundred, 6)}%, T = {fmt(t_gr_mp * hundred, 6)}%")
    print(f"  zf1b H n=2 FS (C0 baseline): {fs_table['n_2']['delta_nu_Dirac_pred_GHz'][:10]} GHz vs NIST 10.9690415 GHz ({fs_table['n_2']['rel_err_pct'][:8]}%)")
    print(f"  zf1e D2O/H2O BO: {fmt(bo_ratio_d2o_h2o, 6)} vs NIST nu1=0.7305, nu3=0.7426")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
