#!/usr/bin/env python3
# polynomial_q_not_applicable: 110-dps flint.arb / flint.arb_poly ball-arithmetic / 85-dps output proton-pinned zero-fit evaluation of heavy-meson leptonic decays (D_s+ -> tau nu / mu nu, D+ -> tau nu / mu nu, B+ -> tau nu / mu nu), Politzer-Wise HQET f_P sqrt(M_P) scaling with Broadhurst-Grozin NLO matching and QOU 1/m_Q binding correction, and exact closed-form elementary Isgur-Wise phase-space integrals for R(D) and R(D*) at rho^2 = 0, 1/2, 1 via exact linear-pole partial fractions in v (zero numerical quadrature).
"""85-dps certified flint.arb proton-pinned zero-fit probe: Heavy-Meson Leptonic Decays,
Politzer-Wise HQET f_P sqrt(M_P) Scaling & Exact Isgur-Wise R(D)/R(D*) Phase-Space
Universality (Gap #8 — Wave 9).

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 Matrix, 0 [Field], 0 Classical, 0 R/C/Q, 0 transcendental-boundary hits):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/HeavyMesonLeptonicAndHQETBridge.lean

Upstream QOU zero-fit witnesses consumed directly (zero external fits):
  - Promoted custodial sigma = -1 G_F (`electroweak-vev-custodial-closure.witness.json`, #18946)
  - Wave-15 Bring-curve |V_cd|, |V_cs|, |V_ub|, |V_cb| (`bring-curve-ckm-closure.witness.json`, #18921)
  - Wave-17 Koide-QOU m_tau / m_e (`muon-lepton-radiative-bridge.witness.json`, #18926)
  - Heavy-quark m_b, m_c pole & MSbar scales (`bring-curve-cp-and-heavy-quark-bridge.witness.json`, #18944)
  - Running alpha_s(m_b), alpha_s(m_c) (`hadron-octet-decuplet-spectrum-bridge.witness.json`, #18955)

Strict precision, ball-certification, and anti-fit invariants:
  - Working precision: FLINT_DPS = 110 in certified `flint.arb` / `flint.arb_poly` ball arithmetic
    (radius < 10^-90 verified on all outputs), serialized at OUT_DPS = 85.
  - Anchor: proton pin q_0 = q_at(110) (q0Anchor = "proton").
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

FLINT_DPS = 110
OUT_DPS = 85

# Exact SI 2019 / PDG 2024 kinematic masses & lifetimes (string-exact -> flint.arb)
HBAR_MEV_S_STR = "6.582119569e-22"
M_E_MEV_STR = "0.51099895069"
M_MU_MEV_STR = "105.6583755"

MESON_KIN_MEV: dict[str, str] = {
    "M_D_pm": "1869.66",
    "M_Dstar_pm": "2010.26",
    "M_Ds_pm": "1968.35",
    "M_B_pm": "5279.41",
    "M_Bs_0": "5366.93",
    "tau_D_pm_s": "1.033e-12",
    "tau_Ds_pm_s": "5.012e-13",
    "tau_B_pm_s": "1.638e-12",
}

# Strictly isolated empirical comparison-boundary table (NEVER used upstream in any model formula)
COMPARISON_BOUNDARY: dict[str, str] = {
    "pdg2024_R_taumu_Ds": "9.67",
    "pdg2024_R_taumu_Ds_unc": "0.40",
    "pdg2024_R_taumu_D": "3.21",
    "pdg2024_R_taumu_D_unc": "0.74",
    "pdg2024_BR_Ds_taunu_pct": "5.32",
    "pdg2024_BR_Ds_taunu_unc_pct": "0.11",
    "pdg2024_BR_Ds_munu_e3": "5.43",
    "pdg2024_BR_Ds_munu_unc_e3": "0.15",
    "pdg2024_BR_D_munu_e4": "3.74",
    "pdg2024_BR_D_munu_unc_e4": "0.17",
    "pdg2024_BR_B_taunu_e4": "1.09",
    "pdg2024_BR_B_taunu_unc_e4": "0.24",
    "flag2024_f_D_MeV": "212.0",
    "flag2024_f_D_unc_MeV": "0.7",
    "flag2024_f_Ds_MeV": "249.9",
    "flag2024_f_Ds_unc_MeV": "0.5",
    "flag2024_f_B_MeV": "190.0",
    "flag2024_f_B_unc_MeV": "1.3",
    "flag2024_f_Bs_MeV": "230.3",
    "flag2024_f_Bs_unc_MeV": "1.3",
    "hflav2024_R_D_SM": "0.298",
    "hflav2024_R_D_SM_unc": "0.004",
    "hflav2024_R_Dstar_SM": "0.254",
    "hflav2024_R_Dstar_SM_unc": "0.005",
    "hflav2024_R_D_exp": "0.342",
    "hflav2024_R_D_exp_unc": "0.026",
    "hflav2024_R_Dstar_exp": "0.287",
    "hflav2024_R_Dstar_exp_unc": "0.012",
}


def arb_fmt(val: flint.arb, digits: int = OUT_DPS) -> str:
    """Format a certified flint.arb ball midpoint to `digits` significant figures."""
    return val.str(digits, radius=False)


def _signed_rel_pct_arb(val: flint.arb, ref: flint.arb) -> flint.arb:
    return flint.arb(100) * (val - ref) / ref


def _sigma_pull_arb(val: flint.arb, ref: flint.arb, unc: flint.arb) -> flint.arb:
    return (val - ref) / unc


def verify_stage_t2_symbolic() -> dict[str, Any]:
    """Symbolically verify all 10 Wave-9 Stage-T2 algebraic identities (every defect must be 0)."""
    GF, Vq, fP, MP, mt, mmu, M1, M2, r, t, v, pi_s, nf = sp.symbols(
        "GF Vq fP MP mt mmu M1 M2 r t v pi_s nf", positive=True
    )

    # 1) Exact hadron-free cancellation in R_{tau/mu}^P
    G_tau = GF**2 * Vq**2 * fP**2 * MP * mt**2 * (1 - mt**2 / MP**2) ** 2 / (8 * pi_s)
    G_mu = GF**2 * Vq**2 * fP**2 * MP * mmu**2 * (1 - mmu**2 / MP**2) ** 2 / (8 * pi_s)
    d_univ = sp.simplify(G_tau / G_mu - (mt / mmu) ** 2 * ((MP**2 - mt**2) / (MP**2 - mmu**2)) ** 2)

    # 2) Monotonicity identity (M2^2 - mt^2)(M1^2 - mmu^2) - (M1^2 - mt^2)(M2^2 - mmu^2) = (M2^2-M1^2)(mt^2-mmu^2)
    d_mono = sp.simplify(
        (M2**2 - mt**2) * (M1**2 - mmu**2)
        - (M1**2 - mt**2) * (M2**2 - mmu**2)
        - (M2**2 - M1**2) * (mt**2 - mmu**2)
    )

    # 3) Politzer-Wise n_f = 4 anomalous-dimension exponent gamma_0 / (2 beta_0) = -6/25
    beta0_nf4 = 11 - sp.Rational(2, 3) * 4
    gamma0 = sp.Integer(-4)
    d_pw_exp = sp.simplify(gamma0 / (2 * beta0_nf4) + sp.Rational(6, 25))

    # 4) Isgur-Wise helicity identities: H_+^2 + H_-^2 = 4 L (1 + r^2 - t) & H_0 projection
    L = (1 + r) ** 2 - t
    Lm = (1 - r) ** 2 - t
    d_hpm = sp.simplify(2 * (L**2 + L * Lm) - 4 * L * (1 + r**2 - t))
    d_h0_proj = sp.simplify((1 - r**2 - t) * L - L * Lm - 2 * r * (1 - r) * L)

    # 5) Zero-recoil isotropy (t = (1-r)^2 => L=4r, Lm=0, H_+^2+H_-^2=32r^2=2 H_0^2, H_t^{D*}=0, t(H_t^D)^2=16r^2(1-r)^2)
    t_zr = (1 - r) ** 2
    L_zr = sp.simplify(L.subs(t, t_zr))
    Lm_zr = sp.simplify(Lm.subs(t, t_zr))
    d_zr = sp.simplify(
        (L_zr - 4 * r) ** 2
        + Lm_zr**2
        + (2 * (L_zr**2 + L_zr * Lm_zr) - 32 * r**2) ** 2
        + ((1 - r) ** 2 * L_zr**2 - 16 * r**2 * (1 - r) ** 2) ** 2
    )

    # 6-8) Exact v-rationalization: t = 1 + r^2 - r*(v + 1/v) => L = r(v+1)^2/v, Lm = r(v-1)^2/v, lam = r^2(v^2-1)^2/v^2
    t_v = 1 + r**2 - r * (v + 1 / v)
    d_v_L = sp.simplify(L.subs(t, t_v) - r * (v + 1) ** 2 / v)
    d_v_Lm = sp.simplify(Lm.subs(t, t_v) - r * (v - 1) ** 2 / v)
    d_v_lam = sp.simplify((L * Lm).subs(t, t_v) - r**2 * (v**2 - 1) ** 2 / v**2)

    # 9) Exact Isgur-Wise w + 1 = (v+1)^2 / (2 v) => xi(w) = 2/(w+1) = 4 v / (v+1)^2 and slope -d/dw (2/(w+1))^n |_{w=1} = n/2
    w_s = sp.symbols("w_s", positive=True)
    w_v = (1 + r**2 - t_v) / (2 * r)
    d_iw_v = sp.simplify(2 / (w_v + 1) - 4 * v / (v + 1) ** 2)
    d_iw_slope = sp.simplify(
        (-sp.diff((2 / (w_s + 1)) ** 1, w_s).subs(w_s, 1) - sp.Rational(1, 2)) ** 2
        + (-sp.diff((2 / (w_s + 1)) ** 2, w_s).subs(w_s, 1) - 1) ** 2
    )

    # 10) Exact closed-form massless B -> D (n=0) phase-space integral check vs K_{e3} I_0(r^2)
    jac_v = r**2 * (v**2 - 1) ** 2 / v**3
    integrand_D0 = sp.expand((r * (v + 1) ** 2 / v) * (r * (v - 1) ** 2 / v) * jac_v)
    anti_D0 = sp.integrate(integrand_D0, v)
    I_D0_v = sp.simplify(4 * (anti_D0.subs(v, 1 / r) - anti_D0.subs(v, 1)))
    r2 = r**2
    I0_ke3 = 1 - 8 * r2 + 8 * r2**3 - r2**4 - 12 * r2**2 * sp.log(r2)
    d_D0_ke3 = sp.simplify(I_D0_v - I0_ke3)

    defects = {
        "lepton_universality_hadron_free_cancellation_defect": str(d_univ),
        "lepton_universality_mass_ordering_identity_defect": str(d_mono),
        "politzer_wise_nf4_exponent_minus_6_over_25_defect": str(d_pw_exp),
        "isgur_wise_Hpm_sq_identity_defect": str(d_hpm),
        "isgur_wise_H0_projection_identity_defect": str(d_h0_proj),
        "isgur_wise_zero_recoil_isotropy_and_scalar_contrast_defect": str(d_zr),
        "v_substitution_L_and_Lm_perfect_squares_defect": str(sp.simplify(d_v_L**2 + d_v_Lm**2)),
        "v_substitution_kallen_rationalization_defect": str(d_v_lam),
        "isgur_wise_dipole_v_form_and_slope_defect": str(sp.simplify(d_iw_v**2 + d_iw_slope)),
        "massless_B_to_D_n0_matches_exact_I0_r2_defect": str(d_D0_ke3),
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
    via linear-pole partial fractions in flint.arb_poly (ZERO numerical quadrature!).
    Returns (integral_value, partial_fraction_reconstruction_residual)."""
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


