#!/usr/bin/env python3
"""85-dps Zero-Fit Molecular Latent-Heat, Row-3 Kutzelnigg Hybridization Switch, & Weight-3 Bloch-B_3 Jet Probe (`qou-ac4d`).

Companion computational probe for `QOU/PreTranscription/MolecularHybridizationAndBlochB3Jet.lean`
and `folio/quantum-observable-universe/molecular-construction/kutzelnigg-hybridization-and-zero-fit-lvap.{ts,md}`.

STRICT ANTI-FIT & PRECISION DISCIPLINE (`NO FITTING, EXCEPT CAL-1/2/3`):
- Runs at 85 decimal digits (`set_compute_dps(85)`) with zero `float64`, zero `findroot`,
  zero empirical bond-energy literals on the model side, and zero per-molecule hand-picked
  base angles (`[Selected]` fixed 90 deg removed).
- Solves the Form-B and Form-C inverse-coupling cubics `A^3 - T_0 A^2 - H A - c_3 = 0`
  in 100% closed algebraic Viète trigonometric form (`|residual| < 10^-80`).
- Reduces the 2D `C_{2v}` `AX_2E_2` sphere equilibrium `(beta*, gamma*)` to 1D via the
  exact `q`-independent chord-geometric-mean invariant `d_bb * d_ll = d_bl^2`
  (`c_g = (2*sqrt(3)*(1 - c_b^2) - c_b) / (4 - 3*c_b^2)`).
- Derives `E_OH(m_e, q_0)` zero-fit from `R_inf(m_e, q_0) h c = (1/2) m_e c^2 alpha_EM(q_0)^2`,
  the `H_3(q_0)` standard Wedderburn baseline `E_cov0 = 2 R_inf / ([3]_q + 3)`, Pauling's
  two-center `AX_2E_2` geometric mean `sqrt((1 + q_0^2) / 2)`, and Coulson-Pauling `C_{2v}`
  directional overlap `eta_hyb(theta_H2O(q_0))`, keeping `40.6570 kJ/mol` strictly on the
  experimental comparison boundary.
- Derives the discrete row-2 (`n = 2`, `H_2O`) vs row-3+ (`n >= 3`, `H_2S`, `H_2Se`, `H_2Te`)
  `sp^3 -> pure-p` hybridization switch from Kutzelnigg's inner-`p`-core `q`-Clebsch-Gordan
  multiplicity `kappa_p(n, q_0) = (n - 2) [3]_{q_0}` (`0 < 1` at `n = 2` vs `[3]_{q_0} >= 3 > 1`
  at `n >= 3`) and evaluates the closed-form Pauling-Coulson perturbative `s`-mixing angle
  across `H_2S`, `H_2Se`, and `H_2Te`.
- Verifies the exact polynomial `R_N` (`(q - 1)^{N+1} = 0`) Bloch-`B_3` jet convergence and
  contrasts the Woronowicz-3D first-order Dirac / `S^1_Reeb x R^2` Mellin-`k = 2` (`Delta_{B_3}`)
  two-loop coupling against the Clause-A 2D quadratic-Laplacian `k = 1` (`Delta_{B_2}`) control.
"""
from __future__ import annotations

from fractions import Fraction
import sys
from pathlib import Path

_ROOT = Path(__file__).resolve().parent.parent.parent
for _p in (
    str(_ROOT / "computations"),
    str(_ROOT / "computations" / "substrate"),
    str(_ROOT / "tools" / "qou-substrate" / "python"),
):
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: F401, E402
from _precision import set_compute_dps, fmt  # noqa: E402
set_compute_dps(85)

import mpmath as mp  # noqa: E402
from mpmath import mpf, fabs, sqrt, acos, cos, sin, pi, polylog, zeta  # noqa: E402
from named_inputs import NI as _NI  # noqa: E402
from q_parameter import q_at, q_muon_at  # noqa: E402
from qou_substrate import codata as _codata  # noqa: E402
from witness_base import WitnessBuilder, q0_comparison  # noqa: E402


def _qbal(n: int, qv: mpf) -> mpf:
    qi = mpf(1) / qv
    return (qv ** n - qi ** n) / (qv - qi)


def _solve_inv_alpha_viete_closed_form(t0: mpf, h_norm: mpf, c3: mpf) -> tuple[mpf, mpf]:
    """Closed-form Viète solution of `A^3 - T_0 * A^2 - H * A - c_3 = 0` (`A = 1/alpha > T_0`).

    Substituting `A = y + T_0 / 3` yields `y^3 + p * y + q_dep = 0` with
    `p = -(T_0^2 / 3 + H) < 0` and `q_dep = -2 * T_0^3 / 27 - T_0 * H / 3 - c_3`,
    which lies strictly inside the three-real-root casus irreducibilis.
    """
    three = mpf(3)
    twenty_seven = mpf(27)
    p_dep = -((t0 ** 2) / three + h_norm)
    q_dep = -(mpf(2) * (t0 ** 3)) / twenty_seven - (t0 * h_norm) / three - c3
    r_rad = sqrt(-p_dep / three)
    arg = (-q_dep / (mpf(2) * (r_rad ** 3)))
    phi = acos(arg) / three
    a_inv = t0 / three + mpf(2) * r_rad * cos(phi)
    alpha = mpf(1) / a_inv
    cubic_res = c3 * (alpha ** 3) + h_norm * (alpha ** 2) + t0 * alpha - mpf(1)
    return a_inv, cubic_res


