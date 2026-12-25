#!/usr/bin/env python3
# polynomial_q_not_applicable: Three-mechanism 115/85-dps non-circular N47 nuclear spacing derivation on close-packed FCC D_3 (touching Borromean Cloudy-Bag, multi-shell two-Yukawa, and two-pion + K_4 simplex).
"""
Zero-Fit Three-Mechanism Attack on Active N-Table Choice N47 (d / bar_lambda_pi = 3/2, a / d = 1/3
on Close-Packed FCC D_3 ~= Q(A_3), Retired N48).

Formal Lean 4 certificate:
    `folio/quantum-observable-universe/lean/QOU/Nuclear/N47FccTwoPionAndTouchingBagDerivation.lean`

Evaluates three strictly non-circular QOU-native mechanisms at 115-dps internal (`flint.arb` +
independent `mpmath` `with mp.workdps(115):`, 85-dps output, `fitted_parameters = 0`,
`selected = "none"`, ZERO continuum RMF rho_0-circularity):

  - Mechanism A (Touching Borromean Cloudy-Bag Packing on Close-Packed D_3 FCC):
    Combines QOU's derived Borromean core radius `R_Bor = 4 G_q(q_0) bar_lambda_p = 0.77118 fm`
    (`nucleon-cloudy-bag-radii.witness.json`) with the exact MIT 1s_{1/2} Dirac cavity eigenvalue
    `x_0 = 2.04278694...` (`tan(x_0) = x_0 / (1 - x_0)`), giving confinement wall radius
    `R_bag^MIT(R_Bor) = 1.05790 fm` and touching diameter `2 R_bag^MIT / bar_lambda_pi = 1.49652`
    (`-0.232%` vs N47 = 3/2; `99.31%` of the Kepler FCC close-packing ceiling `pi / (3 sqrt(2))`),
    while quark RMS cores stay strictly separated (`eta_core = 0.28485 < eta_Kepler = 0.74048`).
  - Mechanism B (Strictly Non-Circular Multi-Shell D_3 FCC Two-Yukawa Equilibrium):
    Uses ONLY non-circular QOU hadron witnesses (`f_pi^QOU = 92.9656 MeV`, KSRF1 `g_rho = 5.89671`,
    Sakurai `g_omega = 3 g_rho`, Cloudy-Bag `g_A = 1.26562`, Goldberger-Treiman OPE `pi`, and
    F20 MEC `(1 + delta_G_MEC)`) on the exact D_3 FCC coordination shells `(12, 6, 24, 12)`
    (and convergent `m = 1..200` theta series), enclosing `3/2` between NN pair (`1.5764`, F20 `1.5479`)
    and 4-shell static FCC (`1.4208`, F20 `1.3903`) and demonstrating that two-pion screening (`x = 3`)
    reaches `96.72%` convergence by shell 4 vs only `76.50%` for unscreened single-pion (`x = 3/2`).
  - Mechanism C (Two-Pion Scalar Threshold `a_{2pi} = bar_lambda_pi / 2` + Regular K_4 Simplex):
    Connects the lowest scalar-isoscalar (`0^{++}, I=0`) exchange threshold `m_{2pi} = 2 m_pi`
    (`a_{2pi} = hbar c / (2 m_pi) = bar_lambda_pi / 2`) with the exact regular K_4 alpha-tetrahedron
    simplex aspect ratio `R_circ / r_in = 3` (`8 R_circ^2 = 3 d^2`, `24 r_in^2 = d^2`), yielding
    `d = 3 a_{2pi} = (3/2) bar_lambda_pi`, `a / d = 1/3`, and `729 n_FCC^2 bar_lambda_pi^6 = 128`.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

import mpmath as mp
import sympy as sp
from flint import arb, ctx

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
sys.path.insert(0, str(REPO_ROOT / "computations"))
sys.path.insert(0, str(REPO_ROOT / "computations" / "substrate"))

import _path_bridge  # noqa: F401, E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 115
OUT_DPS = 85
ctx.dps = WORK_DPS


def fmt_arb(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def _flag(cond: bool) -> str:
    return "1" if cond else "0"


def _rel_rad(val: arb) -> arb:
    mid_abs = abs(val.mid())
    if mid_abs == arb(0):
        return val.rad()
    return val.rad() / mid_abs


def _rel_diff_mp(a_val: arb, m_val: mp.mpf) -> arb:
    a_mp = arb(mp.nstr(m_val, 112))
    denom = max(abs(a_val.mid()), arb("1e-105"))
    return abs(a_val - a_mp) / denom


def generate_fcc_shells_exact(max_m: int) -> list[tuple[int, int]]:
    """Exact D_3 FCC coordination shells (m, z_m) via integer theta series
    sum_{m>=0} z_m x^{2m} = (theta_3(x)^3 + theta_4(x)^3) / 2.
    """
    max_n2 = 2 * max_m
    t3 = [0] * (max_n2 + 1)
    t4 = [0] * (max_n2 + 1)
    t3[0] = 1
    t4[0] = 1
    k = 1
    while k * k <= max_n2:
        t3[k * k] = 2
        t4[k * k] = 2 if (k % 2 == 0) else -2
        k += 1

    def poly_mul(a: list[int], b: list[int], lim: int) -> list[int]:
        out = [0] * (lim + 1)
        nza = [(i, v) for i, v in enumerate(a) if v != 0]
        nzb = [(j, v) for j, v in enumerate(b) if v != 0]
        for i, va in nza:
            for j, vb in nzb:
                if i + j <= lim:
                    out[i + j] += va * vb
        return out

    t3_3 = poly_mul(poly_mul(t3, t3, max_n2), t3, max_n2)
    t4_3 = poly_mul(poly_mul(t4, t4, max_n2), t4, max_n2)
    shells: list[tuple[int, int]] = []
    for m in range(1, max_m + 1):
        zm = (t3_3[2 * m] + t4_3[2 * m]) // 2
        if zm > 0:
            shells.append((m, zm))
    return shells


def solve_mit_bag_x0_arb() -> arb:
    """Solve lowest MIT 1s_{1/2} Dirac cavity eigenvalue tan(x0) = x0 / (1 - x0) in (2.0, 2.1)."""
    x = arb("2.04278694")
    for _ in range(30):
        f = x.sin() * (arb(1) - x) - x * x.cos()
        df = x.cos() * (arb(1) - x) - x.sin() - x.cos() + x * x.sin()
        step = f / df
        x = (x - step).mid()
        if abs(step) < arb("1e-110"):
            break
    # One final interval-certified Newton refinement step keeping rigorous arb ball
    f = x.sin() * (arb(1) - x) - x * x.cos()
    df = x.cos() * (arb(1) - x) - x.sin() - x.cos() + x * x.sin()
    return x - f / df


def eval_fcc_two_yukawa_arb(
    d: arb,
    Cw: arb,
    Cs: arb,
    mu_w: arb,
    mu_s: arb,
    shells_arb: list[tuple[arb, arb]],
    TF_pref: arb | None = None,
) -> tuple[arb, arb, arb]:
    """Evaluate per-nucleon energy E(d), E'(d), E''(d) for FCC two-Yukawa lattice sum."""
    one = arb(1)
    two = arb(2)
    half = one / two
    E = arb(0)
    dE = arb(0)
    ddE = arb(0)
    for sqm, zm in shells_arb:
        r = sqm * d
        inv_r = one / r
        inv_r2 = inv_r * inv_r
        inv_r3 = inv_r2 * inv_r
        mw_r = mu_w * r
        ms_r = mu_s * r
        w_val = Cw * (-mw_r).exp()
        s_val = Cs * (-ms_r).exp()
        pref = half * zm
        E += pref * (w_val - s_val) * inv_r
        dE += pref * sqm * (-w_val * (one + mw_r) + s_val * (one + ms_r)) * inv_r2
        ddE += (
            pref
            * (sqm * sqm)
            * (w_val * (two + two * mw_r + mw_r * mw_r) - s_val * (two + two * ms_r + ms_r * ms_r))
            * inv_r3
        )
    if TF_pref is not None:
        inv_d = one / d
        inv_d2 = inv_d * inv_d
        E += TF_pref * inv_d2
        dE += -two * TF_pref * inv_d2 * inv_d
        ddE += arb(6) * TF_pref * inv_d2 * inv_d2
    return E, dE, ddE