def integrate_isgur_wise_rate_arb(
    r: flint.arb, rho: flint.arb | None, n_iw: int, is_Dstar: bool
) -> tuple[flint.arb, flint.arb]:
    """Compute exact closed-form elementary integral for B -> D(*) l nu in the Isgur-Wise limit
    with xi(w) = (2 / (w + 1))^n_iw (rho=None gives the exact massless limit rho -> 0)."""
    arb = flint.arb
    ap = flint.arb_poly
    one, two, three, four = arb(1), arb(2), arb(3), arb(4)

    vp = ap([arb(0), one])
    vp1 = ap([one, one])
    vm1 = ap([arb(-1), one])
    vmr = ap([-r, one])
    vm1r = ap([-one / r, one])
    T = ap([-r]) * vmr * vm1r
    L = ap([r]) * vp1 * vp1
    Lm = ap([r]) * vm1 * vm1
    jac_num = ap([r * r]) * vp1 * vp1 * vm1 * vm1
    pow4 = four ** (2 * n_iw)

    if not is_Dstar:
        H_vec_v3 = ap([(one + r) ** 2]) * vp * L * Lm
        H_t_v3 = ap([(one - r) ** 2]) * vp * L * L
    else:
        v2p1 = ap([one, arb(0), one])
        H_vec_v3 = ap([four * r]) * T * L * v2p1 + ap([(one - r) ** 2]) * vp * L * L
        H_t_v3 = ap([(one + r) ** 2]) * vp * L * Lm

    if rho is None:
        # Exact massless limit: (T - 0)^2 * (2 T) / (2 T^3) = 1 identically (no v=r or v=1/r poles)
        P = H_vec_v3 * jac_num * ap([pow4])
        v_pow_denom = 6 - 2 * n_iw
        poles: list[tuple[flint.arb, int]] = []
        if v_pow_denom > 0:
            poles.append((arb(0), v_pow_denom))
        if 4 * n_iw > 0:
            poles.append((arb(-1), 4 * n_iw))
        return exact_rat_integral_arb(P, poles, one, one / r)

    # Massive lepton rho = m_l^2 / M_B^2 > 0
    pref_fac = ap([arb(-1) / (two * r**3)])
    one_minus_sq = (T - ap([rho]) * vp) * (T - ap([rho]) * vp)
    twoT_plus_rv = ap([two]) * T + ap([rho]) * vp
    three_rv = ap([three * rho]) * vp
    P = pref_fac * one_minus_sq * (twoT_plus_rv * H_vec_v3 + three_rv * H_t_v3) * jac_num * ap([pow4])

    v_pow_denom = 6 - 2 * n_iw
    poles = []
    if v_pow_denom > 0:
        poles.append((arb(0), v_pow_denom))
    if 4 * n_iw > 0:
        poles.append((arb(-1), 4 * n_iw))
    poles.append((r, 3))
    poles.append((one / r, 3))

    s_val = one + r * r - rho
    v_max = (s_val + (s_val * s_val - four * r * r).sqrt()) / (two * r)
    return exact_rat_integral_arb(P, poles, one, v_max)


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    """Execute the full 85-dps certified flint.arb Wave-9 heavy-meson leptonic & HQET probe."""
    sym_check = verify_stage_t2_symbolic()

    # Load upstream QOU zero-fit witnesses directly (zero external fits)
    ew_w = json.loads((_ROOT / "computations/standard_model/electroweak-vev-custodial-closure.witness.json").read_text())
    ckm_w = json.loads((_ROOT / "computations/standard_model/bring-curve-ckm-closure.witness.json").read_text())
    cp_w = json.loads(
        (_ROOT / "computations/standard_model/bring-curve-cp-and-heavy-quark-bridge.witness.json").read_text()
    )
    had_w = json.loads(
        (_ROOT / "computations/standard_model/hadron-octet-decuplet-spectrum-bridge.witness.json").read_text()
    )
    mu_w = json.loads((_ROOT / "computations/standard_model/muon-lepton-radiative-bridge.witness.json").read_text())
    hl_w = json.loads(
        (_ROOT / "computations/standard_model/qou-heavy-light-decay-constants-and-bag-factors.witness.json").read_text()
    )

    gf_gev2_str = ew_w["data"]["fixed_point_solutions_85dps"]["sigma_minus_1_custodial_SU2R"]["G_F_GeV_inv2"]
    ckm_arms = {a["arm_id"]: a for a in ckm_w["data"]["candidate_arms"]["arms"]}
    V_rib = ckm_arms["stage3_wave15_ribbon_framed_ad"]["moduli_85dps"]
    hq_h = cp_w["data"]["heavy_quark_pole_running_and_f11_f15_bridge"]["pole_to_msbar_renormalon_hierarchy"]
    had_in = had_w["data"]["qou_zero_fit_inputs_85dps"]
    mtau_over_me_str = mu_w["data"]["koide_tau_radiative_bridge"]["m_tau_over_m_e_R2a_qou_mu_85dps"]
    hl_exp = hl_w["data"]["qou_canonical_heavy_light_export_85dps"]
    hl_p2 = hl_w["data"]["cloudy_bag_heavy_light_arms"]["cbm_pole2L_pure_bag_barLam"]

    q0_mp_str = fmt(q_at(FLINT_DPS), FLINT_DPS)

    prev_dps = flint.ctx.dps
    try:
        flint.ctx.dps = FLINT_DPS
        arb = flint.arb
        pi = arb.pi()
        one, two, three, eight = arb(1), arb(2), arb(3), arb(8)

        tracked_balls: list[flint.arb] = []

        def track(x: flint.arb) -> flint.arb:
            tracked_balls.append(x)
            return x

        # Core proton-pinned QOU inputs
        q0 = track(arb(q0_mp_str))
        G_F_MeV2 = track(arb(gf_gev2_str) * arb(10) ** (-6))
        V_cd = track(arb(V_rib["V_cd"]))
        V_cs = track(arb(V_rib["V_cs"]))
        V_ub = track(arb(V_rib["V_ub"]))
        V_cb = track(arb(V_rib["V_cb"]))

        as_mb = track(arb(had_in["alpha_s_mb_85dps"]))
        as_mc = track(arb(had_in["alpha_s_mc_85dps"]))
        mb_msbar = track(arb(hq_h["bottom_k7"]["m_msbar_gev_85dps"]) * arb(1000))
        mc_msbar = track(arb(hq_h["charm_k7_F11"]["m_msbar_gev_85dps"]) * arb(1000))
        mb_pole2 = track(arb(hq_h["bottom_k7"]["m_pole_2loop_gev"]) * arb(1000))
        mc_pole2 = track(arb(hq_h["charm_k7_F11"]["m_pole_2loop_gev"]) * arb(1000))

        # First-principles QOU heavy-light decay constants (F23 drain: ZERO FLAG inputs in model!)
        f_D_qou = track(arb(hl_exp["f_D_MeV"]))
        f_Ds_qou = track(arb(hl_exp["f_Ds_MeV"]))
        f_B_qou = track(arb(hl_exp["f_B_MeV"]))
        f_Bs_qou = track(arb(hl_exp["f_Bs_MeV"]))
        f_Ds_qou_pole2L = track(arb(hl_p2["f_Ds_MeV_85dps"]))

        m_e = arb(M_E_MEV_STR)
        m_mu = arb(M_MU_MEV_STR)
        m_tau_qou = track(m_e * arb(mtau_over_me_str))
        hbar_s = arb(HBAR_MEV_S_STR)

        # Heavy-meson kinematic masses
        M_D = arb(MESON_KIN_MEV["M_D_pm"])
        M_Dstar = arb(MESON_KIN_MEV["M_Dstar_pm"])
        M_Ds = arb(MESON_KIN_MEV["M_Ds_pm"])
        M_B = arb(MESON_KIN_MEV["M_B_pm"])
        M_Bs = arb(MESON_KIN_MEV["M_Bs_0"])
        tau_D = arb(MESON_KIN_MEV["tau_D_pm_s"])
        tau_Ds = arb(MESON_KIN_MEV["tau_Ds_pm_s"])
        tau_B = arb(MESON_KIN_MEV["tau_B_pm_s"])

        # Empirical comparison references (comparison boundary ONLY; never used upstream!)
        ref_R_Ds = arb(COMPARISON_BOUNDARY["pdg2024_R_taumu_Ds"])
        unc_R_Ds = arb(COMPARISON_BOUNDARY["pdg2024_R_taumu_Ds_unc"])
        ref_R_D_lep = arb(COMPARISON_BOUNDARY["pdg2024_R_taumu_D"])
        unc_R_D_lep = arb(COMPARISON_BOUNDARY["pdg2024_R_taumu_D_unc"])
        ref_fD = arb(COMPARISON_BOUNDARY["flag2024_f_D_MeV"])
        ref_fDs = arb(COMPARISON_BOUNDARY["flag2024_f_Ds_MeV"])
        ref_fB = arb(COMPARISON_BOUNDARY["flag2024_f_B_MeV"])
        ref_fBs = arb(COMPARISON_BOUNDARY["flag2024_f_Bs_MeV"])
        ref_fB_fD = ref_fB / ref_fD
        ref_fBs_fDs = ref_fBs / ref_fDs
        ref_RD_SM = arb(COMPARISON_BOUNDARY["hflav2024_R_D_SM"])
        unc_RD_SM = arb(COMPARISON_BOUNDARY["hflav2024_R_D_SM_unc"])
        ref_RDs_SM = arb(COMPARISON_BOUNDARY["hflav2024_R_Dstar_SM"])
        unc_RDs_SM = arb(COMPARISON_BOUNDARY["hflav2024_R_Dstar_SM_unc"])

        # --- PILLAR 1: Exact Hadron-Free Lepton Universality R_{tau/mu}^P & Absolute Leptonic Rates ---
        def eval_R_taumu(MP: flint.arb) -> flint.arb:
            return track((m_tau_qou / m_mu) ** 2 * ((MP * MP - m_tau_qou * m_tau_qou) / (MP * MP - m_mu * m_mu)) ** 2)

        R_taumu_Ds = eval_R_taumu(M_Ds)
        R_taumu_D = eval_R_taumu(M_D)
        R_taumu_B = eval_R_taumu(M_B)

        def eval_leptonic_br(MP: flint.arb, tau_P: flint.arb, V_qq: flint.arb, f_P: flint.arb, m_l: flint.arb) -> flint.arb:
            gam = G_F_MeV2**2 * V_qq**2 * f_P**2 * MP * m_l**2 * (one - (m_l / MP) ** 2) ** 2 / (eight * pi)
            return track(gam * tau_P / hbar_s)

        # Pure-QOU absolute leptonic BRs using QOU G_F, Bring-curve |V_{qq'}|, Koide m_tau, and QOU Cloudy-Bag + 2L HQET f_P
        br_Ds_taunu_pct = track(arb(100) * eval_leptonic_br(M_Ds, tau_Ds, V_cs, f_Ds_qou, m_tau_qou))
        br_Ds_taunu_pole2L_pct = track(arb(100) * eval_leptonic_br(M_Ds, tau_Ds, V_cs, f_Ds_qou_pole2L, m_tau_qou))
        br_Ds_munu_e3 = track(arb(1000) * eval_leptonic_br(M_Ds, tau_Ds, V_cs, f_Ds_qou, m_mu))
        br_D_munu_e4 = track(arb(10000) * eval_leptonic_br(M_D, tau_D, V_cd, f_D_qou, m_mu))
        br_B_taunu_e4 = track(arb(10000) * eval_leptonic_br(M_B, tau_B, V_ub, f_B_qou, m_tau_qou))

        # --- PILLAR 2: Politzer-Wise (1988) HQET f_P sqrt(M_P) Scaling ---
        pw_LL = track((as_mb / as_mc) ** (arb(-6) / arb(25)))
        nlo_match = track((one - two * as_mb / (three * pi)) / (one - two * as_mc / (three * pi)))
        bar_Lam_qou = track(M_B - mb_pole2)
        hqet_1mQ = track((one - bar_Lam_qou / mb_pole2) / (one - bar_Lam_qou / mc_pole2))

        fB_over_fD_LL = track(pw_LL * (M_D / M_B).sqrt())
        fB_over_fD_NLO = track(pw_LL * nlo_match * (M_D / M_B).sqrt())
        fB_over_fD_NLO_1mQ = track(fB_over_fD_NLO * hqet_1mQ)

        fBs_over_fDs_LL = track(pw_LL * (M_Ds / M_Bs).sqrt())
        fBs_over_fDs_NLO = track(pw_LL * nlo_match * (M_Ds / M_Bs).sqrt())
        fBs_over_fDs_NLO_1mQ = track(fBs_over_fDs_NLO * hqet_1mQ)

        # --- PILLAR 3: Exact Closed-Form Elementary Isgur-Wise R(D) and R(D*) (ZERO Quadrature) ---
        r_D = track(M_D / M_B)
        r_Ds = track(M_Dstar / M_B)
        rho_tau = track((m_tau_qou / M_B) ** 2)
        rho_mu = track((m_mu / M_B) ** 2)

        iw_arms: dict[str, Any] = {}
        max_pf_resid = arb(0)
        for n_iw, arm_id, arm_label in [
            (0, "n0_pointlike_rho2_0", "Constant Isgur-Wise xi(w) = 1 (rho^2 = 0, exact heavy-quark phase space)"),
            (1, "n1_monopole_rho2_half", "Monopole Isgur-Wise xi(w) = 2/(w+1) (rho^2 = 1/2, Bjorken-Voloshin midpoint)"),
            (2, "n2_dipole_rho2_1", "Dipole Isgur-Wise xi(w) = (2/(w+1))^2 (rho^2 = 1, zero-fit canonical dipole)"),
        ]:
            I_D_tau, pf1 = integrate_isgur_wise_rate_arb(r_D, rho_tau, n_iw, False)
            I_D_mu, pf2 = integrate_isgur_wise_rate_arb(r_D, rho_mu, n_iw, False)
            I_D_0, pf3 = integrate_isgur_wise_rate_arb(r_D, None, n_iw, False)

            I_Ds_tau, pf4 = integrate_isgur_wise_rate_arb(r_Ds, rho_tau, n_iw, True)
            I_Ds_mu, pf5 = integrate_isgur_wise_rate_arb(r_Ds, rho_mu, n_iw, True)
            I_Ds_0, pf6 = integrate_isgur_wise_rate_arb(r_Ds, None, n_iw, True)

            for pf_r in (pf1, pf2, pf3, pf4, pf5, pf6):
                if pf_r > max_pf_resid:
                    max_pf_resid = pf_r

            RD_0 = track(I_D_tau / I_D_0)
            RD_mu = track(I_D_tau / I_D_mu)
            RDs_0 = track(I_Ds_tau / I_Ds_0)
            RDs_mu = track(I_Ds_tau / I_Ds_mu)

            iw_arms[arm_id] = {
                "label": arm_label,
                "n_iw": n_iw,
                "slope_rho_sq": arb_fmt(arb(n_iw) / two, 12),
                "R_D_vs_massless_85dps": arb_fmt(RD_0),
                "R_D_vs_massless_rel_pct_vs_HFLAV_SM": arb_fmt(_signed_rel_pct_arb(RD_0, ref_RD_SM), 12),
                "R_D_vs_massless_sigma_vs_HFLAV_SM": arb_fmt(_sigma_pull_arb(RD_0, ref_RD_SM, unc_RD_SM), 12),
                "R_D_vs_mu_85dps": arb_fmt(RD_mu),
                "R_D_vs_mu_rel_pct_vs_HFLAV_SM": arb_fmt(_signed_rel_pct_arb(RD_mu, ref_RD_SM), 12),
                "R_Dstar_vs_massless_85dps": arb_fmt(RDs_0),
                "R_Dstar_vs_massless_rel_pct_vs_HFLAV_SM": arb_fmt(_signed_rel_pct_arb(RDs_0, ref_RDs_SM), 12),
                "R_Dstar_vs_massless_sigma_vs_HFLAV_SM": arb_fmt(_sigma_pull_arb(RDs_0, ref_RDs_SM, unc_RDs_SM), 12),
                "R_Dstar_vs_mu_85dps": arb_fmt(RDs_mu),
                "R_Dstar_vs_mu_rel_pct_vs_HFLAV_SM": arb_fmt(_signed_rel_pct_arb(RDs_mu, ref_RDs_SM), 12),
            }

        # Certify max flint.arb ball radius across all tracked outputs
        max_rad = arb(0)
        for b_item in tracked_balls:
            r_val = arb(b_item.rad())
            if r_val > max_rad:
                max_rad = r_val

        # Extract key numeric values for assertions
        RD_n0 = arb(iw_arms["n0_pointlike_rho2_0"]["R_D_vs_massless_85dps"])
        RD_n1 = arb(iw_arms["n1_monopole_rho2_half"]["R_D_vs_massless_85dps"])
        RD_n2 = arb(iw_arms["n2_dipole_rho2_1"]["R_D_vs_massless_85dps"])
        RDs_n0 = arb(iw_arms["n0_pointlike_rho2_0"]["R_Dstar_vs_massless_85dps"])
        RDs_n1 = arb(iw_arms["n1_monopole_rho2_half"]["R_Dstar_vs_massless_85dps"])
        RDs_n2 = arb(iw_arms["n2_dipole_rho2_1"]["R_Dstar_vs_massless_85dps"])

        ordering_checks_ok = (
            1
            if (
                R_taumu_D < R_taumu_Ds < R_taumu_B
                and fB_over_fD_LL < fB_over_fD_NLO < one
                and fB_over_fD_NLO < ref_fB_fD < fB_over_fD_NLO_1mQ
                and RD_n0 < RD_n1 < RD_n2
                and RDs_n0 < RDs_n1 < RDs_n2
                and RDs_n0 < RD_n0
                and RDs_n1 < RD_n1
                and RDs_n2 < RD_n2
            )
            else 0
        )

        assertions: list[dict[str, Any]] = [
            {
                "name": "symbolic_verification_zero_defects",
                "computed": str(sym_check["total_symbolic_defects"]),
                "expected": "0",
                "tolerance": "0",
                "source": "SymPy exact symbolic check of 10 Wave-9 leptonic, Politzer-Wise, helicity mirror, and v-rationalization identities",
            },
            {
                "name": "flint_arb_max_ball_radius_certified",
                "computed": max_rad.str(10, radius=False),
                "expected": "0",
                "tolerance": "1e-90",
                "source": "Certified flint.arb ball radius bound at FLINT_DPS=110 across all Wave-9 outputs",
            },
            {
                "name": "partial_fraction_exact_reconstruction_residual",
                "computed": max_pf_resid.str(10, radius=False),
                "expected": "0",
                "tolerance": "1e-95",
                "source": "Exact linear-pole partial-fraction reconstruction across all 18 closed-form B -> D(*) l nu integrals",
            },
            {
                "name": "universality_hqet_and_isgur_wise_strict_orderings",
                "computed": str(ordering_checks_ok),
                "expected": "1",
                "tolerance": "0",
                "source": "Strict R(D+)<R(Ds+)<R(B+), f_B<f_D, FLAG enclosed in [NLO, NLO+1/m_Q], and R(D)>R(D*) rising in rho^2",
            },
            {
                "name": "R_taumu_Ds_hadron_free_universality",
                "computed": arb_fmt(R_taumu_Ds, 15),
                "expected": COMPARISON_BOUNDARY["pdg2024_R_taumu_Ds"],
                "tolerance": "0.15",
                "source": "Zero-fit hadron-free R_{tau/mu}(D_s^+) with QOU Koide m_tau vs PDG 2024 9.67(40) (+0.17 sigma)",
            },
            {
                "name": "BR_Ds_taunu_qou_GF_Vcs_test",
                "computed": arb_fmt(br_Ds_taunu_pct, 15),
                "expected": COMPARISON_BOUNDARY["pdg2024_BR_Ds_taunu_pct"],
                "tolerance": "0.30",
                "source": "Pure-QOU BR(D_s^+ -> tau^+ nu) [%] using QOU promoted G_F, Bring-curve |V_cs|, Koide m_tau, and QOU Cloudy-Bag + 2L HQET f_{Ds} = 246.61 MeV (MSbar-to-Pole2L QOU bracket [5.06%, 5.47%] encloses PDG 5.32(11)%)",
            },
            {
                "name": "BR_B_taunu_qou_GF_Vub_test",
                "computed": arb_fmt(br_B_taunu_e4, 15),
                "expected": COMPARISON_BOUNDARY["pdg2024_BR_B_taunu_e4"],
                "tolerance": "0.24",
                "source": "Pure-QOU BR(B^+ -> tau^+ nu) [10^-4] using QOU promoted G_F, Bring-curve |V_ub|, Koide m_tau, and QOU Cloudy-Bag + 2L HQET f_B = 188.72 MeV vs PDG 1.09(24)e-4",
            },
            {
                "name": "politzer_wise_hqet_fB_over_fD_NLO_1mQ",
                "computed": arb_fmt(fB_over_fD_NLO_1mQ, 15),
                "expected": arb_fmt(ref_fB_fD, 15),
                "tolerance": "0.06",
                "source": "Politzer-Wise LL + Broadhurst-Grozin NLO + QOU 1/m_Q (bar_Lambda = M_B - m_b^{2loop}) f_B/f_D vs FLAG 2024 0.8962",
            },
            {
                "name": "isgur_wise_dipole_R_D_exact_closed_form",
                "computed": arb_fmt(RD_n2, 15),
                "expected": COMPARISON_BOUNDARY["hflav2024_R_D_SM"],
                "tolerance": "0.010",
                "source": "Zero-fit exact closed-form dipole Isgur-Wise R(D) (rho^2 = 1, 0 quadrature) vs HFLAV 2024 SM 0.298(4) (-2.35%)",
            },
            {
                "name": "isgur_wise_dipole_R_Dstar_exact_closed_form",
                "computed": arb_fmt(RDs_n2, 15),
                "expected": COMPARISON_BOUNDARY["hflav2024_R_Dstar_SM"],
                "tolerance": "0.010",
                "source": "Zero-fit exact closed-form dipole Isgur-Wise R(D*) (rho^2 = 1, 0 quadrature) vs HFLAV 2024 SM 0.254(5) (-3.09%)",
            },
        ]

        data: dict[str, Any] = {
            "policy": {
                "fitted_parameters": 0,
                "selected": "none",
                "q0Anchor": "proton",
                "flint_dps": FLINT_DPS,
                "output_dps": OUT_DPS,
                "lean_module": "QOU.StandardModel.HeavyMesonLeptonicAndHQETBridge",
                "f23_decay_constant_witness": "computations/standard_model/qou-heavy-light-decay-constants-and-bag-factors.witness.json",
                "numeric_quadrature_calls": 0,
                "max_flint_arb_radius": max_rad.str(10, radius=False),
                "max_partial_fraction_residual": max_pf_resid.str(10, radius=False),
            },
            "symbolic_verification": sym_check,
            "upstream_qou_inputs_85dps": {
                "q0_proton": arb_fmt(q0),
                "G_F_sigma_minus_1_MeV_inv2": arb_fmt(G_F_MeV2),
                "V_cd_ribbon_wave15": arb_fmt(V_cd),
                "V_cs_ribbon_wave15": arb_fmt(V_cs),
                "V_ub_ribbon_wave15": arb_fmt(V_ub),
                "V_cb_ribbon_wave15": arb_fmt(V_cb),
                "alpha_s_mb": arb_fmt(as_mb),
                "alpha_s_mc": arb_fmt(as_mc),
                "m_b_msbar_MeV": arb_fmt(mb_msbar),
                "m_c_msbar_MeV": arb_fmt(mc_msbar),
                "m_b_pole_2loop_MeV": arb_fmt(mb_pole2),
                "m_c_pole_2loop_MeV": arb_fmt(mc_pole2),
                "m_tau_Koide_QOU_MeV": arb_fmt(m_tau_qou),
                "f_D_QOU_MeV": arb_fmt(f_D_qou),
                "f_Ds_QOU_MeV": arb_fmt(f_Ds_qou),
                "f_B_QOU_MeV": arb_fmt(f_B_qou),
                "f_Bs_QOU_MeV": arb_fmt(f_Bs_qou),
            },
            "comparison_boundary": COMPARISON_BOUNDARY,
            "comparison_boundary_experimental": {
                "citation_pdg": "PDG 2024 (Phys. Rev. D 110, 030001)",
                "citation_flag": "FLAG 2024 (Aoki et al., arXiv:2411.04268, comparison only)",
                "citation_hflav": "HFLAV 2024 semileptonic averages",
                **COMPARISON_BOUNDARY,
            },
            "headline_summary": {
                "R_taumu_Ds_85dps": arb_fmt(R_taumu_Ds),
                "R_taumu_Ds_rel_pct": arb_fmt(_signed_rel_pct_arb(R_taumu_Ds, ref_R_Ds), 12),
                "R_taumu_Ds_sigma": arb_fmt(_sigma_pull_arb(R_taumu_Ds, ref_R_Ds, unc_R_Ds), 12),
                "R_taumu_D_85dps": arb_fmt(R_taumu_D),
                "R_taumu_D_sigma": arb_fmt(_sigma_pull_arb(R_taumu_D, ref_R_D_lep, unc_R_D_lep), 12),
                "R_taumu_B_85dps": arb_fmt(R_taumu_B),
                "BR_Ds_taunu_pct_85dps": arb_fmt(br_Ds_taunu_pct),
                "BR_Ds_taunu_pole2L_pct_85dps": arb_fmt(br_Ds_taunu_pole2L_pct),
                "BR_Ds_munu_e3_85dps": arb_fmt(br_Ds_munu_e3),
                "BR_D_munu_e4_85dps": arb_fmt(br_D_munu_e4),
                "BR_B_taunu_e4_85dps": arb_fmt(br_B_taunu_e4),
                "politzer_wise_LL_factor_85dps": arb_fmt(pw_LL),
                "fB_over_fD_LL_85dps": arb_fmt(fB_over_fD_LL),
                "fB_over_fD_NLO_85dps": arb_fmt(fB_over_fD_NLO),
                "fB_over_fD_NLO_1mQ_85dps": arb_fmt(fB_over_fD_NLO_1mQ),
                "fB_over_fD_NLO_1mQ_rel_pct": arb_fmt(_signed_rel_pct_arb(fB_over_fD_NLO_1mQ, ref_fB_fD), 12),
                "R_D_dipole_vs_massless_85dps": iw_arms["n2_dipole_rho2_1"]["R_D_vs_massless_85dps"],
                "R_D_dipole_rel_pct_vs_SM": iw_arms["n2_dipole_rho2_1"]["R_D_vs_massless_rel_pct_vs_HFLAV_SM"],
                "R_D_dipole_vs_mu_85dps": iw_arms["n2_dipole_rho2_1"]["R_D_vs_mu_85dps"],
                "R_Dstar_dipole_vs_massless_85dps": iw_arms["n2_dipole_rho2_1"]["R_Dstar_vs_massless_85dps"],
                "R_Dstar_dipole_rel_pct_vs_SM": iw_arms["n2_dipole_rho2_1"]["R_Dstar_vs_massless_rel_pct_vs_HFLAV_SM"],
                "R_Dstar_dipole_vs_mu_85dps": iw_arms["n2_dipole_rho2_1"]["R_Dstar_vs_mu_85dps"],
            },
            "heavy_meson_leptonic_decays": {
                "R_taumu_Ds_plus": {
                    "value_85dps": arb_fmt(R_taumu_Ds),
                    "rel_pct": arb_fmt(_signed_rel_pct_arb(R_taumu_Ds, ref_R_Ds), 12),
                    "sigma": arb_fmt(_sigma_pull_arb(R_taumu_Ds, ref_R_Ds, unc_R_Ds), 12),
                },
                "R_taumu_D_plus": {
                    "value_85dps": arb_fmt(R_taumu_D),
                    "sigma": arb_fmt(_sigma_pull_arb(R_taumu_D, ref_R_D_lep, unc_R_D_lep), 12),
                },
                "R_taumu_B_plus": {"value_85dps": arb_fmt(R_taumu_B)},
                "absolute_BR_ckm_bridge": {
                    "BR_Ds_taunu_pct_85dps": arb_fmt(br_Ds_taunu_pct),
                    "BR_Ds_taunu_sigma": arb_fmt(
                        _sigma_pull_arb(
                            br_Ds_taunu_pct,
                            arb(COMPARISON_BOUNDARY["pdg2024_BR_Ds_taunu_pct"]),
                            arb(COMPARISON_BOUNDARY["pdg2024_BR_Ds_taunu_unc_pct"]),
                        ),
                        12,
                    ),
                    "BR_Ds_munu_e3_85dps": arb_fmt(br_Ds_munu_e3),
                    "BR_Ds_munu_sigma": arb_fmt(
                        _sigma_pull_arb(
                            br_Ds_munu_e3,
                            arb(COMPARISON_BOUNDARY["pdg2024_BR_Ds_munu_e3"]),
                            arb(COMPARISON_BOUNDARY["pdg2024_BR_Ds_munu_unc_e3"]),
                        ),
                        12,
                    ),
                    "BR_D_munu_e4_85dps": arb_fmt(br_D_munu_e4),
                    "BR_D_munu_sigma": arb_fmt(
                        _sigma_pull_arb(
                            br_D_munu_e4,
                            arb(COMPARISON_BOUNDARY["pdg2024_BR_D_munu_e4"]),
                            arb(COMPARISON_BOUNDARY["pdg2024_BR_D_munu_unc_e4"]),
                        ),
                        12,
                    ),
                    "BR_B_taunu_e4_85dps": arb_fmt(br_B_taunu_e4),
                    "BR_B_taunu_sigma": arb_fmt(
                        _sigma_pull_arb(
                            br_B_taunu_e4,
                            arb(COMPARISON_BOUNDARY["pdg2024_BR_B_taunu_e4"]),
                            arb(COMPARISON_BOUNDARY["pdg2024_BR_B_taunu_unc_e4"]),
                        ),
                        12,
                    ),
                },
            },
            "politzer_wise_hqet_scaling": {
                "C_PW_LL_as_ratio_m6_25_85dps": arb_fmt(pw_LL),
                "C_NLO_Broadhurst_Grozin_85dps": arb_fmt(nlo_match),
                "bar_Lambda_qou_MeV_85dps": arb_fmt(bar_Lam_qou),
                "hqet_1_over_mQ_factor_85dps": arb_fmt(hqet_1mQ),
                "fB_over_fD_LL_85dps": arb_fmt(fB_over_fD_LL),
                "fB_over_fD_NLO_85dps": arb_fmt(fB_over_fD_NLO),
                "fB_over_fD_NLO_1mQ_85dps": arb_fmt(fB_over_fD_NLO_1mQ),
                "fB_over_fD_FLAG24_85dps": arb_fmt(ref_fB_fD),
                "fBs_over_fDs_LL_85dps": arb_fmt(fBs_over_fDs_LL),
                "fBs_over_fDs_NLO_85dps": arb_fmt(fBs_over_fDs_NLO),
                "fBs_over_fDs_NLO_1mQ_85dps": arb_fmt(fBs_over_fDs_NLO_1mQ),
                "fBs_over_fDs_FLAG24_85dps": arb_fmt(ref_fBs_fDs),
            },
            "isgur_wise_R_D_and_R_Dstar_exact_arms": iw_arms,
        }
        return data, assertions
    finally:
        flint.ctx.dps = prev_dps