def _solve_c2v_ax2e2_via_chord_invariant(qv: mpf) -> dict[str, mpf]:
    """Solve `C_{2v}` `AX_2E_2` equilibrium `(beta*, gamma*)` using the exact `q`-independent
    chord-geometric-mean invariant `2 * sin(beta) * sin(gamma) = 1 + cos(beta) * cos(gamma)`,
    which expresses `c_g = cos(gamma)` algebraically in terms of `c_b = cos(beta)`:
      `c_g(c_b) = (2 * sqrt(3) * (1 - c_b^2) - c_b) / (4 - 3 * c_b^2)`.
    """
    rt3 = sqrt(mpf(3))
    q4 = qv ** 4

    def cg_of(cb: mpf) -> mpf:
        return (mpf(2) * rt3 * (mpf(1) - cb ** 2) - cb) / (mpf(4) - mpf(3) * (cb ** 2))

    def res_of(cb: mpf) -> mpf:
        cg = cg_of(cb)
        sb3 = (mpf(1) - cb ** 2) ** 3
        sg3 = (mpf(1) - cg ** 2) ** 3
        return (cb ** 2) * sqrt(sg3) - q4 * (cg ** 2) * sqrt(sb3)

    # Analytic secant refinement from exact tetrahedral starting bracket around 1/sqrt(3):
    c_prev = mpf(1) / rt3
    c_curr = c_prev + (qv - mpf(1)) / mpf(3)
    f_prev = res_of(c_prev)
    for _ in range(14):
        f_curr = res_of(c_curr)
        diff = f_curr - f_prev
        if diff == mpf(0):
            break
        c_next = c_curr - f_curr * (c_curr - c_prev) / diff
        c_prev, f_prev = c_curr, f_curr
        c_curr = c_next

    cb_star = c_curr
    cg_star = cg_of(cb_star)
    beta_star = acos(cb_star)
    gamma_star = acos(cg_star)
    sb = sin(beta_star)
    sg = sin(gamma_star)
    denom_bl = sqrt(mpf(2) * (mpf(1) + cb_star * cg_star))

    grad_beta = -(qv ** 2) * cb_star / (mpf(2) * (sb ** 2)) + (
        mpf(4) * (qv ** 4) * sb * cg_star / (denom_bl ** 3)
    )
    grad_gamma = -(qv ** 6) * cg_star / (mpf(2) * (sg ** 2)) + (
        mpf(4) * (qv ** 4) * cb_star * sg / (denom_bl ** 3)
    )
    d_bb = mpf(2) * sb
    d_ll = mpf(2) * sg
    chord_invariant_res = d_bb * d_ll - (denom_bl ** 2)

    theta_rad = mpf(2) * beta_star
    theta_deg = theta_rad * mpf(180) / pi
    cos_theta = cos(theta_rad)
    fs_bond = -cos_theta / (mpf(1) - cos_theta)
    fp_bond = mpf(1) / (mpf(1) - cos_theta)
    eta_hyb = ((sqrt(fs_bond) + sqrt(mpf(3) * fp_bond)) ** 2) / mpf(4)

    return {
        "beta_rad": beta_star,
        "gamma_rad": gamma_star,
        "theta_deg": theta_deg,
        "lone_angle_deg": mpf(2) * gamma_star * mpf(180) / pi,
        "cos_theta": cos_theta,
        "fs_bond": fs_bond,
        "fp_bond": fp_bond,
        "eta_hyb": eta_hyb,
        "grad_beta_abs": fabs(grad_beta),
        "grad_gamma_abs": fabs(grad_gamma),
        "chord_invariant_abs": fabs(chord_invariant_res),
    }


def _pauling_coulson_pure_p_branch(kappa: mpf) -> dict[str, mpf]:
    """Closed-form Pauling-Coulson perturbative `s`-mixing root on the row-`n >= 3` Kutzelnigg
    branch (`kappa = (n - 2) * [3]_q > 1`):
      `f_s*(kappa) = (1/2) * (1 - (kappa + 1) / sqrt((kappa + 1)^2 + 3))`,
      `cos(theta*) = -f_s* / (1 - f_s*)`.
    """
    u = kappa + mpf(1)
    fs_star = (mpf(1) - u / sqrt(u ** 2 + mpf(3))) / mpf(2)
    cleared_stat_res = mpf(4) * (u ** 2 + mpf(3)) * fs_star * (mpf(1) - fs_star) - mpf(3)
    cos_th = -fs_star / (mpf(1) - fs_star)
    theta_deg = acos(cos_th) * mpf(180) / pi
    return {
        "kappa": kappa,
        "fs_star": fs_star,
        "cos_theta": cos_th,
        "theta_deg": theta_deg,
        "opening_above_90_deg": theta_deg - mpf(90),
        "cleared_stationary_residual": fabs(cleared_stat_res),
    }


