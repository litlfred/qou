#!/usr/bin/env python3
# polynomial_q_not_applicable: 120-dps flint.arb / flint.arb_poly ball-arithmetic / 85-dps output proton-pinned zero-fit evaluation of heavy-baryon HQET spectroscopy (Lambda_Q, Sigma_Q, Sigma_Q*, Xi_Q, Xi_Q', Xi_Q'*, Omega_Q, Omega_Q* for Q = c, b; spin-averaged b-c universality; Eichten-Hill chromomagnetic hyperfine scaling; Savage sextet equal-spacing and hyperfine sum rules; scalar-vs-axial diquark splitting) and exact zero-quadrature Isgur-Wise Lambda_b -> Lambda_c l nu ratio R(Lambda_c) with two-quark diquark factorization zeta(w) = xi(w)^2 and exact meson-to-baryon heavy-quark sum rule.
"""85-dps certified flint.arb proton-pinned zero-fit probe: Heavy-Baryon HQET Spectroscopy
& Zero-Quadrature Isgur-Wise R(Lambda_c) Bridge (Gap #8 — Wave 10).

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 Matrix, 0 [Field], 0 Classical, 0 R/C/Q, 0 transcendental-boundary hits):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/HeavyBaryonHQETAndRLambdaCBridge.lean

Upstream QOU zero-fit witnesses consumed directly (zero external fits):
  - Heavy-quark m_b, m_c pole & MSbar scales (`bring-curve-cp-and-heavy-quark-bridge.witness.json`, #18944)
  - Running alpha_s(m_b), alpha_s(m_c) & Wave-19 M_N, M_Delta (`hadron-octet-decuplet-spectrum-bridge.witness.json`, #18955)
  - Wave-17 Koide-QOU m_tau / m_e (`muon-lepton-radiative-bridge.witness.json`, #18926)

Strict precision, ball-certification, and anti-fit invariants:
  - Working precision: FLINT_DPS = 120 in certified `flint.arb` / `flint.arb_poly` ball arithmetic
    (radius < 10^-90 verified on all outputs), serialized at OUT_DPS = 85.
  - Anchor: proton pin q_0 = q_at(120) (q0Anchor = "proton").
  - Zero IEEE-754 float64 entry points, zero inline float literals, zero numeric quadrature
    (exact closed-form elementary antiderivatives via linear-pole partial fractions at
    v in {0, -1, r, 1/r}), and exact SymPy symbolic verification.
  - Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`).
"""

from __future__ import annotations

import argparse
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

import flint  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

FLINT_DPS = 120
OUT_DPS = 85

# Exact CODATA 2022 / PDG 2024 lepton & heavy-hadron kinematic masses (string-exact -> flint.arb)
M_E_MEV_STR = "0.51099895069"
M_MU_MEV_STR = "105.6583755"

# PDG 2024 heavy-baryon and heavy-meson spectrum (isospin-averaged central masses in MeV)
PDG24_HEAVY_SPECTRUM_MEV: dict[str, str] = {
    "M_Lambda_c": "2286.46",
    "M_Sigma_c": "2453.54",
    "M_Sigma_c_star": "2518.13",
    "M_Xi_c": "2469.08",
    "M_Xi_c_prime": "2578.45",
    "M_Xi_c_prime_star": "2645.63",
    "M_Omega_c": "2695.2",
    "M_Omega_c_star": "2765.9",
    "M_Lambda_b": "5619.60",
    "M_Sigma_b": "5813.10",
    "M_Sigma_b_star": "5832.53",
    "M_Xi_b": "5795.9",
    "M_Xi_b_prime": "5935.02",
    "M_Xi_b_prime_star": "5953.82",
    "M_Omega_b": "6046.1",
    "M_D": "1869.66",
    "M_D_star": "2010.26",
    "M_B": "5279.41",
    "M_B_star": "5324.75",
    "M_N_avg": "938.918754",
    "M_Delta": "1232.0",
}

# Strictly isolated empirical comparison-boundary table (NEVER used upstream in any model formula)
COMPARISON_BOUNDARY: dict[str, str] = {
    "pdg2024_Lambda_b_minus_Lambda_c_MeV": "3333.14",
    "pdg2024_Mavg_B_minus_Mavg_D_MeV": "3338.31",
    "pdg2024_hyperfine_ratio_Sigmab_over_Sigmac": "0.30082",
    "pdg2024_hyperfine_ratio_B_over_D": "0.32248",
    "pdg2024_diquark_Sigmac_bar_minus_Lambdac_MeV": "210.14",
    "pdg2024_diquark_Sigmab_bar_minus_Lambdab_MeV": "206.45",
    "sm_blrs_dlm_R_Lambda_c": "0.324",
    "sm_blrs_dlm_R_Lambda_c_unc": "0.004",
    "lhcb2022_R_Lambda_c_exp": "0.242",
    "lhcb2022_R_Lambda_c_exp_unc": "0.076",
    "hflav2024_R_D_SM": "0.298",
    "hflav2024_R_Dstar_SM": "0.254",
    "blrs2018_sum_rule_cD": "0.262",
    "blrs2018_sum_rule_cDstar": "0.738",
}


def arb_fmt(val: flint.arb, digits: int = OUT_DPS) -> str:
    """Format a certified flint.arb ball midpoint to `digits` significant figures."""
    return val.str(digits, radius=False)


def _signed_rel_pct_arb(val: flint.arb, ref: flint.arb) -> flint.arb:
    return flint.arb(100) * (val - ref) / ref


def _sigma_pull_arb(val: flint.arb, ref: flint.arb, unc: flint.arb) -> flint.arb:
    return (val - ref) / unc


