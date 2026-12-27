#!/usr/bin/env python3
"""N26 Electron Word Exhaustion (B3/H3(q)), N5 Koide Phase theta_K(q0) & qou-kle6 Klein-Bring Pentad Bridge.

Zero-fit, dual 115-dps FLINT (400-bit arb/acb) + independent mpmath (with mp.workdps(115))
+ exact SymPy companion probe for the pure Stage-T2 Lean 4 module:
  folio/quantum-observable-universe/lean/QOU/StandardModel/N26ElectronWordAndKoidePhaseBridge.lean

Three-pillar structural attack (free_parameters = 0, selected = "none", fake_retirements = 0):
  1. Pillar 1 (N26 Exhaustive Non-Pure Electron Word Classification in B_3 / H_3(q)):
     - Symbolically and numerically evaluates ALL 40 freely-reduced odd-length (L in {1, 3})
       words in B_3 on the 2D Specht (2,1) representation of H_3(q), certifying that det = -1
       for all 40 and tr = 0 holds iff w is one of the 6 positive half-twist conjugates of
       Delta_3 = sigma_0 sigma_1 sigma_0 (writhe +3) or their 6 N32 mirrors (writhe -3),
       strictly separated from the pure meson sigma_0^2 (tr = q^2 + q^-2 > 2, det = +1).
  2. Pillar 2 (N5 Koide Phase theta_K(q_0) Cubic-Symmetric Law & Brannen 2/9 Diagnostic):
     - Certifies sqrt(2) cos(3 theta_K) = 1 + 54 s_e s_mu s_tau / (s_e + s_mu + s_tau)^3 and
       1/2 < cos^2(3 theta_K) < 1 (0 < theta_K < pi/12) to < 1e-105.
     - Computes exact analytic phase elasticity d(theta_K)/d ln(m_mu/m_e), quantifies the
       exact theta_K shift from QOU's +211.206 ppb muon residual, and computes the exact
       muon mass ratio implied by Brannen's exact theta_K = 2/9 vs CODATA 2022.
  3. Pillar 3 (Open Bean qou-kle6 — Klein-Bring zeta_5 Pentad Coordinate Bridge):
     - Certifies Klein's degree-60 syzygy T^2 + H^3 = 1728 f^5, exact zeta_5-pentad
       invariance (f(zeta w) = zeta f(w), H(zeta w) = H(w), T(zeta w) = T(w)), and antipodal
       duality w -> -1/w both symbolically (SymPy) and numerically at w = q_0 in 400-bit
       FLINT acb + 115-dps mpmath mpc, keeping the residual w <-> eta identification honestly open.
"""

from __future__ import annotations