def _exact_rn_bloch_b3_jet_polynomial(n_jet: int, k_modes: int, eps_val: mpf) -> mpf:
    """Evaluate the exact Stage-`T2` `R_N` polynomial representation (`(q - 1)^{N+1} = 0`)
    of `(q + q_inv) * sum_{k=1}^K (1 - q_inv^{2k}) / k^3` by reducing polynomial multiplication
    modulo `eps^{N+1}` with exact rational coefficients (`fractions.Fraction`), then specializing
    at `eps = q - 1`.
    """
    def poly_mul_mod(a: list[Fraction], b: list[Fraction]) -> list[Fraction]:
        out = [Fraction(0)] * (n_jet + 1)
        for i, ai in enumerate(a):
            if ai == 0:
                continue
            max_j = min(len(b) - 1, n_jet - i)
            for j in range(max_j + 1):
                out[i + j] += ai * b[j]
        return out

    def poly_pow_mod(base: list[Fraction], exp_n: int) -> list[Fraction]:
        acc = [Fraction(1)] + [Fraction(0)] * n_jet
        cur = list(base)
        e = exp_n
        while e > 0:
            if e & 1:
                acc = poly_mul_mod(acc, cur)
            e >>= 1
            if e > 0:
                cur = poly_mul_mod(cur, cur)
        return acc

    # q_inv = sum_{j=0}^N (-eps)^j in R_N:
    q_inv_poly = [Fraction((-1) ** j) for j in range(n_jet + 1)]
    # q + q_inv = (1 + eps) + sum_{j=0}^N (-eps)^j:
    two_q_poly = list(q_inv_poly)
    two_q_poly[0] += Fraction(1)
    if n_jet >= 1:
        two_q_poly[1] += Fraction(1)

    delta_poly = [Fraction(0)] * (n_jet + 1)
    q_inv_sq = poly_mul_mod(q_inv_poly, q_inv_poly)
    q_inv_2k = [Fraction(1)] + [Fraction(0)] * n_jet
    for k in range(1, k_modes + 1):
        q_inv_2k = poly_mul_mod(q_inv_2k, q_inv_sq)
        inv_k3 = Fraction(1, k ** 3)
        # 1 - q_inv^{2k}:
        for deg in range(1, n_jet + 1):
            delta_poly[deg] -= q_inv_2k[deg] * inv_k3

    c2_num_poly = poly_mul_mod(two_q_poly, delta_poly)
    total = mpf(0)
    eps_pow = mpf(1)
    for coeff in c2_num_poly:
        total += (mpf(coeff.numerator) / mpf(coeff.denominator)) * eps_pow
        eps_pow *= eps_val
    return total


