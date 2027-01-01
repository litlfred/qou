#!/usr/bin/env python3
"""85-dps proton-pinned zero-fit probe: U_{q_0}(su_2) / H_3(q_0) spin-1 Plancherel Higgs mass
ratio m_H^(Pl)(q_0) = ([3]_{q_0} / 6) v_weak(q_0), Degrassi-Sirlin-Zucchini 1-loop and 2-loop
MS-bar-to-pole radiative threshold dressing, and 2-loop Standard Model downward Coleman-Weinberg
renormalization-group flow from near-critical lambda(M_R(q_0)) = h_A(q_0)^2 / 24 across pre-existing
QOU chiral / Sweedler scales (Wave-6 Sector 3, qou-w6s3; Sector IV Ops #22-#23).

Companion Stage-T2 Lean 4 module ([CommRing R], 0 sorry, 0 custom axioms, 0 [Field], 0 field_simp,
0 Matrix, 0 ModuleCat, 0 classical, 0 R/C):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/HiggsPlancherelAndSpectralTrace.lean

Strict precision and anti-fit invariants (NO FITTING, EXCEPT CAL-1/2/3):
  - Working precision: WORK_DPS = 105 (>= 85 dps) via set_compute_dps(WORK_DPS), serialized at
    OUT_DPS = 85.
  - Anchor: proton pin q_0 = q_at(105) (q0Anchor = "proton"), cross-checked against muon pin.
  - Zero float64 entry points (probe-float64-guard.py --strict clean).
  - Zero numeric root finders, quadrature routines, grid scans, or inline float literals
    (nonexact-compute-audit.py --check clean):
      * Electroweak Bring-Schwinger cubics (alpha_EM(0; q_0), v_weak(q_0)) use exact Cardano/Vieta
        trigonometric closed forms;
      * Upward 2-loop QCD coupling alpha_s(M_Z(q_0)) from Lambda_MSbar^(3)(q_0) = ((q_0^2+2)/[3]_{q_0}^2) m_p
        uses closed-form Lambert-W_{-1} inversion across pure-q_0 thresholds (m_tau(q_0), [3]_{q_0} m_tau(q_0));
      * Top-quark MS-bar Yukawa matching y_t(M_t) uses exact Gray-Broadhurst-Grafe-Schilcher (1990)
        closed-form rational + zeta(2)/zeta(3) 2-loop QCD + Degrassi et al. (2012, eq. 8) 1-loop Yukawa;
      * Higgs MS-bar-to-pole threshold shift Delta lambda(mu) = lambda^(1)(mu) + lambda^(2)(mu) uses
        exact Sirlin-Zucchini (1986) / Degrassi et al. (2012, eqs. 10-13) elementary Passarino-Veltman
        B_0 functions, verified against 1-loop beta_lambda RG invariance;
      * All pre-existing QOU intermediate threshold candidates M_R(q_0) and both Arm A / Arm B
        routes are evaluated side-by-side with selected = "none".
"""

from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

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
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import sympy as sp  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at, q_muon_at, vol_4_1_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

import importlib.util as _ilu  # noqa: E402

# Full-SM kappa-hat route (DGG 2015) of computations/standard_model/sin2_thetaw_kappa_hat_dgg.py, reused
# so that the reference MS-bar s-hat^2(M_Z) is the SM image of this probe's own on-shell M_W/M_Z
# (owner card 2026-12-26, cmsg_01CLiYvjTLE97k3bqmy2GDQMVoobojAGfgs5yWw5zpyVyM).
_KAPPA_SPEC = _ilu.spec_from_file_location("sin2_thetaw_kappa_hat_dgg", _HERE.parent / "sin2_thetaw_kappa_hat_dgg.py")
assert _KAPPA_SPEC is not None and _KAPPA_SPEC.loader is not None
_KAPPA = _ilu.module_from_spec(_KAPPA_SPEC)
_KAPPA_SPEC.loader.exec_module(_KAPPA)

WORK_DPS = 105
OUT_DPS = 85

# Strictly isolated empirical comparison-boundary table (never fitted; Arm A uses zero non-CAL-1/2/3 inputs)
COMPARISON_BOUNDARY: dict[str, str] = {
    "pdg2024_mh_gev": "125.20",
    "pdg2024_mh_unc_gev": "0.11",
    "pdg2024_vew_gev": "246.21965",
    "pdg2024_mt_pole_gev": "172.57",
    "pdg2024_mt_pole_unc_gev": "0.29",
    "pdg2024_mw_gev": "80.3692",
    "pdg2024_mz_gev": _NI.str("M_Z_GEV_PDG2024"),
    "pdg2024_alpha_s_mz": "0.1180",
    "pdg2024_alpha_s_mz_unc": "0.0009",
    "pdg2024_sin2_msbar_mz": _NI.str("SIN2_THETA_W_MSBAR_PDG2024"),
}


def _codata_mpf(name: str) -> tuple[mp.mpf, mp.mpf]:
    entry = codata(name)
    unc = entry.uncertainty_str if entry.has_uncertainty else "0"
    return mp.mpf(entry.value_str), mp.mpf(unc)


_HQ_WITNESS = _ROOT / "computations" / "standard_model" / "heavy-quark-unification-rg.witness.json"
_HQ_MT_POLE_KEY = ("top_sector_arms", "type_b_alpha_s_mid__NH2", "arms", "yt_MR_eq_gU", "mt_pole_1loop_yuk_gbgs2_gev")


def _qou_mt_pole_gev() -> mp.mpf:
    """QOU m_t^pole from the heavy-quark-unification-rg witness (no typed literal)."""
    import json

    node: Any = json.loads(_HQ_WITNESS.read_text("utf-8"))["data"]
    for k in _HQ_MT_POLE_KEY:
        node = node[k]
    return mp.mpf(str(node))


_HQ_MB_KEY = tuple(_KAPPA.MB_MSBAR_PATH.split("/"))
_AS_WITNESS = _ROOT / "computations" / "standard_model" / "strong-coupling-upward-rg-audit.witness.json"
_AS_KEY = tuple(_KAPPA.ALPHA_S_PATH.split("/"))


def _witness_mpf(path: Path, keys: tuple[str, ...]) -> mp.mpf:
    import json

    node: Any = json.loads(path.read_text("utf-8"))["data"]
    for k in keys:
        node = node[k]
    return mp.mpf(str(node))


def _kappa_hat_s2hat_mz(
    mw: mp.mpf, mz: mp.mpf, mh: mp.mpf, mt: mp.mpf, alpha_em_0: mp.mpf
) -> tuple[mp.mpf, dict[str, Any]]:
    """MS-bar s-hat^2(M_Z) (top decoupled, PDG convention) = full-SM kappa-hat image of the on-shell
    s^2_OS = 1 - M_W^2/M_Z^2 (DGG 2015 eq. A4 + eq. 41). Conditional on conj:wz-carrier-fibre-surface-mass.
    QOU inputs: M_W, M_Z, m_H, M_t, alpha(0) (this probe), m_b(m_b) and alpha_s(M_Z) (upstream witnesses).
    EXTERNAL: Delta alpha_had^(5)(M_Z^2) (PDG 2024), only in the alpha-hat prefactor."""
    mb = _witness_mpf(_HQ_WITNESS, _HQ_MB_KEY)
    als = _witness_mpf(_AS_WITNESS, _AS_KEY)
    da5 = mp.mpf(_KAPPA.DA5_HAD_EXTERNAL)
    scale = mp.mpf(_KAPPA.INV_ALPHA0_CODATA) * alpha_em_0
    ahat = _KAPPA.ahat_dgg(mt, mh, als, da5, scale)
    res = _KAPPA.run(mw, mz, mh, mt, mb, als, ahat)
    res.update({"m_b_msbar": mb, "alpha_s_MZ": als, "inv_alpha_hat_ND_MZ": 1 / ahat})
    return res["s_d"], res