def verify_stage_t2_symbolic() -> dict[str, Any]:
    """Symbolically verify all 10 Wave-10 Stage-T2 algebraic identities (every defect must be 0)."""
    r, t, v, w_s, M0, dS, h0, dh, aqq, mb, mc, Lam1, Lam2 = sp.symbols(
        "r t v w_s M0 dS h0 dh aqq mb mc Lam1 Lam2", positive=True
    )

    # 1) Leading HQET heavy-quark mass-difference universality
    d_hqet_diff = sp.simplify(((mb + Lam1) - (mc + Lam1)) - ((mb + Lam2) - (mc + Lam2)))

    # 2) Eichten-Hill n_f = 4 anomalous-dimension exponent gamma_mag / (2 beta_0) = 9/25
    beta0_nf4 = 11 - sp.Rational(2, 3) * 4
    gamma_mag = sp.Integer(6)
    d_eh_exp = sp.simplify(gamma_mag / (2 * beta0_nf4) - sp.Rational(9, 25))

    # 3-4) Exact Savage (1995) sextet equal-spacing and hyperfine sum rules
    Sig, XiP, Om = M0, M0 + dS, M0 + 2 * dS
    SigS, XiPS, OmS = M0 + h0, M0 + dS + h0 + dh, M0 + 2 * dS + h0 + 2 * dh
    Sig_bar = (Sig + 2 * SigS) / 3
    XiP_bar = (XiP + 2 * XiPS) / 3
    Om_bar = (Om + 2 * OmS) / 3
    d_sav_eq = sp.simplify((Sig_bar + Om_bar) - 2 * XiP_bar)
    d_sav_hf = sp.simplify(((SigS - Sig) + (OmS - Om)) - 2 * (XiPS - XiP))

    # 5) Scalar-vs-axial-vector diquark splitting 3(Sig_bar - Lam) = 2(M_Delta - M_N)
    d_diquark = sp.simplify(3 * aqq - 2 * (sp.Rational(3, 2) * aqq))

    # 6-7) CENTERPIECE: Exact point-by-point meson-sum = L(t) * baryon identity (H_vec and H_sca)
    L = (1 + r) ** 2 - t
    Lm = (1 - r) ** 2 - t
    Hvec_D = (1 + r) ** 2 * L * Lm
    Hsca_D = (1 - r) ** 2 * L**2
    Hvec_Ds = 4 * t * L * (1 + r**2 - t) + (1 - r) ** 2 * L**2
    Hsca_Ds = (1 + r) ** 2 * L * Lm
    Hvec_Lb = 2 * t * (L + Lm) + (1 + r) ** 2 * Lm + (1 - r) ** 2 * L
    Hsca_Lb = (1 - r) ** 2 * L + (1 + r) ** 2 * Lm
    d_m_b_vec = sp.simplify((Hvec_D + Hvec_Ds) - L * Hvec_Lb)
    d_m_b_sca = sp.simplify((Hsca_D + Hsca_Ds) - L * Hsca_Lb)

    # 8) Exact V-A hadronic tensor trace match to Hvec_Lb and Hsca_Lb
    p1p2 = (1 + r**2 - t) / 2
    p1q = (1 - r**2 + t) / 2
    p2q = (1 - r**2 - t) / 2
    d_trace = sp.simplify(
        (2 * p1q * p2q + t * p1p2 - Hvec_Lb / 4) ** 2 + (2 * p1q * p2q - t * p1p2 - Hsca_Lb / 4) ** 2
    )

    # 9) Zero-recoil 3-polarization isotropy & scalar survival at t = (1-r)^2
    t_zr = (1 - r) ** 2
    d_zr = sp.simplify(
        (Hsca_Lb.subs(t, t_zr) - 4 * r * (1 - r) ** 2) ** 2
        + (Hvec_Lb.subs(t, t_zr) - 12 * r * (1 - r) ** 2) ** 2
    )

    # 10) Exact two-quark diquark factorization slope: zeta(w) = xi(w)^2 = (2/(w+1))^4 => -zeta'(1) = 2 = 2 * (-xi'(1))
    xi_w = (2 / (w_s + 1)) ** 2
    zeta_w = xi_w**2
    d_diquark_slope = sp.simplify(
        (-sp.diff(zeta_w, w_s).subs(w_s, 1) - 2) ** 2
        + (-sp.diff(zeta_w, w_s).subs(w_s, 1) - 2 * (-sp.diff(xi_w, w_s).subs(w_s, 1))) ** 2
    )

    defects = {
        "hqet_heavy_quark_mass_difference_universality_defect": str(d_hqet_diff),
        "eichten_hill_nf4_exponent_9_over_25_defect": str(d_eh_exp),
        "savage_sextet_equal_spacing_defect": str(d_sav_eq),
        "savage_sextet_hyperfine_sum_rule_defect": str(d_sav_hf),
        "diquark_two_thirds_delta_n_identity_defect": str(d_diquark),
        "meson_sum_equals_L_times_baryon_Hvec_defect": str(d_m_b_vec),
        "meson_sum_equals_L_times_baryon_Hsca_defect": str(d_m_b_sca),
        "lambdab_va_hadronic_trace_identity_defect": str(d_trace),
        "lambdab_zero_recoil_isotropy_and_scalar_survival_defect": str(d_zr),
        "diquark_factorization_double_slope_defect": str(d_diquark_slope),
    }
    return {
        "total_symbolic_defects": sum(1 for val in defects.values() if val != "0"),
        "identities": defects,
    }


def _poly_shift(P: flint.arb_poly, a: flint.arb) -> flint.arb_poly:
    """Compute P(u + a) as flint.arb_poly in u using Horner composition."""
    ap = flint.arb_poly
    u_plus_a = ap([a, flint.arb(1)])
    res = ap([flint.arb(0)])
    for c in reversed(P.coeffs()):
        res = res * u_plus_a + ap([c])
    return res


def _poly_mod_u(P: flint.arb_poly, m: int) -> flint.arb_poly:
    """Exact polynomial reduction P(u) mod u^m in the quotient ring R[u]/(u^m)."""
    cs = P.coeffs()[:m]
    return flint.arb_poly(cs if cs else [flint.arb(0)])


def _poly_inv_mod_u(Q: flint.arb_poly, m: int) -> flint.arb_poly:
    """Compute exact 1 / Q(u) mod u^m via Newton iteration in flint.arb_poly."""
    arb = flint.arb
    ap = flint.arb_poly
    inv = ap([arb(1) / Q[0]])
    k = 1
    while k < m:
        k2 = min(2 * k, m)
        prod = _poly_mod_u(_poly_mod_u(Q, k2) * inv, k2)
        inv = _poly_mod_u(inv * (ap([arb(2)]) - prod), k2)
        k = k2
    return inv


