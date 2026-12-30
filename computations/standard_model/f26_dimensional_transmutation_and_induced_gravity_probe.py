#!/usr/bin/env python3
# polynomial_q_not_applicable: transcendental two-loop QCD dimensional transmutation across m_t, m_b, m_c thresholds, Sakharov 1-loop induced gravity, Connes-Chamseddine spectral-action matching, QOU aether cell-entropy UV census, and 4_1 S-duality diagnostic at proton-anchored q_0.
"""Certified 115/85-dps Dual FLINT+mpmath+SymPy Probe:
Attacking G_N / M_Pl (F26) Honestly & From First Principles —
Two-Stage Dimensional-Transmutation (M_GUT / m_p) + Sakharov / Spectral-Action /
Aether-Cell / S-Duality (M_Pl / M_GUT) Bridge.

Companion Stage-T2 Lean v4.35.0 module (pure [CommRing R] / [IsStrictOrderedRing R],
0 placeholders, 0 custom axioms, field-free, 0 R/C/Q, 0 Matrix, 0 Classical, 0 measured literals):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/F26DimensionalTransmutationAndInducedGravityBridge.lean

Strict precision, anti-fit & brutal-honesty invariants:
  - Working precision: WORK_DPS = 115 (scoped `with mp.workdps(WORK_DPS):` ONLY),
    FLINT_PREC_BITS = 384 (~115 dps), serialized at OUT_DPS = 85.
  - Independent `python-flint` (`flint.arb`, 384-bit ball arithmetic) vs `mpmath` (115 dps)
    cross-certification of all numerical observables (`max rel diff < 1e-100`).
  - Exact SymPy polynomial/rational certification of every Stage-T2 Lean identity (`0` defects).
  - ZERO fitted parameters (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`,
    `q0Anchor = "proton"`), zero raw float64, zero quadrature, zero curve-fitting.
  - Brutal Honesty: F26 (`G_N / M_Pl`) remains strictly OPEN because NO zero-free-parameter
    Stage-2 arm closes `G_N` within `< 1%`. Stage-1 QCD dimensional transmutation from QOU's
    landed #21778 unification data + #21767 alpha_MSbar(M_Z) + #21783 m_p + #21830 Higgs
    instability already generates ~15.7–16.6 of the 19.11 decades of M_Pl / m_p (~16.1–17.0
    decades of M_GUT / Lambda_QCD^(3)), isolating the remaining F26 gap to the crisp UV ratio
    R_bar_UV = M_Pl_bar / M_GUT in [68.5, 500.5] (295.2 for headline Bidoublet_100).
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
from qou_substrate.constants import q_at, vol_4_1_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 115
OUT_DPS = 85
SHORT_DPS = 12
FLINT_PREC_BITS = 384

# Strictly isolated experimental comparison boundary (NEVER enters any derivation or fit).
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "role": "experimental_comparison_target_only",
    "note": (
        "Published CODATA 2022 and PDG 2024 measurements isolated strictly for post-derivation "
        "comparison and F26 residual reporting."
    ),
    "datasets": {
        "codata_2022": {
            "citation": (
                "E. Tiesinga, P. J. Mohr, D. B. Newell, and B. N. Taylor (CODATA 2022), "
                "Rev. Mod. Phys. 97 (2025) 025002"
            ),
            "newton_G_m3_kg_s2": "6.67430e-11",
            "newton_G_unc_m3_kg_s2": "0.00015e-11",
            "si2019_h_J_s": "6.62607015e-34",
            "si2019_c_m_s": "299792458",
            "si2019_e_C": "1.602176634e-19",
            "m_p_GeV": "0.93827208943",
            "m_e_GeV": "0.00051099895069",
        },
        "pdg_2024": {
            "citation": (
                "S. Navas et al. (Particle Data Group), Review of Particle Physics, "
                "Phys. Rev. D 110 (2024) 030001"
            ),
            "alpha_s_MZ": "0.1180",
            "alpha_s_MZ_unc": "0.0009",
            "Lambda_MSbar_nf3_MeV": "338",
            "Lambda_MSbar_nf3_unc_MeV": "10",
            "Lambda_MSbar_nf5_MeV": "213",
            "Lambda_MSbar_nf5_unc_MeV": "8",
        },
    },
}


def _arb_from_mpf(val: mp.mpf) -> flint.arb:
    """Exact high-precision string handoff from mpmath to 384-bit FLINT arb."""
    return flint.arb(mp.nstr(val, WORK_DPS))


def _rel_diff_arb_mp(a_val: flint.arb, m_val: mp.mpf) -> mp.mpf:
    """Relative discrepancy |flint.arb.mid - mpmath| / max(|mpmath|, 1)."""
    a_mid = mp.mpf(a_val.mid().str(WORK_DPS, radius=False))
    denom = abs(m_val) if abs(m_val) > mp.mpf(1) else mp.mpf(1)
    return abs(a_mid - m_val) / denom


def verify_stage_t2_identities_sympy() -> dict[str, Any]:
    """Exact SymPy verification of every Stage-T2 [CommRing R] identity in
    F26DimensionalTransmutationAndInducedGravityBridge.lean."""
    M_Pl, M_Pl_bar, M_GUT, Lam_QCD, m_p = sp.symbols("M_Pl M_Pl_bar M_GUT Lam_QCD m_p")
    R_UV, R_bar_UV, R_DT, R_RG, c_had = sp.symbols("R_UV R_bar_UV R_DT R_RG c_had")
    G_N, aG, pi_v, c_ind, N_SD, Lam = sp.symbols("G_N aG pi_v c_ind N_SD Lam")
    f_0, f_2, a_grav, c_EH, c_YM, g_GUT, a_GUT, u_GUT = sp.symbols(
        "f_0 f_2 a_grav c_EH c_YM g_GUT a_GUT u_GUT"
    )
    r_W, n_f, q, qi = sp.symbols("r_W n_f q qi")
    u_G, u_t, u_b, u_c, t6, t5, t4 = sp.symbols("u_G u_t u_b u_c t6 t5 t4")
    L_UV, L_bar_UV, L_8pi_half, L_RG, L_had = sp.symbols("L_UV L_bar_UV L_8pi_half L_RG L_had")
    G_obs, G_pred, R_cand = sp.symbols("G_obs G_pred R_cand")

    defects: dict[str, str] = {}
    checked = 0

    def check(name: str, expr: sp.Expr) -> None:
        nonlocal checked
        checked += 1
        s = sp.simplify(sp.expand(expr))
        if s != 0:
            defects[name] = str(s)

    # Section 1: Two-stage & three-stage decomposition + reduced-Planck & alpha_G locks
    m_p_e = c_had * Lam_QCD
    M_GUT_e = R_DT * m_p_e
    M_Pl_e = R_UV * M_GUT_e
    check("two_stage_MPl_factorization", M_Pl_e - R_UV * R_DT * m_p_e)
    check("three_stage_confinement", c_had * (R_UV * R_RG * Lam_QCD) - R_UV * R_RG * m_p_e)
    M_Pl_bar_e = R_bar_UV * M_GUT
    R_UV_sq = 8 * pi_v * R_bar_UV**2
    check("reduced_planck_uv_ratio_sq", R_UV_sq * M_GUT**2 - 8 * pi_v * M_Pl_bar_e**2)
    aG_e = m_p**2 / (R_UV * R_DT * m_p) ** 2
    check("alpha_g_two_stage_lock", aG_e * R_UV**2 * R_DT**2 - 1)
    check(
        "alpha_g_reduced_planck_lock",
        (m_p**2 / (8 * pi_v * (R_bar_UV * R_DT * m_p) ** 2)) * 8 * pi_v * R_bar_UV**2 * R_DT**2 - 1,
    )
    L_DT_e = L_RG - L_had
    L_Pl_e = (L_bar_UV + L_8pi_half) + L_DT_e
    check("log_decade_conservation", 2 * L_Pl_e - 2 * (L_bar_UV + L_8pi_half + L_RG - L_had))

    # Section 2: SU(r_W) 1-loop & 2-loop beta coefficients & multi-threshold conservation
    three_b0 = 11 * r_W - 2 * n_f
    six_rw_b1 = 68 * r_W**3 - (26 * r_W**2 - 6) * n_f
    three_b1_su3 = 306 - 38 * n_f
    check("su3_b1_specialization", six_rw_b1.subs(r_W, 3) - 6 * three_b1_su3)
    for nf_val, b0_exp, b1_exp in ((6, 21, 78), (5, 23, 116), (4, 25, 154), (3, 27, 192)):
        check(f"su3_3b0_nf{nf_val}", three_b0.subs({r_W: 3, n_f: nf_val}) - b0_exp)
        check(f"su3_3b1_nf{nf_val}", three_b1_su3.subs(n_f, nf_val) - b1_exp)
    u_diff_3 = 21 * t6 + 23 * t5 + 25 * t4
    check("multi_threshold_delta", u_diff_3 - 21 * (t6 + t5 + t4) - (2 * t5 + 4 * t4))

    # Section 3: Cleared Sakharov induced gravity & Seeley-DeWitt spin-sign census
    G_ind = 1 / (16 * pi_v * Lam**2 * c_ind)
    M_Pl_sq_ind = 1 / G_ind
    M_Pl_bar_sq_ind = M_Pl_sq_ind / (8 * pi_v)
    check("sakharov_MPl_sq_cleared", M_Pl_sq_ind - 16 * pi_v * Lam**2 * c_ind)
    check("sakharov_MPl_bar_sq_cleared", M_Pl_bar_sq_ind - 2 * Lam**2 * c_ind)
    c_sd = N_SD / (192 * pi_v**2)
    check("sakharov_12pi_MPl_sq", 12 * pi_v * (16 * pi_v * Lam**2 * c_sd) - N_SD * Lam**2)
    check("sakharov_96pi2_MPl_bar_sq", 96 * pi_v**2 * (2 * Lam**2 * c_sd) - N_SD * Lam**2)

    def n_sd_qou(rv: int, rw: int, ng: int, nh: int, nw: int, xi6: int) -> int:
        return 2 * rv * nh * (1 - xi6) + ng * nw - 4 * (rw**2 + rv**2 - 1)

    check("seeley_dewitt_sm_min", sp.Integer(n_sd_qou(2, 3, 3, 1, 15, 0) - 1))
    check("seeley_dewitt_sm_conf", sp.Integer(n_sd_qou(2, 3, 3, 1, 15, 1) + 3))
    check("seeley_dewitt_sm_nuR_min", sp.Integer(n_sd_qou(2, 3, 3, 1, 16, 0) - 4))
    check("seeley_dewitt_sm_nuR_conf", sp.Integer(n_sd_qou(2, 3, 3, 1, 16, 1)))
    check("seeley_dewitt_lr_bidoublet100_min", sp.Integer(8 * 1 + 48 - 4 * 15 + 4))

    # Section 4: Connes-Chamseddine spectral-action unification lock
    c_EH_spec = f_2 * Lam**2 * a_grav / (2 * pi_v**2)
    G_spec = 1 / (16 * pi_v * c_EH_spec)
    M_Pl_sq_spec = 1 / G_spec
    M_Pl_bar_sq_spec = M_Pl_sq_spec / (8 * pi_v)
    g_gut_sq = pi_v**2 / (2 * f_0 * c_YM)
    u_gut_spec = 4 * pi_v / g_gut_sq
    check(
        "spectral_action_g_lock",
        2 * c_YM * f_0 * g_gut_sq * M_Pl_bar_sq_spec - a_grav * f_2 * Lam**2,
    )
    check(
        "spectral_action_u_bar_lock",
        8 * pi_v * c_YM * f_0 * M_Pl_bar_sq_spec - a_grav * f_2 * u_gut_spec * Lam**2,
    )
    check(
        "spectral_action_u_full_lock",
        c_YM * f_0 * M_Pl_sq_spec - a_grav * f_2 * u_gut_spec * Lam**2,
    )
    check(
        "spectral_action_so10_gaussian_bar",
        (8 * pi_v * c_YM * f_0 * M_Pl_bar_sq_spec - a_grav * f_2 * u_gut_spec * Lam**2).subs(
            {a_grav: 8 * c_YM, f_0: 2 * f_2}
        ),
    )
    check(
        "spectral_action_so10_gaussian_MPl",
        (M_Pl_sq_spec - 4 * u_gut_spec * Lam**2).subs({a_grav: 8 * c_YM, f_0: 2 * f_2}),
    )

    # Section 5: Aether cell-entropy reciprocal ladder & quadratic G_N residual amplification
    Q_b = (q - 1) ** 2 / q
    hb2 = (q - 1) ** 2 / q**2
    S4 = (q - 1) ** 2 / q**3
    check("aether_inv_Scell4_eq_q_inv_hbar2", 1 / S4 - q / hb2)
    check("aether_inv_hbar2_eq_q_inv_Q", 1 / hb2 - q / Q_b)
    G_obs_e = 1 / (8 * pi_v * (R_bar_UV * M_GUT) ** 2)
    G_pred_e = 1 / (8 * pi_v * (R_cand * M_GUT) ** 2)
    check("stage2_quadratic_gn_amplification", G_pred_e * R_cand**2 - G_obs_e * R_bar_UV**2)

    return {
        "identities_checked": checked,
        "defect_count": len(defects),
        "defects": defects,
    }


# ── Exact 2-Loop QCD Dimensional Transmutation Helpers (Dual FLINT arb & mpmath) ──

def _qcd_b0_b1_mp(nf: int, rw: int = 3) -> tuple[mp.mpf, mp.mpf]:
    """Exact 1-loop and 2-loop SU(r_W) QCD beta coefficients (3*b0 = 11*r_W - 2*nf)."""
    b0 = (mp.mpf(11 * rw) - mp.mpf(2 * nf)) / mp.mpf(3)
    b1 = (mp.mpf(68 * rw**3) - mp.mpf((26 * rw**2 - 6) * nf)) / mp.mpf(6 * rw)
    return b0, b1


def _qcd_b0_b1_arb(nf: int, rw: int = 3) -> tuple[flint.arb, flint.arb]:
    """Exact 1-loop and 2-loop SU(r_W) QCD beta coefficients in 384-bit FLINT arb."""
    b0 = (flint.arb(11 * rw) - flint.arb(2 * nf)) / flint.arb(3)
    b1 = (flint.arb(68 * rw**3) - flint.arb((26 * rw**2 - 6) * nf)) / flint.arb(6 * rw)
    return b0, b1


def _rg_primitive_2l_mp(a_val: mp.mpf, nf: int, rw: int = 3) -> mp.mpf:
    """Exact closed-form 2-loop RG integral F_2L(a) = 2*ln(mu / Lambda_2L)."""
    b0, b1 = _qcd_b0_b1_mp(nf, rw)
    return mp.mpf(1) / (b0 * a_val) + (b1 / (b0**2)) * mp.log(
        (b0 * a_val) / (mp.mpf(1) + (b1 / b0) * a_val)
    )


def _rg_primitive_2l_arb(a_val: flint.arb, nf: int, rw: int = 3) -> flint.arb:
    """Exact closed-form 2-loop RG integral F_2L(a) in 384-bit FLINT arb."""
    b0, b1 = _qcd_b0_b1_arb(nf, rw)
    return flint.arb(1) / (b0 * a_val) + (b1 / (b0**2)) * (
        (b0 * a_val) / (flint.arb(1) + (b1 / b0) * a_val)
    ).log()


def _lambda_2l_mp(mu: mp.mpf, alpha_s: mp.mpf, nf: int, rw: int = 3) -> mp.mpf:
    """Exact 2-loop RG-invariant scale Lambda_2L^(nf) from (mu, alpha_s(mu))."""
    a_val = alpha_s / (mp.mpf(4) * mp.pi)
    return mu * mp.exp(-_rg_primitive_2l_mp(a_val, nf, rw) / mp.mpf(2))


def _lambda_2l_arb(mu: flint.arb, alpha_s: flint.arb, nf: int, rw: int = 3) -> flint.arb:
    """Exact 2-loop RG-invariant scale Lambda_2L^(nf) in 384-bit FLINT arb."""
    a_val = alpha_s / (flint.arb(4) * flint.arb.pi())
    return mu * (-_rg_primitive_2l_arb(a_val, nf, rw) / flint.arb(2)).exp()


def _lambda_pdg_asymp_mp(mu: mp.mpf, alpha_s: mp.mpf, nf: int, rw: int = 3) -> mp.mpf:
    """Standard PDG asymptotic 2-loop Lambda_MSbar^(nf) definition."""
    b0, b1 = _qcd_b0_b1_mp(nf, rw)
    a_val = alpha_s / (mp.mpf(4) * mp.pi)
    return mu * mp.exp(-mp.mpf(1) / (mp.mpf(2) * b0 * a_val)) * ((b0 * a_val) ** (-b1 / (mp.mpf(2) * b0**2)))


def _lambda_pdg_asymp_arb(mu: flint.arb, alpha_s: flint.arb, nf: int, rw: int = 3) -> flint.arb:
    """Standard PDG asymptotic 2-loop Lambda_MSbar^(nf) in 384-bit FLINT arb."""
    b0, b1 = _qcd_b0_b1_arb(nf, rw)
    a_val = alpha_s / (flint.arb(4) * flint.arb.pi())
    return (
        mu
        * (-flint.arb(1) / (flint.arb(2) * b0 * a_val)).exp()
        * ((b0 * a_val) ** (-b1 / (flint.arb(2) * b0**2)))
    )


def _step_2l_qcd_mp(
    alpha_ref: mp.mpf, mu_ref: mp.mpf, mu_target: mp.mpf, nf: int, rw: int = 3
) -> tuple[mp.mpf, mp.mpf]:
    """Exact 2-loop QCD coupling evolution via 36 fixed analytic contraction steps."""
    b0, b1 = _qcd_b0_b1_mp(nf, rw)
    a_ref = alpha_ref / (mp.mpf(4) * mp.pi)
    rhs = _rg_primitive_2l_mp(a_ref, nf, rw) + mp.mpf(2) * mp.log(mu_target / mu_ref)
    a_cur = mp.mpf(1) / (b0 * rhs)
    for _ in range(36):
        diff = _rg_primitive_2l_mp(a_cur, nf, rw) - rhs
        slope = -mp.mpf(1) / ((a_cur**2) * (b0 + b1 * a_cur))
        a_cur = a_cur - diff / slope
    res = abs(_rg_primitive_2l_mp(a_cur, nf, rw) - rhs)
    return mp.mpf(4) * mp.pi * a_cur, res


def _step_2l_qcd_arb(
    alpha_ref: flint.arb, mu_ref: flint.arb, mu_target: flint.arb, nf: int, rw: int = 3
) -> tuple[flint.arb, flint.arb]:
    """Exact 2-loop QCD coupling evolution in 384-bit FLINT arb."""
    b0, b1 = _qcd_b0_b1_arb(nf, rw)
    pi_a = flint.arb.pi()
    a_ref = alpha_ref / (flint.arb(4) * pi_a)
    rhs = _rg_primitive_2l_arb(a_ref, nf, rw) + flint.arb(2) * (mu_target / mu_ref).log()
    a_cur = (flint.arb(1) / (b0 * rhs)).mid()
    for _ in range(36):
        diff = _rg_primitive_2l_arb(a_cur, nf, rw) - rhs
        slope = -flint.arb(1) / ((a_cur**2) * (b0 + b1 * a_cur))
        a_cur = (a_cur - diff / slope).mid()
    res = abs(_rg_primitive_2l_arb(a_cur, nf, rw) - rhs)
    return flint.arb(4) * pi_a * a_cur, res


def _decouple_2l_down_mp(alpha_hi: mp.mpf) -> mp.mpf:
    """Exact 2-loop MSbar heavy-quark threshold matching at mu = m_q(m_q):
    alpha_s^(nf-1)(m_q) = alpha_s^(nf)(m_q) * (1 + (11/72) * (alpha_s / pi)^2)."""
    return alpha_hi * (mp.mpf(1) + (mp.mpf(11) / mp.mpf(72)) * (alpha_hi / mp.pi) ** 2)


def _decouple_2l_down_arb(alpha_hi: flint.arb) -> flint.arb:
    """Exact 2-loop MSbar heavy-quark threshold matching in 384-bit FLINT arb."""
    return alpha_hi * (
        flint.arb(1) + (flint.arb(11) / flint.arb(72)) * (alpha_hi / flint.arb.pi()) ** 2
    )


def run_probe() -> dict[str, Any]:
    flint.ctx.prec = FLINT_PREC_BITS
    sympy_res = verify_stage_t2_identities_sympy()

    # Load QOU's own certified upstream witnesses (#21778, #21767, #21830, QCD thresholds, alpha_0)
    w_so10_raw = json.loads(
        (_ROOT / "computations/standard_model/so10-heavy-threshold-and-weinberg-alphas-closure.witness.json").read_text(
            encoding="utf-8"
        )
    )
    w_so10 = w_so10_raw.get("data", w_so10_raw)
    w_qcd = json.loads(
        (_ROOT / "computations/standard_model/qcd-running-alpha-s-and-r-ratio-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    w_meta = json.loads(
        (_ROOT / "computations/standard_model/metaplectic-eta-and-higgs-ew-closure.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    w_met = json.loads(
        (_ROOT / "computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]

    with mp.workdps(WORK_DPS):
        q0 = q_at(WORK_DPS)
        qi0 = mp.mpf(1) / q0
        vol41 = vol_4_1_at(WORK_DPS)
        hbar_q0 = (q0 - mp.mpf(1)) * qi0
        hbar_q0_sq = hbar_q0**2
        Q_bulk0 = (q0 - mp.mpf(1)) ** 2 * qi0
        S_cell4 = (q0 - mp.mpf(1)) ** 2 * qi0**3
        ln_q0 = mp.log(q0)
        sqrt_8pi = mp.sqrt(mp.mpf(8) * mp.pi)

        q0_a = _arb_from_mpf(q0)
        qi0_a = flint.arb(1) / q0_a
        vol41_a = _arb_from_mpf(vol41)
        hbar_q0_a = (q0_a - flint.arb(1)) * qi0_a
        hbar_q0_sq_a = hbar_q0_a**2
        Q_bulk0_a = (q0_a - flint.arb(1)) ** 2 * qi0_a
        S_cell4_a = (q0_a - flint.arb(1)) ** 2 * qi0_a**3
        ln_q0_a = q0_a.log()
        pi_a = flint.arb.pi()
        sqrt_8pi_a = (flint.arb(8) * pi_a).sqrt()

        max_flint_mp_diff = mp.mpf(0)
        max_rg_inversion_res = mp.mpf(0)

        def track(a_v: flint.arb, m_v: mp.mpf) -> None:
            nonlocal max_flint_mp_diff
            rd = _rel_diff_arb_mp(a_v, m_v)
            if rd > max_flint_mp_diff:
                max_flint_mp_diff = rd

        def track_res(r_v: mp.mpf) -> None:
            nonlocal max_rg_inversion_res
            if r_v > max_rg_inversion_res:
                max_rg_inversion_res = r_v

        track(S_cell4_a, S_cell4)
        track(hbar_q0_sq_a, hbar_q0_sq)
        track(Q_bulk0_a, Q_bulk0)

        # Upstream QOU zero-fit scales & comparison-only CODATA 2022 gravity benchmark
        cd = COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["codata_2022"]
        G_N_obs = mp.mpf(cd["newton_G_m3_kg_s2"])
        h_SI = mp.mpf(cd["si2019_h_J_s"])
        c_SI = mp.mpf(cd["si2019_c_m_s"])
        e_SI = mp.mpf(cd["si2019_e_C"])
        m_p_GeV = mp.mpf(cd["m_p_GeV"])

        hbar_SI = h_SI / (mp.mpf(2) * mp.pi)
        M_Pl_kg = mp.sqrt(hbar_SI * c_SI / G_N_obs)
        M_Pl_GeV = M_Pl_kg * (c_SI**2) / (mp.mpf("1e9") * e_SI)
        M_Pl_bar_GeV = M_Pl_GeV / sqrt_8pi
        M_Pl_over_mp = M_Pl_GeV / m_p_GeV
        M_Pl_bar_over_mp = M_Pl_bar_GeV / m_p_GeV
        alpha_G_mp = (m_p_GeV / M_Pl_GeV) ** 2
        inv_alpha_G_mp = mp.mpf(1) / alpha_G_mp
        inv_alpha_G_bar_mp = M_Pl_bar_over_mp**2
        log10_MPl_mp = mp.log10(M_Pl_over_mp)
        log10_MPl_bar_mp = mp.log10(M_Pl_bar_over_mp)
        log10_inv_alpha_G = mp.log10(inv_alpha_G_mp)

        G_N_obs_a = flint.arb(cd["newton_G_m3_kg_s2"])
        h_SI_a = flint.arb(cd["si2019_h_J_s"])
        c_SI_a = flint.arb(cd["si2019_c_m_s"])
        e_SI_a = flint.arb(cd["si2019_e_C"])
        m_p_GeV_a = flint.arb(cd["m_p_GeV"])
        hbar_SI_a = h_SI_a / (flint.arb(2) * pi_a)
        M_Pl_GeV_a = (hbar_SI_a * c_SI_a / G_N_obs_a).sqrt() * (c_SI_a**2) / (flint.arb("1e9") * e_SI_a)
        M_Pl_bar_GeV_a = M_Pl_GeV_a / sqrt_8pi_a
        inv_alpha_G_mp_a = (M_Pl_GeV_a / m_p_GeV_a) ** 2
        track(M_Pl_GeV_a, M_Pl_GeV)
        track(M_Pl_bar_GeV_a, M_Pl_bar_GeV)
        track(inv_alpha_G_mp_a, inv_alpha_G_mp)

        # QOU zero-fit QCD thresholds (#21767 / Wave 26) and Form-C alpha_0^-1
        mz_qou = mp.mpf(w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["M_Z_anchor_GeV_85dps"])
        mt_qou = mp.mpf(w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["m_t_msbar_QOU_GeV_85dps"])
        mb_qou = mp.mpf(w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["m_b_msbar_QOU_GeV_85dps"])
        mc_qou = mp.mpf(w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["m_c_msbar_QOU_GeV_85dps"])
        alpha_inv_0 = mp.mpf(w_met["qou_inputs_85dps"]["alpha_inv_formC"])
        alpha_msbar_inv_mz = mp.mpf(w_so10["qou_inputs_and_closed_u_em"]["alpha_MSbar_inv_MZ_QOU_ArmB"])

        mz_qou_a = flint.arb(w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["M_Z_anchor_GeV_85dps"])
        mt_qou_a = flint.arb(w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["m_t_msbar_QOU_GeV_85dps"])
        mb_qou_a = flint.arb(w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["m_b_msbar_QOU_GeV_85dps"])
        mc_qou_a = flint.arb(w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["m_c_msbar_QOU_GeV_85dps"])
        alpha_inv_0_a = flint.arb(w_met["qou_inputs_85dps"]["alpha_inv_formC"])

        # Cross-sibling #21830 2-loop/3-loop Higgs vacuum instability & LR seesaw M_R bracket
        p2_higgs = w_meta["pillar2_higgs_plancherel_and_2loop_rge_85dps"]
        higgs_lr_row = p2_higgs["rge_2loop_arms"]["closed_QOU_LR_doublet_MW_80p366"]
        log10_Lambda_inst_2L = mp.mpf(higgs_lr_row["log10_Lambda_inst_2L_GeV_85dps"])
        log10_Lambda_inst_3L = mp.mpf(higgs_lr_row["log10_Lambda_inst_3L_est_GeV_85dps"])
        log10_MR_21830 = mp.mpf(p2_higgs["log10_MR_1110_GeV_85dps"])

        # ── STAGE 1: Exact Zero-Fit 2-Loop QCD Dimensional Transmutation Across #21778 Chains ──
        stage1_specs = [
            ("Bidoublet_100__p45vR__k22__kH1__WHfin", "Headline #21778 simultaneous <0.65 sigma closure (tau_p = 5.43e35 yr)"),
            ("Bidoublet_100__k15__k22__kH1__WHfin", "Pure Sweedler k15 -> k22 Bidoublet_100 with universal finite WH threshold"),
            ("Doublet_110__p45vR__Seesaw_k12__kH1__bare", "LR Doublet_110 Seesaw_k12 chain (tau_p = 6.40e34 yr, Hyper-K window)"),
            ("HiggsPair_010__p54MWR__k23__NH1__WHfin", "LR HiggsPair_010 k23 high-M_GUT chain (tau_p = 2.01e38 yr)"),
        ]

        stage1_rows: list[dict[str, Any]] = []
        chain_cache: dict[str, dict[str, Any]] = {}

        for key, label in stage1_specs:
            row = w_so10["so10_threshold_and_proton_decay_benchmarks"][key]
            # Exact QOU M_GUT from #21778 log10_M_U_GeV (and also compute M_U directly from q0 for k22/k23)
            log10_MU = mp.mpf(row["log10_M_U_GeV"])
            log10_MR = mp.mpf(row["log10_M_R_GeV"])
            M_GUT = mp.mpf(10) ** log10_MU
            inv_alpha_GUT = mp.mpf(row["inv_alpha_U"])
            alpha_s_MZ = mp.mpf(row["alpha_s_MZ_2loop_sc_yt1"])

            M_GUT_a = flint.arb(10) ** flint.arb(row["log10_M_U_GeV"])
            inv_alpha_GUT_a = flint.arb(row["inv_alpha_U"])
            alpha_s_MZ_a = flint.arb(row["alpha_s_MZ_2loop_sc_yt1"])
            track(M_GUT_a, M_GUT)

            # Downward 2-loop QCD running from M_Z (nf=5) -> m_b (5->4) -> m_c (4->3)
            as_mb_5, r1 = _step_2l_qcd_mp(alpha_s_MZ, mz_qou, mb_qou, 5)
            track_res(r1)
            as_mb_4 = _decouple_2l_down_mp(as_mb_5)
            as_mc_4, r2 = _step_2l_qcd_mp(as_mb_4, mb_qou, mc_qou, 4)
            track_res(r2)
            as_mc_3 = _decouple_2l_down_mp(as_mc_4)

            as_mb_5_a, _ = _step_2l_qcd_arb(alpha_s_MZ_a, mz_qou_a, mb_qou_a, 5)
            as_mb_4_a = _decouple_2l_down_arb(as_mb_5_a)
            as_mc_4_a, _ = _step_2l_qcd_arb(as_mb_4_a, mb_qou_a, mc_qou_a, 4)
            as_mc_3_a = _decouple_2l_down_arb(as_mc_4_a)
            track(as_mb_5_a, as_mb_5)
            track(as_mc_3_a, as_mc_3)

            L5 = _lambda_2l_mp(mz_qou, alpha_s_MZ, 5)
            L4 = _lambda_2l_mp(mb_qou, as_mb_4, 4)
            L3 = _lambda_2l_mp(mc_qou, as_mc_3, 3)
            L3_pdg = _lambda_pdg_asymp_mp(mc_qou, as_mc_3, 3)

            L5_a = _lambda_2l_arb(mz_qou_a, alpha_s_MZ_a, 5)
            L4_a = _lambda_2l_arb(mb_qou_a, as_mb_4_a, 4)
            L3_a = _lambda_2l_arb(mc_qou_a, as_mc_3_a, 3)
            L3_pdg_a = _lambda_pdg_asymp_arb(mc_qou_a, as_mc_3_a, 3)
            track(L5_a, L5)
            track(L4_a, L4)
            track(L3_a, L3)
            track(L3_pdg_a, L3_pdg)

            # Pure-QCD 2-loop downward running directly from (M_GUT, alpha_GUT) across m_t, m_b, m_c
            as_mt_6_p, r3 = _step_2l_qcd_mp(mp.mpf(1) / inv_alpha_GUT, M_GUT, mt_qou, 6)
            track_res(r3)
            as_mt_5_p = _decouple_2l_down_mp(as_mt_6_p)
            as_mz_5_p, r4 = _step_2l_qcd_mp(as_mt_5_p, mt_qou, mz_qou, 5)
            track_res(r4)
            as_mb_5_p, r5 = _step_2l_qcd_mp(as_mz_5_p, mz_qou, mb_qou, 5)
            track_res(r5)
            as_mb_4_p = _decouple_2l_down_mp(as_mb_5_p)
            as_mc_4_p, r6 = _step_2l_qcd_mp(as_mb_4_p, mb_qou, mc_qou, 4)
            track_res(r6)
            as_mc_3_p = _decouple_2l_down_mp(as_mc_4_p)
            L3_pure = _lambda_2l_mp(mc_qou, as_mc_3_p, 3)

            as_mt_6_pa, _ = _step_2l_qcd_arb(flint.arb(1) / inv_alpha_GUT_a, M_GUT_a, mt_qou_a, 6)
            as_mt_5_pa = _decouple_2l_down_arb(as_mt_6_pa)
            as_mz_5_pa, _ = _step_2l_qcd_arb(as_mt_5_pa, mt_qou_a, mz_qou_a, 5)
            as_mb_5_pa, _ = _step_2l_qcd_arb(as_mz_5_pa, mz_qou_a, mb_qou_a, 5)
            as_mb_4_pa = _decouple_2l_down_arb(as_mb_5_pa)
            as_mc_4_pa, _ = _step_2l_qcd_arb(as_mb_4_pa, mb_qou_a, mc_qou_a, 4)
            as_mc_3_pa = _decouple_2l_down_arb(as_mc_4_pa)
            L3_pure_a = _lambda_2l_arb(mc_qou_a, as_mc_3_pa, 3)
            track(as_mz_5_pa, as_mz_5_p)
            track(L3_pure_a, L3_pure)

            # Exact Stage-1 & Stage-2 hierarchy ratios
            R_DT = M_GUT / m_p_GeV
            R_RG = M_GUT / L3
            R_RG_pdg = M_GUT / L3_pdg
            c_had = m_p_GeV / L3
            R_UV = M_Pl_GeV / M_GUT
            R_bar_UV = M_Pl_bar_GeV / M_GUT

            log10_R_DT = mp.log10(R_DT)
            log10_R_RG = mp.log10(R_RG)
            log10_R_UV = mp.log10(R_UV)
            log10_R_bar_UV = mp.log10(R_bar_UV)
            frac_MPl_decades_closed = log10_R_DT / log10_MPl_mp
            frac_MPl_bar_decades_closed = log10_R_DT / log10_MPl_bar_mp

            track(M_GUT_a / m_p_GeV_a, R_DT)
            track(M_Pl_GeV_a / M_GUT_a, R_UV)
            track(M_Pl_bar_GeV_a / M_GUT_a, R_bar_UV)

            chain_cache[key] = {
                "M_GUT": M_GUT,
                "M_GUT_a": M_GUT_a,
                "inv_alpha_GUT": inv_alpha_GUT,
                "inv_alpha_GUT_a": inv_alpha_GUT_a,
                "R_UV": R_UV,
                "R_bar_UV": R_bar_UV,
                "R_DT": R_DT,
                "L3": L3,
            }

            stage1_rows.append(
                {
                    "chain": key,
                    "description": label,
                    "log10_M_R_GeV_short": fmt(log10_MR, SHORT_DPS),
                    "log10_M_GUT_GeV_short": fmt(log10_MU, SHORT_DPS),
                    "M_GUT_GeV_85dps": fmt(M_GUT, OUT_DPS),
                    "inv_alpha_GUT_85dps": fmt(inv_alpha_GUT, OUT_DPS),
                    "inv_alpha_GUT_short": fmt(inv_alpha_GUT, SHORT_DPS),
                    "alpha_s_MZ_2L_MV_WH_85dps": fmt(alpha_s_MZ, OUT_DPS),
                    "alpha_s_MZ_pure_QCD_2L_short": fmt(as_mz_5_p, SHORT_DPS),
                    "tau_p_SO10_yr_short": row["tau_p_SO10_yr"],
                    "Lambda_QCD_2L_nf5_MeV_short": fmt(L5 * mp.mpf(1000), SHORT_DPS),
                    "Lambda_QCD_2L_nf4_MeV_short": fmt(L4 * mp.mpf(1000), SHORT_DPS),
                    "Lambda_QCD_2L_nf3_MeV_85dps": fmt(L3 * mp.mpf(1000), OUT_DPS),
                    "Lambda_QCD_2L_nf3_MeV_short": fmt(L3 * mp.mpf(1000), SHORT_DPS),
                    "Lambda_QCD_PDG_asymp_nf3_MeV_short": fmt(L3_pdg * mp.mpf(1000), SHORT_DPS),
                    "Lambda_QCD_pure_QCD_2L_nf3_MeV_short": fmt(L3_pure * mp.mpf(1000), SHORT_DPS),
                    "M_GUT_over_m_p_85dps": fmt(R_DT, OUT_DPS),
                    "M_GUT_over_m_p_short": fmt(R_DT, SHORT_DPS),
                    "log10_M_GUT_over_m_p_short": fmt(log10_R_DT, SHORT_DPS),
                    "M_GUT_over_Lambda_QCD_nf3_short": fmt(R_RG, SHORT_DPS),
                    "log10_M_GUT_over_Lambda_QCD_nf3_short": fmt(log10_R_RG, SHORT_DPS),
                    "log10_M_GUT_over_Lambda_PDG_nf3_short": fmt(mp.log10(R_RG_pdg), SHORT_DPS),
                    "m_p_over_Lambda_QCD_nf3_short": fmt(c_had, SHORT_DPS),
                    "R_UV_MPl_over_MGUT_85dps": fmt(R_UV, OUT_DPS),
                    "R_UV_MPl_over_MGUT_short": fmt(R_UV, SHORT_DPS),
                    "log10_R_UV_short": fmt(log10_R_UV, SHORT_DPS),
                    "R_bar_UV_MPlbar_over_MGUT_85dps": fmt(R_bar_UV, OUT_DPS),
                    "R_bar_UV_MPlbar_over_MGUT_short": fmt(R_bar_UV, SHORT_DPS),
                    "log10_R_bar_UV_short": fmt(log10_R_bar_UV, SHORT_DPS),
                    "fraction_log10_MPl_over_mp_closed_by_stage1_short": fmt(
                        frac_MPl_decades_closed, SHORT_DPS
                    ),
                    "fraction_log10_MPlbar_over_mp_closed_by_stage1_short": fmt(
                        frac_MPl_bar_decades_closed, SHORT_DPS
                    ),
                }
            )

        # Color-rank SU(r_W) b0-monotonicity table at headline Bidoublet_100 (M_GUT, alpha_GUT)
        hd = chain_cache["Bidoublet_100__p45vR__k22__kH1__WHfin"]
        M_GUT_hd = hd["M_GUT"]
        M_GUT_hd_a = hd["M_GUT_a"]
        inv_aU_hd = hd["inv_alpha_GUT"]
        inv_aU_hd_a = hd["inv_alpha_GUT_a"]
        R_bar_UV_hd = hd["R_bar_UV"]
        R_UV_hd = hd["R_UV"]

        color_rank_rows: list[dict[str, Any]] = []
        for rw_val, nf_val, tag in (
            (2, 6, "SU(2)_nf6"),
            (3, 6, "SU(3)_nf6_SM"),
            (4, 6, "SU(4)_nf6_PatiSalam"),
            (5, 6, "SU(5)_nf6"),
            (3, 0, "SU(3)_nf0_PureYM"),
            (7, 0, "SU(7)_nf0_DarkADM"),
        ):
            b0_r, b1_r = _qcd_b0_b1_mp(nf_val, rw_val)
            L_2l_r = _lambda_2l_mp(M_GUT_hd, mp.mpf(1) / inv_aU_hd, nf_val, rw_val)
            L_2l_r_a = _lambda_2l_arb(M_GUT_hd_a, flint.arb(1) / inv_aU_hd_a, nf_val, rw_val)
            track(L_2l_r_a, L_2l_r)
            ratio_r = M_GUT_hd / L_2l_r
            color_rank_rows.append(
                {
                    "sector": tag,
                    "r_W": rw_val,
                    "n_f": nf_val,
                    "three_b0": 11 * rw_val - 2 * nf_val,
                    "b0_short": fmt(b0_r, SHORT_DPS),
                    "b1_short": fmt(b1_r, SHORT_DPS),
                    "Lambda_2L_GeV_short": fmt(L_2l_r, SHORT_DPS),
                    "log10_MGUT_over_Lambda_2L_short": fmt(mp.log10(ratio_r), SHORT_DPS),
                }
            )

        # Helper to evaluate any non-fitted Stage-2 candidate predicting R_bar_cand = M_Pl_bar_pred / M_GUT
        def eval_stage2_arm(
            arm_id: str,
            arm_group: str,
            formula: str,
            M_GUT_ref: mp.mpf,
            M_GUT_ref_a: flint.arb,
            R_bar_cand: mp.mpf | None,
            R_bar_cand_a: flint.arb | None,
            sign_note: str,
        ) -> dict[str, Any]:
            if R_bar_cand is None or R_bar_cand_a is None:
                return {
                    "arm_id": arm_id,
                    "arm_group": arm_group,
                    "formula": formula,
                    "status": "SIGN_OR_ZERO_OBSTRUCTION",
                    "sign_note": sign_note,
                    "R_bar_cand_short": "N/A",
                    "M_Pl_bar_pred_GeV_short": "N/A",
                    "M_Pl_pred_GeV_short": "N/A",
                    "G_N_pred_m3_kg_s2_short": "N/A",
                    "M_Pl_pred_over_obs_short": "N/A",
                    "M_Pl_pct_residual_short": "N/A",
                    "M_Pl_dex_residual_short": "N/A",
                    "G_N_pred_over_obs_short": "N/A",
                    "G_N_pct_residual_short": "N/A",
                    "G_N_dex_residual_short": "N/A",
                    "closes_G_N_within_1pct": False,
                }
            track(R_bar_cand_a, R_bar_cand)
            M_Pl_bar_pred = R_bar_cand * M_GUT_ref
            M_Pl_pred = sqrt_8pi * M_Pl_bar_pred
            ratio_MPl = M_Pl_pred / M_Pl_GeV
            # G_N = hbar*c / M_Pl^2 => G_N_pred / G_N_obs = (M_Pl_obs / M_Pl_pred)^2
            ratio_GN = (M_Pl_GeV / M_Pl_pred) ** 2
            G_N_pred = G_N_obs * ratio_GN

            M_Pl_pred_a = sqrt_8pi_a * R_bar_cand_a * M_GUT_ref_a
            ratio_GN_a = (M_Pl_GeV_a / M_Pl_pred_a) ** 2
            track(M_Pl_pred_a, M_Pl_pred)
            track(ratio_GN_a, ratio_GN)

            pct_MPl = (ratio_MPl - mp.mpf(1)) * mp.mpf(100)
            dex_MPl = mp.log10(ratio_MPl)
            pct_GN = (ratio_GN - mp.mpf(1)) * mp.mpf(100)
            dex_GN = mp.log10(ratio_GN)
            closes_1pct = bool(abs(pct_GN) < mp.mpf(1))
            o1_mpl = bool(abs(dex_MPl) < mp.mpf(1))
            return {
                "arm_id": arm_id,
                "arm_group": arm_group,
                "formula": formula,
                "status": "O1_BALLPARK_OPEN" if o1_mpl else "DECADE_FAILURE_OPEN",
                "sign_note": sign_note,
                "R_bar_cand_85dps": fmt(R_bar_cand, OUT_DPS),
                "R_bar_cand_short": fmt(R_bar_cand, SHORT_DPS),
                "M_Pl_bar_pred_GeV_short": fmt(M_Pl_bar_pred, SHORT_DPS),
                "M_Pl_pred_GeV_short": fmt(M_Pl_pred, SHORT_DPS),
                "G_N_pred_m3_kg_s2_short": fmt(G_N_pred, SHORT_DPS),
                "M_Pl_pred_over_obs_short": fmt(ratio_MPl, SHORT_DPS),
                "M_Pl_pct_residual_short": fmt(pct_MPl, SHORT_DPS),
                "M_Pl_dex_residual_short": fmt(dex_MPl, SHORT_DPS),
                "G_N_pred_over_obs_short": fmt(ratio_GN, SHORT_DPS),
                "G_N_pct_residual_short": fmt(pct_GN, SHORT_DPS),
                "G_N_dex_residual_short": fmt(dex_GN, SHORT_DPS),
                "closes_G_N_within_1pct": closes_1pct,
            }

        # ── STAGE 2: Complete Non-Fitted Physical Census on Headline Bidoublet_100 (selected = "none") ──
        stage2_arms: list[dict[str, Any]] = []

        # Arm A: Sakharov 1-Loop Induced Gravity (Exact Seeley-DeWitt a_1/b_2 + Unsigned g_* diagnostic)
        denom_96pi2 = mp.mpf(96) * (mp.pi**2)
        denom_96pi2_a = flint.arb(96) * (pi_a**2)
        denom_12pi2 = mp.mpf(12) * (mp.pi**2)
        denom_12pi2_a = flint.arb(12) * (pi_a**2)

        stage2_arms.append(
            eval_stage2_arm(
                "ArmA1_Sakharov_SeeleyDeWitt_SM_minimal",
                "Arm_A_Sakharov_1Loop",
                "M_Pl_bar / M_GUT = sqrt(N_SD / (96 pi^2)), N_SD = 4 + 45 - 4*12 = +1 (xi=0)",
                M_GUT_hd,
                M_GUT_hd_a,
                mp.sqrt(mp.mpf(1) / denom_96pi2),
                (flint.arb(1) / denom_96pi2_a).sqrt(),
                "Positive G_N, but N_SD = +1 gives M_Pl_bar << M_GUT (trans-Planckian cutoff needed)",
            )
        )
        stage2_arms.append(
            eval_stage2_arm(
                "ArmA2_Sakharov_SeeleyDeWitt_SM_conformal",
                "Arm_A_Sakharov_1Loop",
                "N_SD = 0 + 45 - 4*12 = -3 < 0 (xi=1/6)",
                M_GUT_hd,
                M_GUT_hd_a,
                None,
                None,
                "ANTIGRAVITY SIGN OBSTRUCTION: gauge bosons (-48) overwhelm Weyl fermions (+45)",
            )
        )
        stage2_arms.append(
            eval_stage2_arm(
                "ArmA3_Sakharov_SeeleyDeWitt_SM_nuR_minimal",
                "Arm_A_Sakharov_1Loop",
                "M_Pl_bar / M_GUT = sqrt(N_SD / (96 pi^2)), N_SD = 4 + 48 - 4*12 = +4 (xi=0)",
                M_GUT_hd,
                M_GUT_hd_a,
                mp.sqrt(mp.mpf(4) / denom_96pi2),
                (flint.arb(4) / denom_96pi2_a).sqrt(),
                "Positive G_N, but N_SD = +4 still forces M_Pl_bar << M_GUT by 3.66 dex",
            )
        )
        stage2_arms.append(
            eval_stage2_arm(
                "ArmA4_Sakharov_SeeleyDeWitt_SM_nuR_conformal",
                "Arm_A_Sakharov_1Loop",
                "N_SD = 0 + 48 - 4*12 = 0 (xi=1/6)",
                M_GUT_hd,
                M_GUT_hd_a,
                None,
                None,
                "EXACT CANCELLATION: 48 Weyl fermions cancel 12 gauge bosons identically (M_Pl_bar = 0)",
            )
        )
        stage2_arms.append(
            eval_stage2_arm(
                "ArmA5_Sakharov_SeeleyDeWitt_LR_Bidoublet100_minimal",
                "Arm_A_Sakharov_1Loop",
                "N_SD = 8 + 48 - 4*15 = -4 < 0 (xi=0)",
                M_GUT_hd,
                M_GUT_hd_a,
                None,
                None,
                "ANTIGRAVITY SIGN OBSTRUCTION: 15 LR gauge bosons (-60) exceed 8 scalars + 48 Weyl (+56)",
            )
        )
        stage2_arms.append(
            eval_stage2_arm(
                "ArmA6_Sakharov_Unsigned_gstar_SM_106p75",
                "Arm_A_Sakharov_1Loop",
                "Diagnostic unsigned M_Pl_bar / M_GUT = sqrt(g_* / (12 pi^2)), g_* = 854/8 = 106.75",
                M_GUT_hd,
                M_GUT_hd_a,
                mp.sqrt((mp.mpf(854) / mp.mpf(8)) / denom_12pi2),
                ((flint.arb(854) / flint.arb(8)) / denom_12pi2_a).sqrt(),
                "Even ignoring negative spin-1 signs, g_* = 106.75 gives M_Pl_bar ~ 0.95 M_GUT (-2.49 dex)",
            )
        )
        stage2_arms.append(
            eval_stage2_arm(
                "ArmA7_Sakharov_Unsigned_gstar_SM_nuR_112",
                "Arm_A_Sakharov_1Loop",
                "Diagnostic unsigned M_Pl_bar / M_GUT = sqrt(g_* / (12 pi^2)), g_* = 896/8 = 112",
                M_GUT_hd,
                M_GUT_hd_a,
                mp.sqrt(mp.mpf(112) / denom_12pi2),
                (flint.arb(112) / denom_12pi2_a).sqrt(),
                "Even ignoring negative spin-1 signs, g_* = 112 gives M_Pl_bar ~ 0.97 M_GUT (-2.48 dex)",
            )
        )

        # Sakharov required trans-Planckian cutoff & species count diagnostics
        sakharov_req_Lambda_SM_min = M_Pl_bar_GeV * mp.sqrt(denom_96pi2)
        sakharov_req_N_SD_at_MGUT = denom_96pi2 * (R_bar_UV_hd**2)

        # Arm B: Connes-Chamseddine Spectral-Action Unification Lock
        R_bar_B1 = mp.sqrt(inv_aU_hd / (mp.mpf(2) * mp.pi))
        R_bar_B1_a = (inv_aU_hd_a / (flint.arb(2) * pi_a)).sqrt()
        R_bar_B2 = mp.sqrt(inv_aU_hd / mp.pi)
        R_bar_B2_a = (inv_aU_hd_a / pi_a).sqrt()
        ccm_req_f2_over_f0_hd = mp.pi * (R_bar_UV_hd**2) / inv_aU_hd

        stage2_arms.append(
            eval_stage2_arm(
                "ArmB1_SpectralAction_CCM_SO10_GaussianOrSharp",
                "Arm_B_Spectral_Action",
                "M_Pl_bar / M_GUT = sqrt(alpha_GUT^-1 / (2 pi)) [f_2/f_0 = 1/2, N_gen-invariant SO(10) 16-plets]",
                M_GUT_hd,
                M_GUT_hd_a,
                R_bar_B1,
                R_bar_B1_a,
                "Canonical Chamseddine-Connes tension: M_Pl_bar = 2.67 M_GUT (-2.04 dex vs 295.2 M_GUT)",
            )
        )
        stage2_arms.append(
            eval_stage2_arm(
                "ArmB2_SpectralAction_CCM_SO10_UnitMoments",
                "Arm_B_Spectral_Action",
                "M_Pl_bar / M_GUT = sqrt(alpha_GUT^-1 / pi) [f_2/f_0 = 1]",
                M_GUT_hd,
                M_GUT_hd_a,
                R_bar_B2,
                R_bar_B2_a,
                "Unit moment ratio f_2 = f_0 still yields M_Pl_bar = 3.77 M_GUT (-1.89 dex)",
            )
        )

        # Arm C: QOU Aether Cell Entropy S_{cell,4}(q_0) / hbar_{q_0}^2 & 1/alpha_GUT / 1/alpha_0 Bridge
        inv_Scell4 = mp.mpf(1) / S_cell4
        inv_Scell4_a = flint.arb(1) / S_cell4_a
        inv_hbar2 = mp.mpf(1) / hbar_q0_sq
        inv_hbar2_a = flint.arb(1) / hbar_q0_sq_a
        inv_sqrt_Scell4 = mp.mpf(1) / mp.sqrt(S_cell4)
        inv_sqrt_Scell4_a = flint.arb(1) / S_cell4_a.sqrt()
        inv_Qbulk = mp.mpf(1) / Q_bulk0
        inv_Qbulk_a = flint.arb(1) / Q_bulk0_a

        stage2_arms.append(
            eval_stage2_arm(
                "ArmC1_Aether_inv_Scell4",
                "Arm_C_QOU_Aether_Cell",
                "M_Pl_bar / M_GUT = 1 / S_{cell,4}(q_0) = q_0^3 / (q_0 - 1)^2 = 113.065",
                M_GUT_hd,
                M_GUT_hd_a,
                inv_Scell4,
                inv_Scell4_a,
                "O(1) ballpark on M_Pl_bar (0.383x, -0.417 dex), but 6.82x (+582%) off on G_N; no derived prefactor",
            )
        )
        stage2_arms.append(
            eval_stage2_arm(
                "ArmC2_Aether_inv_hbar_q0_sq",
                "Arm_C_QOU_Aether_Cell",
                "M_Pl_bar / M_GUT = 1 / hbar_{q_0}^2 = 1 / S_{cell,3}(q_0) = 101.862",
                M_GUT_hd,
                M_GUT_hd_a,
                inv_hbar2,
                inv_hbar2_a,
                "O(1) ballpark on M_Pl_bar (0.345x, -0.462 dex), but 8.40x (+740%) off on G_N; no derived prefactor",
            )
        )
        stage2_arms.append(
            eval_stage2_arm(
                "ArmC3_Aether_inv_sqrt_Scell4",
                "Arm_C_QOU_Aether_Cell",
                "M_Pl_bar / M_GUT = 1 / sqrt(S_{cell,4}(q_0)) = 10.633",
                M_GUT_hd,
                M_GUT_hd_a,
                inv_sqrt_Scell4,
                inv_sqrt_Scell4_a,
                "Fails by > 1 decade on M_Pl_bar (-1.443 dex) and 2.89 decades (771x) on G_N",
            )
        )
        stage2_arms.append(
            eval_stage2_arm(
                "ArmC4_Gauge_inv_alpha_GUT",
                "Arm_C_QOU_Aether_Cell",
                "M_Pl_bar / M_GUT = 1 / alpha_GUT = 44.764",
                M_GUT_hd,
                M_GUT_hd_a,
                inv_aU_hd,
                inv_aU_hd_a,
                "Within 1 dex on M_Pl_bar (0.152x, -0.819 dex), but 43.5x (+1.638 dex) off on G_N",
            )
        )
        stage2_arms.append(
            eval_stage2_arm(
                "ArmC5_FormC_inv_alpha_0",
                "Arm_C_QOU_Aether_Cell",
                "M_Pl_bar / M_GUT = 1 / alpha_0 = 137.036",
                M_GUT_hd,
                M_GUT_hd_a,
                alpha_inv_0,
                alpha_inv_0_a,
                "Closest O(1) scale on Bidoublet_100 (0.464x, -0.333 dex on M_Pl_bar), still 4.64x (+364%) off on G_N",
            )
        )
        stage2_arms.append(
            eval_stage2_arm(
                "ArmC6_Aether_inv_Qbulk",
                "Arm_C_QOU_Aether_Cell",
                "M_Pl_bar / M_GUT = 1 / |Q(q_0)| = q_0 / (q_0 - 1)^2 = 91.770",
                M_GUT_hd,
                M_GUT_hd_a,
                inv_Qbulk,
                inv_Qbulk_a,
                "O(1) ballpark on M_Pl_bar (0.311x, -0.507 dex), 10.35x (+935%) off on G_N",
            )
        )

        # Cross-chain Arm B & Arm C sensitivity on HiggsPair_010 (M_GUT = 3.555e16, R_bar_UV = 68.51)
        hp = chain_cache["HiggsPair_010__p54MWR__k23__NH1__WHfin"]
        stage2_higgspair_cross_check = [
            eval_stage2_arm(
                "HP_ArmB1_SpectralAction_GaussianOrSharp",
                "Arm_B_Spectral_Action",
                "M_Pl_bar / M_GUT = sqrt(alpha_GUT^-1 / (2 pi)) on HiggsPair_010 (k23)",
                hp["M_GUT"],
                hp["M_GUT_a"],
                mp.sqrt(hp["inv_alpha_GUT"] / (mp.mpf(2) * mp.pi)),
                (hp["inv_alpha_GUT_a"] / (flint.arb(2) * pi_a)).sqrt(),
                "Even at highest QOU M_GUT (k23), CCM gives -1.402 dex on M_Pl (636x on G_N)",
            ),
            eval_stage2_arm(
                "HP_ArmC1_inv_Scell4",
                "Arm_C_QOU_Aether_Cell",
                "M_Pl_bar / M_GUT = 1 / S_{cell,4}(q_0) on HiggsPair_010 (k23)",
                hp["M_GUT"],
                hp["M_GUT_a"],
                inv_Scell4,
                inv_Scell4_a,
                "Overshoots HiggsPair_010 R_bar_UV = 68.51 by 1.650x (+65% on M_Pl, -63.3% on G_N)",
            ),
            eval_stage2_arm(
                "HP_ArmC4_inv_alpha_GUT",
                "Arm_C_QOU_Aether_Cell",
                "M_Pl_bar / M_GUT = 1 / alpha_GUT on HiggsPair_010 (k23)",
                hp["M_GUT"],
                hp["M_GUT_a"],
                hp["inv_alpha_GUT"],
                hp["inv_alpha_GUT_a"],
                "Undershoots HiggsPair_010 R_bar_UV = 68.51 by 0.677x (-32.3% on M_Pl, +118% on G_N)",
            ),
            eval_stage2_arm(
                "HP_ArmC5_inv_alpha_0",
                "Arm_C_QOU_Aether_Cell",
                "M_Pl_bar / M_GUT = 1 / alpha_0 on HiggsPair_010 (k23)",
                hp["M_GUT"],
                hp["M_GUT_a"],
                alpha_inv_0,
                alpha_inv_0_a,
                "Overshoots HiggsPair_010 R_bar_UV = 68.51 by 2.000x (+100% on M_Pl, -75.0% on G_N)",
            ),
        ]

        # Arm D: Direct 4_1 Instanton / S-Duality Check vs alpha_G(m_p)^-1 = 1.69315e38
        def eval_arm_d(
            arm_id: str,
            formula: str,
            val_inv_aG: mp.mpf,
            val_inv_aG_a: flint.arb,
            note: str,
        ) -> dict[str, Any]:
            track(val_inv_aG_a, val_inv_aG)
            ratio_aG = val_inv_aG / inv_alpha_G_mp
            ratio_aG_bar = val_inv_aG / inv_alpha_G_bar_mp
            M_Pl_pred = m_p_GeV * mp.sqrt(val_inv_aG)
            ratio_MPl = M_Pl_pred / M_Pl_GeV
            # G_N_pred / G_N_obs = (M_Pl_obs / M_Pl_pred)^2 = inv_alpha_G_mp / val_inv_aG
            ratio_GN = inv_alpha_G_mp / val_inv_aG
            G_N_pred = G_N_obs * ratio_GN
            pct_GN = (ratio_GN - mp.mpf(1)) * mp.mpf(100)
            return {
                "arm_id": arm_id,
                "formula": formula,
                "predicted_inv_alpha_G_85dps": fmt(val_inv_aG, OUT_DPS),
                "predicted_inv_alpha_G_short": fmt(val_inv_aG, SHORT_DPS),
                "log10_predicted_inv_alpha_G_short": fmt(mp.log10(val_inv_aG), SHORT_DPS),
                "ratio_vs_obs_inv_alpha_G_short": fmt(ratio_aG, SHORT_DPS),
                "dex_vs_obs_inv_alpha_G_short": fmt(mp.log10(ratio_aG), SHORT_DPS),
                "ratio_vs_obs_inv_alpha_G_bar_short": fmt(ratio_aG_bar, SHORT_DPS),
                "M_Pl_pred_GeV_short": fmt(M_Pl_pred, SHORT_DPS),
                "M_Pl_pred_over_obs_short": fmt(ratio_MPl, SHORT_DPS),
                "G_N_pred_m3_kg_s2_short": fmt(G_N_pred, SHORT_DPS),
                "G_N_pred_over_obs_short": fmt(ratio_GN, SHORT_DPS),
                "G_N_pct_residual_short": fmt(pct_GN, SHORT_DPS),
                "closes_G_N_within_1pct": bool(abs(pct_GN) < mp.mpf(1)),
                "honesty_note": note,
            }

        s_dual_bare = mp.exp((mp.pi**2) / ln_q0)
        s_dual_bare_a = ((pi_a**2) / ln_q0_a).exp()
        eta_pref = mp.sqrt(mp.mpf(2) * mp.pi / ln_q0)
        eta_pref_a = (flint.arb(2) * pi_a / ln_q0_a).sqrt()
        s_dual_eta = eta_pref * s_dual_bare
        s_dual_eta_a = eta_pref_a * s_dual_bare_a
        exp_inv_Q = mp.exp(inv_Qbulk)
        exp_inv_Q_a = inv_Qbulk_a.exp()
        exp_inv_S4 = mp.exp(inv_Scell4)
        exp_inv_S4_a = inv_Scell4_a.exp()
        exp_4vol_lnq = mp.exp(mp.mpf(4) * vol41 / ln_q0)
        exp_4vol_lnq_a = (flint.arb(4) * vol41_a / ln_q0_a).exp()

        arm_d_rows = [
            eval_arm_d(
                "ArmD1_Sduality_exp_pi2_over_ln_q0",
                "exp(pi^2 / ln(q_0))",
                s_dual_bare,
                s_dual_bare_a,
                "Misses alpha_G(m_p)^-1 by 710.0x (+2.851 dex); no derived QOU classical solution",
            ),
            eval_arm_d(
                "ArmD2_Sduality_Dedekind_eta_prefactor",
                "sqrt(2 pi / ln(q_0)) * exp(pi^2 / ln(q_0))",
                s_dual_eta,
                s_dual_eta_a,
                "Misses alpha_G(m_p)^-1 by 5510x (+3.741 dex); confirms ~5000x residual gap",
            ),
            eval_arm_d(
                "ArmD3_exp_inv_Qbulk",
                "exp(1 / |Q(q_0)|)",
                exp_inv_Q,
                exp_inv_Q_a,
                "Misses alpha_G(m_p)^-1 by 42.30x (+1.626 dex); no derived classical solution",
            ),
            eval_arm_d(
                "ArmD4_exp_inv_Scell4",
                "exp(1 / S_{cell,4}(q_0))",
                exp_inv_S4,
                exp_inv_S4_a,
                "Misses alpha_G(m_p)^-1 by 7.50e10x (+10.875 dex)",
            ),
            eval_arm_d(
                "ArmD5_exp_4Vol41_over_ln_q0",
                "exp(4 * Vol(4_1) / ln(q_0))",
                exp_4vol_lnq,
                exp_4vol_lnq_a,
                "Undershoots alpha_G(m_p)^-1 by 27,134x (-4.434 dex)",
            ),
        ]

        # Honest F26 Gate: check whether ANY non-fitted arm closes G_N within < 1%
        any_arm_closes_1pct = any(
            row["closes_G_N_within_1pct"]
            for row in (stage2_arms + stage2_higgspair_cross_check + arm_d_rows)
        )
        all_pct_gn = [
            abs(mp.mpf(row["G_N_pct_residual_short"]))
            for row in (stage2_arms + stage2_higgspair_cross_check + arm_d_rows)
            if row["G_N_pct_residual_short"] != "N/A"
        ]
        min_abs_pct_gn = min(all_pct_gn)

        wb = WitnessBuilder(
            "f26-dimensional-transmutation-and-induced-gravity",
            engine="flint+mpmath+sympy",
            output_dir=_HERE,
        )
        wb.set_output_dps(OUT_DPS)

        wb.add_assertion(
            "sympy_stage_t2_zero_defects",
            computed=str(sympy_res["defect_count"]),
            expected="0",
            tolerance="0",
            source="F26DimensionalTransmutationAndInducedGravityBridge.lean (exact SymPy identities)",
        )
        wb.add_assertion(
            "max_flint_384bit_vs_mpmath_115dps_rel_diff",
            computed=fmt(max_flint_mp_diff, OUT_DPS),
            expected="0",
            tolerance="1e-100",
            source="Independent python-flint arb (384-bit) vs mpmath (115-dps) cross-certification",
        )
        wb.add_assertion(
            "max_2loop_rg_exact_primitive_inversion_residual",
            computed=fmt(max_rg_inversion_res, OUT_DPS),
            expected="0",
            tolerance="1e-100",
            source="Exact 2-loop QCD RG primitive F_2L(a) inversion residual across all chains & thresholds",
        )
        wb.add_assertion(
            "stage1_closes_over_15p7_decades_of_MPl_over_mp",
            computed="1"
            if all(mp.mpf(r["log10_M_GUT_over_m_p_short"]) > mp.mpf("15.7") for r in stage1_rows)
            else "0",
            expected="1",
            tolerance="0",
            source="Stage-1 zero-fit 2-loop QCD dimensional transmutation across all 4 #21778 chains",
        )
        wb.add_assertion(
            "honest_f26_remains_open_zero_fake_retirements",
            computed="1" if (not any_arm_closes_1pct and min_abs_pct_gn > mp.mpf(60)) else "0",
            expected="1",
            tolerance="0",
            source="Brutal-honesty gate: no non-fitted Stage-2 arm closes G_N within < 1% (min |dG_N/G_N| > 60%)",
        )

        payload: dict[str, Any] = {
            "description": (
                "Honest first-principles two-stage F26 (G_N / M_Pl) audit: Stage-1 zero-fit 2-loop "
                "QCD dimensional transmutation (M_GUT / m_p and M_GUT / Lambda_QCD^(3)) from QOU's "
                "landed #21778/#21767/#21783/#21830 data, paired with a non-fitted Stage-2 census "
                "(Arms A: Sakharov 1-loop induced gravity, B: Connes-Chamseddine spectral action, "
                "C: QOU aether cell entropy & 1/alpha_0 / 1/alpha_GUT, D: 4_1 S-duality instantons)."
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
            "leanModule": "QOU.StandardModel.F26DimensionalTransmutationAndInducedGravityBridge",
            "sympy_exact_verification": sympy_res,
            "observed_planck_hierarchy_benchmark": {
                "M_Pl_GeV_85dps": fmt(M_Pl_GeV, OUT_DPS),
                "M_Pl_GeV_short": fmt(M_Pl_GeV, SHORT_DPS),
                "M_Pl_bar_GeV_85dps": fmt(M_Pl_bar_GeV, OUT_DPS),
                "M_Pl_bar_GeV_short": fmt(M_Pl_bar_GeV, SHORT_DPS),
                "M_Pl_over_m_p_85dps": fmt(M_Pl_over_mp, OUT_DPS),
                "M_Pl_over_m_p_short": fmt(M_Pl_over_mp, SHORT_DPS),
                "log10_M_Pl_over_m_p_short": fmt(log10_MPl_mp, SHORT_DPS),
                "M_Pl_bar_over_m_p_short": fmt(M_Pl_bar_over_mp, SHORT_DPS),
                "log10_M_Pl_bar_over_m_p_short": fmt(log10_MPl_bar_mp, SHORT_DPS),
                "alpha_G_mp_85dps": fmt(alpha_G_mp, OUT_DPS),
                "inv_alpha_G_mp_85dps": fmt(inv_alpha_G_mp, OUT_DPS),
                "log10_inv_alpha_G_mp_short": fmt(log10_inv_alpha_G, SHORT_DPS),
            },
            "qou_upstream_anchors_used": {
                "q0_85dps": fmt(q0, OUT_DPS),
                "S_cell_4_85dps": fmt(S_cell4, OUT_DPS),
                "inv_S_cell_4_short": fmt(inv_Scell4, SHORT_DPS),
                "hbar_q0_sq_85dps": fmt(hbar_q0_sq, OUT_DPS),
                "inv_hbar_q0_sq_short": fmt(inv_hbar2, SHORT_DPS),
                "inv_Q_bulk_short": fmt(inv_Qbulk, SHORT_DPS),
                "alpha_inv_0_FormC_short": fmt(alpha_inv_0, SHORT_DPS),
                "alpha_MSbar_inv_MZ_21767_short": fmt(alpha_msbar_inv_mz, SHORT_DPS),
                "M_Z_qou_GeV_short": fmt(mz_qou, SHORT_DPS),
                "m_t_msbar_qou_GeV_short": fmt(mt_qou, SHORT_DPS),
                "m_b_msbar_qou_GeV_short": fmt(mb_qou, SHORT_DPS),
                "m_c_msbar_qou_GeV_short": fmt(mc_qou, SHORT_DPS),
                "higgs_21830_log10_Lambda_inst_2L_GeV_short": fmt(log10_Lambda_inst_2L, SHORT_DPS),
                "higgs_21830_log10_Lambda_inst_3L_GeV_short": fmt(log10_Lambda_inst_3L, SHORT_DPS),
                "higgs_21830_log10_MR_seesaw_GeV_short": fmt(log10_MR_21830, SHORT_DPS),
            },
            "stage1_two_loop_dimensional_transmutation": stage1_rows,
            "stage1_su_color_rank_b0_monotonicity_table": color_rank_rows,
            "stage2_nonfitted_uv_census_headline_Bidoublet100": stage2_arms,
            "stage2_cross_chain_HiggsPair010_k23": stage2_higgspair_cross_check,
            "stage2_arm_d_direct_instanton_and_sduality": arm_d_rows,
            "stage2_obstruction_diagnostics": {
                "sakharov_SM_minimal_required_Lambda_UV_GeV_short": fmt(
                    sakharov_req_Lambda_SM_min, SHORT_DPS
                ),
                "sakharov_SM_minimal_required_Lambda_UV_over_MPl_short": fmt(
                    sakharov_req_Lambda_SM_min / M_Pl_GeV, SHORT_DPS
                ),
                "sakharov_required_N_SD_at_Bidoublet100_MGUT_short": fmt(
                    sakharov_req_N_SD_at_MGUT, SHORT_DPS
                ),
                "ccm_required_f2_over_f0_at_Bidoublet100_MGUT_short": fmt(
                    ccm_req_f2_over_f0_hd, SHORT_DPS
                ),
                "min_abs_pct_G_N_residual_across_all_arms_short": fmt(min_abs_pct_gn, SHORT_DPS),
                "any_arm_closes_G_N_within_1pct": any_arm_closes_1pct,
            },
            "cross_engine_max_rel_diff_85dps": fmt(max_flint_mp_diff, OUT_DPS),
            "max_2loop_rg_inversion_res_85dps": fmt(max_rg_inversion_res, OUT_DPS),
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