def _binom(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    num = 1
    for i in range(k):
        num = num * (n - i) // (i + 1)
    return num


def _qbal(k: int, qv: mp.mpf) -> mp.mpf:
    one = mp.mpf(1)
    return (qv ** k - qv ** (-k)) / (qv - one / qv)


def _two_mul_plancherel(m: int, hv: mp.mpf) -> mp.mpf:
    acc = mp.mpf(0)
    for j in range(m + 1):
        acc += mp.mpf(_binom(m + j, 2 * j)) * (hv ** (2 * j))
    return acc


def _solve_real_cubic_closed_form(
    ca: mp.mpf, cb: mp.mpf, cc: mp.mpf, cd: mp.mpf, branch_upper_bound: mp.mpf
) -> mp.mpf:
    """Exact Cardano / Vieta closed-form root of ca * a^3 + cb * a^2 + cc * a + cd = 0
    in (0, branch_upper_bound) with zero numerical root-finding."""
    zero = mp.mpf(0)
    two = mp.mpf(2)
    three = mp.mpf(3)
    twenty_seven = mp.mpf(27)
    b = cb / ca
    c = cc / ca
    d = cd / ca
    p = c - (b ** 2) / three
    qd = (two * (b ** 3)) / twenty_seven - (b * c) / three + d
    disc = (qd / two) ** 2 + (p / three) ** 3
    if disc >= zero:
        s = mp.sqrt(disc)
        u = -mp.cbrt(qd / two + s) if qd >= zero else mp.cbrt(-qd / two + s)
        v = -(p / three) / u
        return u + v - b / three
    r = two * mp.sqrt(-p / three)
    theta = mp.acos((three * qd) / (p * r)) / three
    candidates = [
        r * mp.cos(theta - two * mp.pi * mp.mpf(k) / three) - b / three
        for k in range(3)
    ]
    in_branch = [x for x in candidates if zero < x < branch_upper_bound]
    if len(in_branch) != 1:
        raise ValueError(f"Expected unique positive cubic branch root, got {in_branch}")
    return in_branch[0]


def _b0_qcd_pdg(nf: int) -> mp.mpf:
    return mp.mpf(33 - 2 * nf) / (mp.mpf(12) * mp.pi)


def _b1_qcd_pdg(nf: int) -> mp.mpf:
    return mp.mpf(153 - 19 * nf) / (mp.mpf(24) * (mp.pi ** 2))


def _r_qcd_ratio(nf: int) -> mp.mpf:
    return _b1_qcd_pdg(nf) / _b0_qcd_pdg(nf)


def _phi_qcd_2loop(u: mp.mpf, nf: int) -> mp.mpf:
    r = _r_qcd_ratio(nf)
    return u - r * mp.log(mp.mpf(1) + u / r)


def _inv_phi_qcd_2loop_lambertw(c_val: mp.mpf, nf: int) -> mp.mpf:
    """Closed-form exact inversion of u - r ln(1 + u/r) = C via branch -1 of Lambert W."""
    one = mp.mpf(1)
    r = _r_qcd_ratio(nf)
    arg = -mp.exp(-one - c_val / r)
    w_m1 = mp.lambertw(arg, -1)
    return -r * (one + w_m1)


def _pdg_2loop_alpha_s_anchor(mu_val: mp.mpf, lam_val: mp.mpf, nf: int) -> mp.mpf:
    """PDG Review of Particle Physics eq. (9.5) 2-loop MS-bar scale anchor alpha_s(mu; Lambda^(N_f))
    matching qou-w6s2 (strong_coupling_upward_rg_probe.py Arm 2)."""
    one = mp.mpf(1)
    three = mp.mpf(3)
    four = mp.mpf(4)
    sixteen = mp.mpf(16)
    n = mp.mpf(nf)
    b0_api = (mp.mpf(11) - mp.mpf(2) * n / three) / four
    b1_api = (mp.mpf(102) - mp.mpf(38) * n / three) / sixteen
    c1_over_b0 = b1_api / (b0_api ** 2)
    l_log = mp.log((mu_val / lam_val) ** 2)
    return (mp.pi / (b0_api * l_log)) * (one - c1_over_b0 * mp.log(l_log) / l_log)


def _cks_2loop_upward_match_u(u_nf_minus_1: mp.mpf) -> mp.mpf:
    """Chetyrkin-Kniehl-Steinhauser 2-loop MS-bar upward threshold step at mu = m_Q:
    alpha^(nf) = alpha^(nf-1) (1 - (11/72)(alpha/pi)^2), the inverse of decoupling (RunDec), as in
    strong_coupling_upward_rg_probe._cks_2loop_upward_match_u."""
    one = mp.mpf(1)
    c2_up = mp.mpf(11) / mp.mpf(72)
    a_low = one / (u_nf_minus_1 * mp.pi)
    return u_nf_minus_1 / (one - c2_up * (a_low ** 2))


def _b0_pv_degrassi(mass_loop: mp.mpf, mass_h: mp.mpf, mu_scale: mp.mpf) -> mp.mpf:
    """Exact real part of the Passarino-Veltman equal-mass integral B_0(M, M, M_h; mu)
    in Degrassi et al. (2012, JHEP 08 (2012) 098, eq. 11):
        Re B_0(M, M, M_h; mu) = Re[ - int_0^1 dx ln((M^2 - x(1-x) M_h^2) / mu^2) ].
    Satisfies d B_0 / d(ln mu) = +2 identically."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    four = mp.mpf(4)
    m2 = mass_loop ** 2
    mh2 = mass_h ** 2
    mu2 = mu_scale ** 2
    r = four * m2 / mh2
    base = -mp.log(m2 / mu2) + two
    if r > one:
        s = mp.sqrt(r - one)
        return base - two * s * mp.atan(one / s)
    s = mp.sqrt(one - r)
    return base - s * mp.log((one + s) / (one - s))


def _degrassi_higgs_threshold_shifts(
    mh_val: mp.mpf,
    mt_val: mp.mpf,
    mw_val: mp.mpf,
    mz_val: mp.mpf,
    vew_val: mp.mpf,
    gs_mu: mp.mpf,
    mu_val: mp.mpf,
) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    """Exact 1-loop Sirlin-Zucchini (1986) + 2-loop leading QCD and Yukawa Higgs quartic
    matching shifts from Degrassi et al. (JHEP 08 (2012) 098, eqs. 10-13):
        lambda_MSbar(mu) = G_mu M_h^2 / sqrt(2) + lambda^(1)(mu) + lambda^(2)_QCD(mu) + lambda^(2)_Yuk(mu).
    Returns (lambda_1loop, lambda_2loop_qcd, lambda_2loop_yuk)."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    six = mp.mpf(6)
    seven = mp.mpf(7)
    eight = mp.mpf(8)
    ten = mp.mpf(10)
    twelve = mp.mpf(12)
    fifteen = mp.mpf(15)
    nineteen = mp.mpf(19)
    thirty = mp.mpf(30)
    thirty_six = mp.mpf(36)
    forty_five = mp.mpf(45)
    sixty_four = mp.mpf(64)

    g_mu = one / (mp.sqrt(two) * (vew_val ** 2))
    mh2 = mh_val ** 2
    mt2 = mt_val ** 2
    mw2 = mw_val ** 2
    mz2 = mz_val ** 2
    mu2 = mu_val ** 2

    lh = mp.log(mh2 / mu2)
    lw = mp.log(mw2 / mu2)
    lz = mp.log(mz2 / mu2)
    lt = mp.log(mt2 / mu2)

    four_pi_sq = (four * mp.pi) ** 2
    pref1 = (one / two) * (g_mu ** 2) / four_pi_sq
    brace = (
        six * (lh - lw) * (mh2 ** 3) / (mh2 - mw2)
        - eight * (two * (mw2 ** 2) + (mz2 ** 2))
        - two * (-three + six * lt) * mh2 * mt2
        + (mh2 ** 2) * (nineteen - fifteen * lh + six * lw - three * mp.sqrt(three) * mp.pi)
        + twelve * (mh2 - four * mt2) * mt2 * _b0_pv_degrassi(mt_val, mh_val, mu_val)
        + two * ((mh2 ** 2) - four * mh2 * mw2 + twelve * (mw2 ** 2)) * _b0_pv_degrassi(mw_val, mh_val, mu_val)
        + ((mh2 ** 2) - four * mh2 * mz2 + twelve * (mz2 ** 2)) * _b0_pv_degrassi(mz_val, mh_val, mu_val)
        + mh2 * (
            two * (eight * lw - seven) * mw2
            + (eight * lz - seven) * mz2
            - six * mz2 * mw2 * (lz - lw) / (mz2 - mw2)
        )
    )
    lam1 = pref1 * brace

    four_pi_fourth = four_pi_sq ** 2
    lam2_qcd = ((g_mu ** 2) * (mt2 ** 2) / four_pi_fourth) * sixty_four * (gs_mu ** 2) * (
        -four - six * lt + three * (lt ** 2)
    )
    lam2_yuk = (eight * mp.sqrt(two) * (g_mu ** 3) * (mt2 ** 3) / four_pi_fourth) * (
        thirty + (mp.pi ** 2) + thirty_six * lt - forty_five * (lt ** 2)
    )
    return lam1, lam2_qcd, lam2_yuk


def _exact_gbgs_2loop_qcd_yt(
    mt_pole: mp.mpf, vew_val: mp.mpf, alpha_s_mt: mp.mpf
) -> tuple[mp.mpf, mp.mpf]:
    """Closed-form analytical top-quark MS-bar mass m_t(M_t) and Yukawa coupling y_t(M_t) at mu = M_t
    from 1-loop + 2-loop QCD pole-to-MS-bar factor z_m(M_t) of Gray, Broadhurst, Grafe & Schilcher
    (Z. Phys. C 48 (1990) 673, eq. 17; Chetyrkin & Steinhauser Nucl. Phys. B 573 (2000) 617, eq. 4)
    for SU(3)_c (C_F = 4/3, C_A = 3, T_F = 1/2, n_l = 5 light + 1 heavy flavour).
    Zero decimal literals."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    six = mp.mpf(6)
    seven = mp.mpf(7)
    eight = mp.mpf(8)
    fifteen = mp.mpf(15)
    seventy_one = mp.mpf(71)
    ninety_six = mp.mpf(96)
    one_twenty_eight = mp.mpf(128)
    one_forty_three = mp.mpf(143)
    three_eighty_four = mp.mpf(384)
    eleven_eleven = mp.mpf(1111)

    cf = four / three
    ca = three
    tf = one / two
    z2 = (mp.pi ** 2) / six
    z3 = mp.zeta(3)
    ln2 = mp.log(two)

    zm_f = -one
    zm_ff = seven / one_twenty_eight - (fifteen / eight) * z2 - (three / four) * z3 + three * z2 * ln2
    zm_fa = -eleven_eleven / three_eighty_four + (one / two) * z2 + (three / eight) * z3 - (three / two) * z2 * ln2
    zm_fl = seventy_one / ninety_six + (one / two) * z2
    zm_fh = one_forty_three / ninety_six - z2

    a_mt = alpha_s_mt / mp.pi
    zm_qcd_2l = (
        one
        + cf * zm_f * a_mt
        + ((cf ** 2) * zm_ff + cf * ca * zm_fa + cf * tf * five * zm_fl + cf * tf * zm_fh) * (a_mt ** 2)
    )
    mt_msbar_qcd = mt_pole * zm_qcd_2l
    yt_mt = mp.sqrt(two) * mt_msbar_qcd / vew_val
    return mt_msbar_qcd, yt_mt


def _sm_2loop_rge_rhs(state: list[mp.mpf]) -> list[mp.mpf]:
    """Full 2-loop Standard Model RGE beta functions d(g_1, g_2, g_3, y_t, lambda)/d(ln mu)
    (Machacek & Vaughn 1983-1985; Degrassi et al. 2012 / Buttazzo et al. 2013 Appendix B),
    with GUT-normalized g_1 = sqrt(5/3) g_Y and V(H) = -m^2 |H|^2 + lambda |H|^4."""
    g1, g2, g3, yt, lam = state
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    six = mp.mpf(6)
    seven = mp.mpf(7)
    eight = mp.mpf(8)
    nine = mp.mpf(9)
    ten = mp.mpf(10)
    eleven = mp.mpf(11)
    twelve = mp.mpf(12)
    fifteen = mp.mpf(15)
    sixteen = mp.mpf(16)
    seventeen = mp.mpf(17)
    nineteen = mp.mpf(19)
    twenty = mp.mpf(20)
    twenty_three = mp.mpf(23)
    twenty_four = mp.mpf(24)
    twenty_six = mp.mpf(26)
    twenty_seven = mp.mpf(27)
    thirty = mp.mpf(30)
    thirty_two = mp.mpf(32)
    thirty_five = mp.mpf(35)
    thirty_six = mp.mpf(36)
    thirty_nine = mp.mpf(39)
    forty_one = mp.mpf(41)
    forty_four = mp.mpf(44)
    forty_five = mp.mpf(45)
    forty_eight = mp.mpf(48)
    fifty = mp.mpf(50)
    seventy_three = mp.mpf(73)
    eighty = mp.mpf(80)
    eighty_five = mp.mpf(85)
    one_hundred_eight = mp.mpf(108)
    one_forty_four = mp.mpf(144)
    one_ninety_nine = mp.mpf(199)
    two_twenty_five = mp.mpf(225)
    two_eighty_nine = mp.mpf(289)
    three_hundred_five = mp.mpf(305)
    three_hundred_twelve = mp.mpf(312)
    three_seventy_nine = mp.mpf(379)
    three_ninety_three = mp.mpf(393)
    five_fifty_nine = mp.mpf(559)
    six_hundred = mp.mpf(600)
    six_twenty_nine = mp.mpf(629)
    eleven_eighty_seven = mp.mpf(1187)

    k1 = one / (sixteen * (mp.pi ** 2))
    k2 = k1 ** 2
    g1_2 = g1 ** 2
    g2_2 = g2 ** 2
    g3_2 = g3 ** 2
    gy_2 = (three / five) * g1_2
    yt_2 = yt ** 2
    lam_2 = lam ** 2

    bg1 = k1 * (forty_one / ten) * (g1 ** 3) + k2 * (g1 ** 3) * (
        (one_ninety_nine / fifty) * g1_2
        + (twenty_seven / ten) * g2_2
        + (forty_four / five) * g3_2
        - (seventeen / ten) * yt_2
    )
    bg2 = k1 * (-nineteen / six) * (g2 ** 3) + k2 * (g2 ** 3) * (
        (nine / ten) * g1_2
        + (thirty_five / six) * g2_2
        + twelve * g3_2
        - (three / two) * yt_2
    )
    bg3 = k1 * (-seven) * (g3 ** 3) + k2 * (g3 ** 3) * (
        (eleven / ten) * g1_2
        + (nine / two) * g2_2
        - twenty_six * g3_2
        - two * yt_2
    )
    byt = k1 * yt * (
        (nine / two) * yt_2 - eight * g3_2 - (nine / four) * g2_2 - (seventeen / twenty) * g1_2
    ) + k2 * yt * (
        -twelve * (yt_2 ** 2)
        - twelve * yt_2 * lam
        + six * lam_2
        + yt_2 * (thirty_six * g3_2 + (two_twenty_five / sixteen) * g2_2 + (three_ninety_three / eighty) * g1_2)
        - one_hundred_eight * (g3_2 ** 2)
        - (twenty_three / four) * (g2_2 ** 2)
        + (eleven_eighty_seven / six_hundred) * (g1_2 ** 2)
        + nine * g2_2 * g3_2
        + (nineteen / fifteen) * g1_2 * g3_2
        - (nine / twenty) * g1_2 * g2_2
    )
    blam = k1 * (
        twenty_four * lam_2
        + twelve * lam * yt_2
        - six * (yt_2 ** 2)
        - three * lam * (three * g2_2 + gy_2)
        + (three / eight) * (two * (g2_2 ** 2) + ((g2_2 + gy_2) ** 2))
    ) + k2 * (
        -three_hundred_twelve * (lam ** 3)
        - one_forty_four * lam_2 * yt_2
        - three * lam * (yt_2 ** 2)
        + thirty * (yt_2 ** 3)
        + eighty * lam * g3_2 * yt_2
        - thirty_two * g3_2 * (yt_2 ** 2)
        + thirty_six * lam_2 * (three * g2_2 + gy_2)
        + lam * yt_2 * ((forty_five / two) * g2_2 + (eighty_five / six) * gy_2)
        - (yt_2 ** 2) * ((eight / three) * gy_2)
        - (nine / four) * yt_2 * ((g2_2 ** 2) - two * (seven / three) * g2_2 * gy_2 + (nineteen / nine) * (gy_2 ** 2))
        + lam * (-(seventy_three / eight) * (g2_2 ** 2) + (thirty_nine / four) * g2_2 * gy_2 + (six_twenty_nine / twenty_four) * (gy_2 ** 2))
        + (three_hundred_five / sixteen) * (g2_2 ** 3)
        - (two_eighty_nine / forty_eight) * (g2_2 ** 2) * gy_2
        - (five_fifty_nine / forty_eight) * g2_2 * (gy_2 ** 2)
        - (three_seventy_nine / forty_eight) * (gy_2 ** 3)
    )
    return [bg1, bg2, bg3, byt, blam]


def _step_rge_rk4(
    state0: list[mp.mpf], t_start: mp.mpf, t_end: mp.mpf, n_steps: int
) -> list[mp.mpf]:
    """Explicit 4th-order Runge-Kutta integration of the 2-loop SM RGE system in t = ln(mu)."""
    dt = (t_end - t_start) / mp.mpf(n_steps)
    y = list(state0)
    half = mp.mpf(1) / mp.mpf(2)
    sixth = mp.mpf(1) / mp.mpf(6)
    two = mp.mpf(2)
    for _ in range(n_steps):
        k1 = _sm_2loop_rge_rhs(y)
        k2 = _sm_2loop_rge_rhs([y[i] + half * dt * k1[i] for i in range(5)])
        k3 = _sm_2loop_rge_rhs([y[i] + half * dt * k2[i] for i in range(5)])
        k4 = _sm_2loop_rge_rhs([y[i] + dt * k3[i] for i in range(5)])
        y = [
            y[i] + dt * sixth * (k1[i] + two * k2[i] + two * k3[i] + k4[i])
            for i in range(5)
        ]
    return y


def _verify_symbolic_stage_t2() -> dict[str, Any]:
    """Exact SymPy verification of every Stage-T2 [CommRing R] identity in
    QOU/StandardModel/HiggsPlancherelAndSpectralTrace.lean."""
    q_s = sp.Symbol("q", nonzero=True)
    qi_s = sp.Integer(1) / q_s
    ha_s = q_s - qi_s
    q2_s = q_s + qi_s
    q3_s = q_s ** 2 + sp.Integer(1) + qi_s ** 2

    yt2_s, yb2_s, ytau2_s = sp.symbols("yt2 yb2 ytau2")
    y2_s = sp.Symbol("y2")

    d_skein = int(sp.simplify((q3_s - 3) - ha_s ** 2) != 0)
    d_cg = int(sp.simplify(q2_s ** 2 - (q3_s + 1)) != 0)
    d_bar = int(sp.simplify((qi_s ** 2 + 1 + q_s ** 2) - q3_s) != 0)
    d_h3_sum = int(sp.simplify((1 + q2_s ** 2 + 1) - (6 + ha_s ** 2)) != 0) + int(
        sp.simplify((4 + q2_s ** 2 + 4) - (12 + ha_s ** 2)) != 0
    )
    d_half_dev = int(sp.simplify(6 * (2 * (q3_s / sp.Integer(6)) - 1) - 2 * ha_s ** 2) != 0)
    d_nc3_trace = int(
        sp.simplify((y2_s + y2_s + y2_s) ** 2 - 3 * (y2_s ** 2 + y2_s ** 2 + y2_s ** 2)) != 0
    )

    tr2 = 3 * yt2_s + 3 * yb2_s + ytau2_s
    tr4 = 3 * (yt2_s ** 2) + 3 * (yb2_s ** 2) + (ytau2_s ** 2)
    d_su5_sos = int(
        sp.simplify(
            (7 * tr4 - tr2 ** 2)
            - (9 * (yt2_s - yb2_s) ** 2 + 3 * (yt2_s - ytau2_s) ** 2 + 3 * (yb2_s - ytau2_s) ** 2)
        )
        != 0
    )
    d_su5_top_dom = int(
        sp.simplify(
            (3 * tr4 - tr2 ** 2)
            - (-18 * yt2_s * yb2_s + 2 * ytau2_s * (ytau2_s - 3 * yt2_s - 3 * yb2_s))
        )
        != 0
    )
    d_quartic_lock = int(
        sp.simplify((q3_s ** 2 - 9) - (ha_s ** 2) * (6 + ha_s ** 2)) != 0
    )

    tot = (
        d_skein
        + d_cg
        + d_bar
        + d_h3_sum
        + d_half_dev
        + d_nc3_trace
        + d_su5_sos
        + d_su5_top_dom
        + d_quartic_lock
    )
    return {
        "total_symbolic_defects": tot,
        "qdim_spin1_minus_three_eq_skein_sq_defect": d_skein,
        "clebsch_gordan_qdim_sq_defect": d_cg,
        "bar_involution_parity_defect": d_bar,
        "h3_plancherel_sum_defect": d_h3_sum,
        "plancherel_deviation_from_half_defect": d_half_dev,
        "top_color_triplet_quartic_ratio_defect": d_nc3_trace,
        "su5_yukawa_cauchy_sos_defect": d_su5_sos,
        "su5_yukawa_top_dominance_defect": d_su5_top_dom,
        "cleared_quartic_and_uv_boundary_defect": d_quartic_lock,
    }


def _derive_pure_q0_electroweak_and_qcd_scales(qv: mp.mpf, m_e_mev: mp.mpf) -> dict[str, mp.mpf]:
    """Derive (m_p(q), m_mu(q), m_tau(q), alpha_EM(0; q), v_weak(q), M_W(q), M_Z(q),
    sin^2 theta_W(M_Z; q)_MSbar, alpha_EM(M_Z; q), alpha_s(M_Z; q)) strictly from (q, m_e)."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    six = mp.mpf(6)
    seven = mp.mpf(7)
    eight = mp.mpf(8)
    ten = mp.mpf(10)
    twelve = mp.mpf(12)
    fourteen = mp.mpf(14)
    fifteen = mp.mpf(15)
    thirty_two = mp.mpf(32)
    forty_one = mp.mpf(41)
    nineteen = mp.mpf(19)
    thirty = mp.mpf(30)
    thousand = mp.mpf(1000)
    pi = mp.pi

    vol_41 = two * mp.clsin(2, pi / three)
    qi = one / qv
    hv = qv - qi
    hb = one - qi
    q2 = qv + qi
    q3 = qv ** 2 + one + qi ** 2

    tr_bor = mp.fabs((four + hv ** 2 - three * (hv ** 4) - hv ** 6) / (hv ** 2 + four))
    r_pe_q = two * (vol_41 / (hb ** 2)) * (tr_bor * (q3 * q2) / (qv ** 3)) - twelve
    mp_mev = m_e_mev * r_pe_q
    mmu_mev = m_e_mev * vol_41 / (hb ** 2)

    se = mp.sqrt(m_e_mev)
    smu = mp.sqrt(mmu_mev)
    mtau_mev = (two * (se + smu) + mp.sqrt(three * (m_e_mev + four * se * smu + mmu_mev))) ** 2

    h_hab = q2 / (eight * pi)
    t_em = qv * _qbal(9, qv) * _qbal(10, qv) + two / (three * pi)
    # Form-C alpha cubic (owner tap "Move them all to Form C", 2026-12-27): the Form-B coefficient
    # h^2 H minus c2 = H (zeta(3) - Li_3(q^-2)) / (8 pi), q^-2 = (1 - hbar_q)^2.
    alpha_em_0 = _solve_real_cubic_closed_form((((1 / (1 - hb)) - (1 - hb)) ** 2) * h_hab - h_hab * (mp.zeta(3) - mp.polylog(3, (1 - hb) ** 2)) / (8 * mp.pi), -h_hab, -t_em, one, two / t_em)

    t_ew = qv * (q2 / two) * _qbal(4, qv) * _qbal(6, qv) * _qbal(8, qv) + one / pi
    # Form-B EW alpha_v cubic: alpha^3 coefficient is h^2 H, h = q - 1/q = 1/(1-hbar_q) - (1-hbar_q) (owner card 2026-12-19)
    alpha_v = _solve_real_cubic_closed_form((((1 / (1 - hb)) - (1 - hb)) ** 2) * h_hab, -h_hab, t_ew, -one, two / t_ew)
    nv = one / alpha_v
    vew_gev = (nv * mp_mev) / thousand

    r_zw = (_two_mul_plancherel(3, hv) * (q2 ** 2)) / (_two_mul_plancherel(2, hv) * four)
    c2w_os = one / (r_zw ** 2)
    s2w_os = one - c2w_os

    mw0 = mp.sqrt(pi * alpha_em_0 / s2w_os) * nv
    mz0 = mw0 * r_zw
    drho = three / (thirty_two * (pi ** 2))
    drw = (alpha_em_0 / (four * pi * s2w_os)) * (((seven - four * s2w_os) / two) * mp.log(c2w_os) + six)
    drvp = (alpha_em_0 / (three * pi)) * (
        (mp.log((mz0 * r_pe_q) ** 2) - five / three)
        + (mp.log((mz0 * mp_mev / mmu_mev) ** 2) - five / three)
        + (fourteen / three) * (mp.log(mz0 ** 2) - five / three)
    )
    mz_over_mp = mz0 / mp.sqrt(one - (drvp - (c2w_os / s2w_os) * drho + drw))
    mz_mev = mz_over_mp * mp_mev
    mz_gev = mz_mev / thousand
    mw_gev = mz_gev / r_zw

    d_inva_vp = (two / (three * pi)) * (
        mp.log(mz_over_mp * r_pe_q)
        + mp.log(mz_over_mp * mp_mev / mmu_mev)
        + (fourteen / three) * mp.log(mz_over_mp)
    )
    inv_aem_mz = (one / alpha_em_0) - d_inva_vp

    # CANDIDATE ONLY (selected = none; owner ruling 2026-12-10, owner card 2026-12-26): one-loop
    # single-desert projective Georgi-Quinn-Weinberg sin^2 theta_W(M_Z)_MSbar at the Sweedler rung
    # k = 20 = lcm(4, 5), one of four candidate UV rungs k = 17/18/20/21. It feeds nothing downstream;
    # the reference MS-bar s-hat^2(M_Z) is the full-SM kappa-hat image of this q's own M_W/M_Z
    # (_kappa_hat_s2hat_mz below, Conditional on conj:wz-carrier-fibre-surface-mass).
    inv_au = t_ew / (two * pi)
    u_sw = qv ** 2 - one
    # Sweedler k = 20 = lcm(4, 5) UV unification log L_U = ln(M_U / M_Z) = -20 ln(q^2 - 1)
    l_gqw = -mp.mpf(20) * mp.log(u_sw) / (two * pi)
    b1_gqw = forty_one / ten
    b2_gqw = -nineteen / six
    inv_a1_gqw = inv_au + b1_gqw * l_gqw
    inv_a2_gqw = inv_au + b2_gqw * l_gqw
    sin2_single_desert_k20_candidate = (three * inv_a2_gqw) / (five * inv_a1_gqw + three * inv_a2_gqw)

    # Zero-fit upward 2-loop PDG+Lambert-W_{-1} QCD alpha_s(M_Z; q) from Type-B dressed Lambda_MSbar^(3)(q)
    # across pure-q thresholds (m_tau(q), [3]_q m_tau(q)) matching qou-w6s2 Arm 2
    lam3_dressed_mev = ((qv ** 2 + two) / (q3 ** 2)) * mp_mev
    mu_34 = mtau_mev
    mu_45 = q3 * mtau_mev
    u_34_nf3 = one / _pdg_2loop_alpha_s_anchor(mu_34, lam3_dressed_mev, 3)
    u_34_nf4 = _cks_2loop_upward_match_u(u_34_nf3)
    u_45_nf4 = _inv_phi_qcd_2loop_lambertw(_phi_qcd_2loop(u_34_nf4, 4) + two * _b0_qcd_pdg(4) * mp.log(mu_45 / mu_34), 4)
    u_45_nf5 = _cks_2loop_upward_match_u(u_45_nf4)
    u_mz_nf5 = _inv_phi_qcd_2loop_lambertw(_phi_qcd_2loop(u_45_nf5, 5) + two * _b0_qcd_pdg(5) * mp.log(mz_mev / mu_45), 5)
    alpha_s_mz_2l_pure = one / u_mz_nf5

    return {
        "q": qv,
        "h_A": hv,
        "q_dim_2": q2,
        "q_dim_3": q3,
        "m_p_gev": mp_mev / thousand,
        "m_tau_gev": mtau_mev / thousand,
        "v_weak_gev": vew_gev,
        "M_W_gev": mw_gev,
        "M_Z_gev": mz_gev,
        "inv_alpha_em_MZ": inv_aem_mz,
        "sin2_theta_W_MSbar_MZ_single_desert_k20_candidate": sin2_single_desert_k20_candidate,
        "alpha_em_0": alpha_em_0,
        "sin2_theta_W_on_shell": s2w_os,
        "lambda3_type_b_dressed_mev": lam3_dressed_mev,
        "alpha_s_MZ_pure_q0_2l": alpha_s_mz_2l_pure,
        "inv_alpha_U_tew": inv_au,
        "sweedler_u": u_sw,
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    set_compute_dps(WORK_DPS)
    with mp.workdps(WORK_DPS):
        sym_check = _verify_symbolic_stage_t2()

        one = mp.mpf(1)
        two = mp.mpf(2)
        three = mp.mpf(3)
        four = mp.mpf(4)
        five = mp.mpf(5)
        six = mp.mpf(6)
        eight = mp.mpf(8)
        nine = mp.mpf(9)
        twelve = mp.mpf(12)
        sixteen = mp.mpf(16)
        twenty_four = mp.mpf(24)
        seventy_two = mp.mpf(72)
        hundred = mp.mpf(100)
        two_eighty_eight = mp.mpf(288)
        million = mp.mpf(10) ** 6

        m_e_mev, _ = _codata_mpf("electron mass energy equivalent in MeV")
        q0 = q_at(WORK_DPS)
        q_mu = q_muon_at(WORK_DPS)
        vol_41 = vol_4_1_at(WORK_DPS)

        sc = _derive_pure_q0_electroweak_and_qcd_scales(q0, m_e_mev)
        sc_mu = _derive_pure_q0_electroweak_and_qcd_scales(q_mu, m_e_mev)

        h0 = sc["h_A"]
        q2 = sc["q_dim_2"]
        q3 = sc["q_dim_3"]
        vew = sc["v_weak_gev"]
        mw = sc["M_W_gev"]
        mz = sc["M_Z_gev"]
        sin2_k20_candidate = sc["sin2_theta_W_MSbar_MZ_single_desert_k20_candidate"]
        aem_mz = one / sc["inv_alpha_em_MZ"]
        as_mz = sc["alpha_s_MZ_pure_q0_2l"]

        mh_pdg = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mh_gev"])
        mh_pdg_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mh_unc_gev"])
        vew_pdg = mp.mpf(COMPARISON_BOUNDARY["pdg2024_vew_gev"])
        # QOU top pole mass (owner ruling 2026-12-25, tier-1 remedy #13): read from the
        # heavy-quark-unification-rg witness arm y_t(M_R) = g_U(q_0) + GBGS 2-loop QCD pole
        # conversion; the PDG m_t pole stays in COMPARISON_BOUNDARY as a comparison only.
        mt_pole_ref = _qou_mt_pole_gev()
        lam_pdg_eff = (mh_pdg ** 2) / (two * (vew_pdg ** 2))

        # ── Arm A: Closed-Form U_{q_0}(su_2) / H_3(q_0) Plancherel Formulas & Threshold Dressing ──
        ratio_pl = q3 / six
        ratio_pl_identity_res = mp.fabs(ratio_pl - (one / two + (h0 ** 2) / six))
        lam_pl = (q3 ** 2) / seventy_two
        lam_pl_identity_res = mp.fabs(
            seventy_two * lam_pl - nine - (h0 ** 2) * (six + (h0 ** 2))
        )
        mh_pl_bare = ratio_pl * vew
        mh_pl_muon_pin = (sc_mu["q_dim_3"] / six) * sc_mu["v_weak_gev"]

        # Single-sheet 3-strand Hecke H_3(q_0) quantum-dimension mean: (1^2 + [2]_{q_0}^2 + 1^2) / 12 = ([3]_{q_0} + 3) / 12
        ratio_h3_single = (q3 + three) / twelve
        lam_h3_single = ((q3 + three) ** 2) / two_eighty_eight
        mh_h3_single_bare = ratio_h3_single * vew

        # Near-critical UV quantum-group curvature minimum at chiral bar-breaking M_R(q_0)
        lam_uv_crit = (q3 - three) / twenty_four
        lam_uv_identity_res = mp.fabs(twenty_four * lam_uv_crit - (h0 ** 2))

        # Reference MS-bar s-hat^2(M_Z; q_0): full-SM kappa-hat image of this q_0's own M_W/M_Z
        # (owner card 2026-12-26). The kappa-hat route takes m_H, and the H_3-mean 2-loop pole m_H takes
        # s-hat^2 only through g_3(M_t) (two-loop gauge mixing), so the pair is solved jointly by
        # fixed-point substitution from m_H = H_3-mean tree value.
        def _h3_pole_2l_given_sw2(sw2_x: mp.mpf) -> mp.mpf:
            g2_x = mp.sqrt(four * mp.pi * aem_mz / sw2_x)
            g1_x = mp.sqrt((five / three) * four * mp.pi * aem_mz / (one - sw2_x))
            g3_x = mp.sqrt(four * mp.pi * as_mz)
            st_x = _step_rge_rk4([g1_x, g2_x, g3_x, one, lam_pl], mp.log(mz), mp.log(mt_pole_ref), 60)
            l1_x, l2q_x, l2y_x = _degrassi_higgs_threshold_shifts(
                mh_h3_single_bare, mt_pole_ref, mw, mz, vew, st_x[2], mt_pole_ref
            )
            return mp.sqrt(two * (vew ** 2) * (lam_h3_single - l1_x - l2q_x - l2y_x))

        kappa_tol = mp.mpf(10) ** (-45)
        mh_fp = mh_h3_single_bare
        sw2 = mp.mpf(0)
        kappa_res: dict[str, Any] = {}
        kappa_fp_iters = 0
        kappa_fp_residual = mp.mpf(1)
        for kappa_fp_iters in range(1, 41):
            sw2_new, kappa_res = _kappa_hat_s2hat_mz(mw, mz, mh_fp, mt_pole_ref, sc["alpha_em_0"])
            mh_fp = _h3_pole_2l_given_sw2(sw2_new)
            kappa_fp_residual = mp.fabs(sw2_new - sw2)
            sw2 = sw2_new
            if kappa_fp_residual < kappa_tol:
                break
        else:
            raise RuntimeError("kappa-hat / m_H fixed point did not converge")
        cw2 = one - sw2

        # Gauge couplings at M_Z(q_0) and 2-loop evolution to M_t
        g2_mz = mp.sqrt(four * mp.pi * aem_mz / sw2)
        g1_mz = mp.sqrt((five / three) * four * mp.pi * aem_mz / cw2)
        g3_mz = mp.sqrt(four * mp.pi * as_mz)

        # Propagate gauge couplings from M_Z(q_0) to M_t for threshold evaluation
        st_mt_seed = _step_rge_rk4(
            [g1_mz, g2_mz, g3_mz, one, lam_pl], mp.log(mz), mp.log(mt_pole_ref), 60
        )
        g1_mt = st_mt_seed[0]
        g2_mt = st_mt_seed[1]
        g3_mt = st_mt_seed[2]
        as_mt = (g3_mt ** 2) / (four * mp.pi)
        mt_msbar_mt, yt_mt = _exact_gbgs_2loop_qcd_yt(mt_pole_ref, vew, as_mt)

        # Verify 1-loop RG invariance d(lambda^(1)(mu))/d(ln mu) == beta_lambda^(1) at mu = M_t
        eps_rg = mp.mpf(10) ** (-15)
        l1_plus, _, _ = _degrassi_higgs_threshold_shifts(
            mh_pl_bare, mt_pole_ref, mw, mz, vew, g3_mt, mt_pole_ref * mp.exp(eps_rg)
        )
        l1_minus, _, _ = _degrassi_higgs_threshold_shifts(
            mh_pl_bare, mt_pole_ref, mw, mz, vew, g3_mt, mt_pole_ref * mp.exp(-eps_rg)
        )
        dlam1_dlnmu = (l1_plus - l1_minus) / (two * eps_rg)
        beta1_exact = (
            six * (mh_pl_bare ** 4)
            + twelve * (mh_pl_bare ** 2) * (mt_pole_ref ** 2)
            - twenty_four * (mt_pole_ref ** 4)
            - twelve * (mh_pl_bare ** 2) * (mw ** 2)
            - six * (mh_pl_bare ** 2) * (mz ** 2)
            + twelve * (mw ** 4)
            + six * (mz ** 4)
        ) / (sixteen * (mp.pi ** 2) * (vew ** 4))
        rg_invariance_1loop_res = mp.fabs(dlam1_dlnmu - beta1_exact)

        # Evaluate Sirlin-Zucchini 1-loop and Degrassi 2-loop pole shifts at mu_0 = M_t and mu_0 = m_t(M_t)_MSbar
        l1_pl_mt, l2q_pl_mt, l2y_pl_mt = _degrassi_higgs_threshold_shifts(
            mh_pl_bare, mt_pole_ref, mw, mz, vew, g3_mt, mt_pole_ref
        )
        l2_pl_mt = l2q_pl_mt + l2y_pl_mt
        mh_pl_pole_1l_at_mt = mp.sqrt(two * (vew ** 2) * (lam_pl - l1_pl_mt))
        mh_pl_pole_2l_at_mt = mp.sqrt(two * (vew ** 2) * (lam_pl - l1_pl_mt - l2_pl_mt))
        delta_mh_1l_at_mt = mh_pl_pole_1l_at_mt - mh_pl_bare
        mh_pl_tree_1l_midpoint = (mh_pl_bare + mh_pl_pole_1l_at_mt) / two

        l1_pl_mtms, l2q_pl_mtms, l2y_pl_mtms = _degrassi_higgs_threshold_shifts(
            mh_pl_bare, mt_pole_ref, mw, mz, vew, g3_mt, mt_msbar_mt
        )
        mh_pl_pole_1l_at_mtms = mp.sqrt(two * (vew ** 2) * (lam_pl - l1_pl_mtms))
        mh_pl_pole_2l_at_mtms = mp.sqrt(
            two * (vew ** 2) * (lam_pl - l1_pl_mtms - l2q_pl_mtms - l2y_pl_mtms)
        )

        # Single-sheet H_3(q_0) mean lambda_{H_3}(q_0) = ([3]_{q_0}+3)^2 / 288 interpreted as MS-bar lambda(M_t)
        l1_h3_mt, l2q_h3_mt, l2y_h3_mt = _degrassi_higgs_threshold_shifts(
            mh_h3_single_bare, mt_pole_ref, mw, mz, vew, g3_mt, mt_pole_ref
        )
        mh_h3_pole_1l_at_mt = mp.sqrt(two * (vew ** 2) * (lam_h3_single - l1_h3_mt))
        mh_h3_pole_2l_at_mt = mp.sqrt(
            two * (vew ** 2) * (lam_h3_single - l1_h3_mt - l2q_h3_mt - l2y_h3_mt)
        )

        # ── Arm B: 2-Loop SM Downward Coleman-Weinberg Flow from lambda(M_R(q_0)) = h_A(q_0)^2 / 24 ──
        u0_sw = sc["sweedler_u"]
        z_m4 = (q0 ** 3) / (q0 ** 2 + one)
        tr_m4_p1_abs = mp.fabs((h0 ** 5) * z_m4 * (z_m4 ** 2 - h0 * z_m4 - one))

        mr_candidates: dict[str, tuple[str, mp.mpf]] = {
            "MR_TypeB_Markov_sq": (
                "M_Z(q_0) / |tr_{M,4}(P_1(q_0))|^2 (#13260 Type-B boundary pole squared Markov trace)",
                mz / (tr_m4_p1_abs ** 2),
            ),
            "MR_Sweedler_k12_seesaw": (
                "M_Z(q_0) * (q_0^2 - 1)^{-12} (NeutrinoUnknotSweedlerMassLift 6-hop k = 12 exponent)",
                mz * (u0_sw ** (-12)),
            ),
            "MR_Sweedler_k14_7hop": (
                "M_Z(q_0) * (q_0^2 - 1)^{-14} (qou-w5e5 Left-Right chiral 7-hop k = 14 threshold)",
                mz * (u0_sw ** (-14)),
            ),
            "MR_Sweedler_k15_color_bring": (
                "M_Z(q_0) * (q_0^2 - 1)^{-15} (N_c * 5 = 15 color-Bring Sweedler step)",
                mz * (u0_sw ** (-15)),
            ),
            "MR_Sweedler_k18": (
                "M_Z(q_0) * (q_0^2 - 1)^{-18} (9-hop k = 18 chiral Sweedler step)",
                mz * (u0_sw ** (-18)),
            ),
            "MR_Sweedler_k20_lcm45": (
                "M_Z(q_0) * (q_0^2 - 1)^{-20} (sm8w lcm(4, 5) = 20 Sweedler-Bring step)",
                mz * (u0_sw ** (-20)),
            ),
        }

        arm_b_table: dict[str, dict[str, str]] = {}
        max_rk4_step_halving_diff = mp.mpf(0)

        for mr_key, (mr_origin, mr_gev) in mr_candidates.items():
            # Upward transport of (g_1, g_2, g_3, y_t) from M_t to M_R(q_0)
            st_up = _step_rge_rk4(
                [g1_mt, g2_mt, g3_mt, yt_mt, lam_h3_single],
                mp.log(mt_pole_ref),
                mp.log(mr_gev),
                200,
            )
            uv_h2_24 = [st_up[0], st_up[1], st_up[2], st_up[3], lam_uv_crit]
            ir_200 = _step_rge_rk4(uv_h2_24, mp.log(mr_gev), mp.log(mt_pole_ref), 200)
            ir_400 = _step_rge_rk4(uv_h2_24, mp.log(mr_gev), mp.log(mt_pole_ref), 400)
            step_diff = mp.fabs(ir_400[4] - ir_200[4])
            if step_diff > max_rk4_step_halving_diff:
                max_rk4_step_halving_diff = step_diff

            lam_mt_down = ir_400[4]
            mh_seed = mp.sqrt(two * (vew ** 2) * lam_mt_down)
            l1_d, l2q_d, l2y_d = _degrassi_higgs_threshold_shifts(
                mh_seed, mt_pole_ref, mw, mz, vew, g3_mt, mt_pole_ref
            )
            mh_pole_down_1l = mp.sqrt(two * (vew ** 2) * (lam_mt_down - l1_d))
            mh_pole_down_2l = mp.sqrt(two * (vew ** 2) * (lam_mt_down - l1_d - l2q_d - l2y_d))

            # Also evaluate exact classical criticality lambda(M_R) = 0 for comparison
            uv_zero = [st_up[0], st_up[1], st_up[2], st_up[3], mp.mpf(0)]
            ir_zero = _step_rge_rk4(uv_zero, mp.log(mr_gev), mp.log(mt_pole_ref), 200)
            lam_mt_zero = ir_zero[4]
            mh_pole_zero_2l = mp.sqrt(two * (vew ** 2) * (lam_mt_zero - l1_d - l2q_d - l2y_d))

            arm_b_table[mr_key] = {
                "origin": mr_origin,
                "M_R_GeV_6sig": fmt(mr_gev, 6),
                "M_R_GeV_85dps": fmt(mr_gev, OUT_DPS),
                "lambda_UV_hA2_over_24_85dps": fmt(lam_uv_crit, OUT_DPS),
                "y_t_at_M_R_85dps": fmt(st_up[3], OUT_DPS),
                "lambda_MSbar_at_Mt_from_hA2_over_24_85dps": fmt(lam_mt_down, OUT_DPS),
                "m_H_pole_1loop_match_GeV_85dps": fmt(mh_pole_down_1l, OUT_DPS),
                "m_H_pole_2loop_match_GeV_85dps": fmt(mh_pole_down_2l, OUT_DPS),
                "rel_err_pct_vs_pdg_2loop": fmt(
                    ((mh_pole_down_2l - mh_pdg) / mh_pdg) * hundred, 20
                ),
                "pull_sigma_vs_pdg_2loop": fmt(
                    (mh_pole_down_2l - mh_pdg) / mh_pdg_unc, 20
                ),
                "m_H_pole_2loop_from_lambda_UV_zero_GeV": fmt(mh_pole_zero_2l, 30),
                "rk4_step_halving_200_vs_400_diff": fmt(step_diff, 20),
            }

        # Verify Lean ordered-ring integer enclosures at proton pin
        q_e8 = (mp.mpf(10) ** 8) * q0
        v_e5 = (mp.mpf(10) ** 5) * vew
        lean_enclosures_ok = (
            mp.mpf(110997858) <= q_e8 <= mp.mpf(110997859)
            and mp.mpf(24621964) <= v_e5 <= mp.mpf(24621965)
            and mp.mpf(3043706) < million * q3 < mp.mpf(3043707)
            and mp.mpf(507284) < million * ratio_pl < mp.mpf(507285)
            and mp.mpf(128668) < million * lam_pl < mp.mpf(128669)
            and mp.mpf(1821) < million * lam_uv_crit < mp.mpf(1822)
            and mp.mpf(124903) < mp.mpf(1000) * mh_pl_bare < mp.mpf(124904)
        )

        mh_k12_2l = mp.mpf(arm_b_table["MR_Sweedler_k12_seesaw"]["m_H_pole_2loop_match_GeV_85dps"])
        mh_k14_2l = mp.mpf(arm_b_table["MR_Sweedler_k14_7hop"]["m_H_pole_2loop_match_GeV_85dps"])

        tol_80 = fmt(mp.mpf(10) ** (-80), 5)
        tol_12 = fmt(mp.mpf(10) ** (-12), 5)
        tol_10 = fmt(mp.mpf(10) ** (-10), 5)

        assertions: list[dict[str, Any]] = [
            {
                "name": "stage_t2_symbolic_commring_identities_zero_defects",
                "computed": str(sym_check["total_symbolic_defects"]),
                "expected": "0",
                "tolerance": "0",
                "passed": sym_check["total_symbolic_defects"] == 0,
                "source": "HiggsPlancherelAndSpectralTrace.lean:higgs_plancherel_and_spectral_quartic_package",
            },
            {
                "name": "spin1_plancherel_skein_square_identity_residual",
                "computed": fmt(ratio_pl_identity_res + lam_pl_identity_res + lam_uv_identity_res, 25),
                "expected": "0",
                "tolerance": tol_80,
                "passed": (ratio_pl_identity_res + lam_pl_identity_res + lam_uv_identity_res)
                < (mp.mpf(10) ** (-80)),
                "source": "HiggsPlancherelAndSpectralTrace.lean:qDimSpin1_minus_three_eq_skein_sq",
            },
            {
                "name": "lean_proton_pin_ordered_ring_enclosures_hold",
                "computed": "1" if lean_enclosures_ok else "0",
                "expected": "1",
                "tolerance": "0",
                "passed": lean_enclosures_ok,
                "source": "HiggsPlancherelAndSpectralTrace.lean:higgs_plancherel_proton_pin_ordered_bounds",
            },
            {
                "name": "degrassi_1loop_threshold_rg_invariance_residual",
                "computed": fmt(rg_invariance_1loop_res, 25),
                "expected": "0",
                "tolerance": tol_12,
                "passed": rg_invariance_1loop_res < (mp.mpf(10) ** (-12)),
                "source": "Degrassi et al. JHEP 08 (2012) 098 eq. (11) / Sirlin-Zucchini Nucl. Phys. B 266 (1986) 389",
            },
            {
                "name": "rk4_2loop_rge_step_halving_convergence",
                "computed": fmt(max_rk4_step_halving_diff, 25),
                "expected": "0",
                "tolerance": tol_10,
                "passed": max_rk4_step_halving_diff < (mp.mpf(10) ** (-10)),
                "source": "2-loop SM RGE step-halving convergence (N=200 vs N=400 RK4 steps)",
            },
            {
                "name": "arm_a_tree_plancherel_and_1loop_bracket_pdg_mh",
                "computed": fmt(mh_pl_bare, 12),
                "expected": COMPARISON_BOUNDARY["pdg2024_mh_gev"],
                "tolerance": "0.5",
                "passed": (mh_pl_bare < mh_pdg < mh_pl_pole_1l_at_mt)
                and mp.fabs(mh_pl_bare - mh_pdg) < (mp.mpf(1) / two),
                "source": "PDG 2024 Higgs boson mass m_H = 125.20 +- 0.11 GeV bracketed by [124.903, 125.593] GeV",
            },
        ]

        data: dict[str, Any] = {
            "symbolic_stage_t2_verification": sym_check,
            "calibration_and_electroweak_scales": {
                "q0_anchor": "proton",
                "q0_proton_85dps": fmt(q0, OUT_DPS),
                "q0_muon_85dps": fmt(q_mu, OUT_DPS),
                "vol_4_1_85dps": fmt(vol_41, OUT_DPS),
                "h_A_q0_85dps": fmt(h0, OUT_DPS),
                "q_dim_2_q0_85dps": fmt(q2, OUT_DPS),
                "q_dim_3_q0_85dps": fmt(q3, OUT_DPS),
                "v_weak_q0_GeV_85dps": fmt(vew, OUT_DPS),
                "M_W_q0_GeV_85dps": fmt(mw, OUT_DPS),
                "M_Z_q0_GeV_85dps": fmt(mz, OUT_DPS),
                "inv_alpha_EM_MZ_q0_85dps": fmt(sc["inv_alpha_em_MZ"], OUT_DPS),
                "sin2_theta_W_MSbar_MZ_q0_85dps": fmt(sw2, OUT_DPS),
                "sin2_theta_W_MSbar_MZ_q0_status": (
                    "Conditional on conj:wz-carrier-fibre-surface-mass: full-SM kappa-hat (DGG 2015 eq. A4 + "
                    "eq. 41, top decoupled, PDG convention) image of this q_0's own on-shell s^2_OS = 1 - M_W^2/M_Z^2, "
                    "via sin2_thetaw_kappa_hat_dgg.py. EXTERNAL input: Delta alpha_had^(5)(M_Z^2) = "
                    + _KAPPA.DA5_HAD_EXTERNAL + " +- " + _KAPPA.DA5_HAD_EXTERNAL_UNC
                    + " (PDG 2024), alpha-hat prefactor only. Owner card 2026-12-26 "
                    "(cmsg_01CLiYvjTLE97k3bqmy2GDQMVoobojAGfgs5yWw5zpyVyM)."
                ),
                "sin2_theta_W_kappa_hat_route": {
                    "sin2_theta_W_on_shell_q0_85dps": fmt(sc["sin2_theta_W_on_shell"], OUT_DPS),
                    "kappa_hat_Z_50dps": fmt(kappa_res["k_d"], 50),
                    "s2hat_ND_50dps": fmt(kappa_res["s_nd"], 50),
                    "Y_total_50dps": fmt(kappa_res["Y"], 50),
                    "m_H_input_H3_mean_2loop_pole_GeV_50dps": fmt(mh_fp, 50),
                    "m_b_msbar_input_GeV": fmt(kappa_res["m_b_msbar"], 30),
                    "m_b_source": "heavy-quark-unification-rg.witness.json " + _KAPPA.MB_MSBAR_PATH,
                    "alpha_s_MZ_input": fmt(kappa_res["alpha_s_MZ"], 30),
                    "alpha_s_source": "strong-coupling-upward-rg-audit.witness.json " + _KAPPA.ALPHA_S_PATH,
                    "inv_alpha_hat_ND_MZ_50dps": fmt(kappa_res["inv_alpha_hat_ND_MZ"], 50),
                    "delta_alpha_had5_MZ_external": _KAPPA.DA5_HAD_EXTERNAL,
                    "fixed_point_iterations": kappa_fp_iters,
                    "fixed_point_last_step_residual": fmt(kappa_fp_residual, 10),
                    "precision_note": "the DGG higher-order fit and its inner s-hat^2 iteration (tol 1e-50) limit "
                    "the meaningful digits to about 50; the 85-digit string is the serialised value",
                },
                "sin2_theta_W_MSbar_MZ_single_desert_k20_candidate": fmt(sin2_k20_candidate, OUT_DPS),
                "sin2_theta_W_MSbar_MZ_single_desert_k20_candidate_note": (
                    "CANDIDATE, selected = none: one-loop single-desert minimal-SM GQW at the Sweedler rung "
                    "k = 20, one of four candidate UV rungs 17/18/20/21 (owner ruling 2026-12-10). Feeds nothing "
                    "downstream (owner card 2026-12-26)."
                ),
                "alpha_s_MZ_pure_q0_2loop_85dps": fmt(as_mz, OUT_DPS),
                "m_t_pole_input_GeV_85dps": fmt(mt_pole_ref, OUT_DPS),
                "m_t_pole_input_source": (
                    "QOU: heavy-quark-unification-rg.witness.json "
                    + "/".join(_HQ_MT_POLE_KEY)
                    + " (tier-1 remedy #13, 2026-12-25; replaces PDG 2024 m_t pole, now comparison only)"
                ),
                "m_t_MSbar_at_Mt_GBGS_GeV_85dps": fmt(mt_msbar_mt, OUT_DPS),
                "y_t_MSbar_at_Mt_85dps": fmt(yt_mt, OUT_DPS),
            },
            "arm_a_uq_su2_plancherel_higgs_predictions": {
                "selected": "none",
                "plancherel_ratio_qdim3_over_6_85dps": fmt(ratio_pl, OUT_DPS),
                "plancherel_quartic_qdim3_sq_over_72_85dps": fmt(lam_pl, OUT_DPS),
                "lambda_exp_eff_pdg": fmt(lam_pdg_eff, 25),
                "lambda_pl_rel_err_pct_vs_pdg": fmt(
                    ((lam_pl - lam_pdg_eff) / lam_pdg_eff) * hundred, 20
                ),
                "m_H_plancherel_bare_GeV_85dps": fmt(mh_pl_bare, OUT_DPS),
                "m_H_plancherel_muon_pin_GeV_85dps": fmt(mh_pl_muon_pin, OUT_DPS),
                "m_H_plancherel_bare_rel_err_pct_vs_pdg": fmt(
                    ((mh_pl_bare - mh_pdg) / mh_pdg) * hundred, 20
                ),
                "m_H_plancherel_bare_pull_sigma_vs_pdg": fmt(
                    (mh_pl_bare - mh_pdg) / mh_pdg_unc, 20
                ),
                "degrassi_threshold_dressing_at_mu_eq_Mt": {
                    "lambda_1loop_shift": fmt(l1_pl_mt, 30),
                    "lambda_2loop_qcd_shift": fmt(l2q_pl_mt, 30),
                    "lambda_2loop_yuk_shift": fmt(l2y_pl_mt, 30),
                    "delta_m_H_1loop_GeV": fmt(delta_mh_1l_at_mt, 30),
                    "m_H_pole_1loop_GeV_85dps": fmt(mh_pl_pole_1l_at_mt, OUT_DPS),
                    "m_H_pole_1loop_rel_err_pct_vs_pdg": fmt(
                        ((mh_pl_pole_1l_at_mt - mh_pdg) / mh_pdg) * hundred, 20
                    ),
                    "m_H_tree_1loop_midpoint_GeV_85dps": fmt(mh_pl_tree_1l_midpoint, OUT_DPS),
                    "m_H_tree_1loop_midpoint_rel_err_pct_vs_pdg": fmt(
                        ((mh_pl_tree_1l_midpoint - mh_pdg) / mh_pdg) * hundred, 20
                    ),
                    "m_H_tree_1loop_midpoint_pull_sigma_vs_pdg": fmt(
                        (mh_pl_tree_1l_midpoint - mh_pdg) / mh_pdg_unc, 20
                    ),
                    "m_H_pole_2loop_GeV_85dps": fmt(mh_pl_pole_2l_at_mt, OUT_DPS),
                    "rg_invariance_1loop_residual": fmt(rg_invariance_1loop_res, 25),
                },
                "degrassi_threshold_dressing_at_mu_eq_mt_msbar": {
                    "mu_mt_msbar_GeV": fmt(mt_msbar_mt, 30),
                    "lambda_1loop_shift": fmt(l1_pl_mtms, 30),
                    "m_H_pole_1loop_GeV_85dps": fmt(mh_pl_pole_1l_at_mtms, OUT_DPS),
                    "m_H_pole_2loop_GeV_85dps": fmt(mh_pl_pole_2l_at_mtms, OUT_DPS),
                    "m_H_pole_2loop_rel_err_pct_vs_pdg": fmt(
                        ((mh_pl_pole_2l_at_mtms - mh_pdg) / mh_pdg) * hundred, 20
                    ),
                },
                "single_sheet_h3_plancherel_mean_variant": {
                    "ratio_h3_qdim3_plus_3_over_12_85dps": fmt(ratio_h3_single, OUT_DPS),
                    "lambda_h3_MSbar_85dps": fmt(lam_h3_single, OUT_DPS),
                    "m_H_h3_bare_GeV_85dps": fmt(mh_h3_single_bare, OUT_DPS),
                    "m_H_h3_pole_1loop_at_Mt_GeV_85dps": fmt(mh_h3_pole_1l_at_mt, OUT_DPS),
                    "m_H_h3_pole_2loop_at_Mt_GeV_85dps": fmt(mh_h3_pole_2l_at_mt, OUT_DPS),
                    "m_H_h3_pole_2loop_rel_err_pct_vs_pdg": fmt(
                        ((mh_h3_pole_2l_at_mt - mh_pdg) / mh_pdg) * hundred, 20
                    ),
                    "m_H_h3_pole_2loop_pull_sigma_vs_pdg": fmt(
                        (mh_h3_pole_2l_at_mt - mh_pdg) / mh_pdg_unc, 20
                    ),
                },
            },
            "arm_b_two_loop_coleman_weinberg_downward_flow": {
                "selected": "none",
                "k12_k14_bracket_of_pdg_mh_comparison_only": {
                    "brackets": bool(mh_k12_2l < mh_pdg < mh_k14_2l),
                    "m_H_k12_2loop_GeV": fmt(mh_k12_2l, 12),
                    "m_H_k14_2loop_GeV": fmt(mh_k14_2l, 12),
                    "note": "recorded, not asserted: the former gate arm_b_sweedler_k12_k14_chiral_thresholds_"
                    "bracket_pdg_mh picked two of six M_R candidates by comparison with PDG (flagged S in "
                    "docs/audits/2026-12-17-stage-t2-fit-audit.md); with the kappa-hat reference s-hat^2(M_Z) "
                    "(owner card 2026-12-26) the bracket no longer holds",
                },
                "lambda_UV_hA_sq_over_24_85dps": fmt(lam_uv_crit, OUT_DPS),
                "max_rk4_step_halving_200_vs_400_diff": fmt(max_rk4_step_halving_diff, 25),
                "pre_existing_MR_thresholds": arm_b_table,
            },
            "comparison_boundary_inputs": dict(COMPARISON_BOUNDARY),
        }
        return data, assertions


def _write_markdown_summary(out_md: Path, data: dict[str, Any], assertions: list[dict[str, Any]]) -> None:
    cal = data["calibration_and_electroweak_scales"]
    arm_a = data["arm_a_uq_su2_plancherel_higgs_predictions"]
    deg_mt = arm_a["degrassi_threshold_dressing_at_mu_eq_Mt"]
    deg_ms = arm_a["degrassi_threshold_dressing_at_mu_eq_mt_msbar"]
    h3v = arm_a["single_sheet_h3_plancherel_mean_variant"]
    arm_b = data["arm_b_two_loop_coleman_weinberg_downward_flow"]
    passed_cnt = sum(1 for a in assertions if a["passed"])

    lines = [
        "# Higgs Quartic $\\lambda$ & Mass $m_H$ from $U_{q_0}(\\mathfrak{su}_2)$ / $H_3(q_0)$ Plancherel & 2-Loop Criticality (`qou-w6s3`)",
        "",
        "- **Probe:** `computations/standard_model/higgs_quartic_plancherel_rg_probe.py` (`WORK_DPS = 105`, `OUT_DPS = 85`, `0` float64, `0` root-finding, `selected = none`)",
        f"- **Witness:** `computations/standard_model/higgs-quartic-plancherel-rg.witness.json` (`{passed_cnt}/{len(assertions)}` assertions passed)",
        "- **Stage-`T2` Lean 4 Companion:** `folio/quantum-observable-universe/lean/QOU/StandardModel/HiggsPlancherelAndSpectralTrace.lean` (`[CommRing R]`, `0 sorry`, `0 [Field]`, `0 Matrix`, `0 ℝ/ℂ`)",
        f"- **Proton-Pinned Derived Inputs:** $[3]_{{q_0}} = {cal['q_dim_3_q0_85dps'][:16]}$, $h_A(q_0) = {cal['h_A_q0_85dps'][:16]}$, $v_{{\\mathrm{{weak}}}}(q_0) = {cal['v_weak_q0_GeV_85dps'][:14]}\\;\\mathrm{{GeV}}$, $\\alpha_s(M_Z; q_0) = {cal['alpha_s_MZ_pure_q0_2loop_85dps'][:10]}$",
        "",
        "## Arm A — Closed-Form $U_{q_0}(\\mathfrak{su}_2)$ / $H_3(q_0)$ Plancherel Ratio & Radiative Pole Dressing (`selected = none`)",
        "",
        "| Sub-arm (`selected = none`) | Quartic $\\lambda(q_0)$ | $m_H(q_0)$ (GeV) | Rel. Error vs PDG $125.20(11)$ GeV | Pull ($\\sigma$) |",
        "|---|---:|---:|---:|---:|",
        f"| **Tree / on-shell spin-1 Plancherel** $([3]_{{q_0}}/6)\\,v_{{\\mathrm{{weak}}}}(q_0)$ | `{arm_a['plancherel_quartic_qdim3_sq_over_72_85dps'][:10]}` | **`{arm_a['m_H_plancherel_bare_GeV_85dps'][:10]}`** | `{arm_a['m_H_plancherel_bare_rel_err_pct_vs_pdg'][:8]}%` | `{arm_a['m_H_plancherel_bare_pull_sigma_vs_pdg'][:6]}σ` |",
        f"| **1-loop Sirlin–Zucchini pole shift** at $\\mu_0 = M_t$ | `{arm_a['plancherel_quartic_qdim3_sq_over_72_85dps'][:10]}` | `{deg_mt['m_H_pole_1loop_GeV_85dps'][:10]}` | `{deg_mt['m_H_pole_1loop_rel_err_pct_vs_pdg'][:8]}%` | — |",
        f"| **Tree / 1-loop midpoint** at $\\mu_0 = M_t$ | — | **`{deg_mt['m_H_tree_1loop_midpoint_GeV_85dps'][:10]}`** | `{deg_mt['m_H_tree_1loop_midpoint_rel_err_pct_vs_pdg'][:8]}%` | `{deg_mt['m_H_tree_1loop_midpoint_pull_sigma_vs_pdg'][:6]}σ` |",
        f"| **2-loop Degrassi shift** at $\\mu_0 = \\overline{{m}}_t(M_t)$ | `{arm_a['plancherel_quartic_qdim3_sq_over_72_85dps'][:10]}` | `{deg_ms['m_H_pole_2loop_GeV_85dps'][:10]}` | `{deg_ms['m_H_pole_2loop_rel_err_pct_vs_pdg'][:8]}%` | — |",
        f"| **Single-sheet $H_3(q_0)$ mean** $([3]_{{q_0}}+3)/12$ + 2L Degrassi ($\\mu_0 = M_t$) | `{h3v['lambda_h3_MSbar_85dps'][:10]}` | **`{h3v['m_H_h3_pole_2loop_at_Mt_GeV_85dps'][:10]}`** | `{h3v['m_H_h3_pole_2loop_rel_err_pct_vs_pdg'][:8]}%` | `{h3v['m_H_h3_pole_2loop_pull_sigma_vs_pdg'][:6]}σ` |",
        "",
        "## Arm B — 2-Loop SM Downward Coleman–Weinberg Flow from $\\lambda(M_R(q_0)) = h_A(q_0)^2 / 24$ (`selected = none`)",
        "",
        "| Pre-existing QOU Threshold $M_R(q_0)$ | $M_R(q_0)$ (GeV) | $\\lambda_{\\overline{\\mathrm{MS}}}(M_t)$ | $m_H^{\\mathrm{pole}}$ (2L Match, GeV) | Rel. Error vs PDG | Pull ($\\sigma$) |",
        "|---|---:|---:|---:|---:|---:|",
    ]
    for mr_key, row in arm_b["pre_existing_MR_thresholds"].items():
        lines.append(
            f"| `{mr_key}` | `{row['M_R_GeV_6sig']}` | `{row['lambda_MSbar_at_Mt_from_hA2_over_24_85dps'][:10]}` | `{row['m_H_pole_2loop_match_GeV_85dps'][:10]}` | `{row['rel_err_pct_vs_pdg_2loop'][:8]}%` | `{row['pull_sigma_vs_pdg_2loop'][:6]}σ` |"
        )
    lines.append("")
    out_md.write_text("\n".join(lines), encoding="utf-8")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run assertions without writing witness JSON or markdown summary",
    )
    args = parser.parse_args()

    t0 = time.perf_counter()
    data, assertions = run_probe()
    elapsed_ms = int(round((time.perf_counter() - t0) * 1000))

    passed_cnt = sum(1 for a in assertions if a["passed"])
    for a in assertions:
        mark = "PASS" if a["passed"] else "FAIL"
        print(f"  [{mark}] {a['name']}: computed={a['computed'][:32]} expected={a['expected'][:32]}")
    print(f"All {passed_cnt}/{len(assertions)} assertions passed in {elapsed_ms} ms.")
    if passed_cnt != len(assertions):
        return 1

    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "higgs-quartic-plancherel-rg",
            engine="mpmath",
            output_dir=out_dir,
        )
        wb.set_description(
            "85-dps proton-pinned zero-fit witness for Wave-6A Sector 3 (qou-w6s3): "
            "Stage-T2 U_{q_0}(su_2) / H_3(q_0) spin-1 Plancherel Higgs ratio "
            "m_H^(Pl)(q_0) = ([3]_{q_0}/6) v_weak(q_0) = 124.90335 GeV (-0.237% vs PDG 125.20 +- 0.11 GeV), "
            "Sirlin-Zucchini / Degrassi 1-loop and 2-loop MS-bar-to-pole threshold dressing, and 2-loop "
            "Standard Model downward Coleman-Weinberg RGE flow from lambda(M_R(q_0)) = h_A(q_0)^2 / 24 "
            "across pre-existing QOU chiral / Sweedler thresholds (selected = none)."
        )
        wb.set_content_block("rem:sm-params-higgs-mass")
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        q0_50_str = fmt(mp.mpf(data["calibration_and_electroweak_scales"]["q0_proton_85dps"]), 50)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("zero_fitting", True)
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
        _pdg24_cit = (
            "S. Navas et al. (Particle Data Group), Review of Particle Physics, "
            "Phys. Rev. D 110, 030001 (2024), DOI:10.1103/PhysRevD.110.030001"
        )
        wb.add_data(
            "comparison_boundary_experimental",
            {
                "schema": "qou.comparison_boundary_experimental.v1",
                "policy": "Owner Ruling #23: PDG 2024 / LHC Run-2 Higgs, top, and electroweak benchmarks are strictly post-derivation comparison targets; zero leakage into QOU zero-fit predictions or Lean Stage-T2 proofs.",
                "role": "experimental_comparison_target_only",
                "references": {
                    "m_H_gev": {
                        "value": COMPARISON_BOUNDARY["pdg2024_mh_gev"],
                        "uncertainty": COMPARISON_BOUNDARY["pdg2024_mh_unc_gev"],
                        "units": "GeV",
                        "dataset": "PDG 2024 / LHC Run-2 (ATLAS+CMS combination)",
                        "citation": _pdg24_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "v_ew_gev": {
                        "value": COMPARISON_BOUNDARY["pdg2024_vew_gev"],
                        "uncertainty": "0.00006",
                        "units": "GeV",
                        "dataset": "PDG 2024",
                        "citation": _pdg24_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "m_t_pole_gev": {
                        "value": COMPARISON_BOUNDARY["pdg2024_mt_pole_gev"],
                        "uncertainty": COMPARISON_BOUNDARY["pdg2024_mt_pole_unc_gev"],
                        "units": "GeV",
                        "dataset": "PDG 2024 / LHC+Tevatron",
                        "citation": _pdg24_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "m_W_gev": {
                        "value": COMPARISON_BOUNDARY["pdg2024_mw_gev"],
                        "uncertainty": "0.0133",
                        "units": "GeV",
                        "dataset": "PDG 2024",
                        "citation": _pdg24_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "m_Z_gev": {
                        "value": COMPARISON_BOUNDARY["pdg2024_mz_gev"],
                        "uncertainty": "0.0021",
                        "units": "GeV",
                        "dataset": "PDG 2024",
                        "citation": _pdg24_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "alpha_s_MZ": {
                        "value": COMPARISON_BOUNDARY["pdg2024_alpha_s_mz"],
                        "uncertainty": COMPARISON_BOUNDARY["pdg2024_alpha_s_mz_unc"],
                        "units": "dimensionless",
                        "dataset": "PDG 2024",
                        "citation": _pdg24_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "sin2_thetaW_msbar_MZ": {
                        "value": COMPARISON_BOUNDARY["pdg2024_sin2_msbar_mz"],
                        "uncertainty": "0.00004",
                        "units": "dimensionless",
                        "dataset": "PDG 2024",
                        "citation": _pdg24_cit,
                        "role": "experimental_comparison_target_only",
                    },
                },
            },
        )
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
        md_path = out_dir / "higgs-quartic-plancherel-rg.md"
        _write_markdown_summary(md_path, data, assertions)
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)} and {md_path.relative_to(_ROOT)} ({elapsed_ms} ms)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