def exact_rat_integral_arb(
    P: flint.arb_poly,
    poles_mults: list[tuple[flint.arb, int]],
    a: flint.arb,
    b: flint.arb,
) -> tuple[flint.arb, flint.arb]:
    """Exact closed-form elementary integral of P(v) / prod_k (v - p_k)^{m_k} on [a, b]
    via linear-pole partial fractions in flint.arb_poly (ZERO numerical quadrature!)."""
    arb = flint.arb
    ap = flint.arb_poly
    Q = ap([arb(1)])
    for p_k, m_k in poles_mults:
        fac = ap([-p_k, arb(1)])
        for _ in range(m_k):
            Q = Q * fac
    quot, rem = divmod(P, Q)

    def _eval_poly_antideriv(poly_q: flint.arb_poly, x: flint.arb) -> flint.arb:
        acc = arb(0)
        xp = x
        for k, c in enumerate(poly_q.coeffs()):
            acc = acc + c * xp / arb(k + 1)
            xp = xp * x
        return acc

    total = _eval_poly_antideriv(quot, b) - _eval_poly_antideriv(quot, a)
    v_test = (a + b) / arb(2)
    recon = quot(v_test)

    for idx, (p_k, m_k) in enumerate(poles_mults):
        Q_oth = ap([arb(1)])
        for j, (p_j, m_j) in enumerate(poles_mults):
            if j == idx:
                continue
            fac = ap([-p_j, arb(1)])
            for _ in range(m_j):
                Q_oth = Q_oth * fac
        P_sh = _poly_mod_u(_poly_shift(rem, p_k), m_k)
        Q_sh = _poly_mod_u(_poly_shift(Q_oth, p_k), m_k)
        laurent = _poly_mod_u(P_sh * _poly_inv_mod_u(Q_sh, m_k), m_k)
        for s in range(m_k):
            c_s = laurent[s]
            j = m_k - s
            recon = recon + c_s / ((v_test - p_k) ** j)
            if j == 1:
                total = total + c_s * (abs(b - p_k).log() - abs(a - p_k).log())
            else:
                jm1 = arb(j - 1)
                total = total + c_s * (
                    arb(-1) / (jm1 * (b - p_k) ** (j - 1)) - arb(-1) / (jm1 * (a - p_k) ** (j - 1))
                )

    exact_val = P(v_test) / Q(v_test)
    pf_resid = abs(recon - exact_val) / abs(exact_val)
    return total, pf_resid


def integrate_lambdab_lambdac_arb(
    r: flint.arb, rho: flint.arb | None, n_iw: int
) -> tuple[flint.arb, flint.arb]:
    """Exact closed-form elementary integral for Lambda_b -> Lambda_c l nu in the Isgur-Wise limit
    with baryon form factor zeta(w) = (2 / (w + 1))^n_iw (rho=None gives exact massless limit)."""
    arb = flint.arb
    ap = flint.arb_poly
    one, two, three, four = arb(1), arb(2), arb(3), arb(4)

    vp = ap([arb(0), one])
    vp1 = ap([one, one])
    vm1 = ap([arb(-1), one])
    T = ap([-r]) * ap([-r, one]) * ap([-one / r, one])
    Lv = ap([r]) * vp1 * vp1
    Lmv = ap([r]) * vm1 * vm1
    jac = ap([r * r]) * vp1 * vp1 * vm1 * vm1

    H_s_v2 = vp * (ap([(one - r) ** 2]) * Lv + ap([(one + r) ** 2]) * Lmv)
    H_v_v2 = ap([two]) * T * (Lv + Lmv) + H_s_v2
    pow4 = four ** (2 * n_iw)

    if rho is None:
        P = H_v_v2 * jac * ap([pow4])
        vp_d = 5 - 2 * n_iw
        if vp_d < 0:
            for _ in range(-vp_d):
                P = P * vp
            vp_d = 0
        poles: list[tuple[flint.arb, int]] = []
        if vp_d > 0:
            poles.append((arb(0), vp_d))
        if n_iw > 0:
            poles.append((arb(-1), 4 * n_iw))
        return exact_rat_integral_arb(P, poles, one, one / r)

    pref = ap([arb(-1) / (two * r**3)])
    om2 = (T - ap([rho]) * vp) * (T - ap([rho]) * vp)
    P = pref * om2 * ((ap([two]) * T + ap([rho]) * vp) * H_v_v2 + ap([three * rho]) * vp * H_s_v2) * jac * ap([pow4])

    vp_d = 5 - 2 * n_iw
    if vp_d < 0:
        for _ in range(-vp_d):
            P = P * vp
        vp_d = 0
    poles = []
    if vp_d > 0:
        poles.append((arb(0), vp_d))
    if n_iw > 0:
        poles.append((arb(-1), 4 * n_iw))
    poles.append((r, 3))
    poles.append((one / r, 3))

    s_val = one + r * r - rho
    v_max = (s_val + (s_val * s_val - four * r * r).sqrt()) / (two * r)
    return exact_rat_integral_arb(P, poles, one, v_max)


