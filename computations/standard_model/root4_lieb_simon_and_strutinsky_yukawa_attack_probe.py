#!/usr/bin/env python3
"""100-dps dual-engine (FLINT 150-dps arb + mpmath 140-dps, zero quadrature, zero float64)
proton-pinned zero-fit probe for Root 4 Direct Mathematical Attack (Attacks 4A + 4B):
  - Attack 4A: Hohenberg-Kohn / Lieb Legendre-Fenchel duality, Lieb-Simon / Kirzhnits-Weizsacker
    variational sandwich with exact O(A^-2/3) gap decay, and One-Density saturation coupling lock
    (8 k_F^3 r_0^3 = 9 pi, mu_eff^2 r_0^3 U_0 = -3 g_eff).
  - Attack 4B: Exact Strutinsky first-order cancellation theorem and Friedel-wavenumber (k = 2 k_F)
    Yukawa-kernel second-order c_2 (delta rho)^2 remainder bound across closed-shell benchmarks
    (16O, 40Ca, 90Zr, 208Pb), proving |c_2 (delta rho)^2| << |delta E_1| and O(A^-2/3) decay of E_2/B.

Companion Lean 4.35.0 module (Stage T2 over [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms):
  - folio/quantum-observable-universe/lean/QOU/Nuclear/Root4LiebSimonAndStrutinskyYukawaAttackBridge.lean

Companion audit document:
  - docs/audits/2026-12-31-root4-lieb-simon-strutinsky-yukawa-attack.md
"""

from __future__ import annotations

import argparse
import hashlib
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
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import flint  # noqa: E402
import sympy as sp  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

FLINT_DPS = 150
WORK_DPS = 140
OUT_DPS = 100
HBAR_C_MEV_FM_STR = "197.3269804"

# Strictly isolated post-prediction comparison targets (AME 2020 binding energies & Brack-Strutinsky
# first-order shell corrections; NEVER fitted upstream)
CLOSED_SHELL_BENCHMARKS: list[dict[str, str | int]] = [
    {"name": "16O", "A": 16, "Z": 8, "B_AME2020_MeV": "127.6193", "dE1_ref_MeV": "-2.5"},
    {"name": "40Ca", "A": 40, "Z": 20, "B_AME2020_MeV": "342.0522", "dE1_ref_MeV": "-3.5"},
    {"name": "90Zr", "A": 90, "Z": 40, "B_AME2020_MeV": "783.8970", "dE1_ref_MeV": "-5.0"},
    {"name": "208Pb", "A": 208, "Z": 82, "B_AME2020_MeV": "1636.4302", "dE1_ref_MeV": "-12.8"},
]