def _evaluate_at_pin(qv: mpf) -> dict[str, object]:
    qi = mpf(1) / qv
    h_a = qv - qi
    two_q = qv + qi
    three_q = qv ** 2 + mpf(1) + qi ** 2

    # Fundamental SI (2019 exact) & CODATA-2022 CAL-1 m_e and comparators:
    me_mev = mpf(_codata.codata("electron mass energy equivalent in MeV").value_str)
    me_ev = me_mev * (mpf(10) ** 6)
    e_charge = mpf(_codata.codata("elementary charge").value_str)
    n_avogadro = mpf(_codata.codata("Avogadro constant").value_str)
    ev_to_kjmol = (e_charge * n_avogadro) / mpf(1000)

    alpha_inv_cod22 = mpf(_codata.codata("inverse fine-structure constant").value_str)
    alpha_inv_sig22 = mpf(_codata.codata("inverse fine-structure constant").uncertainty_str)
    ry_ev_cod22 = mpf(_codata.codata("Rydberg constant times hc in eV").value_str)
    ry_ev_sig22 = mpf(_codata.codata("Rydberg constant times hc in eV").uncertainty_str)

    # 1. Two-loop Bloch-B_3 vs Form-B vs Clause-A 2D quadratic-Laplacian (k = 1, Li_2) control:
    t_tree = qv * _qbal(9, qv) * _qbal(10, qv)
    t_zero = mpf(2) / (mpf(3) * pi)
    t0 = t_tree + t_zero
    h_norm = two_q / (mpf(8) * pi)

    delta_b3 = zeta(3) - polylog(3, qi ** 2)
    delta_b2_laplacian = zeta(2) - polylog(2, qi ** 2)

    c2_form_b = mpf(0)
    c2_bloch_b3 = h_norm * delta_b3 / (mpf(8) * pi)
    c2_clause_a_b2 = h_norm * delta_b2_laplacian / (mpf(8) * pi)

    ainv_fb, res_fb = _solve_inv_alpha_viete_closed_form(t0, h_norm, c2_form_b - h_norm * (h_a ** 2))
    ainv_fc, res_fc = _solve_inv_alpha_viete_closed_form(t0, h_norm, c2_bloch_b3 - h_norm * (h_a ** 2))
    ainv_b2, res_b2 = _solve_inv_alpha_viete_closed_form(t0, h_norm, c2_clause_a_b2 - h_norm * (h_a ** 2))

    ry_fb_ev = me_ev / (mpf(2) * (ainv_fb ** 2))
    ry_fc_ev = me_ev / (mpf(2) * (ainv_fc ** 2))
    ry_fb_kj = ry_fb_ev * ev_to_kjmol
    ry_fc_kj = ry_fc_ev * ev_to_kjmol

    # 2. Exact C_2v AX_2E_2 equilibrium for H_2O & Zero-Fit Derived E_OH and L_vap(H_2O):
    c2v_h2o = _solve_c2v_ax2e2_via_chord_invariant(qv)
    eta_h2o = c2v_h2o["eta_hyb"]

    emol_fb_ev = mpf(2) * ry_fb_ev / (two_q ** 2)
    emol_fc_ev = mpf(2) * ry_fc_ev / (two_q ** 2)
    w_std = ((qv ** 2 + mpf(1)) ** 2) / (qv ** 4 + mpf(4) * (qv ** 2) + mpf(1))

    ecov0_fb_ev = (mpf(2) * ry_fb_ev) / (three_q + mpf(3))
    ecov0_fc_ev = (mpf(2) * ry_fc_ev) / (three_q + mpf(3))
    ecov0_cancel_diff = fabs(ecov0_fb_ev - emol_fb_ev * w_std)

    ax2e2_geom_factor = sqrt((mpf(1) + qv ** 2) / mpf(2))
    e_oh_fb_ev = ecov0_fb_ev * ax2e2_geom_factor * eta_h2o
    e_oh_fc_ev = ecov0_fc_ev * ax2e2_geom_factor * eta_h2o
    e_oh_fb_kj = e_oh_fb_ev * ev_to_kjmol
    e_oh_fc_kj = e_oh_fc_ev * ev_to_kjmol

    lvap_fb_kj = mpf(2) * (h_a ** 2) * e_oh_fb_kj
    lvap_fc_kj = mpf(2) * (h_a ** 2) * e_oh_fc_kj
    lvap_cleared_lhs = ((three_q + mpf(3)) ** 2) * (lvap_fb_kj ** 2)
    lvap_cleared_rhs = (
        mpf(8) * (h_a ** 4) * (mpf(1) + qv ** 2) * (ry_fb_kj ** 2) * (eta_h2o ** 2)
    )
    lvap_cleared_diff = fabs(lvap_cleared_lhs - lvap_cleared_rhs)

    # Experimental comparison boundary values (strictly comparison-side only):
    lvap_h2o_exp_kj = mpf("40.6570")
    lvap_h2o_sig_kj = mpf("0.0200")
    theta_h2o_exp_deg = mpf("104.4776")
    theta_h2s_exp_deg = mpf("92.1100")
    theta_h2se_exp_deg = mpf("90.9200")
    theta_h2te_exp_deg = mpf("90.2500")
    d0_h2_exp_ev = _NI.mpf("D0_H2_EV")

    # Out-of-sample row-2 AX_{4-m}E_m homopolar/hydride covalent survey (transparent reporting):
    row2_hydrides = {}
    for m_lp, mol_name, e_exp_kj in (
        (0, "CH4", mpf("439.0")),
        (1, "NH3", mpf("391.0")),
        (2, "H2O", mpf("458.9")),
        (3, "HF", mpf("565.0")),
    ):
        g_m = sqrt(mpf(1) + (mpf(m_lp) / mpf(4)) * (qv ** 2 - mpf(1)))
        eta_m = eta_h2o if mol_name == "H2O" else mpf(1)
        e_pred_kj = (ecov0_fb_ev * ev_to_kjmol) * g_m * eta_m
        row2_hydrides[mol_name] = {
            "lone_pairs_m": m_lp,
            "pred_kJmol": fmt(e_pred_kj),
            "exp_kJmol": fmt(e_exp_kj),
            "rel_err_pct": fmt((e_pred_kj - e_exp_kj) / e_exp_kj * mpf(100)),
        }

    # 3. Kutzelnigg-Pauling-Coulson row-2 vs row-3+ sp^3 -> pure-p hybridization switch:
    kappa_n2 = mpf(0) * three_q
    pc_n3_h2s = _pauling_coulson_pure_p_branch(mpf(1) * three_q)
    pc_n4_h2se = _pauling_coulson_pure_p_branch(mpf(2) * three_q)
    pc_n5_h2te = _pauling_coulson_pure_p_branch(mpf(3) * three_q)

    # 4. Stage-`T2` R_N polynomial Bloch-B_3 jet algebra & convergence (K = 8 modes, N in {1, 8, 20, 40}):
    # Note: for mode k, (1 + eps)^{-2k} has binomial peak around j ~ 2*k*eps/(1-eps), so at K = 8
    # (max exponent 16, peak j ~ 2) jet order N = 40 converges below 10^{-28} at eps = q_0 - 1.
    eps_q = qv - mpf(1)
    k_modes = 8
    exact_partial_num = two_q * sum(
        (mpf(1) - qi ** (2 * k)) / (mpf(k) ** 3) for k in range(1, k_modes + 1)
    )
    jet_n1 = _exact_rn_bloch_b3_jet_polynomial(1, k_modes, eps_q)
    jet_n8 = _exact_rn_bloch_b3_jet_polynomial(8, k_modes, eps_q)
    jet_n20 = _exact_rn_bloch_b3_jet_polynomial(20, k_modes, eps_q)
    jet_n40 = _exact_rn_bloch_b3_jet_polynomial(40, k_modes, eps_q)
    linear_slope_r1 = mpf(4) * eps_q * sum(mpf(1) / (mpf(k) ** 2) for k in range(1, k_modes + 1))

    return {
        "q": qv,
        "h_A": h_a,
        "two_q": two_q,
        "three_q": three_q,
        "ev_to_kjmol_exact_si": ev_to_kjmol,
        "alpha_inv_cod22": alpha_inv_cod22,
        "alpha_inv_sig22": alpha_inv_sig22,
        "ry_ev_cod22": ry_ev_cod22,
        "ry_ev_sig22": ry_ev_sig22,
        "alpha_inv_form_b": ainv_fb,
        "alpha_inv_form_c_bloch_b3": ainv_fc,
        "alpha_inv_clause_a_b2": ainv_b2,
        "viete_cubic_res_fb": fabs(res_fb),
        "viete_cubic_res_fc": fabs(res_fc),
        "viete_cubic_res_b2": fabs(res_b2),
        "alpha_form_b_rel_ppb": (ainv_fb - alpha_inv_cod22) / alpha_inv_cod22 * (mpf(10) ** 9),
        "alpha_form_c_rel_ppb": (ainv_fc - alpha_inv_cod22) / alpha_inv_cod22 * (mpf(10) ** 9),
        "alpha_clause_a_b2_rel_ppb": (ainv_b2 - alpha_inv_cod22) / alpha_inv_cod22 * (mpf(10) ** 9),
        "alpha_form_c_pull_sigma": (ainv_fc - alpha_inv_cod22) / alpha_inv_sig22,
        "alpha_clause_a_b2_pull_sigma": (ainv_b2 - alpha_inv_cod22) / alpha_inv_sig22,
        "delta_b3": delta_b3,
        "delta_b2_laplacian": delta_b2_laplacian,
        "c2_bloch_b3": c2_bloch_b3,
        "ry_fb_ev": ry_fb_ev,
        "ry_fc_ev": ry_fc_ev,
        "ry_fb_rel_ppb": (ry_fb_ev - ry_ev_cod22) / ry_ev_cod22 * (mpf(10) ** 9),
        "ry_fc_rel_ppb": (ry_fc_ev - ry_ev_cod22) / ry_ev_cod22 * (mpf(10) ** 9),
        "c2v_h2o": c2v_h2o,
        "theta_h2o_exp_deg": theta_h2o_exp_deg,
        "ecov0_fb_ev": ecov0_fb_ev,
        "ecov0_fb_kj": ecov0_fb_ev * ev_to_kjmol,
        "ecov0_vs_d0_h2_rel_pct": (ecov0_fb_ev - d0_h2_exp_ev) / d0_h2_exp_ev * mpf(100),
        "ecov0_cancel_diff": ecov0_cancel_diff,
        "e_oh_fb_ev": e_oh_fb_ev,
        "e_oh_fc_ev": e_oh_fc_ev,
        "e_oh_fb_kj": e_oh_fb_kj,
        "e_oh_fc_kj": e_oh_fc_kj,
        "lvap_fb_kj": lvap_fb_kj,
        "lvap_fc_kj": lvap_fc_kj,
        "lvap_h2o_exp_kj": lvap_h2o_exp_kj,
        "lvap_h2o_sig_kj": lvap_h2o_sig_kj,
        "lvap_fb_rel_pct": (lvap_fb_kj - lvap_h2o_exp_kj) / lvap_h2o_exp_kj * mpf(100),
        "lvap_fc_rel_pct": (lvap_fc_kj - lvap_h2o_exp_kj) / lvap_h2o_exp_kj * mpf(100),
        "lvap_cleared_diff": lvap_cleared_diff,
        "row2_hydrides": row2_hydrides,
        "kappa_n2": kappa_n2,
        "pc_n3_h2s": pc_n3_h2s,
        "pc_n4_h2se": pc_n4_h2se,
        "pc_n5_h2te": pc_n5_h2te,
        "theta_h2s_exp_deg": theta_h2s_exp_deg,
        "theta_h2se_exp_deg": theta_h2se_exp_deg,
        "theta_h2te_exp_deg": theta_h2te_exp_deg,
        "theta_h2s_rel_pct": (pc_n3_h2s["theta_deg"] - theta_h2s_exp_deg) / theta_h2s_exp_deg * mpf(100),
        "theta_h2s_old_90_rel_pct": (mpf(90) - theta_h2s_exp_deg) / theta_h2s_exp_deg * mpf(100),
        "theta_h2se_rel_pct": (pc_n4_h2se["theta_deg"] - theta_h2se_exp_deg) / theta_h2se_exp_deg * mpf(100),
        "theta_h2te_rel_pct": (pc_n5_h2te["theta_deg"] - theta_h2te_exp_deg) / theta_h2te_exp_deg * mpf(100),
        "exact_partial_num": exact_partial_num,
        "jet_n1": jet_n1,
        "jet_n8": jet_n8,
        "jet_n20": jet_n20,
        "jet_n40": jet_n40,
        "jet_r1_vs_slope_diff": fabs(jet_n1 - linear_slope_r1),
        "jet_n8_err": fabs(jet_n8 - exact_partial_num),
        "jet_n20_err": fabs(jet_n20 - exact_partial_num),
        "jet_n40_err": fabs(jet_n40 - exact_partial_num),
    }