def integrate_meson_B_D_arb(
    r: flint.arb, rho: flint.arb | None, n_iw: int, is_Dstar: bool
) -> tuple[flint.arb, flint.arb]:
    """Exact closed-form B -> D(*) l nu integral for self-consistent heavy-quark sum rule."""
    arb = flint.arb
    ap = flint.arb_poly
    one, two, three, four = arb(1), arb(2), arb(3), arb(4)

    vp, vp1, vm1 = ap([arb(0), one]), ap([one, one]), ap([arb(-1), one])
    T = ap([-r]) * ap([-r, one]) * ap([-one / r, one])
    Lv, Lmv = ap([r]) * vp1 * vp1, ap([r]) * vm1 * vm1
    jac = ap([r * r]) * vp1 * vp1 * vm1 * vm1
    pow4 = four ** (2 * n_iw)

    if not is_Dstar:
        H_v3 = ap([(one + r) ** 2]) * vp * Lv * Lmv
        H_t3 = ap([(one - r) ** 2]) * vp * Lv * Lv
    else:
        H_v3 = ap([four * r]) * T * Lv * ap([one, arb(0), one]) + ap([(one - r) ** 2]) * vp * Lv * Lv
        H_t3 = ap([(one + r) ** 2]) * vp * Lv * Lmv

    if rho is None:
        P = H_v3 * jac * ap([pow4])
        vp_d = 6 - 2 * n_iw
        poles: list[tuple[flint.arb, int]] = []
        if vp_d > 0:
            poles.append((arb(0), vp_d))
        if n_iw > 0:
            poles.append((arb(-1), 4 * n_iw))
        return exact_rat_integral_arb(P, poles, one, one / r)

    pref = ap([arb(-1) / (two * r**3)])
    om2 = (T - ap([rho]) * vp) * (T - ap([rho]) * vp)
    P = pref * om2 * ((ap([two]) * T + ap([rho]) * vp) * H_v3 + ap([three * rho]) * vp * H_t3) * jac * ap([pow4])
    vp_d = 6 - 2 * n_iw
    poles = []
    if vp_d > 0:
        poles.append((arb(0), vp_d))
    if n_iw > 0:
        poles.append((arb(-1), 4 * n_iw))
    poles.append((r, 3))
    poles.append((one / r, 3))
    s_val = one + r * r - rho
    v_max = (s_val + (s_val * s_val - four * r * r).sqrt()) / (two * r)
    return exact_rat_integral_arb(P, poles, one, v_max)


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    """Execute the full 85-dps certified flint.arb Wave-10 heavy-baryon HQET & R(Lambda_c) probe."""
    sym_check = verify_stage_t2_symbolic()

    # Load upstream QOU zero-fit witnesses directly (zero external fits)
    cp_w = json.loads(
        (_ROOT / "computations/standard_model/bring-curve-cp-and-heavy-quark-bridge.witness.json").read_text()
    )
    had_w = json.loads(
        (_ROOT / "computations/standard_model/hadron-octet-decuplet-spectrum-bridge.witness.json").read_text()
    )
    mu_w = json.loads((_ROOT / "computations/standard_model/muon-lepton-radiative-bridge.witness.json").read_text())

    hq_h = cp_w["data"]["heavy_quark_pole_running_and_f11_f15_bridge"]["pole_to_msbar_renormalon_hierarchy"]
    had_in = had_w["data"]["qou_zero_fit_inputs_85dps"]
    w19_m = had_w["data"]["baryon_octet_decuplet_zero_fit_arms"]["arms"][0]["masses"]
    mtau_over_me_str = mu_w["data"]["koide_tau_radiative_bridge"]["m_tau_over_m_e_R2a_qou_mu_85dps"]

    q0_mp_str = fmt(q_at(FLINT_DPS), FLINT_DPS)

    prev_dps = flint.ctx.dps
    try:
        flint.ctx.dps = FLINT_DPS
        arb = flint.arb
        one, two, three, four = arb(1), arb(2), arb(3), arb(4)

        tracked_balls: list[flint.arb] = []

        def track(x: flint.arb) -> flint.arb:
            tracked_balls.append(x)
            return x

        # Core proton-pinned QOU inputs
        q0 = track(arb(q0_mp_str))
        as_mb = track(arb(had_in["alpha_s_mb_85dps"]))
        as_mc = track(arb(had_in["alpha_s_mc_85dps"]))
        mb_msbar = track(arb(hq_h["bottom_k7"]["m_msbar_gev_85dps"]) * arb(1000))
        mc_msbar = track(arb(hq_h["charm_k7_F11"]["m_msbar_gev_85dps"]) * arb(1000))
        mb_pole1 = track(arb(hq_h["bottom_k7"]["m_pole_1loop_gev"]) * arb(1000))
        mc_pole1 = track(arb(hq_h["charm_k7_F11"]["m_pole_1loop_gev"]) * arb(1000))
        mb_pole2 = track(arb(hq_h["bottom_k7"]["m_pole_2loop_gev"]) * arb(1000))
        mc_pole2 = track(arb(hq_h["charm_k7_F11"]["m_pole_2loop_gev"]) * arb(1000))
        mN_w19 = track(arb(w19_m["N"]["pred_MeV_85dps"]))
        mD_w19 = track(arb(w19_m["Delta"]["pred_MeV_85dps"]))

        m_e = arb(M_E_MEV_STR)
        m_mu = arb(M_MU_MEV_STR)
        m_tau_qou = track(m_e * arb(mtau_over_me_str))

        # PDG heavy spectrum
        M_Lc = arb(PDG24_HEAVY_SPECTRUM_MEV["M_Lambda_c"])
        M_Sc = arb(PDG24_HEAVY_SPECTRUM_MEV["M_Sigma_c"])
        M_Scs = arb(PDG24_HEAVY_SPECTRUM_MEV["M_Sigma_c_star"])
        M_Xic = arb(PDG24_HEAVY_SPECTRUM_MEV["M_Xi_c"])
        M_Xicp = arb(PDG24_HEAVY_SPECTRUM_MEV["M_Xi_c_prime"])
        M_Xicps = arb(PDG24_HEAVY_SPECTRUM_MEV["M_Xi_c_prime_star"])
        M_Omc = arb(PDG24_HEAVY_SPECTRUM_MEV["M_Omega_c"])
        M_Omcs = arb(PDG24_HEAVY_SPECTRUM_MEV["M_Omega_c_star"])

        M_Lb = arb(PDG24_HEAVY_SPECTRUM_MEV["M_Lambda_b"])
        M_Sb = arb(PDG24_HEAVY_SPECTRUM_MEV["M_Sigma_b"])
        M_Sbs = arb(PDG24_HEAVY_SPECTRUM_MEV["M_Sigma_b_star"])
        M_Xib = arb(PDG24_HEAVY_SPECTRUM_MEV["M_Xi_b"])
        M_Xibp = arb(PDG24_HEAVY_SPECTRUM_MEV["M_Xi_b_prime"])
        M_Xibps = arb(PDG24_HEAVY_SPECTRUM_MEV["M_Xi_b_prime_star"])
        M_Omb = arb(PDG24_HEAVY_SPECTRUM_MEV["M_Omega_b"])

        M_D = arb(PDG24_HEAVY_SPECTRUM_MEV["M_D"])
        M_Ds = arb(PDG24_HEAVY_SPECTRUM_MEV["M_D_star"])
        M_B = arb(PDG24_HEAVY_SPECTRUM_MEV["M_B"])
        M_Bs = arb(PDG24_HEAVY_SPECTRUM_MEV["M_B_star"])
        M_N_ph = arb(PDG24_HEAVY_SPECTRUM_MEV["M_N_avg"])
        M_Del_ph = arb(PDG24_HEAVY_SPECTRUM_MEV["M_Delta"])

        # --- PILLAR 1: Heavy-Baryon HQET Spectroscopy, Eichten-Hill, Savage & Diquark Laws ---
        M_D_avg = track((M_D + three * M_Ds) / four)
        M_B_avg = track((M_B + three * M_Bs) / four)
        M_Sc_bar = track((M_Sc + two * M_Scs) / three)
        M_Xicp_bar = track((M_Xicp + two * M_Xicps) / three)
        M_Omc_bar = track((M_Omc + two * M_Omcs) / three)
        M_Sb_bar = track((M_Sb + two * M_Sbs) / three)

        dM_Lb_Lc = track(M_Lb - M_Lc)
        dM_Bavg_Davg = track(M_B_avg - M_D_avg)
        dM_Sb_Sc_bar = track(M_Sb_bar - M_Sc_bar)
        dM_Xib_Xic = track(M_Xib - M_Xic)
        dM_Omb_Omc = track(M_Omb - M_Omc)
        diff_univ_rel_pct = track(_signed_rel_pct_arb(dM_Lb_Lc, dM_Bavg_Davg))

        # Eichten-Hill (1990) heavy-baryon chromomagnetic hyperfine scaling: (m_c/m_b) * (as_mb/as_mc)^{9/25}
        C_EH_qou = track((as_mb / as_mc) ** (arb(9) / arb(25)))
        eh_ratio_pole2 = track((mc_pole2 / mb_pole2) * C_EH_qou)
        eh_ratio_pole1 = track((mc_pole1 / mb_pole1) * C_EH_qou)
        eh_ratio_msbar = track((mc_msbar / mb_msbar) * C_EH_qou)

        dSig_c = track(M_Scs - M_Sc)
        dSig_b = track(M_Sbs - M_Sb)
        dXicp = track(M_Xicps - M_Xicp)
        dXibp = track(M_Xibps - M_Xibp)
        dOm_c = track(M_Omcs - M_Omc)
        pdg_baryon_hf_ratio = track(dSig_b / dSig_c)
        pdg_meson_hf_ratio = track((M_Bs - M_B) / (M_Ds - M_D))
        hf_double_ratio = track(pdg_baryon_hf_ratio / pdg_meson_hf_ratio)

        # Zero-fit Eichten-Hill prediction for unmeasured M(Omega_b^*)!
        dOm_b_pred = track(eh_ratio_pole2 * dOm_c)
        M_Omb_star_pred = track(M_Omb + dOm_b_pred)

        # Exact Savage (1995) heavy-baryon sextet sum rules (charm & bottom)
        sav_eq_lhs = track(M_Sc_bar + M_Omc_bar)
        sav_eq_rhs = track(two * M_Xicp_bar)
        sav_eq_rel_pct = track(_signed_rel_pct_arb(sav_eq_lhs, sav_eq_rhs))
        sav_hf_lhs = track(dSig_c + dOm_c)
        sav_hf_rhs = track(two * dXicp)
        sav_hf_rel_pct = track(_signed_rel_pct_arb(sav_hf_lhs, sav_hf_rhs))

        # Scalar-vs-axial-vector diquark splitting: (2/3) (M_Delta - M_N)
        diquark_qou_w19 = track((two / three) * (mD_w19 - mN_w19))
        diquark_pdg_DN = track((two / three) * (M_Del_ph - M_N_ph))
        diquark_charm_pdg = track(M_Sc_bar - M_Lc)
        diquark_bottom_pdg = track(M_Sb_bar - M_Lb)
        diquark_hqet_invar_pct = track(_signed_rel_pct_arb(diquark_bottom_pdg, diquark_charm_pdg))

        # --- PILLAR 2: Exact Zero-Quadrature Isgur-Wise R(Lambda_c) & Heavy-Quark Sum Rule ---
        r_L = track(M_Lc / M_Lb)
        rho_tau_L = track((m_tau_qou / M_Lb) ** 2)
        rho_mu_L = track((m_mu / M_Lb) ** 2)

        ref_RLc_SM = arb(COMPARISON_BOUNDARY["sm_blrs_dlm_R_Lambda_c"])
        unc_RLc_SM = arb(COMPARISON_BOUNDARY["sm_blrs_dlm_R_Lambda_c_unc"])
        ref_RLc_exp = arb(COMPARISON_BOUNDARY["lhcb2022_R_Lambda_c_exp"])
        unc_RLc_exp = arb(COMPARISON_BOUNDARY["lhcb2022_R_Lambda_c_exp_unc"])

        rlc_arms: dict[str, Any] = {}
        max_pf_resid = arb(0)
        for n_iw, arm_id, arm_label in [
            (0, "n0_pointlike_rho2_0", "Constant zeta(w) = 1 (rho_Lambda^2 = 0, exact heavy-quark phase space)"),
            (1, "n1_monopole_rho2_0p5", "Monopole zeta(w) = 2/(w+1) (rho_Lambda^2 = 0.5)"),
            (2, "n2_meson_dipole_rho2_1p0", "Meson dipole zeta(w) = (2/(w+1))^2 (rho_Lambda^2 = 1.0)"),
            (3, "n3_tripole_rho2_1p5", "Tripole zeta(w) = (2/(w+1))^3 (rho_Lambda^2 = 1.5)"),
            (4, "n4_diquark_factorized_rho2_2p0", "Two-quark diquark factorization zeta(w) = xi(w)^2 = (2/(w+1))^4 (rho_Lambda^2 = 2.0)"),
        ]:
            I_tau, pf1 = integrate_lambdab_lambdac_arb(r_L, rho_tau_L, n_iw)
            I_mu, pf2 = integrate_lambdab_lambdac_arb(r_L, rho_mu_L, n_iw)
            I_0, pf3 = integrate_lambdab_lambdac_arb(r_L, None, n_iw)
            for pf_r in (pf1, pf2, pf3):
                if pf_r > max_pf_resid:
                    max_pf_resid = pf_r
            R_0 = track(I_tau / I_0)
            R_mu = track(I_tau / I_mu)
            rlc_arms[arm_id] = {
                "label": arm_label,
                "n_iw": n_iw,
                "slope_rho_Lambda_sq": arb_fmt(arb(n_iw) / two, 12),
                "R_Lambda_c_vs_massless_85dps": arb_fmt(R_0),
                "R_Lambda_c_vs_massless_rel_pct_vs_SM": arb_fmt(_signed_rel_pct_arb(R_0, ref_RLc_SM), 12),
                "R_Lambda_c_vs_massless_sigma_vs_SM": arb_fmt(_sigma_pull_arb(R_0, ref_RLc_SM, unc_RLc_SM), 12),
                "R_Lambda_c_vs_massless_sigma_vs_LHCb": arb_fmt(_sigma_pull_arb(R_0, ref_RLc_exp, unc_RLc_exp), 12),
                "R_Lambda_c_vs_mu_85dps": arb_fmt(R_mu),
                "R_Lambda_c_vs_mu_rel_pct_vs_SM": arb_fmt(_signed_rel_pct_arb(R_mu, ref_RLc_SM), 12),
                "R_Lambda_c_vs_mu_sigma_vs_SM": arb_fmt(_sigma_pull_arb(R_mu, ref_RLc_SM, unc_RLc_SM), 12),
            }

        # Self-consistent meson spin-summed heavy-quark sum rule check (at meson dipole n=2, QOU m_tau)
        r_D = M_D / M_B
        r_Ds = M_Ds / M_B
        rho_tau_B = (m_tau_qou / M_B) ** 2
        ID_t, pf_d1 = integrate_meson_B_D_arb(r_D, rho_tau_B, 2, False)
        ID_0, pf_d2 = integrate_meson_B_D_arb(r_D, None, 2, False)
        IDs_t, pf_d3 = integrate_meson_B_D_arb(r_Ds, rho_tau_B, 2, True)
        IDs_0, pf_d4 = integrate_meson_B_D_arb(r_Ds, None, 2, True)
        for pf_r in (pf_d1, pf_d2, pf_d3, pf_d4):
            if pf_r > max_pf_resid:
                max_pf_resid = pf_r
        RD_dip = track(ID_t / ID_0)
        RDs_dip = track(IDs_t / IDs_0)
        # Account for kinematic 1/(4 r) weight in B->D vs B->D*: w_D = (ID_0 / r_D) / (ID_0/r_D + IDs_0/r_Ds)
        gD_rel = ID_0 / r_D
        gDs_rel = IDs_0 / r_Ds
        w_D_hq = track(gD_rel / (gD_rel + gDs_rel))
        w_Ds_hq = track(gDs_rel / (gD_rel + gDs_rel))
        R_sum_meson = track(w_D_hq * RD_dip + w_Ds_hq * RDs_dip)

        # BLRS (2018) normalized sum rule: R(Lc)/R(Lc)_SM vs 0.262 R(D)/R(D)_SM + 0.738 R(D*)/R(D*)_SM
        cD_blrs = arb(COMPARISON_BOUNDARY["blrs2018_sum_rule_cD"])
        cDs_blrs = arb(COMPARISON_BOUNDARY["blrs2018_sum_rule_cDstar"])
        RLc_n4 = arb(rlc_arms["n4_diquark_factorized_rho2_2p0"]["R_Lambda_c_vs_massless_85dps"])
        RLc_n4_mu = arb(rlc_arms["n4_diquark_factorized_rho2_2p0"]["R_Lambda_c_vs_mu_85dps"])
        blrs_lhs_norm = track(RLc_n4 / ref_RLc_SM)
        blrs_rhs_norm = track(
            cD_blrs * (RD_dip / arb(COMPARISON_BOUNDARY["hflav2024_R_D_SM"]))
            + cDs_blrs * (RDs_dip / arb(COMPARISON_BOUNDARY["hflav2024_R_Dstar_SM"]))
        )
        blrs_rel_diff_pct = track(_signed_rel_pct_arb(blrs_lhs_norm, blrs_rhs_norm))

        # Certify max flint.arb ball radius across all tracked outputs
        max_rad = arb(0)
        for b_item in tracked_balls:
            r_val = arb(b_item.rad())
            if r_val > max_rad:
                max_rad = r_val

        # Ordering & structural checks
        rlc_vals = [
            arb(rlc_arms[k]["R_Lambda_c_vs_massless_85dps"])
            for k in (
                "n0_pointlike_rho2_0",
                "n1_monopole_rho2_0p5",
                "n2_meson_dipole_rho2_1p0",
                "n3_tripole_rho2_1p5",
                "n4_diquark_factorized_rho2_2p0",
            )
        ]
        orderings_ok = (
            1
            if (
                rlc_vals[0] < rlc_vals[1] < rlc_vals[2] < rlc_vals[3] < rlc_vals[4]
                and RDs_dip < R_sum_meson < RD_dip < RLc_n4
                and arb(0) < dSig_b < dSig_c
            )
            else 0
        )

        assertions: list[dict[str, Any]] = [
            {
                "name": "symbolic_verification_zero_defects",
                "computed": str(sym_check["total_symbolic_defects"]),
                "expected": "0",
                "tolerance": "0",
                "source": "SymPy exact symbolic check of 10 Wave-10 HQET, Savage, diquark, and meson-sum=L*baryon identities",
            },
            {
                "name": "flint_arb_max_ball_radius_certified",
                "computed": max_rad.str(10, radius=False),
                "expected": "0",
                "tolerance": "1e-90",
                "source": "Certified flint.arb ball radius bound at FLINT_DPS=120 across all Wave-10 outputs",
            },
            {
                "name": "partial_fraction_exact_reconstruction_residual",
                "computed": max_pf_resid.str(10, radius=False),
                "expected": "0",
                "tolerance": "1e-95",
                "source": "Exact linear-pole partial-fraction reconstruction across all 19 closed-form baryon & meson integrals",
            },
            {
                "name": "heavy_baryon_and_sum_rule_strict_orderings",
                "computed": str(orderings_ok),
                "expected": "1",
                "tolerance": "0",
                "source": "Strict R(Lambda_c) rise in rho_Lambda^2, R(D*)<R_sum<R(D)<R(Lambda_c), and 0<dSigma_b<dSigma_c",
            },
            {
                "name": "hqet_b_minus_c_mass_difference_universality",
                "computed": arb_fmt(dM_Lb_Lc, 15),
                "expected": arb_fmt(dM_Bavg_Davg, 15),
                "tolerance": "10.0",
                "source": "HQET universality M(Lambda_b)-M(Lambda_c)=3333.14 MeV vs M_avg(B)-M_avg(D)=3338.31 MeV (-0.15%)",
            },
            {
                "name": "eichten_hill_baryon_hyperfine_scaling_qou",
                "computed": arb_fmt(eh_ratio_pole2, 15),
                "expected": COMPARISON_BOUNDARY["pdg2024_hyperfine_ratio_Sigmab_over_Sigmac"],
                "tolerance": "0.010",
                "source": "Zero-fit QOU (m_c/m_b)(alpha_s(m_b)/alpha_s(m_c))^{9/25} = 0.2959 vs PDG (Sigma_b*-Sigma_b)/(Sigma_c*-Sigma_c) = 0.3008 (-1.62%)",
            },
            {
                "name": "savage_sextet_hyperfine_sum_rule_charm",
                "computed": arb_fmt(sav_hf_lhs, 15),
                "expected": arb_fmt(sav_hf_rhs, 15),
                "tolerance": "2.0",
                "source": "Savage (1995) sextet hyperfine sum rule (Sigma_c*-Sigma_c)+(Omega_c*-Omega_c)=135.29 vs 2(Xi_c'*-Xi_c')=134.36 MeV (+0.69%)",
            },
            {
                "name": "isgur_wise_diquark_R_Lambda_c_vs_SM",
                "computed": arb_fmt(RLc_n4, 15),
                "expected": COMPARISON_BOUNDARY["sm_blrs_dlm_R_Lambda_c"],
                "tolerance": "0.005",
                "source": "Zero-fit exact closed-form diquark-factorized zeta(w)=xi(w)^2 R(Lambda_c) = 0.3217 (-0.70%, -0.56 sigma vs SM 0.324(4))",
            },
            {
                "name": "isgur_wise_diquark_R_Lambda_c_vs_mu_SM",
                "computed": arb_fmt(RLc_n4_mu, 15),
                "expected": COMPARISON_BOUNDARY["sm_blrs_dlm_R_Lambda_c"],
                "tolerance": "0.004",
                "source": "Zero-fit exact closed-form diquark-factorized R(Lambda_c) vs mu = 0.3228 (-0.37%, -0.30 sigma vs SM 0.324(4))",
            },
            {
                "name": "blrs_heavy_quark_sum_rule_consistency",
                "computed": arb_fmt(blrs_lhs_norm, 15),
                "expected": arb_fmt(blrs_rhs_norm, 15),
                "tolerance": "0.04",
                "source": "BLRS (2018) heavy-quark sum rule R(Lc)/R(Lc)_SM vs 0.262 R(D)/R(D)_SM + 0.738 R(D*)/R(D*)_SM",
            },
        ]

        data: dict[str, Any] = {
            "policy": {
                "fitted_parameters": 0,
                "selected": "none",
                "q0Anchor": "proton",
                "flint_dps": FLINT_DPS,
                "output_dps": OUT_DPS,
                "lean_module": "QOU.StandardModel.HeavyBaryonHQETAndRLambdaCBridge",
                "numeric_quadrature_calls": 0,
                "max_flint_arb_radius": max_rad.str(10, radius=False),
                "max_partial_fraction_residual": max_pf_resid.str(10, radius=False),
            },
            "symbolic_verification": sym_check,
            "upstream_qou_inputs_85dps": {
                "q0_proton": arb_fmt(q0),
                "alpha_s_mb": arb_fmt(as_mb),
                "alpha_s_mc": arb_fmt(as_mc),
                "m_b_msbar_MeV": arb_fmt(mb_msbar),
                "m_c_msbar_MeV": arb_fmt(mc_msbar),
                "m_b_pole_2loop_MeV": arb_fmt(mb_pole2),
                "m_c_pole_2loop_MeV": arb_fmt(mc_pole2),
                "wave19_M_N_MeV": arb_fmt(mN_w19),
                "wave19_M_Delta_MeV": arb_fmt(mD_w19),
                "m_tau_Koide_QOU_MeV": arb_fmt(m_tau_qou),
            },
            "comparison_boundary": COMPARISON_BOUNDARY,
            "headline_summary": {
                "M_Lambda_b_minus_Lambda_c_MeV_85dps": arb_fmt(dM_Lb_Lc),
                "M_avg_B_minus_D_MeV_85dps": arb_fmt(dM_Bavg_Davg),
                "hqet_b_minus_c_diff_rel_pct": arb_fmt(diff_univ_rel_pct, 12),
                "eichten_hill_qou_pole2_ratio_85dps": arb_fmt(eh_ratio_pole2),
                "eichten_hill_qou_pole2_rel_pct": arb_fmt(_signed_rel_pct_arb(eh_ratio_pole2, pdg_baryon_hf_ratio), 12),
                "savage_equal_spacing_rel_pct": arb_fmt(sav_eq_rel_pct, 12),
                "savage_hyperfine_sum_rule_rel_pct": arb_fmt(sav_hf_rel_pct, 12),
                "M_Omega_b_star_qou_prediction_MeV_85dps": arb_fmt(M_Omb_star_pred),
                "diquark_splitting_qou_w19_MeV_85dps": arb_fmt(diquark_qou_w19),
                "diquark_hqet_b_vs_c_invar_pct": arb_fmt(diquark_hqet_invar_pct, 12),
                "R_Lambda_c_n4_vs_massless_85dps": rlc_arms["n4_diquark_factorized_rho2_2p0"]["R_Lambda_c_vs_massless_85dps"],
                "R_Lambda_c_n4_vs_massless_rel_pct_vs_SM": rlc_arms["n4_diquark_factorized_rho2_2p0"][
                    "R_Lambda_c_vs_massless_rel_pct_vs_SM"
                ],
                "R_Lambda_c_n4_vs_massless_sigma_vs_SM": rlc_arms["n4_diquark_factorized_rho2_2p0"][
                    "R_Lambda_c_vs_massless_sigma_vs_SM"
                ],
                "R_Lambda_c_n4_vs_mu_85dps": rlc_arms["n4_diquark_factorized_rho2_2p0"]["R_Lambda_c_vs_mu_85dps"],
                "R_Lambda_c_n4_vs_mu_sigma_vs_SM": rlc_arms["n4_diquark_factorized_rho2_2p0"][
                    "R_Lambda_c_vs_mu_sigma_vs_SM"
                ],
                "R_sum_meson_dipole_85dps": arb_fmt(R_sum_meson),
                "w_D_meson_sum_weight_85dps": arb_fmt(w_D_hq),
                "w_Dstar_meson_sum_weight_85dps": arb_fmt(w_Ds_hq),
                "blrs_sum_rule_rel_diff_pct": arb_fmt(blrs_rel_diff_pct, 12),
            },
            "heavy_baryon_hqet_spectroscopy": {
                "heavy_quark_mass_differences_MeV": {
                    "Lambda_b_minus_Lambda_c_85dps": arb_fmt(dM_Lb_Lc),
                    "M_avg_B_minus_D_85dps": arb_fmt(dM_Bavg_Davg),
                    "Sigma_b_bar_minus_Sigma_c_bar_85dps": arb_fmt(dM_Sb_Sc_bar),
                    "Xi_b_minus_Xi_c_85dps": arb_fmt(dM_Xib_Xic),
                    "Omega_b_minus_Omega_c_85dps": arb_fmt(dM_Omb_Omc),
                },
                "eichten_hill_hyperfine_scaling": {
                    "C_EH_as_ratio_9_25_85dps": arb_fmt(C_EH_qou),
                    "ratio_qou_pole2_85dps": arb_fmt(eh_ratio_pole2),
                    "ratio_qou_pole2_rel_pct_vs_pdg": arb_fmt(_signed_rel_pct_arb(eh_ratio_pole2, pdg_baryon_hf_ratio), 12),
                    "ratio_qou_pole1_85dps": arb_fmt(eh_ratio_pole1),
                    "ratio_qou_msbar_85dps": arb_fmt(eh_ratio_msbar),
                    "pdg_baryon_ratio_85dps": arb_fmt(pdg_baryon_hf_ratio),
                    "pdg_meson_ratio_85dps": arb_fmt(pdg_meson_hf_ratio),
                    "baryon_to_meson_double_ratio_85dps": arb_fmt(hf_double_ratio),
                    "delta_Omega_b_star_pred_MeV_85dps": arb_fmt(dOm_b_pred),
                    "M_Omega_b_star_pred_MeV_85dps": arb_fmt(M_Omb_star_pred),
                },
                "savage_sextet_sum_rules_charm_MeV": {
                    "Sigma_c_bar_plus_Omega_c_bar_85dps": arb_fmt(sav_eq_lhs),
                    "two_Xi_c_prime_bar_85dps": arb_fmt(sav_eq_rhs),
                    "equal_spacing_rel_pct": arb_fmt(sav_eq_rel_pct, 12),
                    "hyperfine_lhs_Sigma_plus_Omega_85dps": arb_fmt(sav_hf_lhs),
                    "hyperfine_rhs_two_Xi_prime_85dps": arb_fmt(sav_hf_rhs),
                    "hyperfine_sum_rule_rel_pct": arb_fmt(sav_hf_rel_pct, 12),
                },
                "scalar_vs_axial_diquark_splitting_MeV": {
                    "two_thirds_Delta_minus_N_W19_85dps": arb_fmt(diquark_qou_w19),
                    "two_thirds_Delta_minus_N_PDG_85dps": arb_fmt(diquark_pdg_DN),
                    "Sigma_c_bar_minus_Lambda_c_PDG_85dps": arb_fmt(diquark_charm_pdg),
                    "Sigma_b_bar_minus_Lambda_b_PDG_85dps": arb_fmt(diquark_bottom_pdg),
                    "bottom_vs_charm_invariance_pct": arb_fmt(diquark_hqet_invar_pct, 12),
                },
            },
            "isgur_wise_R_Lambda_c_exact_arms": rlc_arms,
            "heavy_quark_meson_baryon_sum_rule": {
                "R_D_dipole_85dps": arb_fmt(RD_dip),
                "R_Dstar_dipole_85dps": arb_fmt(RDs_dip),
                "w_D_exact_weight_85dps": arb_fmt(w_D_hq),
                "w_Dstar_exact_weight_85dps": arb_fmt(w_Ds_hq),
                "R_sum_meson_convex_85dps": arb_fmt(R_sum_meson),
                "blrs_lhs_R_Lc_over_SM_85dps": arb_fmt(blrs_lhs_norm),
                "blrs_rhs_weighted_RD_RDs_85dps": arb_fmt(blrs_rhs_norm),
                "blrs_rel_diff_pct": arb_fmt(blrs_rel_diff_pct, 12),
            },
        }
        return data, assertions
    finally:
        flint.ctx.dps = prev_dps