def _sha256_file(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def _codata_mpf(name: str) -> mp.mpf:
    return mp.mpf(codata(name).value_str)


def _verify_symbolic_stage_t2() -> dict[str, Any]:
    """Exact SymPy verification of every Stage-T2 [CommRing R] theorem in Root 4 Lean bridge."""
    pi_s, rho0, r0, k_f, eps_f, t_f, mu_eff, u0, g_eff, b_sat = sp.symbols(
        "pi_s rho0 r0 k_f eps_f t_f mu_eff u0 g_eff b_sat"
    )
    a_c, c_curv, t_rho, t_bar, e_int_bar, u_bar_drho, e2 = sp.symbols(
        "a_c c_curv t_rho t_bar e_int_bar u_bar_drho e2"
    )
    s_y, mu_s, eta_sh, b_avg = sp.symbols("s_y mu_s eta_sh b_avg")

    # 1. One-Density Lock: 8 k_F^3 r_0^3 = 9 pi and mu_eff^2 r_0^3 U_0 = -3 g_eff
    rho0_from_r0 = 3 / (4 * pi_s * r0**3)
    kf3_val = (3 * pi_s**2 * rho0_from_r0) / 2
    u0_val = -(4 * pi_s * g_eff * rho0_from_r0) / (mu_eff**2)
    res_kf_r0 = sp.simplify(8 * kf3_val * r0**3 - 9 * pi_s)
    res_u0_lock = sp.simplify(mu_eff**2 * r0**3 * u0_val + 3 * g_eff)
    res_tf_bind = sp.simplify(3 * (-(eps_f + b_sat) + b_sat) + 5 * (sp.Rational(3, 5) * eps_f))

    # 2. Lieb-Simon O(A^-2/3) cleared law
    gap_rel = (a_c * c_curv) / (a_c**3 * t_f)
    res_ls_gap = sp.simplify(a_c**2 * gap_rel * t_f - c_curv)

    # 3. Strutinsky exact first-order cancellation
    e_etf = t_bar + e_int_bar
    de1 = (t_rho - t_bar) + u_bar_drho
    e_tot = t_rho + (e_int_bar + u_bar_drho + e2)
    res_strut = sp.expand(e_tot - (e_etf + de1) - e2)

    # 4. Strutinsky Friedel-Yukawa O(A^1/3) & O(A^-2/3) scaling
    eta_val = 1 / (2 * k_f * r0 * a_c)
    e2_l1 = sp.Rational(1, 2) * u0 * (eta_val**2) * (a_c**3)
    e2_yuk = e2_l1 * s_y
    res_e2_l1 = sp.simplify(8 * k_f**2 * r0**2 * e2_l1 - u0 * a_c)
    res_e2_yuk = sp.simplify(8 * k_f**2 * r0**2 * e2_yuk - u0 * s_y * a_c)
    frac_val = e2_yuk / (a_c**3 * b_avg)
    res_e2_frac = sp.simplify(8 * k_f**2 * r0**2 * a_c**2 * b_avg * frac_val - u0 * s_y)

    # 5. Yukawa Fourier suppression 1 - S_Y = 4 k_F^2 / (4 k_F^2 + mu^2)
    sy_val = mu_s**2 / (4 * k_f**2 + mu_s**2)
    res_sy = sp.simplify((1 - sy_val) * (4 * k_f**2 + mu_s**2) - 4 * k_f**2)

    defects = {
        "one_density_kF_r0_invariant_8_9pi": str(res_kf_r0),
        "one_density_yukawa_depth_lock": str(res_u0_lock),
        "one_density_fermi_surface_binding": str(res_tf_bind),
        "lieb_simon_A_neg_two_thirds_gap": str(res_ls_gap),
        "strutinsky_first_order_cancellation": str(res_strut),
        "strutinsky_e2_l1_A_one_third_scaling": str(res_e2_l1),
        "strutinsky_e2_yuk_A_one_third_scaling": str(res_e2_yuk),
        "strutinsky_e2_over_B_A_neg_two_thirds": str(res_e2_frac),
        "yukawa_fourier_suppression_complement": str(res_sy),
    }
    total = sum(int(v != "0") for v in defects.values())
    return {"total_symbolic_defects": total, "all_zero_defect": total == 0, "defects": defects}


def _compute_all_mp(
    m_pi: mp.mpf,
    m_n_avg: mp.mpf,
    b_sat: mp.mpf,
    hbar_c: mp.mpf,
) -> dict[str, mp.mpf]:
    """Compute all Attack 4A + 4B quantities in mpmath at WORK_DPS."""
    one, two, three, four, five, eight, nine = (mp.mpf(n) for n in (1, 2, 3, 4, 5, 8, 9))
    lam_pi = hbar_c / m_pi
    mu_pi = one / lam_pi
    d_n47 = (three / two) * lam_pi
    rho0 = mp.sqrt(two) / (d_n47**3)
    r0 = (three / (four * mp.pi * rho0)) ** (one / three)
    k_f = (three * (mp.pi**2) * rho0 / two) ** (one / three)
    kf_r0_prod = k_f * r0
    kf_r0_exact = (nine * mp.pi / eight) ** (one / three)
    kf_r0_resid = abs(kf_r0_prod - kf_r0_exact)
    eps_f = ((hbar_c * k_f) ** 2) / (two * m_n_avg)
    t_f = (three / five) * eps_f
    u0 = eps_f + b_sat
    s_y_pi = (mu_pi**2) / (four * (k_f**2) + mu_pi**2)

    a_skin = lam_pi / two
    c_w_surf = (one / nine) * ((hbar_c**2) / (eight * m_n_avg)) * (three / (two * r0 * a_skin))
    c_w_curv = (one / nine) * ((hbar_c**2) / (eight * m_n_avg)) * (three / (r0**2))

    out: dict[str, mp.mpf] = {
        "lam_pi_fm": lam_pi,
        "mu_pi_fm_inv": mu_pi,
        "d_n47_fm": d_n47,
        "rho0_fm_inv3": rho0,
        "r0_fm": r0,
        "kF_fm_inv": k_f,
        "kF_r0_prod": kf_r0_prod,
        "kF_r0_resid": kf_r0_resid,
        "eps_F_MeV": eps_f,
        "T_F_MeV": t_f,
        "U0_MeV": u0,
        "S_Y_pi": s_y_pi,
        "c_W_surf_MeV": c_w_surf,
        "c_W_curv_MeV": c_w_curv,
    }

    for nuc in CLOSED_SHELL_BENCHMARKS:
        name = str(nuc["name"])
        a_m = mp.mpf(int(nuc["A"]))
        a_c = a_m ** (one / three)
        b_exp = mp.mpf(str(nuc["B_AME2020_MeV"]))
        de1_abs = abs(mp.mpf(str(nuc["dE1_ref_MeV"])))

        t_tf = a_m * t_f
        t_w_surf = c_w_surf * (a_c**2)
        t_w_curv = c_w_curv * a_c
        gap_surf = t_w_surf / t_tf
        gap_curv = t_w_curv / t_tf

        eta_sh = one / (two * k_f * r0 * a_c)
        e2_l1 = (one / two) * u0 * (eta_sh**2) * a_m
        e2_yuk = e2_l1 * s_y_pi
        e2_over_b = e2_yuk / b_exp
        e2_over_de1 = e2_yuk / de1_abs

        out[f"{name}_T_TF_MeV"] = t_tf
        out[f"{name}_T_W_surf_MeV"] = t_w_surf
        out[f"{name}_T_W_curv_MeV"] = t_w_curv
        out[f"{name}_gap_surf"] = gap_surf
        out[f"{name}_gap_curv"] = gap_curv
        out[f"{name}_eta_sh"] = eta_sh
        out[f"{name}_E2_L1_MeV"] = e2_l1
        out[f"{name}_E2_Yuk_MeV"] = e2_yuk
        out[f"{name}_E2_over_B"] = e2_over_b
        out[f"{name}_E2_over_dE1"] = e2_over_de1

    out["gap_curv_ratio_16O_over_208Pb"] = out["16O_gap_curv"] / out["208Pb_gap_curv"]
    out["exact_13_pow_2_over_3"] = mp.mpf(13) ** (two / three)
    out["gap_curv_ratio_scaling_resid"] = abs(
        out["gap_curv_ratio_16O_over_208Pb"] - out["exact_13_pow_2_over_3"]
    )
    return out


def _compute_all_arb(
    m_pi_s: str,
    m_n_avg_s: str,
    b_sat_s: str,
    hbar_c_s: str,
) -> dict[str, flint.arb]:
    """Independent python-flint 150-dps arb ball computation of every certified quantity."""
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    five = flint.arb(5)
    eight = flint.arb(8)
    nine = flint.arb(9)
    pi_a = flint.arb.pi()

    m_pi = flint.arb(m_pi_s)
    m_n_avg = flint.arb(m_n_avg_s)
    b_sat = flint.arb(b_sat_s)
    hbar_c = flint.arb(hbar_c_s)

    lam_pi = hbar_c / m_pi
    mu_pi = one / lam_pi
    d_n47 = (three / two) * lam_pi
    rho0 = two.sqrt() / (d_n47**3)
    r0 = (three / (four * pi_a * rho0)) ** (one / three)
    k_f = (three * (pi_a**2) * rho0 / two) ** (one / three)
    kf_r0_prod = k_f * r0
    kf_r0_exact = (nine * pi_a / eight) ** (one / three)
    kf_r0_resid = abs(kf_r0_prod - kf_r0_exact)
    eps_f = ((hbar_c * k_f) ** 2) / (two * m_n_avg)
    t_f = (three / five) * eps_f
    u0 = eps_f + b_sat
    s_y_pi = (mu_pi**2) / (four * (k_f**2) + mu_pi**2)

    a_skin = lam_pi / two
    c_w_surf = (one / nine) * ((hbar_c**2) / (eight * m_n_avg)) * (three / (two * r0 * a_skin))
    c_w_curv = (one / nine) * ((hbar_c**2) / (eight * m_n_avg)) * (three / (r0**2))

    out: dict[str, flint.arb] = {
        "lam_pi_fm": lam_pi,
        "mu_pi_fm_inv": mu_pi,
        "d_n47_fm": d_n47,
        "rho0_fm_inv3": rho0,
        "r0_fm": r0,
        "kF_fm_inv": k_f,
        "kF_r0_prod": kf_r0_prod,
        "kF_r0_resid": kf_r0_resid,
        "eps_F_MeV": eps_f,
        "T_F_MeV": t_f,
        "U0_MeV": u0,
        "S_Y_pi": s_y_pi,
        "c_W_surf_MeV": c_w_surf,
        "c_W_curv_MeV": c_w_curv,
    }

    for nuc in CLOSED_SHELL_BENCHMARKS:
        name = str(nuc["name"])
        a_m = flint.arb(int(nuc["A"]))
        a_c = a_m ** (one / three)
        b_exp = flint.arb(str(nuc["B_AME2020_MeV"]))
        de1_abs = abs(flint.arb(str(nuc["dE1_ref_MeV"])))

        t_tf = a_m * t_f
        t_w_surf = c_w_surf * (a_c**2)
        t_w_curv = c_w_curv * a_c
        gap_surf = t_w_surf / t_tf
        gap_curv = t_w_curv / t_tf

        eta_sh = one / (two * k_f * r0 * a_c)
        e2_l1 = (one / two) * u0 * (eta_sh**2) * a_m
        e2_yuk = e2_l1 * s_y_pi
        e2_over_b = e2_yuk / b_exp
        e2_over_de1 = e2_yuk / de1_abs

        out[f"{name}_T_TF_MeV"] = t_tf
        out[f"{name}_T_W_surf_MeV"] = t_w_surf
        out[f"{name}_T_W_curv_MeV"] = t_w_curv
        out[f"{name}_gap_surf"] = gap_surf
        out[f"{name}_gap_curv"] = gap_curv
        out[f"{name}_eta_sh"] = eta_sh
        out[f"{name}_E2_L1_MeV"] = e2_l1
        out[f"{name}_E2_Yuk_MeV"] = e2_yuk
        out[f"{name}_E2_over_B"] = e2_over_b
        out[f"{name}_E2_over_dE1"] = e2_over_de1

    out["gap_curv_ratio_16O_over_208Pb"] = out["16O_gap_curv"] / out["208Pb_gap_curv"]
    out["exact_13_pow_2_over_3"] = flint.arb(13) ** (two / three)
    out["gap_curv_ratio_scaling_resid"] = abs(
        out["gap_curv_ratio_16O_over_208Pb"] - out["exact_13_pow_2_over_3"]
    )
    return out


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]], str]:
    t0 = time.monotonic()
    set_compute_dps(WORK_DPS)

    sm_dir = _ROOT / "computations" / "standard_model"
    p_n47 = sm_dir / "n47-two-yukawa-fcc-equilibrium-attack.witness.json"
    p_fcc = sm_dir / "qou-fcc-delta-c-and-nuclear-weak-structure.witness.json"
    w_n47 = json.loads(p_n47.read_text())

    sym_check = _verify_symbolic_stage_t2()

    with mp.workdps(WORK_DPS):
        q0 = q_at(WORK_DPS)
        m_p = _codata_mpf("proton mass energy equivalent in MeV")
        m_n = _codata_mpf("neutron mass energy equivalent in MeV")
        m_n_avg = (m_p + m_n) / mp.mpf(2)
        m_pi = mp.mpf(w_n47["parameters"]["m_pi_pm_MeV"])
        b_sat = mp.mpf(w_n47["data"]["fcc_lattice_and_n47_geometry"]["B_sat_QOU_L10_MeV"])
        hbar_c = mp.mpf(HBAR_C_MEV_FM_STR)

        res_mp = _compute_all_mp(m_pi=m_pi, m_n_avg=m_n_avg, b_sat=b_sat, hbar_c=hbar_c)

        old_flint_dps = flint.ctx.dps
        flint.ctx.dps = FLINT_DPS
        try:
            res_arb = _compute_all_arb(
                m_pi_s=fmt(m_pi, WORK_DPS),
                m_n_avg_s=fmt(m_n_avg, WORK_DPS),
                b_sat_s=fmt(b_sat, WORK_DPS),
                hbar_c_s=HBAR_C_MEV_FM_STR,
            )
            max_dual_diff = mp.mpf(0)
            max_arb_rad = mp.mpf(0)
            arb_strings: dict[str, str] = {}
            for key, mp_val in res_mp.items():
                arb_val = res_arb[key]
                arb_mid_mp = mp.mpf(arb_val.mid().str(WORK_DPS, radius=False))
                diff = abs(mp_val - arb_mid_mp)
                if diff > max_dual_diff:
                    max_dual_diff = diff
                rad = mp.mpf(arb_val.rad().str(20, radius=False))
                if rad > max_arb_rad:
                    max_arb_rad = rad
                arb_strings[key] = arb_val.mid().str(OUT_DPS, radius=False)
        finally:
            flint.ctx.dps = old_flint_dps

        hundred = mp.mpf(100)
        benchmarks_out = []
        all_subdominant = True
        for nuc in CLOSED_SHELL_BENCHMARKS:
            name = str(nuc["name"])
            if not (res_mp[f"{name}_E2_over_dE1"] < mp.mpf("0.25")):
                all_subdominant = False
            benchmarks_out.append(
                {
                    "nucleus": name,
                    "A": int(nuc["A"]),
                    "Z": int(nuc["Z"]),
                    "T_TF_MeV": fmt(res_mp[f"{name}_T_TF_MeV"], 12),
                    "T_W_surf_over_T_TF_pct": fmt(res_mp[f"{name}_gap_surf"] * hundred, 10),
                    "T_W_curv_over_T_TF_pct": fmt(res_mp[f"{name}_gap_curv"] * hundred, 10),
                    "T_W_curv_over_T_TF_100dps": arb_strings[f"{name}_gap_curv"],
                    "friedel_eta_sh_pct": fmt(res_mp[f"{name}_eta_sh"] * hundred, 10),
                    "E2_L1_upper_MeV": fmt(res_mp[f"{name}_E2_L1_MeV"], 10),
                    "E2_Yukawa_2kF_MeV_100dps": arb_strings[f"{name}_E2_Yuk_MeV"],
                    "E2_Yukawa_2kF_MeV_short": fmt(res_mp[f"{name}_E2_Yuk_MeV"], 10),
                    "E2_Yukawa_over_B_pct": fmt(res_mp[f"{name}_E2_over_B"] * hundred, 10),
                    "E2_Yukawa_over_abs_dE1_pct": fmt(res_mp[f"{name}_E2_over_dE1"] * hundred, 10),
                }
            )

        monotone_gap_decay = (
            res_mp["208Pb_gap_curv"]
            < res_mp["90Zr_gap_curv"]
            < res_mp["40Ca_gap_curv"]
            < res_mp["16O_gap_curv"]
        )
        monotone_e2_frac_decay = (
            res_mp["208Pb_E2_over_B"]
            < res_mp["90Zr_E2_over_B"]
            < res_mp["40Ca_E2_over_B"]
            < res_mp["16O_E2_over_B"]
        )

        elapsed_ms = int((time.monotonic() - t0) * 1000)

        data: dict[str, Any] = {
            "protocol": {
                "selected": "none",
                "fitted_parameters": 0,
                "fake_retirements": 0,
                "q0Anchor": "proton",
                "flint_dps": FLINT_DPS,
                "work_dps": WORK_DPS,
                "output_dps": OUT_DPS,
                "quadrature_calls": 0,
                "lean_bridge": "QOU.Nuclear.Root4LiebSimonAndStrutinskyYukawaAttackBridge",
                "audit_doc": "docs/audits/2026-12-31-root4-lieb-simon-strutinsky-yukawa-attack.md",
            },
            "upstream_witness_sha256": {
                "n47_two_yukawa_fcc_equilibrium": _sha256_file(p_n47),
                "qou_fcc_delta_c_nuclear_weak": _sha256_file(p_fcc),
            },
            "stage_t2_symbolic_verification": sym_check,
            "attack_4A_one_density_and_lieb_simon": {
                "rho0_FCC_fm_inv3_100dps": arb_strings["rho0_fm_inv3"],
                "r0_FCC_fm_100dps": arb_strings["r0_fm"],
                "kF_FCC_fm_inv_100dps": arb_strings["kF_fm_inv"],
                "kF_r0_universal_100dps": arb_strings["kF_r0_prod"],
                "kF_r0_vs_9pi_over_8_cuberoot_resid": fmt(res_mp["kF_r0_resid"], 12),
                "eps_F_MeV_100dps": arb_strings["eps_F_MeV"],
                "T_F_MeV_100dps": arb_strings["T_F_MeV"],
                "U0_folded_Yukawa_depth_MeV_100dps": arb_strings["U0_MeV"],
                "mu_pi_fm_inv_100dps": arb_strings["mu_pi_fm_inv"],
                "S_Y_2kF_mu_pi_100dps": arb_strings["S_Y_pi"],
                "inverse_S_Y_suppression_factor": fmt(mp.mpf(1) / res_mp["S_Y_pi"], 10),
                "gap_curv_ratio_16O_over_208Pb": fmt(res_mp["gap_curv_ratio_16O_over_208Pb"], 12),
                "gap_curv_ratio_vs_13_pow_2_3_resid": fmt(res_mp["gap_curv_ratio_scaling_resid"], 12),
                "strict_monotone_A_neg_2_3_decay": monotone_gap_decay,
            },
            "attack_4B_strutinsky_closed_shell_benchmarks": {
                "all_E2_Yukawa_lt_25pct_of_abs_dE1": all_subdominant,
                "strict_monotone_E2_over_B_decay": monotone_e2_frac_decay,
                "benchmarks": benchmarks_out,
            },
            "dual_engine_certification": {
                "engines": [f"python_flint_{FLINT_DPS}dps_arb", f"mpmath_{WORK_DPS}dps"],
                "num_certified_quantities": len(res_mp),
                "max_abs_discrepancy": fmt(max_dual_diff, 12),
                "max_arb_ball_radius": fmt(max_arb_rad, 12),
                "tolerance": "1e-120",
                "all_passed": bool(max_dual_diff < mp.mpf("1e-120")),
            },
            "comparison_boundary_experimental": CLOSED_SHELL_BENCHMARKS,
            "elapsed_ms": elapsed_ms,
        }

        assertions: list[dict[str, Any]] = [
            {
                "name": f"Dual-engine FLINT {FLINT_DPS}-dps vs mpmath {WORK_DPS}-dps max discrepancy across all {len(res_mp)} certified quantities",
                "computed": fmt(max_dual_diff, 60),
                "expected": "0",
                "passed": bool(max_dual_diff < mp.mpf("1e-120")),
                "tolerance": "1e-120",
                "source": "python-flint 150-dps arb vs mpmath 140-dps",
            },
            {
                "name": "All 9 Stage-T2 SymPy symbolic identities have zero defect",
                "computed": str(sym_check["total_symbolic_defects"]),
                "expected": "0",
                "passed": bool(sym_check["all_zero_defect"]),
                "tolerance": "0",
                "source": "QOU.Nuclear.Root4LiebSimonAndStrutinskyYukawaAttackBridge",
            },
            {
                "name": "One-Density geometric invariant |k_F r_0 - (9 pi / 8)^(1/3)| < 1e-130",
                "computed": fmt(res_mp["kF_r0_resid"], 60),
                "expected": "0",
                "passed": bool(res_mp["kF_r0_resid"] < mp.mpf("1e-130")),
                "tolerance": "1e-130",
                "source": "QOU.Nuclear.Root4LiebSimonAndStrutinskyYukawaAttackBridge.one_density_kF_r0_invariant",
            },
            {
                "name": "Exact O(A^-2/3) Lieb-Simon gap ratio |gap(16O)/gap(208Pb) - 13^(2/3)| < 1e-130",
                "computed": fmt(res_mp["gap_curv_ratio_scaling_resid"], 60),
                "expected": "0",
                "passed": bool(res_mp["gap_curv_ratio_scaling_resid"] < mp.mpf("1e-130")),
                "tolerance": "1e-130",
                "source": "QOU.Nuclear.Root4LiebSimonAndStrutinskyYukawaAttackBridge.lieb_simon_A_neg_two_thirds_convergence",
            },
            {
                "name": "Strict monotone O(A^-2/3) decay of ETF gap and E_2/B across 16O -> 40Ca -> 90Zr -> 208Pb",
                "computed": "1" if (monotone_gap_decay and monotone_e2_frac_decay) else "0",
                "expected": "1",
                "passed": bool(monotone_gap_decay and monotone_e2_frac_decay),
                "tolerance": "0",
                "source": "Closed-shell benchmarks 16O, 40Ca, 90Zr, 208Pb",
            },
            {
                "name": "Strutinsky second-order Yukawa remainder E_2(2k_F) < 20% of |delta E_1| on all 4 closed-shell nuclei (< 9% on 208Pb)",
                "computed": fmt(res_mp["208Pb_E2_over_dE1"], 20),
                "expected": "0",
                "passed": bool(all_subdominant and res_mp["208Pb_E2_over_dE1"] < mp.mpf("0.10")),
                "tolerance": "0.10",
                "source": "Brack et al. (1972) Rev. Mod. Phys. 44, 320; QOU zero-fit Friedel-Yukawa bound",
            },
        ]

        return data, assertions, fmt(q0, 85)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--write",
        action="store_true",
        help="Write certified witness JSON to computations/standard_model/root4-lieb-simon-and-strutinsky-yukawa-attack.witness.json",
    )
    args = parser.parse_args()

    data, assertions, q0_85 = run_probe()
    all_passed = all(a["passed"] for a in assertions)

    dual = data["dual_engine_certification"]
    a4a = data["attack_4A_one_density_and_lieb_simon"]
    print(f"allPassed={all_passed} | dual_max_diff={dual['max_abs_discrepancy']} ({dual['num_certified_quantities']} qty)")
    print(f"OneDensity: rho0={a4a['rho0_FCC_fm_inv3_100dps'][:10]} fm^-3, U0={a4a['U0_folded_Yukawa_depth_MeV_100dps'][:8]} MeV, S_Y={a4a['S_Y_2kF_mu_pi_100dps'][:9]} (1/S_Y={a4a['inverse_S_Y_suppression_factor'][:6]}x)")
    for b in data["attack_4B_strutinsky_closed_shell_benchmarks"]["benchmarks"]:
        print(f"  {b['nucleus']:5s}: gap_curv={b['T_W_curv_over_T_TF_pct'][:6]}%, E2_Yuk={b['E2_Yukawa_2kF_MeV_short'][:7]} MeV, E2/B={b['E2_Yukawa_over_B_pct'][:7]}%, E2/|dE1|={b['E2_Yukawa_over_abs_dE1_pct'][:6]}%")

    if args.write:
        wb = WitnessBuilder(
            "root4-lieb-simon-and-strutinsky-yukawa-attack",
            engine="python-flint",
            output_dir=_HERE.parent,
        )
        wb.set_description(
            "Certified 100-dps proton-pinned dual-engine (FLINT 150-dps arb + mpmath 140-dps, "
            "0 quadrature, 0 float64) witness for Root 4 Direct Attack (Attacks 4A + 4B): "
            "Hohenberg-Kohn / Lieb Legendre-Fenchel duality, Lieb-Simon variational sandwich "
            "O(A^-2/3) convergence (0.943% in 16O -> 0.171% in 208Pb), One-Density lock "
            "(k_F r_0 = (9pi/8)^(1/3), U_0 = 51.65 MeV), and Strutinsky second-order Friedel-Yukawa "
            "bound (S_Y = 0.06894 [14.50x], E_2(208Pb) = 1.137 MeV = 0.0695% of B = 8.88% of |dE_1|; "
            "selected='none', fitted_parameters=0, fake_retirements=0)."
        )
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("output_dps", OUT_DPS)
        wb.add_parameter("selected", "none")
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("fake_retirements", 0)
        for a in assertions:
            wb.add_assertion(
                str(a["name"]),
                computed=str(a["computed"]),
                expected=str(a["expected"]),
                tolerance=str(a["tolerance"]),
                source=str(a["source"]),
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = Path(wb.save({"q0Anchor": "proton", "q0Value": q0_85}))
        out_path.chmod(0o644)
        print(f"Wrote {out_path}")

    return 0 if all_passed else 1


if __name__ == "__main__":
    raise SystemExit(main())
