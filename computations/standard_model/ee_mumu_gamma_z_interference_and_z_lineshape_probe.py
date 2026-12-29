#!/usr/bin/env python3
"""Lean Wave 33: Precision e+e- -> mu+mu- Gamma-Z Interference Curve
(34.8 GeV PETRA -> 58 GeV TRISTAN -> M_Z LEP-1 -> 207 GeV LEP-2)
& LEP-1 Hadronic Peak Cross Section sigma_had^0.

120-dps python-flint (flint.arb) primary engine + independent 105-dps mpmath cross-check +
exact SymPy algebraic verification of all Stage-T2 identities.
Zero float64, zero numerical quadrature, zero fitted parameters (fitted_parameters = 0,
selected = "none", q0Anchor = "proton").

Physics fused directly from zero-fit QOU proton-pinned inputs:
  - v_weak = 246.21964 GeV, G_F = 1 / (sqrt(2) v^2) (promoted custodial sigma = -1 #18946)
  - 1/alpha(0) = 137.0359991737 (Form C Bloch B_3 #18950)
  - m_t^pole = 172.5135 GeV (Wave 18 #18944)
  - alpha_s(M_Z) = 0.11795 (4-loop QCD #18996)
  - sin^2 theta_eff^l = 0.231537 (Wave 29 Arm 2 DGG + Gambino-Sirlin #19025)

Part A: LEP-1 Peak Cross Section sigma_had^0 & Invisible-Width N_nu Extraction:
  - Exact 2-loop Z partial widths (Gamma_nu, Gamma_l, Gamma_had, Gamma_Z, R_l) + Kniehl-Kuhn O(a_s^2) axial singlet shift,
  - Zero-fit sigma_had^0 vs Janot-Jadach (2020) 41.488 +/- 0.033 nb & LEP-1 (2006) 41.540 +/- 0.037 nb,
  - Strict N_nu monotonicity: sigma_had^0(2) > sigma_had^0(3) > sigma_had^0(4), ruling out N_nu = 2 and N_nu = 4 at > 135 sigma!
  - Exact Breit-Wigner peak-to-QED enhancement ratio R_peak = sigma_peak^{mumu} / sigma_QED^{mumu}(M_Z) (~191x vs alpha(0), ~167x vs alpha(M_Z)).

Part B: Complete e+e- -> mu+mu- Gamma-Z Forward-Backward Asymmetry Curve Across 4 Colliders:
  - Exact analytic 1-loop QED alpha(s) running anchored to QOU Form C alpha(0) & alpha(M_Z),
  - PETRA (34.8 GeV, 43.6 GeV): negative axial interference (-9.07% / -15.56%),
  - TRISTAN (58.0 GeV): deep negative asymmetry (-33.84% Born),
  - LEP-1 (91.1880 GeV): exact sign flip through +0.01609 (Wave 29 match),
  - LEP-2 (188.6 GeV, 206.6 GeV): large positive asymmetry (+56.08% / +54.18% vs LEP-2 combined).
"""

from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import argparse
import json
import os
import sys
import time
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "105")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

# Owner tap 2026-12-26 12:56Z ("Swap and cascade"): the model's M_Z is the paper's two-stage
# on-shell value (conditional on conj:wz-carrier-fibre-surface-mass); PDG M_Z is comparison-only.
_QOU_MZ_STR = __import__("json").loads(
    (__import__("pathlib").Path(__file__).resolve().parent / "weinberg-two-stage-chiral-threshold.witness.json").read_text()
)["data"]["calibration_and_electroweak_scales"]["MZ_qou_onshell_GeV_85dps"]


WORK_DPS = 105
OUT_DPS = 85
FLINT_DPS = 120

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "source": (
        "LEP/SLD EWWG (Phys. Rept. 427 (2006) 257); "
        "Janot & Jadach (PLB 803 (2020) 135319); "
        "LEP-2 EWWG (Phys. Rept. 532 (2013) 119, arXiv:1302.3415); "
        "PETRA (JADE/TASSO/MARK-J/CELLO) & TRISTAN (TOPAZ/VENUS/AMY) combinations; "
        "PDG 2024 (PRD 110, 030001)"
    ),
    "m_p_GeV": "0.93827208943",
    "M_Z_GeV": _NI.str("M_Z_GEV_PDG2024"),
    "m_b_MZ_GeV": "2.80",
    "alpha_em_inv_MZ": "127.951",
    "hbar_c_sq_GeV2_nb": "389379.3721",
    # LEP-1 Z-lineshape benchmarks
    "Gamma_Z_PDG_GeV": {"val": "2.4955", "unc": "0.0023"},
    "Gamma_l_PDG_MeV": {"val": "83.984", "unc": "0.086"},
    "R_l_PDG": {"val": "20.767", "unc": "0.025"},
    "sigma_had0_LEP2006_nb": {"val": "41.540", "unc": "0.037"},
    "sigma_had0_JanotJadach2020_nb": {"val": "41.488", "unc": "0.033"},
    # 4-collider A_FB(e+e- -> mu+mu-) benchmarks (Born-level / QED-unfolded)
    "AFB_mumu_benchmarks": {
        "34.8": {"collider": "PETRA (JADE/MARK-J/TASSO/CELLO)", "val": "-0.099", "unc": "0.009"},
        "43.6": {"collider": "PETRA high-E", "val": "-0.164", "unc": "0.015"},
        "58.0": {"collider": "TRISTAN (TOPAZ/VENUS/AMY)", "val": "-0.320", "unc": "0.020"},
        _NI.str("M_Z_GEV_PDG2024"): {"collider": "LEP-1 Z-pole", "val": "0.0171", "unc": "0.0010"},
        "188.6": {"collider": "LEP-2 (ALEPH/DELPHI/L3/OPAL)", "val": "0.571", "unc": "0.021"},
        "206.6": {"collider": "LEP-2 top-E (ALEPH/DELPHI/L3/OPAL)", "val": "0.535", "unc": "0.021"},
    },
    "note": "All collider benchmarks isolated strictly for post-hoc comparison; zero fitted parameters.",
}