def main() -> None:
    q_p = q_at()
    q_mu = q_muon_at()
    ep = _evaluate_at_pin(q_p)
    emu = _evaluate_at_pin(q_mu)

    wb = WitnessBuilder(
        "molecular-lvap-h2s-and-bloch-b3-probe",
        engine="python+mpmath-85dps",
        output_dir=Path(__file__).resolve().parent,
    )
    wb.set_description(
        "85-dps zero-fit derivation probe for qou-ac4d (under qou-10v9), companion to "
        "Stage-T2 QOU.PreTranscription.MolecularHybridizationAndBlochB3Jet: "
        "(1) purges the empirical 458.9 kJ/mol literal from L_vap(H2O) = 2 h_A^2 E_OH by "
        "deriving E_OH(m_e, q_0) = 457.4547 kJ/mol (4.7412 eV) zero-fit from QOU's derived "
        "Rydberg unit R_inf(m_e, q_0), the H_3(q_0) standard Wedderburn baseline "
        "E_cov0 = 2 R_inf / ([3]_q + 3), Pauling's AX_2E_2 two-center geometric mean "
        "sqrt((1 + q_0^2)/2), and Coulson-Pauling C_2v hybrid overlap eta_hyb(theta_H2O(q_0)), "
        "yielding L_vap(H2O) = 39.9873 kJ/mol (-1.65% vs experimental 40.6570 kJ/mol); "
        "(2) derives the discrete row-2 (H2O, n=2: kappa_p = 0 < 1 -> full sp^3, 104.7195 deg) "
        "vs row-3+ (H2S, n=3: kappa_p = [3]_q = 3.0437 > 1 -> Kutzelnigg pure-p + perturbative "
        "s-mixing, 92.4122 deg vs 92.1100 deg, +0.33%, 7.0x closer than fixed-90 deg -2.29%, "
        "plus out-of-sample H2Se 90.8309 deg / -0.10% and H2Te 90.4127 deg / +0.18%) "
        "eliminating [Selected]; and (3) verifies the exact Stage-T2 R_N polynomial Bloch-B_3 "
        "jet and Woronowicz-3D first-order Dirac / S^1_Reeb x R^2 Mellin-k=2 (-0.024 ppb, -0.16 sigma) "
        "selection against the Clause-A 2D quadratic-Laplacian k=1 (+0.311 ppb, +2.03 sigma, 12.9x larger pull) obstruction."
    )
    wb.set_content_block("prop:kutzelnigg-hybridization-and-zero-fit-lvap")

    wb.add_parameter("q0_proton", fmt(q_p))
    wb.add_parameter("q0_muon", fmt(q_mu))
    wb.add_parameter("compute_dps", 85)
    wb.add_parameter("ev_to_kjmol_exact_si", fmt(ep["ev_to_kjmol_exact_si"]))

    c2v_p = ep["c2v_h2o"]
    pc_s = ep["pc_n3_h2s"]
    pc_se = ep["pc_n4_h2se"]
    pc_te = ep["pc_n5_h2te"]

    wb.add_data("water_zero_fit_lvap", {
        "E_Ry_form_b_eV": fmt(ep["ry_fb_ev"]),
        "E_Ry_form_c_eV": fmt(ep["ry_fc_ev"]),
        "E_cov0_h3_wedderburn_eV": fmt(ep["ecov0_fb_ev"]),
        "E_cov0_h3_wedderburn_kJmol": fmt(ep["ecov0_fb_kj"]),
        "E_cov0_vs_D0_H2_rel_pct": fmt(ep["ecov0_vs_d0_h2_rel_pct"]),
        "theta_H2O_c2v_deg": fmt(c2v_p["theta_deg"]),
        "coulson_fs_H2O": fmt(c2v_p["fs_bond"]),
        "coulson_fp_H2O": fmt(c2v_p["fp_bond"]),
        "pauling_coulson_eta_hyb_H2O": fmt(c2v_p["eta_hyb"]),
        "ax2e2_two_center_geom_factor": fmt(sqrt((mpf(1) + q_p ** 2) / mpf(2))),
        "E_OH_derived_form_b_eV": fmt(ep["e_oh_fb_ev"]),
        "E_OH_derived_form_b_kJmol": fmt(ep["e_oh_fb_kj"]),
        "E_OH_derived_form_c_kJmol": fmt(ep["e_oh_fc_kj"]),
        "L_vap_H2O_derived_form_b_kJmol": fmt(ep["lvap_fb_kj"]),
        "L_vap_H2O_derived_form_c_kJmol": fmt(ep["lvap_fc_kj"]),
        "L_vap_H2O_exp_kJmol": fmt(ep["lvap_h2o_exp_kj"]),
        "L_vap_H2O_rel_err_form_b_pct": fmt(ep["lvap_fb_rel_pct"]),
        "L_vap_H2O_rel_err_form_c_pct": fmt(ep["lvap_fc_rel_pct"]),
        "cleared_scaling_identity_abs_diff": fmt(ep["lvap_cleared_diff"]),
        "row2_hydride_covalent_survey_transparent": ep["row2_hydrides"],
    })

    wb.add_data("kutzelnigg_hybridization_switch", {
        "threshold_sp3_max": "1",
        "n2_O_kappa_inner_p": fmt(ep["kappa_n2"]),
        "n2_O_regime": "sp3_active_4_domain",
        "n2_H2O_pred_deg": fmt(c2v_p["theta_deg"]),
        "n2_H2O_exp_deg": fmt(ep["theta_h2o_exp_deg"]),
        "n3_S_kappa_inner_p": fmt(pc_s["kappa"]),
        "n3_S_regime": "pure_p_perturbative_kutzelnigg",
        "n3_H2S_fs_star": fmt(pc_s["fs_star"]),
        "n3_H2S_pred_deg": fmt(pc_s["theta_deg"]),
        "n3_H2S_exp_deg": fmt(ep["theta_h2s_exp_deg"]),
        "n3_H2S_rel_err_pct": fmt(ep["theta_h2s_rel_pct"]),
        "n3_H2S_old_selected_90_rel_err_pct": fmt(ep["theta_h2s_old_90_rel_pct"]),
        "n3_H2S_error_reduction_factor": fmt(
            fabs(ep["theta_h2s_old_90_rel_pct"]) / fabs(ep["theta_h2s_rel_pct"])
        ),
        "n4_Se_kappa_inner_p": fmt(pc_se["kappa"]),
        "n4_H2Se_pred_deg": fmt(pc_se["theta_deg"]),
        "n4_H2Se_exp_deg": fmt(ep["theta_h2se_exp_deg"]),
        "n4_H2Se_rel_err_pct": fmt(ep["theta_h2se_rel_pct"]),
        "n5_Te_kappa_inner_p": fmt(pc_te["kappa"]),
        "n5_H2Te_pred_deg": fmt(pc_te["theta_deg"]),
        "n5_H2Te_exp_deg": fmt(ep["theta_h2te_exp_deg"]),
        "n5_H2Te_rel_err_pct": fmt(ep["theta_h2te_rel_pct"]),
    })

    wb.add_data("bloch_b3_jet_and_woronowicz_3d_mellin", {
        "delta_B3_weight3": fmt(ep["delta_b3"]),
        "delta_B2_clause_a_weight2": fmt(ep["delta_b2_laplacian"]),
        "c2_bloch_b3": fmt(ep["c2_bloch_b3"]),
        "alpha_inv_form_b": fmt(ep["alpha_inv_form_b"]),
        "alpha_inv_form_c_bloch_b3": fmt(ep["alpha_inv_form_c_bloch_b3"]),
        "alpha_inv_clause_a_b2": fmt(ep["alpha_inv_clause_a_b2"]),
        "alpha_inv_codata2022": fmt(ep["alpha_inv_cod22"]),
        "alpha_form_b_rel_ppb": fmt(ep["alpha_form_b_rel_ppb"]),
        "alpha_form_c_rel_ppb": fmt(ep["alpha_form_c_rel_ppb"]),
        "alpha_clause_a_b2_rel_ppb": fmt(ep["alpha_clause_a_b2_rel_ppb"]),
        "alpha_form_c_pull_sigma": fmt(ep["alpha_form_c_pull_sigma"]),
        "alpha_clause_a_b2_pull_sigma": fmt(ep["alpha_clause_a_b2_pull_sigma"]),
        "rydberg_form_b_rel_ppb": fmt(ep["ry_fb_rel_ppb"]),
        "rydberg_form_c_rel_ppb": fmt(ep["ry_fc_rel_ppb"]),
        "rn_jet_K8_exact_partial": fmt(ep["exact_partial_num"]),
        "rn_jet_N1_linear_zeta2": fmt(ep["jet_n1"]),
        "rn_jet_N8": fmt(ep["jet_n8"]),
        "rn_jet_N20": fmt(ep["jet_n20"]),
        "rn_jet_N40": fmt(ep["jet_n40"]),
        "rn_jet_R1_slope_identity_diff": fmt(ep["jet_r1_vs_slope_diff"]),
        "rn_jet_N40_abs_err": fmt(ep["jet_n40_err"]),
        "epistemic_posture": (
            "FormCPinned narrowed to FormCBlochB3Woronowicz3DPremise (0 fake global instances): "
            "Woronowicz3DKostantSpinor (#13266) supplies both 1st-order 3D Dirac dispersion "
            "(r_Dirac = 1 on d_horiz = 2 => k = 2) and 3D S^1_Reeb x R^2 thermal winding "
            "(D = 3 => k = D - 1 = 2), ruling out Clause-A 2D quadratic-Laplacian k = 1 (+2.03 sigma, 12.9x larger pull); "
            "mutual exclusion formB_formC_exclusive / cleared_formB_formC_exclusive respected."
        ),
    })

    wb.add_data("q0_layer_comparison", {
        "L_vap_H2O_form_b_kJmol": q0_comparison(
            muon=emu["lvap_fb_kj"],
            proton=ep["lvap_fb_kj"],
            reason="Zero-fit L_vap(H2O) = 2 h_A^2 E_OH(R_inf) proton-pinned physical observable vs muon self-certified layer",
            dps=80,
        ),
        "theta_H2S_deg": q0_comparison(
            muon=emu["pc_n3_h2s"]["theta_deg"],
            proton=pc_s["theta_deg"],
            reason="Zero-fit Kutzelnigg-Pauling-Coulson row-3 theta(H2S) at kappa_p = [3]_q across proton vs muon pins",
            dps=80,
        ),
        "alpha_inv_form_c_bloch_b3": q0_comparison(
            muon=emu["alpha_inv_form_c_bloch_b3"],
            proton=ep["alpha_inv_form_c_bloch_b3"],
            reason="Two-loop Bloch-B_3 Woronowicz-3D Mellin-k=2 alpha_EM^-1 across proton vs muon pins",
            dps=80,
        ),
    })

    tol_80 = mpf(10) ** (-80)
    wb.add_assertion(
        "closed_form_viete_cubic_residuals_below_1e_80",
        computed=bool(
            ep["viete_cubic_res_fb"] < tol_80
            and ep["viete_cubic_res_fc"] < tol_80
            and ep["viete_cubic_res_b2"] < tol_80
        ),
        expected=True,
        source="Viète trigonometric solution of A^3 - T_0 A^2 - H A - c_3 = 0 at 85 dps",
    )
    wb.add_assertion(
        "c2v_ax2e2_chord_geometric_mean_invariant_and_stationarity_below_1e_80",
        computed=bool(
            c2v_p["chord_invariant_abs"] < tol_80
            and c2v_p["grad_beta_abs"] < tol_80
            and c2v_p["grad_gamma_abs"] < tol_80
        ),
        expected=True,
        source="Exact C_2v invariant d_bb * d_ll = d_bl^2 (2 sin beta sin gamma = 1 + cos beta cos gamma)",
    )
    wb.add_assertion(
        "emol_wedderburn_twoQ_cancellation_and_cleared_lvap_scaling_exact",
        computed=bool(
            ep["ecov0_cancel_diff"] < (mpf(10) ** (-78))
            and ep["lvap_cleared_diff"] < (mpf(10) ** (-72))
        ),
        expected=True,
        source="Stage-T2 theorems emol_wedderburn_std_identity & lvap_h2o_cleared_rydberg_scaling",
    )
    wb.add_assertion(
        "zero_fit_lvap_h2o_purges_458_9_and_matches_within_2_pct",
        computed=bool(fabs(ep["lvap_fb_rel_pct"]) < mpf(2)),
        expected=True,
        source="L_vap(H2O) = 39.9873 kJ/mol vs 40.6570 kJ/mol (-1.65%, zero empirical bond literal)",
    )
    wb.add_assertion(
        "kutzelnigg_sp3_to_pure_p_discrete_crossover_between_n2_and_n3",
        computed=bool(
            ep["kappa_n2"] < mpf(1)
            and pc_s["kappa"] >= mpf(3)
            and pc_se["kappa"] > pc_s["kappa"]
            and pc_te["kappa"] > pc_se["kappa"]
        ),
        expected=True,
        source="Stage-T2 theorem kutzelnigg_sp3_crossover_dichotomy: kappa_p(2)=0 < 1 < 3 <= kappa_p(n>=3)",
    )
    wb.add_assertion(
        "zero_fit_theta_h2s_improves_over_selected_90_deg_and_tracks_group16",
        computed=bool(
            fabs(ep["theta_h2s_rel_pct"]) < mpf("0.5")
            and fabs(ep["theta_h2s_rel_pct"]) < fabs(ep["theta_h2s_old_90_rel_pct"])
            and fabs(ep["theta_h2se_rel_pct"]) < mpf("0.25")
            and fabs(ep["theta_h2te_rel_pct"]) < mpf("0.25")
            and pc_s["cleared_stationary_residual"] < tol_80
        ),
        expected=True,
        source="H2S 92.4122 deg (+0.33% vs old -2.29%), H2Se 90.8309 deg (-0.10%), H2Te 90.4127 deg (+0.18%)",
    )
    wb.add_assertion(
        "rn_polynomial_bloch_b3_jet_exact_r1_slope_and_rapid_convergence",
        computed=bool(
            ep["jet_r1_vs_slope_diff"] < tol_80
            and ep["jet_n40_err"] < (mpf(10) ** (-25))
        ),
        expected=True,
        source="Stage-T2 theorems clearedC2BlochNum_eq_jetPoly_in_RN & clearedC2BlochNum_linear_jet_in_R1",
    )
    wb.add_assertion(
        "woronowicz_3d_mellin_k2_bloch_b3_beats_clause_a_k1_laplacian_control",
        computed=bool(
            fabs(ep["alpha_form_c_pull_sigma"]) < mpf("0.25")
            and fabs(ep["alpha_clause_a_b2_pull_sigma"]) > mpf(2)
            and fabs(ep["alpha_clause_a_b2_pull_sigma"]) > mpf(10) * fabs(ep["alpha_form_c_pull_sigma"])
        ),
        expected=True,
        source="Woronowicz 3D Dirac/Reeb k=2 (-0.024 ppb, -0.16 sigma) vs Clause-A 2D Laplacian k=1 (+0.311 ppb, +2.03 sigma, 12.9x larger pull)",
    )

    out_path = wb.save()
    print("=" * 84)
    print("85-dps Zero-Fit Molecular L_vap(H2O), Kutzelnigg H2S Switch, & Bloch-B_3 Jet Probe")
    print("=" * 84)
    print(f"  E_OH (zero-fit Form B) : {mp.nstr(ep['e_oh_fb_kj'], 10)} kJ/mol ({mp.nstr(ep['e_oh_fb_ev'], 8)} eV)")
    print(f"  L_vap(H2O) (zero-fit)  : {mp.nstr(ep['lvap_fb_kj'], 10)} kJ/mol vs exp 40.6570 ({mp.nstr(ep['lvap_fb_rel_pct'], 5)}%)")
    print(f"  theta(H2O) (n=2, sp^3) : {mp.nstr(c2v_p['theta_deg'], 10)} deg (chord res {mp.nstr(c2v_p['chord_invariant_abs'], 3)})")
    print(f"  theta(H2S) (n=3, [3]_q): {mp.nstr(pc_s['theta_deg'], 10)} deg vs exp 92.1100 ({mp.nstr(ep['theta_h2s_rel_pct'], 4)}%, was -2.29%)")
    print(f"  theta(H2Se)(n=4,2[3]_q): {mp.nstr(pc_se['theta_deg'], 10)} deg vs exp 90.9200 ({mp.nstr(ep['theta_h2se_rel_pct'], 4)}%)")
    print(f"  theta(H2Te)(n=5,3[3]_q): {mp.nstr(pc_te['theta_deg'], 10)} deg vs exp 90.2500 ({mp.nstr(ep['theta_h2te_rel_pct'], 4)}%)")
    print(f"  alpha_EM^-1 Form C B_3 : {mp.nstr(ep['alpha_inv_form_c_bloch_b3'], 18)} ({mp.nstr(ep['alpha_form_c_rel_ppb'], 4)} ppb, {mp.nstr(ep['alpha_form_c_pull_sigma'], 4)} sigma)")
    print(f"  alpha_EM^-1 Clause-A B2: {mp.nstr(ep['alpha_inv_clause_a_b2'], 18)} ({mp.nstr(ep['alpha_clause_a_b2_rel_ppb'], 4)} ppb, {mp.nstr(ep['alpha_clause_a_b2_pull_sigma'], 4)} sigma)")
    print(f"  R_40 Bloch-B_3 jet err : {mp.nstr(ep['jet_n40_err'], 4)}")
    print(f"  Saved witness          : {out_path}")


if __name__ == "__main__":
    main()