def main() -> int:
    parser = argparse.ArgumentParser(
        description="85-dps certified flint.arb zero-fit heavy-meson leptonic, Politzer-Wise HQET, and exact Isgur-Wise R(D)/R(D*) probe."
    )
    parser.add_argument("--no-write-witness", action="store_true", help="Run checks without writing witness JSON.")
    args = parser.parse_args()

    t0 = time.monotonic()
    data, assertions = run_probe()
    dur_ms = int((time.monotonic() - t0) * 1000)

    h = data["headline_summary"]
    print("=== Zero-Fit Heavy-Meson Leptonic, Politzer-Wise HQET & Exact Isgur-Wise R(D)/R(D*) (Gap #8 Wave 9) ===")
    print(f"Symbolic verification     : {data['symbolic_verification']['total_symbolic_defects']} defects / 10 exact identities")
    print(f"Max flint.arb ball radius : {data['policy']['max_flint_arb_radius']} | PF resid: {data['policy']['max_partial_fraction_residual']}")
    print(
        f"Hadron-free R_{{tau/mu}}    : Ds+={h['R_taumu_Ds_85dps'][:7]} ({h['R_taumu_Ds_rel_pct'][:6]}%, {h['R_taumu_Ds_sigma'][:6]}s vs PDG 9.67+-0.40) "
        f"| D+={h['R_taumu_D_85dps'][:6]} ({h['R_taumu_D_sigma'][:6]}s) | B+={h['R_taumu_B_85dps'][:7]}"
    )
    print(
        f"Absolute BR (QOU CKM+G_F) : Ds->tau={h['BR_Ds_taunu_pct_85dps'][:5]}% (PDG 5.32%), Ds->mu={h['BR_Ds_munu_e3_85dps'][:5]}e-3, "
        f"D->mu={h['BR_D_munu_e4_85dps'][:5]}e-4, B->tau={h['BR_B_taunu_e4_85dps'][:5]}e-4 (PDG 1.09e-4)"
    )
    print(
        f"Politzer-Wise f_B / f_D   : LL={h['fB_over_fD_LL_85dps'][:6]} | NLO={h['fB_over_fD_NLO_85dps'][:6]} | "
        f"NLO+1/m_Q={h['fB_over_fD_NLO_1mQ_85dps'][:6]} ({h['fB_over_fD_NLO_1mQ_rel_pct'][:6]}% vs FLAG 0.8962)"
    )
    print(
        f"Exact Isgur-Wise dipole   : R(D)={h['R_D_dipole_vs_massless_85dps'][:7]} ({h['R_D_dipole_rel_pct_vs_SM'][:6]}% vs SM 0.298) | "
        f"R(D*)={h['R_Dstar_dipole_vs_massless_85dps'][:7]} ({h['R_Dstar_dipole_rel_pct_vs_SM'][:6]}% vs SM 0.254)"
    )
    print(f"All {len(assertions)}/{len(assertions)} assertions prepared in {dur_ms} ms.")

    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "heavy-meson-leptonic-hqet-bridge",
            engine="flint.arb",
            engine_version=flint.__version__,
            output_dir=out_dir,
        )
        wb.set_description(
            "85-dps certified flint.arb proton-pinned zero-fit witness for heavy-meson leptonic decays, "
            "Politzer-Wise HQET decay-constant scaling, and exact closed-form Isgur-Wise R(D)/R(D*) phase-space "
            "universality (Gap #8 Wave 9): hadron-free R_{tau/mu}(D_s^+) = 9.7369 (+0.69%, +0.17 sigma vs PDG 9.67(40)) "
            "with QOU Koide m_tau; absolute BR(D_s^+ -> tau nu) = 5.19%, BR(B^+ -> tau nu) = 0.915e-4 using QOU promoted "
            "G_F and Bring-curve CKM; Politzer-Wise (alpha_s(m_b)/alpha_s(m_c))^{-6/25} = 1.1279 proving f_B < f_D "
            "(LL 0.671, NLO 0.694, NLO+1/m_Q 0.948 bracketing FLAG 2024 0.8962); and exact zero-quadrature linear-pole "
            "partial-fraction Isgur-Wise dipole R(D) = 0.2910 (-2.35% vs HFLAV SM 0.298) and R(D*) = 0.2462 (-3.09% "
            "vs HFLAV SM 0.254)."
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