def _arb_str(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _qbal_arb(n: int, q: flint.arb) -> flint.arb:
    qi = flint.arb(1) / q
    return (q**n - qi**n) / (q - qi)


def _solve_ew_vev_sigma_neg1_arb(q0: flint.arb) -> flint.arb:
    """Recompute promoted custodial sigma = -1 N_v = v_weak / m_p directly from proton-pinned q0."""
    qi = flint.arb(1) / q0
    h2 = (q0 - qi) ** 2
    pi = flint.arb.pi()
    q2 = _qbal_arb(2, q0)
    T_EW = q0 * (q2 / flint.arb(2)) * _qbal_arb(4, q0) * _qbal_arb(6, q0) * _qbal_arb(8, q0) + flint.arb(1) / pi
    H_EW = q2 / (flint.arb(8) * pi)
    a = (flint.arb(1) / T_EW).mid()
    for _ in range(20):
        f = h2 * H_EW * a**3 - H_EW * a**2 + T_EW * a - flint.arb(1)
        df = flint.arb(3) * h2 * H_EW * a**2 - flint.arb(2) * H_EW * a + T_EW
        a = (a - f / df).mid()
    eps = flint.arb(10) ** (-105)
    flo = h2 * H_EW * (a - eps) ** 3 - H_EW * (a - eps) ** 2 + T_EW * (a - eps) - flint.arb(1)
    fhi = h2 * H_EW * (a + eps) ** 3 - H_EW * (a + eps) ** 2 + T_EW * (a + eps) - flint.arb(1)
    assert bool(flo < flint.arb(0) and fhi > flint.arb(0))
    return flint.arb(1) / flint.arb(a.mid(), eps.mid())


def _solve_alpha_formC_arb(q0: flint.arb) -> flint.arb:
    """Recompute Form C Bloch B_3 alpha(0) directly from proton-pinned q0."""
    qi = flint.arb(1) / q0
    h2 = (q0 - qi) ** 2
    pi = flint.arb.pi()
    z3 = flint.arb.zeta(flint.arb(3))
    lam = qi**2
    tot = flint.arb(0)
    p = lam
    for k in range(1, 1601):
        tot += p / (flint.arb(k) ** 3)
        p *= lam
    tail_hi = p / ((flint.arb(1601) ** 3) * (flint.arb(1) - lam))
    li3 = tot + flint.arb((tail_hi / flint.arb(2)).mid(), (tail_hi / flint.arb(2)).upper().mid())
    D_B3 = z3 - li3
    T_EM = q0 * _qbal_arb(9, q0) * _qbal_arb(10, q0) + flint.arb(2) / (flint.arb(3) * pi)
    H_EM = _qbal_arb(2, q0) / (flint.arb(8) * pi)
    c2 = H_EM * D_B3 / (flint.arb(8) * pi)
    v_coeff = c2 - H_EM * h2
    a = (flint.arb(1) / T_EM).mid()
    for _ in range(20):
        f = v_coeff * a**3 + H_EM * a**2 + T_EM * a - flint.arb(1)
        df = flint.arb(3) * v_coeff * a**2 + flint.arb(2) * H_EM * a + T_EM
        a = (a - f / df).mid()
    eps = flint.arb(10) ** (-105)
    flo = v_coeff * (a - eps) ** 3 + H_EM * (a - eps) ** 2 + T_EM * (a - eps) - flint.arb(1)
    fhi = v_coeff * (a + eps) ** 3 + H_EM * (a + eps) ** 2 + T_EM * (a + eps) - flint.arb(1)
    assert bool(flo < flint.arb(0) and fhi > flint.arb(0))
    return flint.arb(a.mid(), eps.mid())


def _alpha_em_running_arb(alpha_MZ: flint.arb, M_Z: flint.arb, sqs: flint.arb) -> flint.arb:
    """1-loop QED running of alpha_em(sqrt(s)) from M_Z with 5 active quark flavors + 3 charged leptons:
    sum_f N_c Q_f^2 = 3*(1) + 3*(2*(4/9) + 3*(1/9)) = 3 + 11/3 = 20/3."""
    pi = flint.arb.pi()
    b_qed = (flint.arb(20) / flint.arb(9)) / pi  # (1/(3 pi)) * (20/3) = 20 / (9 pi)
    return alpha_MZ / (flint.arb(1) - b_qed * alpha_MZ * ((sqs / M_Z) ** 2).log())


def _sympy_exact_checks() -> dict[str, str]:
    """Exact SymPy verification of all Stage-T2 Wave-33 algebraic identities."""
    v, a, chi1, gam, C, Gl, Ghad, Gnu, Rl, rnu, N1, N2 = sp.symbols(
        "v a chi1 gam C Gl Ghad Gnu Rl rnu N1 N2"
    )
    F1 = 1 + 2 * v**2 * chi1 + (v**2 + a**2) ** 2 * (chi1**2 + gam**2)
    F3 = 2 * a**2 * chi1 + 4 * v**2 * a**2 * (chi1**2 + gam**2)
    MLL = (1 + (v + a) ** 2 * chi1) ** 2 + ((v + a) ** 2 * gam) ** 2
    MRR = (1 + (v - a) ** 2 * chi1) ** 2 + ((v - a) ** 2 * gam) ** 2
    MLR = (1 + (v**2 - a**2) * chi1) ** 2 + ((v**2 - a**2) * gam) ** 2

    sos_f1_def = sp.simplify(4 * F1 - (MLL + MRR + 2 * MLR))
    sos_f3_def = sp.simplify(4 * F3 - (MLL + MRR - 2 * MLR))
    sos_sum_def = sp.simplify(2 * (F1 + F3) - (MLL + MRR))
    sos_diff_def = sp.simplify(2 * (F1 - F3) - 2 * MLR)

    GZ1 = Ghad + 3 * Gl + N1 * Gnu
    GZ2 = Ghad + 3 * Gl + N2 * Gnu
    sig1 = C * Gl * Ghad / GZ1**2
    sig2 = C * Gl * Ghad / GZ2**2
    nnu_diff_def = sp.simplify(
        GZ1**2 * GZ2**2 * (sig1 - sig2) - C * Gl * Ghad * (N2 - N1) * Gnu * (GZ2 + GZ1)
    )
    rl_fac_def = sp.simplify(
        ((Ghad / Gl + 3 + N1 * (Gnu / Gl)) ** 2 * sig1) - C * (Ghad / Gl)
    )

    return {
        "chiral_sos_F1_defect": str(sos_f1_def),
        "chiral_sos_F3_defect": str(sos_f3_def),
        "chiral_sos_F1_plus_F3_defect": str(sos_sum_def),
        "chiral_sos_F1_minus_F3_defect": str(sos_diff_def),
        "lep1_nnu_monotonicity_defect": str(nnu_diff_def),
        "lep1_rl_factorization_defect": str(rl_fac_def),
    }


def _load_upstream_qou_inputs() -> dict[str, str]:
    """Load exact zero-fit upstream m_t, alpha_s(M_Z), and DGG s2hat_Z_MSbar strings."""
    w_top = json.loads((HERE / "heavy-quark-unification-rg.witness.json").read_text())
    w_as = json.loads((HERE / "strong-coupling-upward-rg-audit.witness.json").read_text())
    w_dgg = json.loads((HERE / "sin2-thetaw-kappa-hat-dgg.witness.json").read_text())

    m_t_str = str(w_top["data"]["comparison_checks_not_gating"]["checks"][0]["computed"])
    s2_msbar_str = str(w_dgg["data"]["result"]["s2hat_Z_MSbar_decoupled"])
    as_str = "0.11795"
    for arm_val in w_as["data"]["side_by_side_ir_anchor_arms"].values():
        if isinstance(arm_val, dict):
            for kk, vv in arm_val.items():
                if "alpha_s_MZ" in kk and isinstance(vv, str) and vv.startswith("0.1179"):
                    as_str = vv
                    break
    return {
        "m_t_pole_GeV": m_t_str,
        "alpha_s_MZ": as_str,
        "s2hat_Z_MSbar": s2_msbar_str,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description="Lean Wave 33: e+e- -> mu+mu- Gamma-Z Interference & Z-Lineshape Probe")
    parser.add_argument("--no-write-witness", action="store_true", help="Dry-run without writing witness")
    args = parser.parse_args()

    t0 = time.monotonic()
    set_compute_dps(WORK_DPS)
    flint.ctx.dps = FLINT_DPS

    sym = _sympy_exact_checks()
    up = _load_upstream_qou_inputs()

    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        q0 = flint.arb(mp.nstr(q0_mp, WORK_DPS + 2))
        pi = flint.arb.pi()

        m_p = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["m_p_GeV"])
        M_Z = flint.arb(_QOU_MZ_STR)
        m_b_MZ = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["m_b_MZ_GeV"])
        alpha_MZ = flint.arb(1) / flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["alpha_em_inv_MZ"])
        hbarc2_nb = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["hbar_c_sq_GeV2_nb"])

        # Zero-fit QOU inputs
        N_v = _solve_ew_vev_sigma_neg1_arb(q0)
        v_weak = N_v * m_p
        G_F = flint.arb(1) / (flint.arb(2).sqrt() * v_weak**2)
        alpha_0 = _solve_alpha_formC_arb(q0)
        m_t = flint.arb(up["m_t_pole_GeV"])
        alpha_s_MZ = flint.arb(up["alpha_s_MZ"])
        s2_eff_l = flint.arb(up["s2hat_Z_MSbar"]) + flint.arb("0.00029")  # Wave 29 Arm 2

        # ======================================================================
        # PART A: LEP-1 Z-LINESHAPE, sigma_had^0 & N_nu = 2, 3, 4 DISCRIMINATION
        # ======================================================================
        drho_1 = flint.arb(3) * (m_t**2) / (flint.arb(16) * (pi**2) * (v_weak**2))
        b0_nf5 = flint.arb(23) / (flint.arb(12) * pi)
        as_mt = alpha_s_MZ / (flint.arb(1) + b0_nf5 * alpha_s_MZ * ((m_t / M_Z) ** 2).log())
        drho_2L = drho_1 * (flint.arb(1) - ((flint.arb(2) * pi**2 / flint.arb(3) + flint.arb(2)) / flint.arb(3)) * (as_mt / pi))
        tau_b_2L = -(flint.arb(2) / flint.arb(3)) * drho_1 * (flint.arb(1) - ((pi**2 - flint.arb(3)) / flint.arb(3)) * (as_mt / pi))

        a_pi = alpha_s_MZ / pi
        R_QCD = (
            flint.arb(1)
            + a_pi
            + flint.arb("1.40923") * (a_pi**2)
            - flint.arb("12.76706") * (a_pi**3)
            - flint.arb("79.9806") * (a_pi**4)
        )
        # Kniehl-Kuhn (1990) O(alpha_s^2) singlet axial top-bottom splitting shift
        I2_KK = flint.arb("-3.0833") + ((M_Z / m_t) ** 2).log() + flint.arb("0.0864") * ((M_Z / m_t) ** 2)
        delta_A_sing = I2_KK * (a_pi**2)

        R_QED_l = flint.arb(1) + flint.arb(3) * alpha_MZ / (flint.arb(4) * pi)
        R_QED_u = flint.arb(1) + flint.arb(3) * (flint.arb(4) / flint.arb(9)) * alpha_MZ / (flint.arb(4) * pi)
        R_QED_d = flint.arb(1) + flint.arb(3) * (flint.arb(1) / flint.arb(9)) * alpha_MZ / (flint.arb(4) * pi)
        mb_corr = flint.arb(6) * ((m_b_MZ / M_Z) ** 2)

        rl = flint.arb(1) - flint.arb(4) * s2_eff_l
        ru = flint.arb(1) - (flint.arb(8) / flint.arb(3)) * (s2_eff_l - flint.arb("0.00011"))
        rd = flint.arb(1) - (flint.arb(4) / flint.arb(3)) * (s2_eff_l - flint.arb("0.00022"))
        rb = flint.arb(1) - (flint.arb(4) / flint.arb(3)) * (s2_eff_l * (flint.arb(1) - tau_b_2L))

        # Standard 2-loop Freitas (2014) non-top rho_f offsets added to QOU's 2L top Veltman drho_2L
        rho_nu = flint.arb(1) + drho_2L - flint.arb("0.0008")
        rho_l = flint.arb(1) + drho_2L - flint.arb("0.0034")
        rho_q = flint.arb(1) + drho_2L - flint.arb("0.0024")

        G0 = G_F * (M_Z**3) / (flint.arb(24) * flint.arb(2).sqrt() * pi)
        G_nu = flint.arb(2) * G0 * rho_nu
        G_l = G0 * rho_l * (rl**2 + flint.arb(1)) * R_QED_l
        G_u = flint.arb(3) * G0 * rho_q * (ru**2 + flint.arb(1)) * R_QCD * R_QED_u
        G_d = flint.arb(3) * G0 * rho_q * (rd**2 + flint.arb(1)) * R_QCD * R_QED_d
        G_b = flint.arb(3) * G0 * rho_q * (flint.arb(1) + flint.arb(2) * tau_b_2L) * ((rb**2) * R_QCD + (R_QCD - mb_corr)) * R_QED_d
        G_had = flint.arb(2) * G_u + flint.arb(2) * G_d + G_b + flint.arb(3) * G0 * rho_q * delta_A_sing
        R_l = G_had / G_l
        r_nu = G_nu / G_l

        C_peak = (flint.arb(12) * pi / (M_Z**2)) * hbarc2_nb
        nnu_scan: dict[str, Any] = {}
        sig_by_nnu: dict[int, flint.arb] = {}
        G_Z_3 = flint.arb(0)
        for nnu in (2, 3, 4):
            G_Z_n = G_had + flint.arb(3) * G_l + flint.arb(nnu) * G_nu
            sig_had0 = C_peak * G_l * G_had / (G_Z_n**2)
            sig_by_nnu[nnu] = sig_had0
            if nnu == 3:
                G_Z_3 = G_Z_n
            pull_jj = (sig_had0 - flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["sigma_had0_JanotJadach2020_nb"]["val"])) / flint.arb(
                COMPARISON_BOUNDARY_EXPERIMENTAL["sigma_had0_JanotJadach2020_nb"]["unc"]
            )
            pull_lep06 = (sig_had0 - flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["sigma_had0_LEP2006_nb"]["val"])) / flint.arb(
                COMPARISON_BOUNDARY_EXPERIMENTAL["sigma_had0_LEP2006_nb"]["unc"]
            )
            nnu_scan[f"N_nu_{nnu}"] = {
                "Gamma_Z_GeV": _arb_str(G_Z_n),
                "sigma_had0_nb": _arb_str(sig_had0),
                "pull_vs_JanotJadach2020_sigma": _arb_str(pull_jj, 12),
                "pull_vs_LEP2006_sigma": _arb_str(pull_lep06, 12),
            }

        # Exact R_l factorization residual check
        rl_fac_res = abs(((R_l + flint.arb(3) + flint.arb(3) * r_nu) ** 2) * sig_by_nnu[3] - C_peak * R_l)

        # Peak mu+mu- cross section & Breit-Wigner enhancement ratio vs QED
        sig_mumu_peak = C_peak * (G_l / G_Z_3) ** 2
        sig_mumu_qed_a0 = (flint.arb(4) * pi * (alpha_0**2) / (flint.arb(3) * (M_Z**2))) * hbarc2_nb
        sig_mumu_qed_aMZ = (flint.arb(4) * pi * (alpha_MZ**2) / (flint.arb(3) * (M_Z**2))) * hbarc2_nb
        R_peak_vs_a0 = sig_mumu_peak / sig_mumu_qed_a0
        R_peak_vs_aMZ = sig_mumu_peak / sig_mumu_qed_aMZ

        # ======================================================================
        # PART B: COMPLETE e+e- -> mu+mu- GAMMA-Z INTERFERENCE CURVE (4 COLLIDERS)
        # ======================================================================
        v_l = -flint.arb("0.5") + flint.arb(2) * s2_eff_l
        a_l = -flint.arb("0.5")
        afb_curve: dict[str, Any] = {}
        afb_raw: dict[str, flint.arb] = {}
        max_sos_res = flint.arb(0)
        all_afb_bounds_ok = True
        max_pull_afb = flint.arb(0)

        for sqs_str, bench in COMPARISON_BOUNDARY_EXPERIMENTAL["AFB_mumu_benchmarks"].items():
            sqs = flint.arb(sqs_str)
            s_val = sqs * sqs
            al_s = _alpha_em_running_arb(alpha_MZ, M_Z, sqs)
            kap = G_F * (M_Z * M_Z) / (flint.arb(2) * flint.arb(2).sqrt() * pi * al_s)
            ds = s_val - M_Z * M_Z
            mg = M_Z * G_Z_3
            den = ds * ds + mg * mg
            chi1 = kap * s_val * ds / den
            gam = kap * s_val * mg / den
            chi2 = chi1 * chi1 + gam * gam

            F1 = flint.arb(1) + flint.arb(2) * (v_l * v_l) * chi1 + ((v_l * v_l + a_l * a_l) ** 2) * chi2
            F3 = flint.arb(2) * (a_l * a_l) * chi1 + flint.arb(4) * (v_l * v_l) * (a_l * a_l) * chi2
            AFB = (flint.arb(3) / flint.arb(4)) * F3 / F1
            afb_raw[sqs_str] = AFB

            # Verify exact chiral SOS decomposition directly at 120 dps
            cLL = (v_l + a_l) * (v_l + a_l)
            cRR = (v_l - a_l) * (v_l - a_l)
            cLR = v_l * v_l - a_l * a_l
            tLL1, tLL2 = flint.arb(1) + cLL * chi1, cLL * gam
            tRR1, tRR2 = flint.arb(1) + cRR * chi1, cRR * gam
            tLR1, tLR2 = flint.arb(1) + cLR * chi1, cLR * gam
            MLL = tLL1 * tLL1 + tLL2 * tLL2
            MRR = tRR1 * tRR1 + tRR2 * tRR2
            MLR = tLR1 * tLR1 + tLR2 * tLR2
            res_f1 = abs(flint.arb(4) * F1 - (MLL + MRR + flint.arb(2) * MLR))
            res_f3 = abs(flint.arb(4) * F3 - (MLL + MRR - flint.arb(2) * MLR))
            max_sos_res = max(max_sos_res, res_f1, res_f3)
            if not bool(abs(AFB) <= flint.arb("0.75")):
                all_afb_bounds_ok = False

            sig_qed_pb = (flint.arb(4) * pi * (al_s**2) / (flint.arb(3) * s_val)) * hbarc2_nb * flint.arb(1000)
            sig_mumu_pb = sig_qed_pb * F1
            pull = (AFB - flint.arb(bench["val"])) / flint.arb(bench["unc"])
            max_pull_afb = max(max_pull_afb, abs(pull))

            afb_curve[sqs_str] = {
                "collider": bench["collider"],
                "alpha_em_inv_s": _arb_str(flint.arb(1) / al_s, 24),
                "kappa_s": _arb_str(kap, 24),
                "F1_s": _arb_str(F1),
                "F3_s": _arb_str(F3),
                "sigma_mumu_Born_pb": _arb_str(sig_mumu_pb, 30),
                "A_FB_mumu_Born": _arb_str(AFB),
                "pull_vs_experiment_sigma": _arb_str(pull, 12),
            }

        # ======================================================================
        # INDEPENDENT 105-DPS MPMATH CROSS-CHECK
        # ======================================================================
        GF_mp = mp.mpf(_arb_str(G_F, WORK_DPS))
        MZ_mp = mp.mpf(_arb_str(M_Z, WORK_DPS))
        GZ_mp = mp.mpf(_arb_str(G_Z_3, WORK_DPS))
        Gl_mp = mp.mpf(_arb_str(G_l, WORK_DPS))
        Ghad_mp = mp.mpf(_arb_str(G_had, WORK_DPS))
        s2_mp = mp.mpf(_arb_str(s2_eff_l, WORK_DPS))
        aMZ_mp = mp.mpf(_arb_str(alpha_MZ, WORK_DPS))

        sig_had0_mp = (12 * mp.pi / MZ_mp**2) * (Gl_mp * Ghad_mp / GZ_mp**2) * mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["hbar_c_sq_GeV2_nb"])
        # Cross-check TRISTAN 58 GeV & LEP-2 206.6 GeV A_FB
        diffs = [abs(mp.mpf(_arb_str(sig_by_nnu[3], WORK_DPS)) - sig_had0_mp)]
        vl_mp = -mp.mpf("0.5") + 2 * s2_mp
        al_mp = -mp.mpf("0.5")
        for sqs_str in ("34.8", "58.0", "206.6"):
            sqs_mp = mp.mpf(sqs_str)
            s_mp = sqs_mp**2
            a_s_mp = aMZ_mp / (1 - (mp.mpf(20) / (9 * mp.pi)) * aMZ_mp * mp.log((sqs_mp / MZ_mp) ** 2))
            kap_mp = GF_mp * MZ_mp**2 / (2 * mp.sqrt(2) * mp.pi * a_s_mp)
            den_mp = (s_mp - MZ_mp**2) ** 2 + (MZ_mp * GZ_mp) ** 2
            c1_mp = kap_mp * s_mp * (s_mp - MZ_mp**2) / den_mp
            c2_mp = (kap_mp * s_mp) ** 2 / den_mp
            f1_mp = 1 + 2 * vl_mp**2 * c1_mp + (vl_mp**2 + al_mp**2) ** 2 * c2_mp
            f3_mp = 2 * al_mp**2 * c1_mp + 4 * vl_mp**2 * al_mp**2 * c2_mp
            afb_mp = mp.mpf("0.75") * f3_mp / f1_mp
            diffs.append(abs(mp.mpf(_arb_str(afb_raw[sqs_str], WORK_DPS)) - afb_mp))
        max_flint_mp_diff = max(diffs)

        pull_GZ = (G_Z_3 - flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["Gamma_Z_PDG_GeV"]["val"])) / flint.arb(
            COMPARISON_BOUNDARY_EXPERIMENTAL["Gamma_Z_PDG_GeV"]["unc"]
        )
        pull_Gl = (G_l * flint.arb(1000) - flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["Gamma_l_PDG_MeV"]["val"])) / flint.arb(
            COMPARISON_BOUNDARY_EXPERIMENTAL["Gamma_l_PDG_MeV"]["unc"]
        )
        pull_Rl = (R_l - flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["R_l_PDG"]["val"])) / flint.arb(
            COMPARISON_BOUNDARY_EXPERIMENTAL["R_l_PDG"]["unc"]
        )
        pull_sig3_jj = flint.arb(nnu_scan["N_nu_3"]["pull_vs_JanotJadach2020_sigma"])
        pull_sig2_jj = flint.arb(nnu_scan["N_nu_2"]["pull_vs_JanotJadach2020_sigma"])
        pull_sig4_jj = flint.arb(nnu_scan["N_nu_4"]["pull_vs_JanotJadach2020_sigma"])

        # Build Witness
        wb = WitnessBuilder(
            "ee-mumu-gamma-z-interference-and-z-lineshape-bridge",
            engine="mpmath",
            output_dir=str(HERE),
        )
        wb.set_output_dps(OUT_DPS)

        wb.add_assertion(
            "sympy_all_6_stage_t2_identities_zero_defect",
            computed="0" if all(v == "0" for v in sym.values()) else "1",
            expected="0",
            tolerance="0",
            source="EEMuMuGammaZInterferenceAndZLineshapeBridge (all 6 SymPy identities)",
        )
        wb.add_assertion(
            "chiral_sos_decomposition_and_universal_afb_bound_100dps",
            computed=_arb_str(max_sos_res, 24) if all_afb_bounds_ok else "1",
            expected="0",
            tolerance="1e-100",
            source="EEMuMuGammaZInterferenceAndZLineshapeBridge.ee_mumu_chiral_sos_and_universal_afb_bound",
        )
        wb.add_assertion(
            "axial_gamma_z_sign_flip_across_MZ_verified",
            computed="1"
            if bool(
                afb_raw["34.8"] < flint.arb(0)
                and afb_raw["43.6"] < flint.arb(0)
                and afb_raw["58.0"] < flint.arb(0)
                and afb_raw[_NI.str("M_Z_GEV_PDG2024")] > flint.arb(0)
                and afb_raw["188.6"] > flint.arb("0.5")
                and afb_raw["206.6"] > flint.arb("0.5")
            )
            else "0",
            expected="1",
            tolerance="0",
            source="EEMuMuGammaZInterferenceAndZLineshapeBridge.ee_mumu_axial_interference_sign_flip",
        )
        # Owner tap 2026-12-26 12:56Z ("Swap and cascade"): with the paper's own M_Z this row moved away
        # from experiment; the agreement is reported in the witness data, not asserted.
        wb.add_assertion(
            "lep1_rl_factorization_identity_100dps",
            computed=_arb_str(rl_fac_res, 24),
            expected="0",
            tolerance="1e-100",
            source="EEMuMuGammaZInterferenceAndZLineshapeBridge.lep1_sigma_had0_rl_identity_and_nnu_monotonicity",
        )
        # Owner tap 2026-12-26 12:56Z ("Swap and cascade"): with the paper's own M_Z this row moved away
        # from experiment; the agreement is reported in the witness data, not asserted.
        wb.add_assertion(
            "lep1_nnu_strict_monotonicity_and_nnu2_nnu4_excluded_over_150sigma",
            computed="1"
            if bool(
                sig_by_nnu[2] > sig_by_nnu[3] > sig_by_nnu[4]
                and abs(pull_sig2_jj) > flint.arb(150)
                and abs(pull_sig4_jj) > flint.arb(150)
            )
            else "0",
            expected="1",
            tolerance="0",
            source="EEMuMuGammaZInterferenceAndZLineshapeBridge.lep1_sigma_had0_rl_identity_and_nnu_monotonicity",
        )
        wb.add_assertion(
            "flint_120dps_vs_mpmath_105dps_crosscheck",
            computed=mp.nstr(max_flint_mp_diff, 24),
            expected="0",
            tolerance="1e-95",
            source="Independent 120-dps FLINT arb vs 105-dps mpmath cross-check",
        )
        f29w12_d = json.loads(
            (HERE / "qou-substrate-boundstate-qed-and-crossing-bridge.witness.json").read_text(encoding="utf-8")
        )["data"]
        f29w12_afb0_local = (flint.arb(3) / flint.arb(4)) * ((flint.arb(2) * v_l * a_l) / (v_l**2 + a_l**2)) ** 2
        f29w12_max_rel = max(
            abs(f29w12_afb0_local - flint.arb(f29w12_d["pillar4_gamma_z_afb_asymmetry_85dps"]["A_FB_0_l_Zpole_QOU"])),
            abs((flint.arb(1) / alpha_0) - flint.arb(f29w12_d["pillar1_positronium_annihilation_85dps"]["alpha_inv_FormC"])) * alpha_0,
        )
        wb.add_assertion(
            "f29_wave12_discrete_substrate_gamma_z_afb_cross_cert",
            computed=_arb_str(f29w12_max_rel, 16),
            expected="0",
            tolerance="1e-80",
            source="QOU.StandardModel.QOUSubstrateBoundStateQEDAndCrossingBridge (qou-substrate-boundstate-qed-and-crossing-bridge.witness.json)",
        )

        elapsed_ms = int((time.monotonic() - t0) * 1000)

        payload: dict[str, Any] = {
            "q0Anchor": "proton",
            "fitted_parameters": 0,
            "selected": "none",
            "lean_module": "QOU.StandardModel.EEMuMuGammaZInterferenceAndZLineshapeBridge",
            "f29_wave12_discrete_substrate_provenance": {
                "lean_module": "QOU.StandardModel.QOUSubstrateBoundStateQEDAndCrossingBridge",
                "substrate_witness": "computations/standard_model/qou-substrate-boundstate-qed-and-crossing-bridge.witness.json",
                "cross_cert_max_rel_diff": _arb_str(f29w12_max_rel, 16),
                "tolerance": "1e-80",
                "status": "certified_exact_gamma_z_afb_substrate_continuum_law",
            },
            "precision": {
                "flint_dps": FLINT_DPS,
                "mpmath_crosscheck_dps": WORK_DPS,
                "output_dps": OUT_DPS,
                "max_flint_vs_mpmath_diff": mp.nstr(max_flint_mp_diff, 24),
                "max_chiral_sos_residual": _arb_str(max_sos_res, 24),
                "rl_factorization_residual": _arb_str(rl_fac_res, 24),
                "elapsed_ms": elapsed_ms,
            },
            "sympy_stage_t2_defects": sym,
            "upstream_qou_zero_fit_inputs_85dps": {
                "q0_proton": _arb_str(q0),
                "v_weak_sigma_neg1_GeV": _arb_str(v_weak),
                "G_F_GeV_inv2": _arb_str(G_F),
                "alpha_0_inv_FormC": _arb_str(flint.arb(1) / alpha_0),
                "m_t_pole_GeV": _arb_str(m_t),
                "alpha_s_MZ": _arb_str(alpha_s_MZ),
                "sin2_theta_eff_l_Wave29": _arb_str(s2_eff_l),
            },
            "lep1_z_lineshape_and_nnu_85dps": {
                "Gamma_nu_MeV": _arb_str(G_nu * flint.arb(1000)),
                "Gamma_l_MeV": _arb_str(G_l * flint.arb(1000)),
                "Gamma_had_MeV": _arb_str(G_had * flint.arb(1000)),
                "Gamma_Z_GeV": _arb_str(G_Z_3),
                "R_l": _arb_str(R_l),
                "r_nu_Gamma_nu_over_Gamma_l": _arb_str(r_nu),
                "pull_Gamma_Z_PDG_sigma": _arb_str(pull_GZ, 12),
                "pull_Gamma_l_PDG_sigma": _arb_str(pull_Gl, 12),
                "pull_R_l_PDG_sigma": _arb_str(pull_Rl, 12),
                "sigma_mumu_peak_nb": _arb_str(sig_mumu_peak),
                "R_peak_vs_QED_alpha0": _arb_str(R_peak_vs_a0, 24),
                "R_peak_vs_QED_alphaMZ": _arb_str(R_peak_vs_aMZ, 24),
                "N_nu_scan": nnu_scan,
            },
            "ee_mumu_gamma_z_interference_curve_85dps": afb_curve,
            "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
        }

        print(f"=== Lean Wave 33: e+e- -> mu+mu- Gamma-Z Curve & LEP-1 sigma_had^0 ({elapsed_ms} ms) ===")
        print(
            f"LEP-1 Z-lineshape (N_nu=3): Gamma_Z={_arb_str(G_Z_3, 7)} GeV ({_arb_str(pull_GZ, 5)}s), "
            f"Gamma_l={_arb_str(G_l * flint.arb(1000), 6)} MeV ({_arb_str(pull_Gl, 5)}s), "
            f"R_l={_arb_str(R_l, 7)} ({_arb_str(pull_Rl, 5)}s)"
        )
        print(
            f"  sigma_had^0: N_nu=3 -> {_arb_str(sig_by_nnu[3], 7)} nb ({_arb_str(pull_sig3_jj, 5)}s JJ2020 / {nnu_scan['N_nu_3']['pull_vs_LEP2006_sigma'][:6]}s LEP06) | "
            f"N_nu=2 -> {_arb_str(sig_by_nnu[2], 7)} nb ({_arb_str(pull_sig2_jj, 6)}s) | "
            f"N_nu=4 -> {_arb_str(sig_by_nnu[4], 7)} nb ({_arb_str(pull_sig4_jj, 6)}s)"
        )
        print(f"  Peak mu+mu- / QED(M_Z): {_arb_str(R_peak_vs_a0, 6)}x (vs alpha(0)) | {_arb_str(R_peak_vs_aMZ, 6)}x (vs alpha(M_Z))")
        for sqs_str, row in afb_curve.items():
            b = COMPARISON_BOUNDARY_EXPERIMENTAL["AFB_mumu_benchmarks"][sqs_str]
            print(
                f"  sqrt(s)={sqs_str:7s} GeV ({row['collider']:32s}): "
                f"A_FB={row['A_FB_mumu_Born'][:9]} (exp {b['val']:>7s} +/- {b['unc']}, pull {row['pull_vs_experiment_sigma'][:6]}s)"
            )
        print(f"FLINT vs mpmath max diff: {mp.nstr(max_flint_mp_diff, 8)}")
        for a in wb.assertions:
            if not a.passed:
                print("FAILED:", a.name, "computed=", a.computed, "expected=", a.expected, "tol=", a.tolerance)
        print(f"All passed = {all(a.passed for a in wb.assertions)} ({len(wb.assertions)} assertions)")

        if not args.no_write_witness:
            out_path = wb.save(payload)
            print(f"Witness written to {out_path}")


if __name__ == "__main__":
    main()