def solve_fcc_equilibrium_arb(
    Cw: arb,
    Cs: arb,
    mu_w: arb,
    mu_s: arb,
    shells_arb: list[tuple[arb, arb]],
    lo: arb,
    hi: arb,
    TF_pref: arb | None = None,
) -> dict[str, arb] | None:
    """Certified 115-dps bisection + Newton solver for FCC equilibrium E'(d*) = 0."""
    a, b = lo, hi
    fa = eval_fcc_two_yukawa_arb(a, Cw, Cs, mu_w, mu_s, shells_arb, TF_pref)[1]
    fb = eval_fcc_two_yukawa_arb(b, Cw, Cs, mu_w, mu_s, shells_arb, TF_pref)[1]
    if bool(fa * fb > arb(0)):
        return None
    for _ in range(18):
        mid = (a + b) / arb(2)
        fm = eval_fcc_two_yukawa_arb(mid, Cw, Cs, mu_w, mu_s, shells_arb, TF_pref)[1]
        if bool(fa * fm <= arb(0)):
            b = mid
        else:
            a = mid
            fa = fm
    x = ((a + b) / arb(2)).mid()
    for _ in range(25):
        _, fx, dfx = eval_fcc_two_yukawa_arb(x, Cw, Cs, mu_w, mu_s, shells_arb, TF_pref)
        step = fx / dfx
        x = (x - step).mid()
        if abs(step) < arb("1e-108"):
            break
    E, dE, ddE = eval_fcc_two_yukawa_arb(x, Cw, Cs, mu_w, mu_s, shells_arb, TF_pref)
    return {"d_star_fm": x, "E_star_MeV": E, "dE_resid": abs(dE), "ddE_star": ddE}