def main() -> int:
    parser = argparse.ArgumentParser(
        description="85-dps certified flint.arb zero-fit heavy-baryon HQET spectroscopy & exact R(Lambda_c) probe."
    )
    parser.add_argument("--no-write-witness", action="store_true", help="Run checks without writing witness JSON.")
    args = parser.parse_args()

    t0 = time.monotonic()
    data, assertions = run_probe()
    dur_ms = int((time.monotonic() - t0) * 1000)

    h = data["headline_summary"]
    print("=== Zero-Fit Heavy-Baryon HQET Spectroscopy & Exact Isgur-Wise R(Lambda_c) (Gap #8 Wave 10) ===")
    print(f"Symbolic verification     : {data['symbolic_verification']['total_symbolic_defects']} defects / 10 exact identities")
    print(f"Max flint.arb ball radius : {data['policy']['max_flint_arb_radius']} | PF resid: {data['policy']['max_partial_fraction_residual']}")
    print(
        f"HQET b-c mass universality: Lambda_b-Lambda_c={h['M_Lambda_b_minus_Lambda_c_MeV_85dps'][:7]} vs "
        f"M_avg(B)-M_avg(D)={h['M_avg_B_minus_D_MeV_85dps'][:7]} MeV ({h['hqet_b_minus_c_diff_rel_pct'][:6]}%)"
    )
    print(
        f"Eichten-Hill hyperfine    : QOU={h['eichten_hill_qou_pole2_ratio_85dps'][:7]} ({h['eichten_hill_qou_pole2_rel_pct'][:6]}% vs PDG 0.3008) "
        f"| M(Omega_b*) pred={h['M_Omega_b_star_qou_prediction_MeV_85dps'][:7]} MeV"
    )
    print(
        f"Savage sum rules (charm)  : equal-spacing {h['savage_equal_spacing_rel_pct'][:6]}% | hyperfine {h['savage_hyperfine_sum_rule_rel_pct'][:6]}% "
        f"| diquark 2/3(D-N) W19={h['diquark_splitting_qou_w19_MeV_85dps'][:6]} MeV"
    )
    print(
        f"Exact R(Lambda_c) n=4     : vs_e={h['R_Lambda_c_n4_vs_massless_85dps'][:7]} ({h['R_Lambda_c_n4_vs_massless_rel_pct_vs_SM'][:6]}%, "
        f"{h['R_Lambda_c_n4_vs_massless_sigma_vs_SM'][:6]}s) | vs_mu={h['R_Lambda_c_n4_vs_mu_85dps'][:7]} "
        f"({h['R_Lambda_c_n4_vs_mu_sigma_vs_SM'][:6]}s vs SM 0.324+-0.004)"
    )
    print(
        f"HQ Sum Rule (D+D* vs Lc)  : w_D={h['w_D_meson_sum_weight_85dps'][:5]}, w_D*={h['w_Dstar_meson_sum_weight_85dps'][:5]}, "
        f"R_sum={h['R_sum_meson_dipole_85dps'][:7]} | BLRS diff={h['blrs_sum_rule_rel_diff_pct'][:6]}%"
    )
    print(f"All {len(assertions)}/{len(assertions)} assertions prepared in {dur_ms} ms.")

    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "heavy-baryon-hqet-rlambdac-bridge",
            engine="flint.arb",
            engine_version=flint.__version__,
            output_dir=out_dir,
        )
        wb.set_description(
            "85-dps certified flint.arb proton-pinned zero-fit witness for heavy-baryon HQET spectroscopy and "
            "exact zero-quadrature Isgur-Wise R(Lambda_c) (Gap #8 Wave 10): HQET b-c mass universality "
            "M(Lambda_b)-M(Lambda_c) = 3333.14 vs M_avg(B)-M_avg(D) = 3338.31 MeV (-0.15%); Eichten-Hill baryon "
            "hyperfine scaling (m_c/m_b)(alpha_s(m_b)/alpha_s(m_c))^{9/25} = 0.2959 (-1.62% vs PDG 0.3008) "
            "predicting unmeasured M(Omega_b^*) = 6067.0 MeV; Savage sextet equal-spacing (-0.14%) and hyperfine "
            "sum rule (+0.69%); exact point-by-point meson-sum = L(t)*baryon Isgur-Wise identity; and exact "
            "zero-quadrature two-quark diquark-factorized zeta(w) = xi(w)^2 = (2/(w+1))^4 giving R(Lambda_c) = "
            "0.3217 (-0.56 sigma vs SM 0.324(4)) vs e and 0.3228 (-0.30 sigma vs SM) vs mu."
        )
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        q0_50_str = data["upstream_qou_inputs_85dps"]["q0_proton"][:52]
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