import argparse
import sys
import time
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(REPO_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from flint import acb, arb, ctx  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 115
OUT_DPS = 85
SHORT_DPS = 14
FLINT_PREC_BITS = 400
ctx.prec = FLINT_PREC_BITS


def fmt_arb(x: arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def run_sympy_audit() -> dict[str, object]:
    """Exhaustive symbolic certification across all 3 pillars."""
    q = sp.Symbol("q")
    qi = 1 / q
    h = q - qi

    # --- Pillar 1: Exhaustive 40-word B_3 / H_3(q) Specht (2,1) census ---
    mats = {
        "s0": sp.Matrix([[-qi, 1], [0, q]]),
        "s0i": sp.Matrix([[-q, 1], [0, qi]]),
        "s1": sp.Matrix([[q, 0], [1, -qi]]),
        "s1i": sp.Matrix([[qi, 0], [1, -q]]),
    }
    inv_map = {"s0": "s0i", "s0i": "s0", "s1": "s1i", "s1i": "s1"}
    writhe_map = {"s0": 1, "s1": 1, "s0i": -1, "s1i": -1}
    letters = ["s0", "s0i", "s1", "s1i"]

    len1_words = [(a,) for a in letters]
    len3_words = [
        (a, b, c)
        for a in letters
        for b in letters
        for c in letters
        if a != inv_map[b] and b != inv_map[c]
    ]
    all_40 = len1_words + len3_words

    traceless_pos = []
    traceless_neg = []
    fam_counts = {"traceless_pos_half_twist": 0, "traceless_neg_half_twist": 0,
                  "unlink_pm_h": 0, "opp_sign_hopf_pm_h_q2_qi2": 0, "split_trefoil_pm_h_q2_1_qi2": 0,
                  "other": 0}
    all_det_neg1 = True
    for w in all_40:
        M = sp.eye(2)
        for ch in w:
            M = M * mats[ch]
        tr_w = sp.simplify(M.trace())
        det_w = sp.simplify(M.det())
        if det_w != -1:
            all_det_neg1 = False
        wr = sum(writhe_map[ch] for ch in w)
        if tr_w == 0:
            if wr == 3:
                traceless_pos.append("".join(w))
                fam_counts["traceless_pos_half_twist"] += 1
            elif wr == -3:
                traceless_neg.append("".join(w))
                fam_counts["traceless_neg_half_twist"] += 1
            else:
                fam_counts["other"] += 1
        elif sp.simplify(tr_w - h) == 0 or sp.simplify(tr_w + h) == 0:
            fam_counts["unlink_pm_h"] += 1
        elif sp.simplify(tr_w - h * (q**2 + qi**2)) == 0 or sp.simplify(tr_w + h * (q**2 + qi**2)) == 0:
            fam_counts["opp_sign_hopf_pm_h_q2_qi2"] += 1
        elif (
            sp.simplify(tr_w - h * (q**2 + 1 + qi**2)) == 0
            or sp.simplify(tr_w + h * (q**2 + 1 + qi**2)) == 0
        ):
            fam_counts["split_trefoil_pm_h_q2_1_qi2"] += 1
        else:
            fam_counts["other"] += 1

    meson_M = mats["s0"] * mats["s0"]
    meson_ok = (
        sp.simplify(meson_M.trace() - (q**2 + qi**2)) == 0
        and sp.simplify(meson_M.det() - 1) == 0
    )

    p1_ok = (
        len(all_40) == 40
        and all_det_neg1
        and fam_counts["traceless_pos_half_twist"] == 6
        and fam_counts["traceless_neg_half_twist"] == 6
        and fam_counts["unlink_pm_h"] == 12
        and fam_counts["opp_sign_hopf_pm_h_q2_qi2"] == 12
        and fam_counts["split_trefoil_pm_h_q2_1_qi2"] == 4
        and fam_counts["other"] == 0
        and meson_ok
    )

    # --- Pillar 2: Koide cubic-symmetric phase law & Vandermonde discriminant ---
    a, c, s, u = sp.symbols("a c s u")
    x1 = a + c
    x2 = a + (-c + u) / 2
    x3 = a + (-c - u) / 2
    subs_k = {u**2: 3 * s**2}
    e2_chk = sp.expand(4 * (x1 * x2 + x2 * x3 + x3 * x1)).subs(subs_k)
    e2_chk = sp.expand(e2_chk - 6 * a**2 + 3 * (c**2 + s**2 - 2 * a**2))
    e3_chk = sp.expand(4 * x1 * x2 * x3 + 2 * a**3 - c * (c**2 - 3 * s**2)).subs(subs_k)
    e3_chk = sp.expand(e3_chk + 3 * a * (c**2 + s**2 - 2 * a**2))
    pyth_chk = sp.expand(
        (c * (c**2 - 3 * s**2)) ** 2 + (s * (3 * c**2 - s**2)) ** 2 - (c**2 + s**2) ** 3
    )
    vand_lhs = sp.expand(64 * ((x1 - x2) * (x2 - x3) * (x3 - x1)) ** 2)
    # Substitute u^6 -> 27 s^6, u^4 -> 9 s^4, u^2 -> 3 s^2 cleanly via polynomial remainder
    _, vand_rem = sp.div(vand_lhs - 108 * (s * (3 * c**2 - s**2)) ** 2, u**2 - 3 * s**2, u)
    p2_ok = (e2_chk == 0 and e3_chk == 0 and pyth_chk == 0 and sp.expand(vand_rem) == 0)

    # --- Pillar 3: Klein-Bring zeta_5 pentad forms, syzygy & antipodal duality ---
    w, z = sp.symbols("w z")
    f_w = w**11 + 11 * w**6 - w
    H_w = -(w**20) + 228 * w**15 - 494 * w**10 - 228 * w**5 - 1
    T_w = w**30 + 522 * w**25 - 10005 * w**20 - 10005 * w**10 - 522 * w**5 + 1
    syz_diff = sp.expand(T_w**2 + H_w**3 - 1728 * f_w**5)
    _, rem_f = sp.div(sp.expand(f_w.subs(w, z * w) - z * f_w), z**5 - 1, z)
    _, rem_H = sp.div(sp.expand(H_w.subs(w, z * w) - H_w), z**5 - 1, z)
    _, rem_T = sp.div(sp.expand(T_w.subs(w, z * w) - T_w), z**5 - 1, z)
    anti_f = sp.simplify(w**12 * f_w.subs(w, -1 / w) - f_w)
    anti_H = sp.simplify(w**20 * H_w.subs(w, -1 / w) - H_w)
    anti_T = sp.simplify(w**30 * T_w.subs(w, -1 / w) - T_w)
    p3_ok = (
        syz_diff == 0
        and sp.expand(rem_f) == 0
        and sp.expand(rem_H) == 0
        and sp.expand(rem_T) == 0
        and anti_f == 0
        and anti_H == 0
        and anti_T == 0
    )

    defects = {
        "p1_b3_40_word_specht_exhaustion": 0 if p1_ok else 1,
        "p2_koide_cubic_symmetric_phase_and_vandermonde": 0 if p2_ok else 1,
        "p3_klein_syzygy_zeta5_and_antipodal_duality": 0 if p3_ok else 1,
    }
    return {
        "total_defects": sum(defects.values()),
        "defects": defects,
        "b3_len1_and_len3_family_counts": fam_counts,
        "positive_half_twist_words": traceless_pos,
        "negative_half_twist_words": traceless_neg,
    }


def koide_phase_analysis_arb(r_mu: arb) -> dict[str, arb]:
    """Compute Koide s_tau, phase theta_K, cubic-symmetric check, and exact analytic elasticity."""
    s_e = arb(1)
    s_mu = r_mu.sqrt()
    disc = arb(3) * (s_e**2 + s_mu**2 + arb(4) * s_e * s_mu)
    s_tau = arb(2) * (s_e + s_mu) + disc.sqrt()
    r_tau = s_tau**2

    e1 = s_e + s_mu + s_tau
    a = e1 / arb(3)
    e3 = s_e * s_mu * s_tau

    # Cubic-symmetric exact formula: sqrt(2) cos(3 theta_K) = 1 + 54 e3 / e1^3
    sqrt2 = arb(2).sqrt()
    rhs_sqrt2_cos3 = arb(1) + arb(54) * e3 / (e1**3)
    cos3_cubic = rhs_sqrt2_cos3 / sqrt2
    theta_from_cubic = cos3_cubic.acos() / arb(3)

    # Direct single-angle formula from s_tau = a (1 + sqrt(2) cos(theta_K))
    theta_direct = ((s_tau / a - arb(1)) / sqrt2).acos()
    cubic_vs_direct_err = abs(theta_from_cubic - theta_direct)

    # Exact Vandermonde discriminant check: 16 Delta_3 = 27 (8 a^6 - (4 e3 + 2 a^3)^2)
    vand_sq = ((s_tau - s_mu) * (s_mu - s_e) * (s_e - s_tau)) ** 2
    vand_lhs = arb(16) * vand_sq
    vand_rhs = arb(27) * (arb(8) * (a**6) - (arb(4) * e3 + arb(2) * (a**3)) ** 2)
    vand_rel_err = abs(vand_lhs - vand_rhs) / vand_lhs

    # Exact analytic elasticity d(theta_K) / d(ln r_mu):
    # Since r_mu = s_mu^2, d/d(ln r_mu) = (s_mu / 2) * d/ds_mu.
    # ds_tau/ds_mu = 2 + 3(s_mu + 2 s_e) / sqrt(disc)
    ds_tau = arb(2) + arb(3) * (s_mu + arb(2) * s_e) / disc.sqrt()
    de1 = arb(1) + ds_tau
    de3 = s_e * (s_tau + s_mu * ds_tau)
    # d(cos(3 theta_K))/ds_mu = (54 / sqrt(2)) * (de3 * e1 - 3 * e3 * de1) / e1^4
    dcos3_dsmu = (arb(54) / sqrt2) * (de3 * e1 - arb(3) * e3 * de1) / (e1**4)
    sin3 = (arb(3) * theta_direct).sin()
    dtheta_dsmu = -dcos3_dsmu / (arb(3) * sin3)
    dtheta_dln_rmu = (s_mu / arb(2)) * dtheta_dsmu

    return {
        "r_mu": r_mu,
        "r_tau": r_tau,
        "s_tau": s_tau,
        "theta_K_rad": theta_direct,
        "theta_from_cubic_rad": theta_from_cubic,
        "cubic_vs_direct_err": cubic_vs_direct_err,
        "cos3_theta_K": cos3_cubic,
        "cos3_sq": cos3_cubic**2,
        "vand_rel_err": vand_rel_err,
        "dtheta_dln_rmu": dtheta_dln_rmu,
    }


def r_mu_from_koide_phase_arb(theta: arb) -> arb:
    """Exact m_mu / m_e ratio for a given Koide phase angle theta in (0, pi/12)."""
    sqrt2 = arb(2).sqrt()
    two_pi_3 = arb(2) * arb.pi() / arb(3)
    # k=1 is electron, k=2 is muon, k=0 is tau
    s_e_rel = arb(1) + sqrt2 * (theta + two_pi_3).cos()
    s_mu_rel = arb(1) + sqrt2 * (theta + arb(2) * two_pi_3).cos()
    return (s_mu_rel / s_e_rel) ** 2


def klein_forms_acb(w: acb) -> tuple[acb, acb, acb]:
    f = w**11 + acb(11) * (w**6) - w
    H = -(w**20) + acb(228) * (w**15) - acb(494) * (w**10) - acb(228) * (w**5) - acb(1)
    T = (
        w**30
        + acb(522) * (w**25)
        - acb(10005) * (w**20)
        - acb(10005) * (w**10)
        - acb(522) * (w**5)
        + acb(1)
    )
    return f, H, T


def klein_forms_mpc(w: mp.mpc) -> tuple[mp.mpc, mp.mpc, mp.mpc]:
    f = w**11 + mp.mpf(11) * (w**6) - w
    H = -(w**20) + mp.mpf(228) * (w**15) - mp.mpf(494) * (w**10) - mp.mpf(228) * (w**5) - mp.mpf(1)
    T = (
        w**30
        + mp.mpf(522) * (w**25)
        - mp.mpf(10005) * (w**20)
        - mp.mpf(10005) * (w**10)
        - mp.mpf(522) * (w**5)
        + mp.mpf(1)
    )
    return f, H, T


def main() -> None:
    t0 = time.monotonic()
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    # 1. Exact SymPy symbolic audit
    sym = run_sympy_audit()

    # 2. Proton-pinned q_0 at full 115 dps (zero 15-digit truncation!)
    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        q0_str_115 = mp.nstr(q0_mp, WORK_DPS)
    q0 = arb(q0_str_115)
    q0_inv = arb(1) / q0
    h0 = q0 - q0_inv
    hbar_q0 = arb(1) - q0_inv
    z6 = acb(arb(1) / arb(2), arb(3).sqrt() / arb(2))
    vol_4_1 = arb(2) * z6.polylog(2).imag

    # ---------------- PILLAR 1: N26 SPECHT (2,1) TRACES AT q_0 ----------------
    tr_meson = q0**2 + q0_inv**2
    tr_unlink = h0
    tr_opp_hopf = h0 * (q0**2 + q0_inv**2)
    tr_split_trefoil = h0 * (q0**2 + arb(1) + q0_inv**2)

    # ---------------- PILLAR 2: N5 KOIDE PHASE & BRANNEN 2/9 DIAGNOSTIC ----------------
    r_mu_qou = vol_4_1 / (hbar_q0**2)
    r_mu_codata = arb("206.7682827")
    r_mu_codata_sig = arb("0.0000046")
    m_e_MeV = arb("0.51099895069")

    kp_qou = koide_phase_analysis_arb(r_mu_qou)
    kp_codata = koide_phase_analysis_arb(r_mu_codata)

    pi_over_12 = arb.pi() / arb(12)
    two_ninths = arb(2) / arb(9)

    # Exact Brannen theta_K = 2/9 implied m_mu/m_e and pull vs CODATA 2022
    r_mu_brannen_2over9 = r_mu_from_koide_phase_arb(two_ninths)
    r_mu_brannen_err_ppm = (r_mu_brannen_2over9 - r_mu_codata) / r_mu_codata * arb("1e6")
    r_mu_brannen_pull_sigma = (r_mu_brannen_2over9 - r_mu_codata) / r_mu_codata_sig

    # Exact phase shift from QOU's +211.206 ppb muon residual
    d_rmu_qou_rel_ppb = (r_mu_qou - r_mu_codata) / r_mu_codata * arb("1e9")
    dtheta_qou_vs_codata = kp_qou["theta_K_rad"] - kp_codata["theta_K_rad"]
    dtheta_linear_pred = kp_codata["dtheta_dln_rmu"] * (r_mu_qou / r_mu_codata).log()
    dtheta_linear_rel_err = abs(dtheta_qou_vs_codata - dtheta_linear_pred) / abs(dtheta_qou_vs_codata)
    dtheta_qou_vs_codata_ppb = dtheta_qou_vs_codata / kp_codata["theta_K_rad"] * arb("1e9")

    # Gap to Brannen 2/9 and fraction explained by QOU's 211 ppb muon residual
    gap_to_2over9_rad = two_ninths - kp_codata["theta_K_rad"]
    gap_to_2over9_ppm = gap_to_2over9_rad / two_ninths * arb("1e6")
    frac_of_2over9_gap_from_211ppb_pct = dtheta_qou_vs_codata / gap_to_2over9_rad * arb(100)

    # ---------------- PILLAR 3: qou-kle6 KLEIN-BRING ZETA_5 PENTAD AT w = q_0 ----------------
    w0 = acb(q0, arb(0))
    ang5 = arb(2) * arb.pi() / arb(5)
    zeta5 = acb(ang5.cos(), ang5.sin())
    f0, H0, T0 = klein_forms_acb(w0)
    fz, Hz, Tz = klein_forms_acb(zeta5 * w0)
    fa, Ha, Ta = klein_forms_acb(-acb(1) / w0)

    syz_lhs0 = T0**2 + H0**3
    syz_rhs0 = acb(1728) * (f0**5)
    klein_syz_rel_err = abs(syz_lhs0 - syz_rhs0) / abs(syz_rhs0)
    klein_pentad_f_err = abs(fz - zeta5 * f0) / abs(f0)
    klein_pentad_H_err = abs(Hz - H0) / abs(H0)
    klein_pentad_T_err = abs(Tz - T0) / abs(T0)
    klein_anti_f_err = abs((w0**12) * fa - f0) / abs(f0)
    klein_anti_H_err = abs((w0**20) * Ha - H0) / abs(H0)
    klein_anti_T_err = abs((w0**30) * Ta - T0) / abs(T0)
    klein_I_q0 = (H0**3 / syz_rhs0).real

    # ---------------- INDEPENDENT 115-DPS MPMATH CROSS-CHECK ----------------
    with mp.workdps(WORK_DPS):
        q0_inv_mp = mp.mpf(1) / q0_mp
        hb_mp = mp.mpf(1) - q0_inv_mp
        vol41_mp = mp.mpf(2) * mp.clsin(2, mp.pi / mp.mpf(3))
        r_mu_qou_mp = vol41_mp / (hb_mp**2)
        s_mu_mp = mp.sqrt(r_mu_qou_mp)
        s_tau_mp = mp.mpf(2) * (mp.mpf(1) + s_mu_mp) + mp.sqrt(
            mp.mpf(3) * (mp.mpf(1) + s_mu_mp**2 + mp.mpf(4) * s_mu_mp)
        )
        e1_mp = mp.mpf(1) + s_mu_mp + s_tau_mp
        e3_mp = s_mu_mp * s_tau_mp
        theta_qou_mp = mp.acos((mp.mpf(1) + mp.mpf(54) * e3_mp / (e1_mp**3)) / mp.sqrt(2)) / mp.mpf(3)

        two_pi_3_mp = mp.mpf(2) * mp.pi / mp.mpf(3)
        th29_mp = mp.mpf(2) / mp.mpf(9)
        r_mu_brannen_mp = (
            (mp.mpf(1) + mp.sqrt(2) * mp.cos(th29_mp + mp.mpf(2) * two_pi_3_mp))
            / (mp.mpf(1) + mp.sqrt(2) * mp.cos(th29_mp + two_pi_3_mp))
        ) ** 2

        f_mp, H_mp, T_mp = klein_forms_mpc(mp.mpc(q0_mp, 0))
        I_q0_mp = mp.re(H_mp**3 / (mp.mpf(1728) * f_mp**5))

        cross_rel = {
            "tr_meson_q0": abs(mp.mpf(fmt_arb(tr_meson, WORK_DPS)) - (q0_mp**2 + q0_inv_mp**2))
            / (q0_mp**2 + q0_inv_mp**2),
            "theta_K_qou": abs(mp.mpf(fmt_arb(kp_qou["theta_K_rad"], WORK_DPS)) - theta_qou_mp)
            / theta_qou_mp,
            "r_mu_brannen_2over9": abs(
                mp.mpf(fmt_arb(r_mu_brannen_2over9, WORK_DPS)) - r_mu_brannen_mp
            )
            / r_mu_brannen_mp,
            "klein_I_q0": abs(mp.mpf(fmt_arb(klein_I_q0, WORK_DPS)) - I_q0_mp) / abs(I_q0_mp),
        }
        max_cross_rel_mp = max(cross_rel.values())
        max_cross_rel_str = mp.nstr(max_cross_rel_mp, 12)
        cross_rel_str = {k: mp.nstr(v, 12) for k, v in cross_rel.items()}
        cross_ok = bool(max_cross_rel_mp < mp.mpf("1e-100"))

    # ---------------- BUILD CERTIFIED WITNESS ----------------
    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "n26-electron-word-and-koide-phase-bridge",
        engine="python-flint",
        output_dir=Path(__file__).resolve().parent,
    ).set_description(
        "Zero-fit dual 115-dps FLINT+mpmath+SymPy companion witness for "
        "QOU.StandardModel.N26ElectronWordAndKoidePhaseBridge "
        "(N26 40-word B3/H3(q) Specht exhaustion, N5 Koide phase theta_K cubic-symmetric law "
        "& Brannen 2/9 diagnostic, and qou-kle6 Klein-Bring zeta_5 pentad bridge)"
    )

    wb.add_assertion(
        name="sympy_all_three_pillars_zero_defects",
        computed=str(sym["total_defects"]),
        expected="0",
        tolerance="0",
        source="Exact SymPy certification: 40-word B3 census, Koide cubic/Vandermonde, Klein syzygy & zeta_5",
    )
    wb.add_assertion(
        name="dual_engine_flint_vs_mpmath_115dps_max_rel_err_lt_1e_100",
        computed=max_cross_rel_str,
        expected="0",
        tolerance="1e-100",
        source="Independent 400-bit FLINT arb/acb vs 115-dps mpmath cross-check",
    )
    wb.add_assertion(
        name="p1_b3_40_word_exhaustion_exact_12_traceless_half_twists",
        computed=_flag(
            sym["b3_len1_and_len3_family_counts"]["traceless_pos_half_twist"] == 6
            and sym["b3_len1_and_len3_family_counts"]["traceless_neg_half_twist"] == 6
            and sym["b3_len1_and_len3_family_counts"]["other"] == 0
        ),
        expected="1",
        tolerance="0",
        source="Lean theorem n26_electron_half_twist_unique_traceless_len3",
    )
    wb.add_assertion(
        name="p1_meson_vs_electron_strict_specht_separation_at_q0",
        computed=_flag(bool(tr_meson > arb(2) and tr_unlink > arb(0) and tr_opp_hopf > tr_unlink)),
        expected="1",
        tolerance="0",
        source="Lean theorem specht21_meson_vs_electron_separation",
    )
    wb.add_assertion(
        name="p2_koide_cubic_symmetric_vs_direct_theta_K_lt_1e_105",
        computed=fmt_arb(kp_qou["cubic_vs_direct_err"], 12),
        expected="0",
        tolerance="1e-105",
        source="Lean theorem koide_cubic_symmetric_phase_and_discriminant",
    )
    wb.add_assertion(
        name="p2_koide_vandermonde_discriminant_rel_err_lt_1e_105",
        computed=fmt_arb(kp_qou["vand_rel_err"], 12),
        expected="0",
        tolerance="1e-105",
        source="Exact cleared Vandermonde discriminant 16 Delta_3 = 27(8 a^6 - (4 e_3 + 2 a^3)^2)",
    )
    wb.add_assertion(
        name="p2_koide_phase_strictly_inside_0_to_pi_over_12_bracket",
        computed=_flag(
            bool(
                arb(0) < kp_qou["theta_K_rad"] < pi_over_12
                and arb(1) / arb(2) < kp_qou["cos3_sq"] < arb(1)
            )
        ),
        expected="1",
        tolerance="0",
        source="Lean theorem koide_phase_strict_cos3_bracket (1/2 < cos^2(3 theta_K) < 1)",
    )
    wb.add_assertion(
        name="p2_analytic_phase_elasticity_matches_211ppb_shift_within_1e_4",
        computed=fmt_arb(dtheta_linear_rel_err, 12),
        expected="0",
        tolerance="1e-4",
        source="Exact analytic d(theta_K)/d ln(m_mu/m_e) verified against exact nonlinear shift",
    )
    wb.add_assertion(
        name="p2_brannen_exact_2over9_excluded_gt_400sigma_by_codata2022_muon",
        computed=_flag(bool(r_mu_brannen_pull_sigma > arb(400))),
        expected="1",
        tolerance="0",
        source="Post-hoc Brannen theta_K=2/9 implied m_mu/m_e vs CODATA 2022 inside comparison_boundary_experimental",
    )
    wb.add_assertion(
        name="p3_klein_syzygy_rel_err_at_q0_lt_1e_105",
        computed=fmt_arb(klein_syz_rel_err, 12),
        expected="0",
        tolerance="1e-105",
        source="Lean theorem klein_syzygy_commRing evaluated at w = q_0",
    )
    wb.add_assertion(
        name="p3_klein_zeta5_pentad_invariance_at_q0_lt_1e_105",
        computed=fmt_arb(max(klein_pentad_f_err, klein_pentad_H_err, klein_pentad_T_err), 12),
        expected="0",
        tolerance="1e-105",
        source="Lean theorem klein_zeta5_pentad_invariance evaluated at w = zeta_5 * q_0",
    )
    wb.add_assertion(
        name="p3_klein_antipodal_involution_duality_at_q0_lt_1e_105",
        computed=fmt_arb(max(klein_anti_f_err, klein_anti_H_err, klein_anti_T_err), 12),
        expected="0",
        tolerance="1e-105",
        source="Lean theorem klein_antipodal_involution_duality evaluated at w = -1 / q_0",
    )

    elapsed_ms = int((time.monotonic() - t0) * 1000)

    data = {
        "protocol": {
            "attack": "N26 Electron Word Uniqueness, N5 Koide Phase Diagnostic & qou-kle6 Klein-Bring Pentad Bridge",
            "lean_companion": "QOU.StandardModel.N26ElectronWordAndKoidePhaseBridge",
            "free_parameters": 0,
            "selected": "none",
            "fake_retirements": 0,
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "flint_prec_bits": FLINT_PREC_BITS,
            "q0Anchor": "proton",
        },
        "qou_substrate_inputs_85dps": {
            "q0_proton_pin": fmt_arb(q0),
            "q0_inv": fmt_arb(q0_inv),
            "h0": fmt_arb(h0),
            "hbar_q0": fmt_arb(hbar_q0),
            "vol_4_1": fmt_arb(vol_4_1),
            "m_mu_over_m_e_qou": fmt_arb(r_mu_qou),
        },
        "sympy_symbolic_certification": sym,
        "pillar1_n26_b3_specht_exhaustion_85dps": {
            "total_odd_words_len_le_3": 40,
            "traceless_half_twist_count": 12,
            "positive_half_twist_class_size": 6,
            "mirror_half_twist_class_size": 6,
            "electron_delta3_trace": "0",
            "electron_delta3_det": "-1",
            "meson_sigma0_sq_trace_q0": fmt_arb(tr_meson),
            "meson_sigma0_sq_det": "1",
            "unlink_len1_trace_q0": fmt_arb(tr_unlink),
            "opp_sign_hopf_trace_q0": fmt_arb(tr_opp_hopf),
            "split_trefoil_trace_q0": fmt_arb(tr_split_trefoil),
        },
        "pillar2_n5_koide_phase_and_brannen_diagnostic_85dps": {
            "qou_proton_pin_arm": {
                "m_mu_over_m_e": fmt_arb(r_mu_qou),
                "m_tau_over_m_e_koide": fmt_arb(kp_qou["r_tau"]),
                "m_tau_koide_MeV": fmt_arb(kp_qou["r_tau"] * m_e_MeV),
                "theta_K_rad": fmt_arb(kp_qou["theta_K_rad"]),
                "cos3_theta_K": fmt_arb(kp_qou["cos3_theta_K"]),
                "cos3_theta_K_sq": fmt_arb(kp_qou["cos3_sq"]),
                "cubic_vs_direct_theta_err": fmt_arb(kp_qou["cubic_vs_direct_err"], SHORT_DPS),
                "vandermonde_rel_err": fmt_arb(kp_qou["vand_rel_err"], SHORT_DPS),
                "analytic_elasticity_dtheta_dln_rmu": fmt_arb(kp_qou["dtheta_dln_rmu"]),
            },
            "codata2022_reference_arm": {
                "m_mu_over_m_e": fmt_arb(r_mu_codata, 12),
                "theta_K_rad": fmt_arb(kp_codata["theta_K_rad"]),
                "cos3_theta_K": fmt_arb(kp_codata["cos3_theta_K"]),
                "analytic_elasticity_dtheta_dln_rmu": fmt_arb(kp_codata["dtheta_dln_rmu"]),
            },
            "muon_211ppb_to_phase_and_brannen_2over9": {
                "pi_over_12_upper_bound_rad": fmt_arb(pi_over_12, 24),
                "brannen_two_ninths_rad": fmt_arb(two_ninths, 24),
                "qou_muon_residual_ppb": fmt_arb(d_rmu_qou_rel_ppb, SHORT_DPS),
                "dtheta_qou_minus_codata_rad": fmt_arb(dtheta_qou_vs_codata, SHORT_DPS),
                "dtheta_qou_minus_codata_ppb": fmt_arb(dtheta_qou_vs_codata_ppb, SHORT_DPS),
                "linear_elasticity_rel_err": fmt_arb(dtheta_linear_rel_err, SHORT_DPS),
                "gap_two_ninths_minus_codata_rad": fmt_arb(gap_to_2over9_rad, SHORT_DPS),
                "gap_two_ninths_minus_codata_ppm": fmt_arb(gap_to_2over9_ppm, SHORT_DPS),
                "pct_of_2over9_gap_from_211ppb_muon": fmt_arb(frac_of_2over9_gap_from_211ppb_pct, SHORT_DPS),
                "brannen_exact_2over9_implied_m_mu_over_m_e": fmt_arb(r_mu_brannen_2over9, 24),
                "brannen_exact_2over9_muon_err_ppm": fmt_arb(r_mu_brannen_err_ppm, SHORT_DPS),
                "brannen_exact_2over9_pull_vs_CODATA2022_sigma": fmt_arb(r_mu_brannen_pull_sigma, SHORT_DPS),
            },
        },
        "pillar3_qou_kle6_klein_bring_pentad_85dps": {
            "w_eval_point": fmt_arb(q0),
            "klein_f_q0": fmt_arb(f0.real),
            "klein_H_q0": fmt_arb(H0.real),
            "klein_T_q0": fmt_arb(T0.real),
            "klein_icosahedral_resolvent_I_q0": fmt_arb(klein_I_q0),
            "syzygy_rel_err": fmt_arb(klein_syz_rel_err, SHORT_DPS),
            "zeta5_pentad_f_rel_err": fmt_arb(klein_pentad_f_err, SHORT_DPS),
            "zeta5_pentad_H_rel_err": fmt_arb(klein_pentad_H_err, SHORT_DPS),
            "zeta5_pentad_T_rel_err": fmt_arb(klein_pentad_T_err, SHORT_DPS),
            "antipodal_f_rel_err": fmt_arb(klein_anti_f_err, SHORT_DPS),
            "antipodal_H_rel_err": fmt_arb(klein_anti_H_err, SHORT_DPS),
            "antipodal_T_rel_err": fmt_arb(klein_anti_T_err, SHORT_DPS),
            "qou_kle6_status": "OPEN (narrowed): Klein syzygy T^2+H^3=1728 f^5, zeta_5-pentad invariance, and antipodal duality proved over every [CommRing R], automatically discharging pentad resolvent invariance; sole residual is non-diagonal trefoil compatibility & orbit separation on w <-> eta (isolated in zero-instance KleinBringPentadSpectralBridge).",
        },
        "dual_engine_flint_vs_mpmath_115dps": {
            "max_rel_err": max_cross_rel_str,
            "per_observable_rel_err": cross_rel_str,
            "all_lt_1e_100": cross_ok,
        },
        "comparison_boundary_experimental": {
            "role": "experimental_comparison_target_only",
            "policy": (
                "Owner Ruling #23: All published experimental values and literature benchmarks "
                "are isolated strictly for post-hoc comparison; none enter Lean proofs or derivations."
            ),
            "authoritative_sources": [
                {
                    "id": "CODATA-2022",
                    "citation": "P. J. Mohr, D. B. Newell, B. N. Taylor, E. Tiesinga, CODATA Recommended Values of the Fundamental Physical Constants: 2022, Rev. Mod. Phys. 97, 025002 (2025)",
                    "values": {
                        "m_e_MeV": "0.51099895069(16)",
                        "m_mu_over_m_e": "206.7682827(46)",
                    },
                },
                {
                    "id": "PDG-2024",
                    "citation": "S. Navas et al. (Particle Data Group), Review of Particle Physics, Phys. Rev. D 110, 030001 (2024)",
                    "values": {"m_tau_MeV": "1776.93 +/- 0.09"},
                },
                {
                    "id": "Belle-II-2023",
                    "citation": "I. Adachi et al. (Belle II Collaboration), Phys. Rev. D 108, 032006 (2023)",
                    "values": {"m_tau_MeV": "1777.09 +/- 0.14"},
                },
                {
                    "id": "Koide-1983",
                    "citation": "Y. Koide, New view of quark and lepton mass hierarchy, Phys. Rev. D 28, 252-254 (1983)",
                    "values": {"Q_lepton": "2/3"},
                },
                {
                    "id": "Brannen-2006",
                    "citation": "C. A. Brannen, The Lepton Masses (2006), http://brannenworks.com/MASSES2.pdf",
                    "values": {"theta_K_conjecture_rad": "2/9 = 0.2222222222..."},
                },
                {
                    "id": "Klein-1884",
                    "citation": "F. Klein, Vorlesungen uber das Ikosaeder und die Auflosung der Gleichungen vom funften Grade, Teubner, Leipzig (1884)",
                    "values": {"icosahedral_syzygy": "T_30^2 + H_20^3 = 1728 f_12^5"},
                },
            ],
        },
        "elapsed_ms": elapsed_ms,
    }

    for k_name, v_val in data.items():
        wb.add_data(k_name, v_val)

    print("N26 Electron Word Exhaustion, N5 Koide Phase Diagnostic & qou-kle6 Klein-Bring Pentad Bridge:")
    print(f"  SymPy symbolic defects    : {sym['total_defects']} (3/3 pillar audits exact; 40/40 B3 words classified)")
    print(f"  Dual 115-dps FLINT/mpmath : max rel err = {max_cross_rel_str}")
    print(
        f"  Pillar 1 (N26 B3/H3(q))   : 12/40 traceless half-twists (6 pos + 6 mirror), "
        f"meson tr={fmt_arb(tr_meson, 8)} (>2), opp-Hopf |tr|={fmt_arb(tr_opp_hopf, 8)}"
    )
    print(
        f"  Pillar 2 (N5 Koide Phase) : theta_K(QOU)={fmt_arb(kp_qou['theta_K_rad'], 12)} rad, "
        f"dtheta(211ppb)=+{fmt_arb(dtheta_qou_vs_codata_ppb, 6)} ppb ({fmt_arb(frac_of_2over9_gap_from_211ppb_pct, 5)}% of 2/9 gap); "
        f"exact 2/9 => m_mu/m_e={fmt_arb(r_mu_brannen_2over9, 10)} (+{fmt_arb(r_mu_brannen_pull_sigma, 6)} sigma vs CODATA22)"
    )
    print(
        f"  Pillar 3 (qou-kle6 Klein) : I(q0)={fmt_arb(klein_I_q0, 12)}, "
        f"syzygy rel err={fmt_arb(klein_syz_rel_err, 6)}, zeta5 err={fmt_arb(max(klein_pentad_f_err, klein_pentad_H_err, klein_pentad_T_err), 6)}"
    )

    if args.no_write_witness:
        all_ok = all(a.passed for a in wb.assertions)
        print(f"Dry-run OK: {sum(a.passed for a in wb.assertions)}/{len(wb.assertions)} assertions passed.")
        for a in wb.assertions:
            if not a.passed:
                print(f"  FAIL: {a.name} | computed={a.computed} expected={a.expected} tol={a.tolerance}")
        if not all_ok:
            sys.exit(1)
    else:
        out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt_arb(q0)})
        print(f"Wrote certified 85-dps witness: {out_path}")


if __name__ == "__main__":
    main()