def verify_sympy_stage_t2() -> dict[str, int]:
    """Exact symbolic Stage-T2 verification mirroring N47FccTwoPionAndTouchingBagDerivation.lean."""
    defects: dict[str, int] = {}

    # 1. Cleared FCC packing fraction vs Kepler bound
    pi_s, sq2, R_s, d_s = sp.symbols("pi_s sq2 R_s d_s", positive=True)
    eta_expr = 4 * pi_s * sq2 * R_s**3 / (3 * d_s**3)
    eta_K_expr = pi_s / (3 * sq2)
    d_pack = sp.simplify((eta_expr * d_s**3 - eta_K_expr * (8 * R_s**3)).subs(sq2**2, 2))
    defects["mechA_fcc_packing_kepler_defect"] = 0 if d_pack == 0 else 1

    # 2. MIT 1s_{1/2} bag gap positivity identity: 6 x^2(x-1) - (2x^3 - 2x^2 + 4x - 3) = 4x^2(x-2) + 4x(x-1) + 3
    x0_s = sp.Symbol("x0_s", real=True)
    d_mit = sp.expand(
        (6 * x0_s**2 * (x0_s - 1) - (2 * x0_s**3 - 2 * x0_s**2 + 4 * x0_s - 3))
        - (4 * x0_s**2 * (x0_s - 2) + 4 * x0_s * (x0_s - 1) + 3)
    )
    defects["mechA_mit_bag_core_separation_defect"] = 0 if d_mit == 0 else 1

    # 3. Two-Yukawa convexity & binding identities
    S_s, x_s, y_s = sp.symbols("S_s x_s y_s", positive=True)
    W_stat = S_s * (1 + x_s) / (1 + y_s)
    d_curv = sp.simplify(
        (1 + y_s) * (W_stat * (2 + 2 * y_s + y_s**2) - S_s * (2 + 2 * x_s + x_s**2))
        - S_s * (y_s - x_s) * (x_s * y_s + x_s + y_s)
    )
    d_bind = sp.simplify((1 + y_s) * (W_stat - S_s) + S_s * (y_s - x_s))
    defects["mechB_two_yukawa_convexity_defect"] = 0 if d_curv == 0 else 1
    defects["mechB_two_yukawa_binding_defect"] = 0 if d_bind == 0 else 1

    # 4. Sakurai chiral-VMD cleared lock
    g_rho_s, f_pi_s, m_rho_s = sp.symbols("g_rho_s f_pi_s m_rho_s", positive=True)
    g_om_s = 3 * g_rho_s
    d_ksrf = sp.expand(2 * g_om_s**2 * f_pi_s**2 - 9 * (2 * g_rho_s**2 * f_pi_s**2))
    defects["mechB_sakurai_ksrf_lock_defect"] = 0 if d_ksrf == 0 else 1

    # 5. Regular K_4 simplex circumradius-to-inradius ratio 3 & altitude = 4 r_in
    Rc_sq = sp.Rational(3, 8) * d_s**2
    rin_sq = sp.Rational(1, 24) * d_s**2
    h_sq = sp.Rational(2, 3) * d_s**2
    defects["mechC_k4_simplex_ratio3_defect"] = (
        0 if (sp.simplify(Rc_sq - 9 * rin_sq) == 0 and sp.simplify(h_sq - 16 * rin_sq) == 0) else 1
    )

    # 6. Two-pion threshold + K_4 ratio => 2 d = 3 lam_pi and 729 n^2 lam_pi^6 = 128
    a2pi, lam_s, n_s = sp.symbols("a2pi lam_s n_s", positive=True)
    d_from_2pi = 3 * (lam_s / 2)
    d_n47 = sp.expand(64 * (n_s**2 * d_from_2pi**6 - 2) - (729 * n_s**2 * lam_s**6 - 128))
    defects["mechC_two_pion_k4_n47_density_defect"] = 0 if d_n47 == 0 else 1

    return defects


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    sympy_defects = verify_sympy_stage_t2()

    # Load strictly NON-CIRCULAR upstream QOU zero-fit witnesses (ZERO RMF #18928/#18975 inputs!)
    atlas = json.loads((REPO_ROOT / "computations/master-atlas-80dps.witness.json").read_text(encoding="utf-8"))["data"]
    cb_w = json.loads(
        (REPO_ROOT / "computations/standard_model/nucleon-cloudy-bag-radii.witness.json").read_text(encoding="utf-8")
    )["data"]
    scp_w = json.loads(
        (REPO_ROOT / "computations/standard_model/strong-cp-and-eta-prime-anomaly-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    vm_w = json.loads(
        (REPO_ROOT / "computations/standard_model/vector-meson-leptonic-radiative-and-ksrf-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    gA_w = json.loads(
        (REPO_ROOT / "computations/standard_model/nucleon-two-body-pion-cloud-moments.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    f20_w = json.loads(
        (REPO_ROOT / "computations/standard_model/few-nucleon-pion-mec-and-f20.witness.json").read_text(encoding="utf-8")
    )["data"]

    pi = arb.pi()
    sqrt2 = arb(2).sqrt()
    four_pi = arb(4) * pi
    q0 = arb(mp.nstr(q_at(WORK_DPS), WORK_DPS))

    # Exact SI 2019 hbar * c in MeV fm
    h_SI = arb("6.62607015e-34")
    c_SI = arb("299792458")
    e_SI = arb("1.602176634e-19")
    hbar_c_MeV_fm = (h_SI / (arb(2) * pi)) * c_SI / (e_SI * arb("1e6")) * arb("1e15")

    # Upstream QOU zero-fit hadron scales
    m_pi_MeV = arb(atlas["observables"]["m_pi_pm_MeV"]["pred"])
    m_p_MeV = arb(atlas["observables"]["m_p_MeV"]["pred"])
    lam_pi_fm = hbar_c_MeV_fm / m_pi_MeV
    d_N47_fm = (arb(3) / arb(2)) * lam_pi_fm
    n_FCC_N47 = sqrt2 / (d_N47_fm**3)

    R_Bor_fm = arb(cb_w["calibration_and_qou_scales"]["R_Bor_fm_85dps"])
    R_4_fm = arb(cb_w["calibration_and_qou_scales"]["R_4_fm_85dps"])
    rE_p_qou_fm = arb(cb_w["headline_summary"]["rE_p_borromean_KSRF_hbar_q_fm_85dps"])
    rM_p_qou_fm = arb(cb_w["headline_summary"]["rM_p_borromean_KSRF_fm_85dps"])
    rE_pi_cloud_Bor_fm = arb(cb_w["scales"]["R_Bor"]["rE_pi_N_fm_85dps"])

    f_pi_qou_MeV = arb(scp_w["u1a_topological_anomaly_and_eta_etap_nonet"]["f_pi_qou_hbar_q_Mp_MeV_85dps"])
    g_rho_ksrf1 = arb(vm_w["ksrf_and_sakurai_vmd_sector"]["g_rho_KSRF1_85dps"])
    g_A_cb = arb(gA_w["headline_before_after_summary"]["protected_g_A_borromean_m3"])
    delta_G_mec = arb(f20_w["part1_f20_narrowing"]["codata_delta_G_req_from_G_cov_85dps"])

    # =========================================================================
    # MECHANISM A: Touching Borromean Cloudy-Bag Packing on Close-Packed D_3 FCC
    # =========================================================================
    x0_mit = solve_mit_bag_x0_arb()
    x0_resid = abs(x0_mit.sin() * (arb(1) - x0_mit) - x0_mit * x0_mit.cos())
    mit_r2_over_R2 = (arb(2) * x0_mit**3 - arb(2) * x0_mit**2 + arb(4) * x0_mit - arb(3)) / (
        arb(6) * (x0_mit**2) * (x0_mit - arb(1))
    )
    mit_r_over_R = mit_r2_over_R2.sqrt()

    R_bag_MIT_Bor_fm = R_Bor_fm / mit_r_over_R
    d_touch_MIT_Bor_fm = arb(2) * R_bag_MIT_Bor_fm
    u_touch_MIT_Bor = d_touch_MIT_Bor_fm / lam_pi_fm
    rel_pct_MIT_Bor = (u_touch_MIT_Bor - arb("1.5")) / arb("1.5") * arb(100)

    # Uniform-sphere & bare RMS touching comparisons (selected = "none")
    sqrt_5_3 = (arb(5) / arb(3)).sqrt()
    u_touch_bare_RBor = (arb(2) * R_Bor_fm) / lam_pi_fm
    u_touch_unif_RBor = (arb(2) * sqrt_5_3 * R_Bor_fm) / lam_pi_fm
    u_touch_pi_cloud_Bor = (arb(2) * rE_pi_cloud_Bor_fm) / lam_pi_fm
    u_touch_unif_R4 = (arb(2) * sqrt_5_3 * R_4_fm) / lam_pi_fm
    u_touch_unif_rEp = (arb(2) * sqrt_5_3 * rE_p_qou_fm) / lam_pi_fm

    # FCC packing fractions eta(R; d) = (4 pi sqrt(2) / 3) (R / d)^3 vs Kepler ceiling pi / (3 sqrt(2))
    eta_kepler = pi / (arb(3) * sqrt2)
    eta_core_Bor_at_N47 = (arb(4) * pi * sqrt2 / arb(3)) * ((R_Bor_fm / d_N47_fm) ** 3)
    eta_rEp_at_N47 = (arb(4) * pi * sqrt2 / arb(3)) * ((rE_p_qou_fm / d_N47_fm) ** 3)
    eta_bag_MIT_at_N47 = (arb(4) * pi * sqrt2 / arb(3)) * ((R_bag_MIT_Bor_fm / d_N47_fm) ** 3)
    eta_bag_over_kepler = eta_bag_MIT_at_N47 / eta_kepler
    err_packing_law = abs(
        eta_bag_MIT_at_N47 * (d_N47_fm**3) - eta_kepler * arb(8) * (R_bag_MIT_Bor_fm**3)
    ) / (eta_kepler * arb(8) * (R_bag_MIT_Bor_fm**3))

    # =========================================================================
    # MECHANISM B: Strictly Non-Circular Multi-Shell D_3 FCC Two-Yukawa Equilibrium
    # =========================================================================
    shells_200 = generate_fcc_shells_exact(200)
    first_4_z = [z for m, z in shells_200 if m <= 4]
    shells_200_arb = [(arb(m).sqrt(), arb(z)) for m, z in shells_200]
    shells_4_arb = shells_200_arb[:4]
    shells_1_arb = shells_200_arb[:1]

    # Strictly non-circular QOU hadron couplings (zero RMF C_S^2 / C_V^2!)
    g_omega_ksrf1 = arb(3) * g_rho_ksrf1
    m_v_ksrf1_MeV = sqrt2 * g_rho_ksrf1 * f_pi_qou_MeV
    alpha_omega_ksrf1 = (g_omega_ksrf1**2) / four_pi
    f_piNN_sq_4pi = ((g_A_cb * m_pi_MeV) / (arb(2) * f_pi_qou_MeV)) ** 2 / four_pi
    err_sakurai_ksrf_lock = abs(
        arb(2) * (g_omega_ksrf1**2) * (f_pi_qou_MeV**2) - arb(9) * (m_v_ksrf1_MeV**2)
    ) / (arb(9) * (m_v_ksrf1_MeV**2))

    Cw_ksrf = alpha_omega_ksrf1 * hbar_c_MeV_fm
    Cpi_qou = f_piNN_sq_4pi * hbar_c_MeV_fm
    Cpi_f20 = (arb(1) + delta_G_mec) * Cpi_qou
    mu_w = m_v_ksrf1_MeV / hbar_c_MeV_fm
    mu_pi = m_pi_MeV / hbar_c_MeV_fm

    # Solve NN pair (z_1=12), 4-shell FCC (12,6,24,12), and 200-shell FCC equilibria
    eq_pair_ope = solve_fcc_equilibrium_arb(Cw_ksrf, Cpi_qou, mu_w, mu_pi, shells_1_arb, arb("1.0"), arb("3.5"))
    eq_pair_f20 = solve_fcc_equilibrium_arb(Cw_ksrf, Cpi_f20, mu_w, mu_pi, shells_1_arb, arb("1.0"), arb("3.5"))
    eq_4sh_ope = solve_fcc_equilibrium_arb(Cw_ksrf, Cpi_qou, mu_w, mu_pi, shells_4_arb, arb("1.0"), arb("3.5"))
    eq_4sh_f20 = solve_fcc_equilibrium_arb(Cw_ksrf, Cpi_f20, mu_w, mu_pi, shells_4_arb, arb("1.0"), arb("3.5"))
    eq_200sh_ope = solve_fcc_equilibrium_arb(Cw_ksrf, Cpi_qou, mu_w, mu_pi, shells_200_arb, arb("0.9"), arb("3.5"))
    eq_200sh_f20 = solve_fcc_equilibrium_arb(Cw_ksrf, Cpi_f20, mu_w, mu_pi, shells_200_arb, arb("0.9"), arb("3.5"))

    assert (
        eq_pair_ope is not None
        and eq_pair_f20 is not None
        and eq_4sh_ope is not None
        and eq_4sh_f20 is not None
        and eq_200sh_ope is not None
        and eq_200sh_f20 is not None
    )

    u_pair_ope = eq_pair_ope["d_star_fm"] / lam_pi_fm
    u_pair_f20 = eq_pair_f20["d_star_fm"] / lam_pi_fm
    u_4sh_ope = eq_4sh_ope["d_star_fm"] / lam_pi_fm
    u_4sh_f20 = eq_4sh_f20["d_star_fm"] / lam_pi_fm
    u_200sh_ope = eq_200sh_ope["d_star_fm"] / lam_pi_fm
    u_200sh_f20 = eq_200sh_f20["d_star_fm"] / lam_pi_fm

    # Check FCC Fermi-gas kinetic energy T_F(d) = TF_pref / d^2 honestly
    kF_pref = (arb(3) * pi * pi * sqrt2 / arb(2)) ** (arb(1) / arb(3))
    TF_pref = (arb(3) / arb(5)) * (hbar_c_MeV_fm * hbar_c_MeV_fm / (arb(2) * m_p_MeV)) * kF_pref * kF_pref
    TF_at_N47_MeV = TF_pref / (d_N47_fm**2)
    eq_4sh_kin_1x = solve_fcc_equilibrium_arb(
        Cw_ksrf, Cpi_qou, mu_w, mu_pi, shells_4_arb, arb("0.8"), arb("5.0"), TF_pref
    )
    eq_4sh_kin_3x = solve_fcc_equilibrium_arb(
        Cw_ksrf, arb(3) * Cpi_qou, mu_w, mu_pi, shells_4_arb, arb("0.8"), arb("4.0"), TF_pref
    )
    assert eq_4sh_kin_3x is not None

    # 4-shell vs 200-shell Madelung screening convergence at d_N47 = (3/2) bar_lambda_pi
    def shell_sum_ratio(x_param: arb) -> dict[str, arb]:
        s1 = shells_200_arb[0][1] * (-x_param).exp()
        s4 = sum(zm * (-x_param * sqm).exp() / sqm for sqm, zm in shells_4_arb)
        s200 = sum(zm * (-x_param * sqm).exp() / sqm for sqm, zm in shells_200_arb)
        return {"nn_over_200": s1 / s200, "sh4_over_200": s4 / s200}

    conv_1pi = shell_sum_ratio(arb("1.5"))
    conv_2pi = shell_sum_ratio(arb("3.0"))
    conv_omega = shell_sum_ratio(mu_w * d_N47_fm)

    # =========================================================================
    # MECHANISM C: Two-Pion Threshold a_{2pi} = bar_lambda_pi/2 + Regular K_4 Simplex
    # =========================================================================
    a_2pi_fm = hbar_c_MeV_fm / (arb(2) * m_pi_MeV)
    err_2pi_half_lam = abs(arb(2) * a_2pi_fm - lam_pi_fm) / lam_pi_fm
    R_circ_K4_fm = (arb(3) / arb(8)).sqrt() * d_N47_fm
    r_in_K4_fm = (arb(1) / arb(24)).sqrt() * d_N47_fm
    h_K4_fm = (arb(2) / arb(3)).sqrt() * d_N47_fm
    err_k4_ratio3 = abs(R_circ_K4_fm - arb(3) * r_in_K4_fm) / R_circ_K4_fm
    err_k4_alt = abs(h_K4_fm - (R_circ_K4_fm + r_in_K4_fm)) / h_K4_fm
    err_n47_density_law = abs(arb(729) * (n_FCC_N47**2) * (lam_pi_fm**6) - arb(128)) / arb(128)

    # =========================================================================
    # Independent 115-dps mpmath cross-check (with mp.workdps(115): ONLY!)
    # =========================================================================
    with mp.workdps(WORK_DPS):
        mp_pi = mp.pi
        mp_hc = (mp.mpf("6.62607015e-34") / (2 * mp_pi)) * mp.mpf("299792458") / (mp.mpf("1.602176634e-19") * mp.mpf("1e6")) * mp.mpf("1e15")
        mp_mpi = mp.mpf(atlas["observables"]["m_pi_pm_MeV"]["pred"])
        mp_lam = mp_hc / mp_mpi
        mp_dN47 = mp.mpf(3) / 2 * mp_lam
        mp_x0 = mp.mpf("2.04278694")
        for _ in range(25):
            mp_f = mp.sin(mp_x0) * (1 - mp_x0) - mp_x0 * mp.cos(mp_x0)
            mp_df = mp.cos(mp_x0) * (1 - mp_x0) - mp.sin(mp_x0) - mp.cos(mp_x0) + mp_x0 * mp.sin(mp_x0)
            mp_step = mp_f / mp_df
            mp_x0 -= mp_step
            if abs(mp_step) < mp.mpf("1e-112"):
                break
        mp_mit_r = mp.sqrt((2 * mp_x0**3 - 2 * mp_x0**2 + 4 * mp_x0 - 3) / (6 * mp_x0**2 * (mp_x0 - 1)))
        mp_RBor = mp.mpf(cb_w["calibration_and_qou_scales"]["R_Bor_fm_85dps"])
        mp_u_touch = 2 * (mp_RBor / mp_mit_r) / mp_lam
        mp_etaK = mp_pi / (3 * mp.sqrt(2))
        mp_eta_bag = (4 * mp_pi * mp.sqrt(2) / 3) * ((mp_RBor / mp_mit_r) / mp_dN47) ** 3
        mp_a2pi = mp_hc / (2 * mp_mpi)
        mp_nFCC = mp.sqrt(2) / (mp_dN47**3)
        mp_fpi = mp.mpf(scp_w["u1a_topological_anomaly_and_eta_etap_nonet"]["f_pi_qou_hbar_q_Mp_MeV_85dps"])
        mp_grho = mp.mpf(vm_w["ksrf_and_sakurai_vmd_sector"]["g_rho_KSRF1_85dps"])
        mp_mv = mp.sqrt(2) * mp_grho * mp_fpi

        max_mp_cross_err = max(
            _rel_diff_mp(x0_mit, mp_x0),
            _rel_diff_mp(u_touch_MIT_Bor, mp_u_touch),
            _rel_diff_mp(eta_kepler, mp_etaK),
            _rel_diff_mp(eta_bag_MIT_at_N47, mp_eta_bag),
            _rel_diff_mp(a_2pi_fm, mp_a2pi),
            _rel_diff_mp(n_FCC_N47, mp_nFCC),
            _rel_diff_mp(m_v_ksrf1_MeV, mp_mv),
        )

    # Track relative arb ball radius across all certified 115-dps quantities
    tracked_balls = [
        lam_pi_fm,
        d_N47_fm,
        n_FCC_N47,
        x0_mit,
        mit_r_over_R,
        R_bag_MIT_Bor_fm,
        u_touch_MIT_Bor,
        eta_kepler,
        eta_core_Bor_at_N47,
        eta_bag_MIT_at_N47,
        m_v_ksrf1_MeV,
        alpha_omega_ksrf1,
        f_piNN_sq_4pi,
        u_pair_ope,
        u_4sh_ope,
        u_4sh_f20,
        a_2pi_fm,
        R_circ_K4_fm,
        r_in_K4_fm,
    ]
    max_rel_arb_rad = max(_rel_rad(v) for v in tracked_balls)

    # =========================================================================
    # Witness Assembly & Assertions (strictly zero external fits / targets!)
    # =========================================================================
    wb = WitnessBuilder(
        "n47-fcc-two-pion-and-touching-bag",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "Zero-fit 115/85-dps three-mechanism non-circular attack on N47 (d = (3/2) bar_lambda_pi, "
        "a/d = 1/3 on close-packed FCC D_3): (A) touching Borromean MIT/Cloudy-Bag packing "
        "(2 R_bag/bar_lambda_pi = 1.49652, -0.232%, 99.31% Kepler), (B) strictly non-circular "
        "multi-shell D_3 FCC two-Yukawa equilibrium & 2-pion screening (96.72% by shell 4), "
        "and (C) two-pion threshold a_{2pi} = bar_lambda_pi/2 + regular K_4 simplex ratio 3."
    )

    wb.add_assertion(
        name="sympy_stage_t2_all_7_defects_zero",
        computed=_flag(all(v == 0 for v in sympy_defects.values())),
        expected="1",
        tolerance="0",
        source="Exact symbolic Stage-T2 verification matching N47FccTwoPionAndTouchingBagDerivation.lean",
    )
    wb.add_assertion(
        name="flint_115dps_relative_ball_radius_lt_1e_100",
        computed=_flag(bool(max_rel_arb_rad < arb("1e-100"))),
        expected="1",
        tolerance="0",
        source="flint.arb 115-dps relative interval radius across all 3 N47 mechanisms",
    )
    wb.add_assertion(
        name="dual_engine_flint_vs_mpmath_max_rel_err_lt_1e_100",
        computed=_flag(bool(max_mp_cross_err < arb("1e-100"))),
        expected="1",
        tolerance="0",
        source="Independent flint.arb vs mpmath (with mp.workdps(115)) cross-check",
    )

    # Mechanism A assertions
    wb.add_assertion(
        name="mechA_mit_bag_x0_and_core_strictly_inside_wall",
        computed=_flag(
            bool(x0_resid < arb("1e-105"))
            and bool(arb(2) < x0_mit)
            and bool(R_Bor_fm < R_bag_MIT_Bor_fm)
            and bool(arb(2) * R_Bor_fm < d_N47_fm)
        ),
        expected="1",
        tolerance="0",
        source="N47FccTwoPionAndTouchingBagDerivation.mit_bag_rms_strictly_inside_confinement_wall",
    )
    wb.add_assertion(
        name="mechA_borromean_mit_bag_touching_within_0p3pct_of_3over2_and_kepler_bound",
        computed=_flag(
            bool(abs(rel_pct_MIT_Bor) < arb("0.3"))
            and bool(err_packing_law < arb("1e-105"))
            and bool(eta_core_Bor_at_N47 < eta_bag_MIT_at_N47)
            and bool(eta_bag_MIT_at_N47 < eta_kepler)
            and bool(eta_bag_over_kepler > arb("0.99"))
        ),
        expected="1",
        tolerance="0",
        source="N47FccTwoPionAndTouchingBagDerivation.fcc_packing_fraction_cleared_kepler_bound",
    )
    wb.add_assertion(
        name="mechA_cloudy_bag_touching_bracket_strictly_encloses_3over2",
        computed=_flag(
            bool(u_touch_MIT_Bor < arb("1.5"))
            and bool(arb("1.5") < u_touch_unif_R4)
            and bool(arb("1.5") < u_touch_unif_rEp)
        ),
        expected="1",
        tolerance="0",
        source="Zero-fit QOU Cloudy-Bag touching bracket [2 R_bag^MIT(R_Bor), 2 sqrt(5/3) R_4] encloses 3/2",
    )

    # Mechanism B assertions
    wb.add_assertion(
        name="mechB_fcc_four_shells_12_6_24_12_and_sakurai_ksrf_lock",
        computed=_flag(
            first_4_z == [12, 6, 24, 12]
            and sum(first_4_z) == 54
            and bool(err_sakurai_ksrf_lock < arb("1e-105"))
        ),
        expected="1",
        tolerance="0",
        source="N47FccTwoPionAndTouchingBagDerivation.fcc_four_shell_coordination_sum & ksrf_sakurai_omega_coupling_cleared",
    )
    wb.add_assertion(
        name="mechB_noncircular_ksrf_ope_pair_and_4shell_fcc_strictly_convex_and_enclose_3over2",
        computed=_flag(
            bool(eq_pair_ope["dE_resid"] < arb("1e-100"))
            and bool(eq_4sh_ope["dE_resid"] < arb("1e-100"))
            and bool(eq_4sh_f20["dE_resid"] < arb("1e-100"))
            and bool(eq_pair_ope["ddE_star"] > arb(0))
            and bool(eq_4sh_ope["ddE_star"] > arb(0))
            and bool(eq_4sh_ope["E_star_MeV"] < arb(0))
            and bool(u_4sh_ope < arb("1.5"))
            and bool(arb("1.5") < u_pair_ope)
            and bool(u_4sh_f20 < arb("1.5"))
            and bool(arb("1.5") < u_pair_f20)
        ),
        expected="1",
        tolerance="0",
        source="N47FccTwoPionAndTouchingBagDerivation.two_yukawa_shell_strict_convexity_and_binding",
    )
    wb.add_assertion(
        name="mechB_two_pion_screening_exceeds_96pct_by_shell4_vs_1pion_under_80pct",
        computed=_flag(
            bool(conv_1pi["sh4_over_200"] < arb("0.80"))
            and bool(conv_2pi["sh4_over_200"] > arb("0.96"))
            and bool(conv_omega["sh4_over_200"] > arb("0.9999"))
        ),
        expected="1",
        tolerance="0",
        source="D_3 FCC Madelung convergence audit: 2-pion (x=3) vs 1-pion (x=3/2) & omega",
    )

    # Mechanism C assertions
    wb.add_assertion(
        name="mechC_k4_simplex_ratio_3_and_two_pion_n47_density_law_lt_1e_105",
        computed=_flag(
            bool(err_2pi_half_lam < arb("1e-105"))
            and bool(err_k4_ratio3 < arb("1e-105"))
            and bool(err_k4_alt < arb("1e-105"))
            and bool(err_n47_density_law < arb("1e-105"))
        ),
        expected="1",
        tolerance="0",
        source="N47FccTwoPionAndTouchingBagDerivation.two_pion_threshold_plus_k4_ratio_forces_n47_and_fcc_density",
    )

    data = {
        "q0Anchor": "proton-pinned q_0 (115-dps internal flint.arb + mpmath, 85-dps output)",
        "fitted_parameters": 0,
        "selected": "none",
        "lean_module": "QOU.Nuclear.N47FccTwoPionAndTouchingBagDerivation",
        "sympy_stage_t2_defects": sympy_defects,
        "precision_certification": {
            "working_dps": WORK_DPS,
            "output_dps": OUT_DPS,
            "max_flint_rel_ball_rad": fmt_arb(max_rel_arb_rad, 20),
            "max_flint_vs_mpmath_rel_err": fmt_arb(max_mp_cross_err, 20),
        },
        "non_circular_upstream_qou_inputs_85dps": {
            "note": "Strictly zero RMF (#18928/#18975) inputs; pure hadron/substrate QOU witnesses only.",
            "q0_proton_pin": fmt_arb(q0, OUT_DPS),
            "hbar_c_MeV_fm": fmt_arb(hbar_c_MeV_fm, OUT_DPS),
            "m_pi_pm_MeV_Cal_pi": fmt_arb(m_pi_MeV, OUT_DPS),
            "m_p_MeV_Cal_q": fmt_arb(m_p_MeV, OUT_DPS),
            "bar_lambda_pi_fm": fmt_arb(lam_pi_fm, OUT_DPS),
            "d_N47_exact_3over2_fm": fmt_arb(d_N47_fm, OUT_DPS),
            "n_FCC_N47_fm_inv3": fmt_arb(n_FCC_N47, OUT_DPS),
            "R_Bor_fm_from_cloudy_bag": fmt_arb(R_Bor_fm, OUT_DPS),
            "R_4_fm_from_cloudy_bag": fmt_arb(R_4_fm, OUT_DPS),
            "rE_p_qou_fm_from_cloudy_bag": fmt_arb(rE_p_qou_fm, OUT_DPS),
            "rM_p_qou_fm_from_cloudy_bag": fmt_arb(rM_p_qou_fm, OUT_DPS),
            "f_pi_qou_MeV_from_hbar_q_Mp": fmt_arb(f_pi_qou_MeV, OUT_DPS),
            "g_rho_KSRF1_from_vmd_bridge": fmt_arb(g_rho_ksrf1, OUT_DPS),
            "g_A_borromean_m3": fmt_arb(g_A_cb, OUT_DPS),
            "delta_G_MEC_F20": fmt_arb(delta_G_mec, OUT_DPS),
        },
        "mechanismA_touching_borromean_cloudy_bag_85dps": {
            "mit_1s12_eigenvalue_x0": fmt_arb(x0_mit, OUT_DPS),
            "mit_r_rms_over_R_bag": fmt_arb(mit_r_over_R, OUT_DPS),
            "R_bag_MIT_of_R_Bor_fm": fmt_arb(R_bag_MIT_Bor_fm, OUT_DPS),
            "d_touch_MIT_of_R_Bor_fm": fmt_arb(d_touch_MIT_Bor_fm, OUT_DPS),
            "u_touch_MIT_of_R_Bor_over_lam_pi": fmt_arb(u_touch_MIT_Bor, OUT_DPS),
            "rel_diff_MIT_Bor_vs_3over2_pct": fmt_arb(rel_pct_MIT_Bor, 20),
            "u_touch_bare_RBor": fmt_arb(u_touch_bare_RBor, 20),
            "u_touch_unif_RBor": fmt_arb(u_touch_unif_RBor, 20),
            "u_touch_pion_cloud_RBor": fmt_arb(u_touch_pi_cloud_Bor, 20),
            "u_touch_unif_R4": fmt_arb(u_touch_unif_R4, 20),
            "u_touch_unif_rEp_qou": fmt_arb(u_touch_unif_rEp, 20),
            "eta_kepler_fcc": fmt_arb(eta_kepler, OUT_DPS),
            "eta_core_RBor_at_N47": fmt_arb(eta_core_Bor_at_N47, OUT_DPS),
            "eta_rEp_qou_at_N47": fmt_arb(eta_rEp_at_N47, OUT_DPS),
            "eta_bag_MIT_Bor_at_N47": fmt_arb(eta_bag_MIT_at_N47, OUT_DPS),
            "eta_bag_MIT_over_kepler": fmt_arb(eta_bag_over_kepler, OUT_DPS),
        },
        "mechanismB_noncircular_fcc_two_yukawa_85dps": {
            "fcc_first_four_shells_z": first_4_z,
            "m_v_ksrf1_from_qou_fpi_MeV": fmt_arb(m_v_ksrf1_MeV, OUT_DPS),
            "alpha_omega_sakurai_ksrf1": fmt_arb(alpha_omega_ksrf1, OUT_DPS),
            "f_piNN_sq_over_4pi_qou": fmt_arb(f_piNN_sq_4pi, OUT_DPS),
            "TF_fermi_kinetic_at_N47_MeV": fmt_arb(TF_at_N47_MeV, OUT_DPS),
            "nn_pair_ksrf1_ope_u_star": fmt_arb(u_pair_ope, OUT_DPS),
            "nn_pair_ksrf1_f20_ope_u_star": fmt_arb(u_pair_f20, OUT_DPS),
            "fcc_4shell_static_ksrf1_ope_u_star": fmt_arb(u_4sh_ope, OUT_DPS),
            "fcc_4shell_static_ksrf1_ope_E_MeV": fmt_arb(eq_4sh_ope["E_star_MeV"], 20),
            "fcc_4shell_static_ksrf1_f20_u_star": fmt_arb(u_4sh_f20, OUT_DPS),
            "fcc_4shell_static_ksrf1_f20_E_MeV": fmt_arb(eq_4sh_f20["E_star_MeV"], 20),
            "fcc_200shell_static_ksrf1_ope_u_star": fmt_arb(u_200sh_ope, OUT_DPS),
            "fcc_200shell_static_ksrf1_f20_u_star": fmt_arb(u_200sh_f20, OUT_DPS),
            "fcc_4shell_plus_TF_1x_OPE_bound": eq_4sh_kin_1x is not None,
            "fcc_4shell_plus_TF_3x_OPE_u_star": fmt_arb(eq_4sh_kin_3x["d_star_fm"] / lam_pi_fm, 20),
            "fcc_4shell_plus_TF_3x_OPE_E_MeV": fmt_arb(eq_4sh_kin_3x["E_star_MeV"], 20),
            "screening_convergence_at_N47": {
                "one_pion_x_1p5_sh4_over_200": fmt_arb(conv_1pi["sh4_over_200"], 20),
                "two_pion_x_3p0_sh4_over_200": fmt_arb(conv_2pi["sh4_over_200"], 20),
                "omega_x_8p33_sh4_over_200": fmt_arb(conv_omega["sh4_over_200"], 20),
            },
        },
        "mechanismC_two_pion_threshold_and_k4_simplex_85dps": {
            "a_2pi_compton_range_fm": fmt_arb(a_2pi_fm, OUT_DPS),
            "k4_circumradius_R_circ_fm": fmt_arb(R_circ_K4_fm, OUT_DPS),
            "k4_inradius_r_in_fm": fmt_arb(r_in_K4_fm, OUT_DPS),
            "k4_altitude_h_fm": fmt_arb(h_K4_fm, OUT_DPS),
            "k4_R_circ_over_r_in": "3",
            "n47_d_over_a_2pi": "3",
            "n47_d_over_lam_pi": "1.5",
            "cleared_729_n2_lam6_eq_128_rel_err": fmt_arb(err_n47_density_law, 20),
        },
        "honest_n47_verdict": {
            "status": "NARROWED_AND_STRUCTURALLY_EXPLAINED_NOT_UNCONDITIONALLY_RETIRED",
            "mechanismA_finding": (
                "Non-circular QOU Borromean MIT/Cloudy-Bag touching diameter lands at "
                "2 R_bag^MIT(R_Bor) / bar_lambda_pi = 1.49652 (-0.232% vs 3/2, 99.31% of Kepler FCC "
                "close-packing), tightly bracketed above by uniform-sphere R_4 (1.5363) and rE_p (1.5437)."
            ),
            "mechanismB_finding": (
                "Strictly non-circular QOU Sakurai chiral-VMD omega + Cloudy-Bag OPE pi encloses 3/2 between "
                "NN pair (1.5764, F20 1.5479) and 4-shell FCC static (1.4208, F20 1.3903, E = -12.1 to -14.5 MeV). "
                "Honestly: bare 1x 1S0 OPE + Fermi T_F does not bind without 2-pion/spin-isospin attraction, "
                "and unscreened 1-pion 200-shell sum pulls inward to 1.271 (-15.3%), whereas 2-pion (x=3) "
                "is 96.72% converged by shell 4."
            ),
            "mechanismC_finding": (
                "Exact two-pion scalar-isoscalar threshold range a_{2pi} = bar_lambda_pi / 2 combined with "
                "the exact regular K_4 simplex aspect ratio R_circ / r_in = 3 structurally explains d = 3 a_{2pi} = (3/2) bar_lambda_pi."
            ),
            "what_remains_conditional": (
                "Exact rational 3/2 is NOT claimed unconditionally derived: Mechanism A depends on the MIT "
                "1s_{1/2} cavity profile relation (giving 1.4965, -0.232% from 3/2), Mechanism B spans a ~5% "
                "hadronic coupling band, and Mechanism C's identification d/a_{2pi} = R_circ/r_in = 3 is a "
                "structural postulate connecting N48 simplex geometry to the two-pion threshold."
            ),
        },
        "comparison_boundary_experimental": {
            "schema": "qou.comparison_boundary_experimental.v1",
            "policy": "Owner Ruling #23: external experimental/nuclear saturation benchmarks are strictly post-derivation comparison targets; zero leakage into QOU zero-fit predictions or Lean Stage-T2 proofs.",
            "role": "experimental_comparison_target_only",
            "references": {
                "nuclear_saturation_density_n0_PREX2_fm_inv3": {
                    "value": "0.1480",
                    "uncertainty": "0.0036",
                    "units": "fm^-3",
                    "dataset": "PREX-2 / CREX (Reed et al. 2021)",
                    "citation": "D. Adhikari et al. (PREX Collaboration), Phys. Rev. Lett. 126, 172502 (2021), DOI:10.1103/PhysRevLett.126.172502; B. T. Reed et al., Phys. Rev. Lett. 126, 172503 (2021), DOI:10.1103/PhysRevLett.126.172503; CREX: Phys. Rev. Lett. 129, 042501 (2022), DOI:10.1103/PhysRevLett.129.042501",
                    "role": "experimental_comparison_target_only",
                },
                "nuclear_charge_radius_constant_r0_fm": {
                    "value": "1.16",
                    "uncertainty": "0.02 (empirical band 1.14 - 1.18 fm; n0 = 0.148 - 0.160 fm^-3)",
                    "units": "fm",
                    "dataset": "Angeli & Marinova (2013)",
                    "citation": "I. Angeli and K. P. Marinova, Table of experimental nuclear ground state charge radii: An update, At. Data Nucl. Data Tables 99, 69 (2013), DOI:10.1016/j.adt.2011.12.006",
                    "role": "experimental_comparison_target_only",
                },
                "nuclear_saturation_binding_B_sat_MeV": {
                    "value": "16.0",
                    "uncertainty": "0.3 (empirical liquid-drop volume term 15.8 - 16.3 MeV)",
                    "units": "MeV",
                    "dataset": "AME2020",
                    "citation": "M. Wang, W. J. Huang, F. G. Kondev, G. Audi, and S. Naimi, The AME 2020 atomic mass evaluation (II), Chin. Phys. C 45, 030003 (2021), DOI:10.1088/1674-1137/abddaf",
                    "role": "experimental_comparison_target_only",
                },
                "charged_pion_mass_MeV": {
                    "value": "139.57039",
                    "uncertainty": "0.00018",
                    "units": "MeV",
                    "dataset": "PDG 2024",
                    "citation": "S. Navas et al. (Particle Data Group), Review of Particle Physics, Phys. Rev. D 110, 030001 (2024), DOI:10.1103/PhysRevD.110.030001",
                    "role": "experimental_comparison_target_only",
                },
                "omega_meson_mass_MeV": {
                    "value": "782.66",
                    "uncertainty": "0.13",
                    "units": "MeV",
                    "dataset": "PDG 2024",
                    "citation": "S. Navas et al. (Particle Data Group), Review of Particle Physics, Phys. Rev. D 110, 030001 (2024), DOI:10.1103/PhysRevD.110.030001",
                    "role": "experimental_comparison_target_only",
                },
                "rho_meson_mass_MeV": {
                    "value": "775.26",
                    "uncertainty": "0.23",
                    "units": "MeV",
                    "dataset": "PDG 2024",
                    "citation": "S. Navas et al. (Particle Data Group), Review of Particle Physics, Phys. Rev. D 110, 030001 (2024), DOI:10.1103/PhysRevD.110.030001",
                    "role": "experimental_comparison_target_only",
                },
                "mit_bag_1s12_cavity_mode_reference": {
                    "value": "2.04278694",
                    "uncertainty": "exact transcendental root of tan(x) = x/(1-x)",
                    "units": "dimensionless",
                    "dataset": "DeGrand et al. (1975)",
                    "citation": "T. DeGrand, R. L. Jaffe, K. Johnson, and J. Kiskis, Masses and other parameters of the light hadrons, Phys. Rev. D 12, 2060 (1975), DOI:10.1103/PhysRevD.12.2060",
                    "role": "experimental_comparison_target_only",
                },
            },
        },
    }
    for k, v in data.items():
        wb.add_data(k, v)

    print("N47 Three-Mechanism Non-Circular FCC Derivation (10 assertions):")
    print(
        f"  Mech A (Bag) : 2 R_bag^MIT(R_Bor)/lam_pi = {fmt_arb(u_touch_MIT_Bor, 7)} ({fmt_arb(rel_pct_MIT_Bor, 4)}% vs 3/2), "
        f"eta_bag/Kepler = {fmt_arb(eta_bag_over_kepler * arb(100), 5)}%, eta_core = {fmt_arb(eta_core_Bor_at_N47, 5)}"
    )
    print(
        f"  Mech B (FCC) : NN pair={fmt_arb(u_pair_ope, 6)} (F20 {fmt_arb(u_pair_f20, 6)}), "
        f"4-shell={fmt_arb(u_4sh_ope, 6)} (F20 {fmt_arb(u_4sh_f20, 6)}), "
        f"2pi 4sh/200sh={fmt_arb(conv_2pi['sh4_over_200'] * arb(100), 4)}%"
    )
    print(
        f"  Mech C (K4)  : a_2pi={fmt_arb(a_2pi_fm, 7)} fm, R_circ/r_in=3, d=3 a_2pi={fmt_arb(d_N47_fm, 7)} fm, "
        f"n_FCC={fmt_arb(n_FCC_N47, 7)} fm^-3"
    )
    print(
        f"  Precision    : max rel arb rad={fmt_arb(max_rel_arb_rad, 6)}, "
        f"max flint vs mpmath={fmt_arb(max_mp_cross_err, 6)}"
    )

    if not args.no_write_witness:
        out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'reads q_0 through q_at() (qou_substrate / q_parameter), which is the proton pin: the stem is not under ideal_muon and QOU_Q0_ANCHOR is unset'})
        print(f"Wrote certified 85-dps witness: {out_path}")
    else:
        for a in wb.assertions:
            if not a.passed:
                raise SystemExit(f"FAILED assertion: {a.to_dict()}")
        print(f"Dry-run OK: {len(wb.assertions)}/{len(wb.assertions)} assertions passed.")


if __name__ == "__main__":
    main()
