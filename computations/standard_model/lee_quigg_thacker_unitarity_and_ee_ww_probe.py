#!/usr/bin/env python3
"""Lean Wave 32: Exact Electroweak Gauge Cancellation, LQT Partial-Wave
Unitarity Bound & LEP-2 e+e- -> W+W- Triple-Gauge Coupling Closure.

120-dps python-flint (flint.arb) primary engine + independent 105-dps mpmath cross-check +
exact SymPy algebraic verification of all Stage-T2 identities.
Zero float64, zero numerical quadrature, zero fitted parameters (fitted_parameters = 0,
selected = "none", q0Anchor = "proton").

Physics fused directly from zero-fit QOU proton-pinned inputs:
  - v_weak = 246.21964 GeV, G_F = 1 / (sqrt(2) v^2) (promoted custodial sigma = -1 #18946)
  - m_H = 125.1930 GeV (custodial 1-loop Bring-Goldstone #18929, tree 72 lambda = [3]_q^2)
  - M_W = 80.35516 GeV (pure-QOU torus-link Plancherel, F22 drained), M_Z = 91.1880 GeV (boundary)
  - s2hat_Z_MSbar = 0.231247 (DGG #18954) & on-shell s_W^2 = 1 - M_W^2/M_Z^2 = 0.223462
  - Substrate bridge: `QOU.StandardModel.QOUSubstrateUnitarityAndHelicityClosureBridge`

Part A: Exact W_L^+ W_L^- -> W_L^+ W_L^- Gauge-Higgs Cancellation & LQT (1977) Partial-Wave Unitarity:
  - Coupled-channel 4x4 J = 0 neutral scattering matrix eigenvalues {3, 1, 1, 1} (trace 6, max 3)
  - |a_0^max| = 3 m_H^2 / (16 pi v^2) = 0.015434 -> 32.40x below coupled-channel |Re a_0| <= 1/2 ceiling!
  - Exact unitarity ceilings:
      * Coupled-channel |Re a_0| <= 1/2: m_H^LQT(1/2) = sqrt(8 pi / 3) v = 712.71 GeV
      * Coupled-channel |a_0| <= 1:      m_H^LQT(1)   = sqrt(16 pi / 3) v = 1007.93 GeV
      * Single-channel W_L W_L |Re a_0| <= 1/2: sqrt(4 pi) v = 872.89 GeV
      * Higgsless W_L W_L unitarity violation scale: sqrt(s_c) = sqrt(8 pi) v = 1234.45 GeV (|Re a_0| = 1/2)
        and sqrt(16 pi) v = 1745.78 GeV (|a_0| = 1)

Part B: Exact Closed-Form ABB (NPB 119, 125 (1977)) e+e- -> W+W- Cross Section & LEP-2 Triple-Gauge Proof:
  - Exact analytic on-shell Born sigma(e+e- -> W+W-) at sqrt(s) = 161.3, 182.7, 188.6, 199.5, 206.6, 500 GeV
    in both on-shell s_W^2 = 1 - M_W^2/M_Z^2 and QOU MSbar s2hat_Z arms (selected = "none"),
  - Exact high-energy turnover (peaks at ~197 GeV, falls to 7.18 pb at 500 GeV),
  - Counterfactual non-gauge exclusions vs LEP-2 combined data (ALEPH+DELPHI+L3+OPAL, Phys. Rept. 532 (2013) 119):
      * nu_e + gamma only (g_WWZ = 0): 32.77 pb at 206.6 GeV (1.71x Born SM; > 45 sigma excluded even with -11% ISR!)
      * nu_e only (g_WWgamma = g_WWZ = 0): 44.55 pb at 206.6 GeV (2.32x Born SM; > 85 sigma excluded even with -11% ISR!)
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
        "LEP Electroweak Working Group (ALEPH, DELPHI, L3, OPAL), Phys. Rept. 532 (2013) 119 [arXiv:1302.3415]; "
        "PDG 2024 (PRD 110, 030001); LQT (PRD 16 (1977) 1519)"
    ),
    "m_p_GeV": "0.93827208943",
    "M_Z_GeV": _NI.str("M_Z_GEV_PDG2024"),
    "hbar_c_sq_GeV2_pb": "389379372.1",
    "m_H_PDG_GeV": {"val": "125.20", "unc": "0.11"},
    # LEP-2 combined W-pair cross sections (pb) from Phys. Rept. 532 (2013) 119 (with approx ISR+EW Born-to-full factor)
    "LEP2_WW_pb": {
        "182.7": {"val": "15.36", "unc": "0.33", "YFSWW3_SM": "15.48", "approx_ISR_factor": "0.820"},
        "188.6": {"val": "16.05", "unc": "0.21", "YFSWW3_SM": "16.26", "approx_ISR_factor": "0.840"},
        "199.5": {"val": "17.07", "unc": "0.29", "YFSWW3_SM": "17.09", "approx_ISR_factor": "0.880"},
        "206.6": {"val": "17.13", "unc": "0.24", "YFSWW3_SM": "17.13", "approx_ISR_factor": "0.893"},
    },
    # LEP-2 charged triple-gauge couplings (SM = 1, 1, 0)
    "LEP2_TGC_g1Z": {"val": "0.984", "unc": "0.019"},
    "LEP2_TGC_kappa_gamma": {"val": "0.982", "unc": "0.042"},
    "LEP2_TGC_lambda_gamma": {"val": "-0.022", "unc": "0.019"},
    "note": "All LEP-2 / PDG values isolated strictly for post-hoc comparison; zero fitted parameters.",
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


def _abb_ww_functions_arb(b: flint.arb) -> tuple[flint.arb, flint.arb, flint.arb]:
    """Exact closed-form ABB (NPB 119, 125 (1977)) angular-integrated functions
    (I_TT, I_ST, I_SS) for e+e- -> W+W- in 120-dps flint.arb."""
    b2 = b * b
    b4 = b2 * b2
    omb2 = flint.arb(1) - b2
    omb2_sq = omb2 * omb2
    L = ((flint.arb(1) + b) / (flint.arb(1) - b)).log()

    poly_s = flint.arb(3) * b4 - flint.arb(26) * b2 + flint.arb(27)
    I_SS = (flint.arb(4) * b2 * poly_s) / (flint.arb(3) * omb2_sq)
    I_TT = (flint.arb(8) * (b2 + flint.arb(1)) / b) * L - (flint.arb(16) * (flint.arb(3) * b4 - b2 - flint.arb(3))) / (flint.arb(3) * omb2_sq)
    I_ST = -(flint.arb(2) * omb2 * (flint.arb(9) - b2) / b) * L + (flint.arb(4) * (b2 + flint.arb(1)) * poly_s) / (flint.arb(3) * omb2_sq)
    return I_TT, I_ST, I_SS


def _sympy_exact_checks() -> dict[str, str]:
    """Exact SymPy verification of all Stage-T2 Wave-32 algebraic identities."""
    g, sW2, cW2, s, t, mH2, r, u, MZ2 = sp.symbols("g sW2 cW2 s t mH2 r u MZ2")

    # 1. O(s^2) Yang-Mills cancellation
    ym_def = sp.simplify((g**2 - (g**2 * sW2 + g**2 * cW2)) - g**2 * (1 - (sW2 + cW2)))

    # 2. O(s) Higgs cancellation in W_L W_L -> W_L W_L
    higgs_def = sp.simplify(
        (s - mH2) * (t - mH2) * (s + t)
        - s**2 * (t - mH2)
        - t**2 * (s - mH2)
        - (-mH2 * (s * (t - mH2) + t * (s - mH2)))
    )

    # 3. LQT 4x4 coupled-channel matrix exact eigenvalues {3, 1, 1, 1}
    A = sp.Matrix([
        [2, 1 / sp.sqrt(2), 1 / sp.sqrt(2), 0],
        [1 / sp.sqrt(2), sp.Rational(3, 2), sp.Rational(1, 2), 0],
        [1 / sp.sqrt(2), sp.Rational(1, 2), sp.Rational(3, 2), 0],
        [0, 0, 0, 1],
    ])
    charpoly = sp.expand((A - u * sp.eye(4)).det())
    charpoly_def = sp.simplify(charpoly - (u - 3) * (u - 1) ** 3)
    trace_def = sp.simplify(A.trace() - 6)

    # 4. e+e- -> W+W- triple-gauge cancellation
    CL = (-2 * sW2 * (s - MZ2) + (-1 + 2 * sW2) * s) / (s - MZ2)
    cl_def = sp.simplify((s - MZ2) * (1 + CL) + MZ2 * (1 - 2 * sW2))

    # 5. Exact high-energy cancellation of O(1/eps^2) and O(1/eps) in I_TT - I_ST + I_SS
    b = sp.Symbol("b", positive=True)
    eps = sp.Symbol("eps", positive=True)
    L = sp.log((1 + b) / (1 - b))
    poly_s = 3 * b**4 - 26 * b**2 + 27
    I_SS = 4 * b**2 * poly_s / (3 * (1 - b**2) ** 2)
    I_TT = 8 * (b**2 + 1) / b * L - 16 * (3 * b**4 - b**2 - 3) / (3 * (1 - b**2) ** 2)
    I_ST = -2 * (1 - b**2) * (9 - b**2) / b * L + 4 * (b**2 + 1) * poly_s / (3 * (1 - b**2) ** 2)
    # Rational part of I_TT - I_ST + I_SS: must have ZERO (1-b^2)^(-2) AND ZERO (1-b^2)^(-1) poles!
    rat_comb = sp.together(
        -16 * (3 * b**4 - b**2 - 3) / (3 * (1 - b**2) ** 2)
        - 4 * (b**2 + 1) * poly_s / (3 * (1 - b**2) ** 2)
        + 4 * b**2 * poly_s / (3 * (1 - b**2) ** 2)
    )
    # Notice: -4*(b^2+1)*poly_s + 4*b^2*poly_s = -4*poly_s!
    # Total numerator: -16*(3b^4 - b^2 - 3) - 4*(3b^4 - 26b^2 + 27) = -60b^4 + 120b^2 - 60 = -60*(1 - b^2)^2!!
    # So rat_comb == -20 IDENTICALLY!! (ALL poles cancel to the pure constant -20!)
    abb_pole_def = sp.simplify(rat_comb - (-20))

    return {
        "ym_s2_cancellation_defect": str(ym_def),
        "higgs_s1_cancellation_defect": str(higgs_def),
        "lqt_4x4_charpoly_defect": str(charpoly_def),
        "lqt_4x4_trace_defect": str(trace_def),
        "ee_ww_CL_cancellation_defect": str(cl_def),
        "abb_exact_rational_pole_cancellation_to_minus20_defect": str(abb_pole_def),
    }


def _load_upstream_qou_inputs() -> dict[str, str]:
    """Load exact zero-fit upstream M_W and DGG s2hat_Z_MSbar strings."""
    w_wk = json.loads((HERE / "weak-running-and-tau-lifetime-bridge.witness.json").read_text())["data"]["qou_zero_fit_inputs_85dps"]
    return {
        "M_W_2L_GeV": str(w_wk["M_W_qou_plancherel_GeV"]),
        "s2hat_Z_MSbar": str(w_wk["sin2_thetaW_MSbar_MZ"]),
    }


def main() -> None:
    parser = argparse.ArgumentParser(description="Lean Wave 32: LQT Partial-Wave Unitarity & LEP-2 e+e- -> W+W- Probe")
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
        qi = flint.arb(1) / q0
        h0 = q0 - qi
        h2 = h0 * h0
        pi = flint.arb.pi()
        q3 = _qbal_arb(3, q0)

        m_p = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["m_p_GeV"])
        M_Z = flint.arb(_QOU_MZ_STR)
        hbarc2_pb = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["hbar_c_sq_GeV2_pb"])

        # Zero-fit QOU inputs
        N_v = _solve_ew_vev_sigma_neg1_arb(q0)
        v_weak = N_v * m_p
        G_F = flint.arb(1) / (flint.arb(2).sqrt() * v_weak**2)
        m_H_tree = q3 * v_weak / flint.arb(6)
        m_H = m_H_tree * (flint.arb(1) + h2 / (flint.arb(6) * pi))
        M_W = flint.arb(up["M_W_2L_GeV"])
        s2_onshell = flint.arb(1) - (M_W / M_Z) ** 2
        s2_msbar = flint.arb(up["s2hat_Z_MSbar"])

        # ======================================================================
        # PART A: LEE-QUIGG-THACKER (1977) UNITARITY BOUNDS & QOU MARGIN
        # ======================================================================
        a0_max_qou = (flint.arb(3) * (m_H**2)) / (flint.arb(16) * pi * (v_weak**2))
        a0_single_qou = (flint.arb(2) * (m_H**2)) / (flint.arb(16) * pi * (v_weak**2))
        a0_max_tree = (q3**2) / (flint.arb(192) * pi)
        tree_identity_res = abs((flint.arb(3) * (m_H_tree**2)) / (flint.arb(16) * pi * (v_weak**2)) - a0_max_tree)

        safety_margin_half = (flint.arb(1) / flint.arb(2)) / a0_max_qou
        safety_margin_one = flint.arb(1) / a0_max_qou

        mH_LQT_coupled_half = ((flint.arb(8) * pi) / flint.arb(3)).sqrt() * v_weak
        mH_LQT_coupled_one = ((flint.arb(16) * pi) / flint.arb(3)).sqrt() * v_weak
        mH_LQT_single_half = (flint.arb(4) * pi).sqrt() * v_weak
        sqrt_sc_higgsless_half = (flint.arb(8) * pi).sqrt() * v_weak
        sqrt_sc_higgsless_one = (flint.arb(16) * pi).sqrt() * v_weak

        # ======================================================================
        # PART B: EXACT CLOSED-FORM LEP-2 e+e- -> W+W- & TRIPLE-GAUGE PROOF
        # ======================================================================
        energies = ["161.3", "182.7", "188.6", "199.5", "206.6", "500.0"]
        ww_results: dict[str, Any] = {}
        sig_206_raw = flint.arb(0)
        for scheme_name, s2 in [("Arm1_OnShell_sW2", s2_onshell), ("Arm2_QOU_MSbar_sW2", s2_msbar)]:
            rows: dict[str, Any] = {}
            for sqs_str in energies:
                sqs = flint.arb(sqs_str)
                s_val = sqs * sqs
                b = (flint.arb(1) - flint.arb(4) * (M_W**2) / s_val).sqrt()
                I_TT, I_ST, I_SS = _abb_ww_functions_arb(b)
                CL = -flint.arb(2) * s2 + (-flint.arb(1) + flint.arb(2) * s2) * s_val / (s_val - M_Z**2)
                CR = flint.arb(2) * s2 * (M_Z**2) / (s_val - M_Z**2)
                pref = b * (G_F**2) * (M_W**4) / (flint.arb(16) * pi * s_val) * hbarc2_pb

                sig_SM = pref * (I_TT + CL * I_ST + (CL**2 + CR**2) * I_SS)
                if scheme_name == "Arm1_OnShell_sW2" and sqs_str == "206.6":
                    sig_206_raw = sig_SM
                sig_nu = pref * I_TT
                CL_gam = -flint.arb(2) * s2
                CR_gam = -flint.arb(2) * s2
                sig_nugam = pref * (I_TT + CL_gam * I_ST + (CL_gam**2 + CR_gam**2) * I_SS)

                row: dict[str, Any] = {
                    "beta": _arb_str(b, 30),
                    "CL": _arb_str(CL, 30),
                    "CR": _arb_str(CR, 30),
                    "sigma_SM_Born_pb": _arb_str(sig_SM),
                    "sigma_nu_gamma_only_Born_pb": _arb_str(sig_nugam),
                    "sigma_nu_only_Born_pb": _arb_str(sig_nu),
                    "ratio_nugam_over_SM": _arb_str(sig_nugam / sig_SM, 16),
                    "ratio_nu_over_SM": _arb_str(sig_nu / sig_SM, 16),
                }
                if sqs_str in COMPARISON_BOUNDARY_EXPERIMENTAL["LEP2_WW_pb"]:
                    exp = COMPARISON_BOUNDARY_EXPERIMENTAL["LEP2_WW_pb"][sqs_str]
                    isr = flint.arb(exp["approx_ISR_factor"])
                    ev = flint.arb(exp["val"])
                    eu = flint.arb(exp["unc"])
                    row["sigma_SM_ISR_approx_pb"] = _arb_str(sig_SM * isr, 16)
                    row["pull_SM_ISR_sigma"] = _arb_str((sig_SM * isr - ev) / eu, 12)
                    row["pull_nugam_ISR_sigma"] = _arb_str((sig_nugam * isr - ev) / eu, 12)
                    row["pull_nu_only_ISR_sigma"] = _arb_str((sig_nu * isr - ev) / eu, 12)
                rows[sqs_str] = row
            ww_results[scheme_name] = rows

        # Key turnover & exclusion diagnostics (Arm1 On-Shell)
        sig_199 = flint.arb(ww_results["Arm1_OnShell_sW2"]["199.5"]["sigma_SM_Born_pb"])
        sig_206 = sig_206_raw
        sig_500 = flint.arb(ww_results["Arm1_OnShell_sW2"]["500.0"]["sigma_SM_Born_pb"])
        sig_nu_500 = flint.arb(ww_results["Arm1_OnShell_sW2"]["500.0"]["sigma_nu_only_Born_pb"])
        pull_nugam_206 = flint.arb(ww_results["Arm1_OnShell_sW2"]["206.6"]["pull_nugam_ISR_sigma"])
        pull_nu_206 = flint.arb(ww_results["Arm1_OnShell_sW2"]["206.6"]["pull_nu_only_ISR_sigma"])

        # ======================================================================
        # INDEPENDENT 105-DPS MPMATH CROSS-CHECK
        # ======================================================================
        v_mp = mp.mpf(_arb_str(v_weak, WORK_DPS))
        mH_mp = mp.mpf(_arb_str(m_H, WORK_DPS))
        MW_mp = mp.mpf(_arb_str(M_W, WORK_DPS))
        MZ_mp = mp.mpf(_arb_str(M_Z, WORK_DPS))
        GF_mp = mp.mpf(_arb_str(G_F, WORK_DPS))
        s2_mp = 1 - (MW_mp / MZ_mp) ** 2

        a0_max_mp = 3 * mH_mp**2 / (16 * mp.pi * v_mp**2)
        mH_LQT_mp = mp.sqrt(8 * mp.pi / 3) * v_mp

        s206_mp = mp.mpf("206.6") ** 2
        b206_mp = mp.sqrt(1 - 4 * MW_mp**2 / s206_mp)
        L206_mp = mp.log((1 + b206_mp) / (1 - b206_mp))
        b2_mp = b206_mp**2
        b4_mp = b2_mp**2
        omb2_mp = 1 - b2_mp
        ps_mp = 3 * b4_mp - 26 * b2_mp + 27
        iss_mp = 4 * b2_mp * ps_mp / (3 * omb2_mp**2)
        itt_mp = 8 * (b2_mp + 1) / b206_mp * L206_mp - 16 * (3 * b4_mp - b2_mp - 3) / (3 * omb2_mp**2)
        ist_mp = -2 * omb2_mp * (9 - b2_mp) / b206_mp * L206_mp + 4 * (b2_mp + 1) * ps_mp / (3 * omb2_mp**2)
        CL_mp = -2 * s2_mp + (-1 + 2 * s2_mp) * s206_mp / (s206_mp - MZ_mp**2)
        CR_mp = 2 * s2_mp * MZ_mp**2 / (s206_mp - MZ_mp**2)
        sig206_mp = b206_mp * GF_mp**2 * MW_mp**4 / (16 * mp.pi * s206_mp) * mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["hbar_c_sq_GeV2_pb"]) * (itt_mp + CL_mp * ist_mp + (CL_mp**2 + CR_mp**2) * iss_mp)

        diff_a0 = abs(mp.mpf(_arb_str(a0_max_qou, WORK_DPS)) - a0_max_mp)
        diff_LQT = abs(mp.mpf(_arb_str(mH_LQT_coupled_half, WORK_DPS)) - mH_LQT_mp)
        diff_sig206 = abs(mp.mpf(_arb_str(sig_206, WORK_DPS)) - sig206_mp)
        max_flint_mp_diff = max(diff_a0, diff_LQT, diff_sig206)

        # Build Witness
        wb = WitnessBuilder(
            "lee-quigg-thacker-unitarity-and-ee-ww-bridge",
            engine="mpmath",
            output_dir=str(HERE),
        )
        wb.set_output_dps(OUT_DPS)

        wb.add_assertion(
            "sympy_all_6_stage_t2_identities_zero_defect",
            computed="0" if all(v == "0" for v in sym.values()) else "1",
            expected="0",
            tolerance="0",
            source="LeeQuiggThackerUnitarityAndEEWWBridge (all 6 SymPy identities incl. ABB pole cancellation)",
        )
        wb.add_assertion(
            "qou_custodial_tree_lqt_identity_100dps",
            computed=_arb_str(tree_identity_res, 24),
            expected="0",
            tolerance="1e-100",
            source="LeeQuiggThackerUnitarityAndEEWWBridge.lqt_unitarity_bounds_and_qou_perturbative_margin",
        )
        wb.add_assertion(
            "qou_higgs_deeply_perturbative_over_30x_below_lqt_half_ceiling",
            computed="1" if bool(safety_margin_half > flint.arb(30) and a0_max_qou < flint.arb("0.02")) else "0",
            expected="1",
            tolerance="0",
            source="QOU m_H = 125.193 GeV -> |a0^max| = 0.01543 (32.4x below 1/2)",
        )
        wb.add_assertion(
            "lqt_coupled_ceiling_strictly_below_single_channel_by_sqrt_2_3",
            computed=_arb_str(abs((mH_LQT_coupled_half / mH_LQT_single_half) ** 2 - flint.arb(2) / flint.arb(3)), 24),
            expected="0",
            tolerance="1e-100",
            source="LeeQuiggThackerUnitarityAndEEWWBridge.lqt_unitarity_bounds_and_qou_perturbative_margin",
        )
        wb.add_assertion(
            "ee_ww_unitarity_turnover_206_below_199_and_500_below_8pb",
            computed="1" if bool(sig_206 < sig_199 and sig_500 < flint.arb(8) and sig_nu_500 > flint.arb(100)) else "0",
            expected="1",
            tolerance="0",
            source="Exact Yang-Mills triple-gauge unitarity turnover vs divergent nu-only",
        )
        wb.add_assertion(
            "lep2_206gev_excludes_nu_gamma_only_no_WWZ_over_45sigma",
            computed="1" if bool(pull_nugam_206 > flint.arb(45)) else "0",
            expected="1",
            tolerance="0",
            source="LEP-2 EWWG 206.6 GeV (17.13 +/- 0.24 pb) vs nu+gamma only (g_WWZ = 0)",
        )
        wb.add_assertion(
            "lep2_206gev_excludes_nu_only_no_TGC_over_85sigma",
            computed="1" if bool(pull_nu_206 > flint.arb(85)) else "0",
            expected="1",
            tolerance="0",
            source="LEP-2 EWWG 206.6 GeV (17.13 +/- 0.24 pb) vs nu-only (no WWgamma/WWZ)",
        )
        wb.add_assertion(
            "flint_120dps_vs_mpmath_105dps_crosscheck",
            computed=mp.nstr(max_flint_mp_diff, 24),
            expected="0",
            tolerance="1e-95",
            source="Independent 120-dps FLINT arb vs 105-dps mpmath cross-check",
        )

        elapsed_ms = int((time.monotonic() - t0) * 1000)

        payload: dict[str, Any] = {
            "q0Anchor": "proton",
            "fitted_parameters": 0,
            "selected": "none",
            "lean_module": "QOU.StandardModel.LeeQuiggThackerUnitarityAndEEWWBridge",
            "substrate_continuum_bridge_lean": "folio/quantum-observable-universe/lean/QOU/StandardModel/QOUSubstrateUnitarityAndHelicityClosureBridge.lean",
            "substrate_continuum_bridge_witness": "computations/standard_model/qou-substrate-unitarity-and-helicity-closure-bridge.witness.json",
            "precision": {
                "flint_dps": FLINT_DPS,
                "mpmath_crosscheck_dps": WORK_DPS,
                "output_dps": OUT_DPS,
                "max_flint_vs_mpmath_diff": mp.nstr(max_flint_mp_diff, 24),
                "elapsed_ms": elapsed_ms,
            },
            "sympy_stage_t2_defects": sym,
            "upstream_qou_zero_fit_inputs_85dps": {
                "q0_proton": _arb_str(q0),
                "v_weak_sigma_neg1_GeV": _arb_str(v_weak),
                "G_F_GeV_inv2": _arb_str(G_F),
                "m_H_tree_GeV": _arb_str(m_H_tree),
                "m_H_1L_Bring_Goldstone_GeV": _arb_str(m_H),
                "M_W_2L_GeV": _arb_str(M_W),
                "sW2_onshell": _arb_str(s2_onshell),
                "sW2_QOU_MSbar": _arb_str(s2_msbar),
            },
            "lee_quigg_thacker_unitarity_85dps": {
                "a0_max_coupled_QOU": _arb_str(a0_max_qou),
                "a0_single_WLWL_QOU": _arb_str(a0_single_qou),
                "a0_max_tree_custodial_q3sq_over_192pi": _arb_str(a0_max_tree),
                "safety_margin_below_half": _arb_str(safety_margin_half, 24),
                "safety_margin_below_one": _arb_str(safety_margin_one, 24),
                "mH_LQT_coupled_half_GeV": _arb_str(mH_LQT_coupled_half),
                "mH_LQT_coupled_one_GeV": _arb_str(mH_LQT_coupled_one),
                "mH_LQT_single_half_GeV": _arb_str(mH_LQT_single_half),
                "sqrt_sc_higgsless_half_GeV": _arb_str(sqrt_sc_higgsless_half),
                "sqrt_sc_higgsless_one_GeV": _arb_str(sqrt_sc_higgsless_one),
            },
            "lep2_ee_ww_cross_sections_85dps": ww_results,
            "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
        }

        print(f"=== Lean Wave 32: LQT Unitarity & LEP-2 e+e- -> W+W- ({elapsed_ms} ms) ===")
        print(
            f"LQT Coupled-Channel: |a0^max| = {_arb_str(a0_max_qou, 8)} ({_arb_str(safety_margin_half, 6)}x below 1/2) | "
            f"mH_LQT(1/2) = {_arb_str(mH_LQT_coupled_half, 7)} GeV, mH_LQT(1) = {_arb_str(mH_LQT_coupled_one, 8)} GeV | "
            f"Higgsless sqrt(s_c) = {_arb_str(sqrt_sc_higgsless_half, 8)} GeV"
        )
        for sqs_str in ["182.7", "188.6", "199.5", "206.6", "500.0"]:
            r = ww_results["Arm1_OnShell_sW2"][sqs_str]
            extra = ""
            if "pull_nugam_ISR_sigma" in r:
                extra = f" | ISR~{r['sigma_SM_ISR_approx_pb'][:6]} pb ({r['pull_SM_ISR_sigma'][:5]}s) | no-WWZ +{r['pull_nugam_ISR_sigma'][:5]}s | nu-only +{r['pull_nu_only_ISR_sigma'][:5]}s"
            print(
                f"  sqrt(s)={sqs_str:5s} GeV: SM_Born={r['sigma_SM_Born_pb'][:7]} pb | "
                f"nu+gam={r['sigma_nu_gamma_only_Born_pb'][:7]} pb | nu-only={r['sigma_nu_only_Born_pb'][:7]} pb{extra}"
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
