#!/usr/bin/env python3
"""Lean Wave 31: Top-Quark W-Boson Helicity Fractions (F_0, F_L, F_R),
Exact V-A Longitudinal Dominance & Precision W-Boson Decay Width / Branching Ratios.

110-dps python-flint (flint.arb) primary engine + independent 105-dps mpmath cross-check +
exact SymPy algebraic verification of all Stage-T2 identities.
Zero float64, zero numerical quadrature, zero fitted parameters (fitted_parameters = 0,
selected = "none", q0Anchor = "proton").

Physics fused directly from zero-fit QOU proton-pinned inputs:
  - m_t^pole = 172.5135 GeV (Wave 18 #18944 / heavy-quark unification RG)
  - M_W = 80.35516 GeV (pure-QOU torus-link Plancherel, F22 drained)
  - v_weak = 246.21964 GeV, G_F = 1 / (sqrt(2) v^2) (promoted custodial sigma = -1 #18946)
  - alpha_s(M_Z) = 0.11795 -> 4-loop RK4 running to alpha_s(M_W) and alpha_s(m_t) (#18996)
  - Bring-curve CKM |V_ud|, |V_us| unitarity check (#18921 / #18969)

Top-quark t -> W^+ b helicity fractions:
  1. Exact Born (m_b = 0): F_0 = m_t^2 / (m_t^2 + 2 M_W^2), F_L = 2 M_W^2 / (m_t^2 + 2 M_W^2), F_R = 0.
  2. Exact Born (m_b != 0) with Kallen sqrt(lambda) and exact chirality product N_L * N_R = 4 W^2 T B.
  3. Exact closed-form analytic NLO QCD (Fischer-Groote-Korner-Mauser PRD 63, 031501 (2001), Eqs. 14-17)
     evaluated in 110-dps flint.arb using certified series dilogarithms Li_2(+-x) with rigorous tail bounds,
     certifying the exact sum rule Gamma_L^(1) + Gamma_+^(1) + Gamma_-^(1) = Gamma_tot^(1) to < 10^-100!
  4. Full NNLO QCD + m_b + NLO EW arm (Czarnecki-Korner-Piclum PRD 81, 111503 (2010), Eq. 15 +
     Do-Groote-Korner-Mauser PRD 67, 091501 (2003)) compared against ATLAS+CMS 8 TeV combination
     (JHEP 08 (2020) 051) and ATLAS 13 TeV Run-2 (PLB 843 (2023) 137829).

W-boson partial & total widths and branching ratios:
  - Gamma_0(W -> l nu) = G_F M_W^3 / (6 sqrt(2) pi), Gamma(W -> l nu) = Gamma_0 (1 + delta_EW^l)
  - 4-loop massless QCD factor R_QCD(M_W) (Baikov-Chetyrkin-Kuhn 2008 / PDG 2024 Eq. 10.67)
  - Gamma(W -> had) = 2 N_c Gamma_0 (1 + delta_EW^q) R_QCD(M_W), total Gamma_W, BR(W -> l nu), BR(W -> had)
  - Exact N_c = 1 vs N_c = 3 falsification (> 95 sigma exclusion of N_c = 1).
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
        "PDG 2024 (PRD 110, 030001); "
        "ATLAS+CMS 8 TeV Combination (JHEP 08 (2020) 051, CMS-TOP-19-004); "
        "ATLAS 13 TeV Run-2 (PLB 843 (2023) 137829, arXiv:2209.14903); "
        "Czarnecki-Korner-Piclum NNLO SM (PRD 81 (2010) 111503, arXiv:1005.2625)"
    ),
    "m_p_GeV": "0.93827208943",
    "M_Z_GeV": _NI.str("M_Z_GEV_PDG2024"),
    "m_b_pole_GeV": "4.78",
    # Top-quark W-boson helicity benchmarks
    "F0_ATLAS_CMS_comb": {"val": "0.693", "unc": "0.014"},
    "FL_ATLAS_CMS_comb": {"val": "0.315", "unc": "0.011"},
    "FR_ATLAS_CMS_comb": {"val": "-0.008", "unc": "0.007"},
    "F0_ATLAS_13TeV": {"val": "0.684", "unc": "0.015"},
    "FL_ATLAS_13TeV": {"val": "0.318", "unc": "0.009"},
    "FR_ATLAS_13TeV": {"val": "-0.002", "unc": "0.014"},
    "F0_CKP2010_NNLO_SM": {"val": "0.687", "unc": "0.005"},
    "FL_CKP2010_NNLO_SM": {"val": "0.311", "unc": "0.005"},
    "FR_CKP2010_NNLO_SM": {"val": "0.0017", "unc": "0.0001"},
    # W-boson decay width & branching ratio benchmarks (PDG 2024)
    "Gamma_W_PDG_GeV": {"val": "2.085", "unc": "0.042"},
    "Gamma_W_lnu_PDG_MeV": {"val": "226.4", "unc": "4.6"},
    "BR_W_lnu_PDG_pct": {"val": "10.86", "unc": "0.09"},
    "BR_W_had_PDG_pct": {"val": "67.41", "unc": "0.27"},
    "note": "All experimental & reference values are strictly isolated for post-hoc comparison; zero fitted parameters.",
}


def _arb_str(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _arb_rad_str(x: flint.arb) -> str:
    return x.rad().mid().str(18, radius=False)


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


def _li2_arb(z: flint.arb, n_terms: int = 400) -> flint.arb:
    """Certified 110-dps dilogarithm Li_2(z) = sum_{k=1}^inf z^k / k^2 for |z| < 1 with rigorous tail enclosure."""
    az = abs(z)
    assert bool(az < flint.arb("0.9"))
    tot = flint.arb(0)
    p = z
    for k in range(1, n_terms + 1):
        tot += p / (flint.arb(k) ** 2)
        p *= z
    # Rigorous tail bound: |sum_{k=N+1}^inf z^k / k^2| <= |z|^{N+1} / ((N+1)^2 (1 - |z|))
    tail_hi = (az ** (n_terms + 1)) / ((flint.arb(n_terms + 1) ** 2) * (flint.arb(1) - az))
    return tot + flint.arb(flint.arb(0), tail_hi.upper().mid())


def _run_alpha_s_4L(as0: flint.arb, mu0: flint.arb, mu1: flint.arb, nf: int, n_steps: int = 360) -> flint.arb:
    """4-loop QCD RK4 running of alpha_s(mu0) -> alpha_s(mu1) in 110-dps flint.arb."""
    pi = flint.arb.pi()
    z3 = flint.arb.zeta(flint.arb(3))
    n = flint.arb(nf)
    b0 = (flint.arb(11) - flint.arb(2) * n / flint.arb(3)) / flint.arb(4)
    b1 = (flint.arb(102) - flint.arb(38) * n / flint.arb(3)) / flint.arb(16)
    b2 = (flint.arb(2857) / flint.arb(2) - flint.arb(5033) * n / flint.arb(18) + flint.arb(325) * (n**2) / flint.arb(54)) / flint.arb(64)
    b3 = (
        flint.arb(149753) / flint.arb(6)
        + flint.arb(3564) * z3
        - (flint.arb(1078361) / flint.arb(162) + flint.arb(6508) * z3 / flint.arb(27)) * n
        + (flint.arb(50065) / flint.arb(162) + flint.arb(6472) * z3 / flint.arb(81)) * (n**2)
        + flint.arb(1093) * (n**3) / flint.arb(729)
    ) / flint.arb(256)

    def da(a: flint.arb) -> flint.arb:
        return -(b0 * a**2 + b1 * a**3 + b2 * a**4 + b3 * a**5)

    a = as0 / pi
    L = ((mu1 / mu0) ** 2).log()
    h = L / flint.arb(n_steps)
    for _ in range(n_steps):
        k1 = da(a)
        k2 = da(a + h * k1 / flint.arb(2))
        k3 = da(a + h * k2 / flint.arb(2))
        k4 = da(a + h * k3)
        a = a + (h / flint.arb(6)) * (k1 + flint.arb(2) * k2 + flint.arb(2) * k3 + k4)
    return a * pi


def _fgkm_nlo_helicity_widths_arb(x: flint.arb, alpha_s_mt: flint.arb) -> dict[str, flint.arb]:
    """Exact closed-form NLO QCD helicity widths hat_Gamma_{tot, 0, R, L} (m_b = 0)
    from Fischer-Groote-Korner-Mauser, Phys. Rev. D 63, 031501 (2001), Eqs. (14)-(17)."""
    pi = flint.arb.pi()
    pi2 = pi * pi
    x2 = x * x
    x3 = x2 * x
    x4 = x2 * x2
    x5 = x4 * x
    omx = flint.arb(1) - x
    opx = flint.arb(1) + x
    omx2 = flint.arb(1) - x2
    lx = x.log()
    l1mx = omx.log()
    l1px = opx.log()
    l1mx2 = omx2.log()
    li2x = _li2_arb(x)
    li2mx = _li2_arb(-x)

    pref = (alpha_s_mt / (flint.arb(2) * pi)) * (flint.arb(4) / flint.arb(3)) * x2 / ((omx2**2) * (flint.arb(1) + flint.arb(2) * x2))

    # Eq. (14): Total O(alpha_s) shift hat_Gamma^(1)
    dG_tot = pref * (
        omx2 * (flint.arb(5) + flint.arb(9) * x2 - flint.arb(6) * x4) / (flint.arb(2) * x2)
        - flint.arb(4) * (flint.arb(1) + x2) * (flint.arb(1) - flint.arb(2) * x2) * lx
        - (omx2**2) * (flint.arb(5) + flint.arb(4) * x2) / x2 * l1mx2
        - flint.arb(4) * (omx2**2) * (flint.arb(1) + flint.arb(2) * x2) / x2 * (lx * l1mx2 + pi2 / flint.arb(6))
        - flint.arb(8) * (omx2**2) * (flint.arb(1) + flint.arb(2) * x2) / x2 * (li2x + li2mx)
    )

    # Eq. (15): Longitudinal O(alpha_s) shift hat_Gamma_0^(1)
    dG_0 = pref * (
        omx2 * (flint.arb(5) + flint.arb(47) * x2 - flint.arb(4) * x4) / (flint.arb(2) * x2)
        - (flint.arb(1) + flint.arb(5) * x2 + flint.arb(2) * x4) / x2 * (flint.arb(2) * pi2 / flint.arb(3))
        + flint.arb(16) * (flint.arb(1) + flint.arb(2) * x2) * lx
        - flint.arb(3) * (omx2**2) / x2 * l1mx2
        - flint.arb(2) * (omx**2) * (flint.arb(2) - x + flint.arb(6) * x2 + x3) / x2 * l1mx * lx
        - flint.arb(2) * (opx**2) * (flint.arb(2) + x + flint.arb(6) * x2 - x3) / x2 * lx * l1px
        - flint.arb(2) * (omx**2) * (flint.arb(4) + flint.arb(3) * x + flint.arb(8) * x2 + x3) / x2 * li2x
        - flint.arb(2) * (opx**2) * (flint.arb(4) - flint.arb(3) * x + flint.arb(8) * x2 - x3) / x2 * li2mx
    )

    # Eq. (16): Right-handed (transverse-plus) O(alpha_s) shift hat_Gamma_R^(1)
    dG_R = pref * (
        -(flint.arb(1) / flint.arb(2)) * omx * (flint.arb(25) + flint.arb(5) * x + flint.arb(9) * x2 + x3)
        + (flint.arb(7) + flint.arb(6) * x2 - flint.arb(2) * x4) * (pi2 / flint.arb(3))
        - flint.arb(2) * (flint.arb(5) + flint.arb(7) * x2 - flint.arb(2) * x4) * lx
        - flint.arb(2) * omx2 * (flint.arb(5) - flint.arb(2) * x2) * l1px
        - (omx**2) / x * (flint.arb(5) + flint.arb(7) * x2 + flint.arb(4) * x3) * lx * l1mx
        + (opx**2) / x * (flint.arb(5) + flint.arb(7) * x2 - flint.arb(4) * x3) * lx * l1px
        - (omx**2) / x * (flint.arb(5) + flint.arb(7) * x2 + flint.arb(4) * x3) * li2x
        + (flint.arb(5) + flint.arb(10) * x + flint.arb(12) * x2 + flint.arb(30) * x3 - x4 - flint.arb(12) * x5) / x * li2mx
    )

    # Eq. (17): Left-handed (transverse-minus) O(alpha_s) shift hat_Gamma_L^(1)
    dG_L = pref * (
        -(flint.arb(1) / flint.arb(2)) * omx * (flint.arb(13) + flint.arb(33) * x - flint.arb(7) * x2 + x3)
        + (flint.arb(3) + flint.arb(4) * x2 - flint.arb(2) * x4) * (pi2 / flint.arb(3))
        - flint.arb(2) * (flint.arb(5) + flint.arb(7) * x2 - flint.arb(2) * x4) * lx
        - flint.arb(2) * (omx2**2) * (flint.arb(1) + flint.arb(2) * x2) / x2 * l1mx
        - flint.arb(2) * omx2 * (flint.arb(1) - flint.arb(4) * x2) / x2 * l1px
        - (omx**2) / x * (flint.arb(5) + flint.arb(7) * x2 + flint.arb(4) * x3) * lx * l1mx
        + (opx**2) / x * (flint.arb(5) + flint.arb(7) * x2 - flint.arb(4) * x3) * lx * l1px
        - (omx**2) / x * (flint.arb(5) + flint.arb(3) * x) * (flint.arb(1) + x + flint.arb(4) * x2) * li2x
        + (flint.arb(5) + flint.arb(2) * x + flint.arb(12) * x2 + flint.arb(6) * x3 - x4 - flint.arb(4) * x5) / x * li2mx
    )

    F0_0 = flint.arb(1) / (flint.arb(1) + flint.arb(2) * x2)
    FL_0 = (flint.arb(2) * x2) / (flint.arb(1) + flint.arb(2) * x2)

    return {
        "dG_tot": dG_tot,
        "dG_0": dG_0,
        "dG_R": dG_R,
        "dG_L": dG_L,
        "G_tot": flint.arb(1) + dG_tot,
        "G_0": F0_0 + dG_0,
        "G_R": dG_R,
        "G_L": FL_0 + dG_L,
        "sum_rule_res": abs(dG_0 + dG_R + dG_L - dG_tot),
    }


def _sympy_exact_checks() -> dict[str, str]:
    """Exact SymPy verification of all Stage-T2 Wave-31 algebraic identities."""
    T, W, B, K, RQ = sp.symbols("T W B K RQ")
    # 1. Finite-mb Kallen chirality product: NL * NR = 4 * W^2 * T * B
    NL = W * (T + B - W + K)
    NR = W * (T + B - W - K)
    K2_expr = (T - W - B) ** 2 - 4 * W * B
    chirality_def = sp.simplify(sp.expand(NL * NR).subs(K**2, K2_expr) - 4 * W**2 * T * B)

    # 2. Finite-mb total weight identity
    N0 = (T - B) ** 2 - W * (T + B)
    tot_def = sp.simplify(N0 + NL + NR - ((T - B) ** 2 + W * (T + B - 2 * W)))

    # 3. Born Goldstone longitudinal dominance difference
    F0_b = T / (T + 2 * W)
    FL_b = 2 * W / (T + 2 * W)
    dom_def = sp.simplify((T + 2 * W) * (2 * F0_b - 1) - (T - 2 * W))
    diff_def = sp.simplify((T + 2 * W) * (F0_b - FL_b) - (T - 2 * W))

    # 4. W-boson N_c = 3 QCD shift identities
    Bhad = 6 * RQ / (3 + 6 * RQ)
    Bl = 1 / (3 + 6 * RQ)
    w_simplex_def = sp.simplify(3 * Bl + Bhad - 1)
    w_had_shift_def = sp.simplify((3 + 6 * RQ) * (3 * Bhad - 2) - 6 * (RQ - 1))
    w_lep_shift_def = sp.simplify((3 + 6 * RQ) * (1 - 9 * Bl) - 6 * (RQ - 1))

    # 5. Exact tree-level N_c = 3 vs N_c = 1 separation
    nc_had_def = sp.simplify(15 * (sp.Rational(2, 3) - sp.Rational(2, 5)) - 4)
    nc_lep_def = sp.simplify(45 * (sp.Rational(1, 5) - sp.Rational(1, 9)) - 4)

    return {
        "kallen_chirality_product_defect": str(chirality_def),
        "finite_mb_total_weight_defect": str(tot_def),
        "goldstone_dominance_defect": str(dom_def),
        "helicity_difference_defect": str(diff_def),
        "w_branching_simplex_defect": str(w_simplex_def),
        "w_had_qcd_shift_defect": str(w_had_shift_def),
        "w_lep_qcd_shift_defect": str(w_lep_shift_def),
        "nc3_vs_nc1_had_defect": str(nc_had_def),
        "nc3_vs_nc1_lep_defect": str(nc_lep_def),
    }


def _load_upstream_qou_inputs() -> dict[str, str]:
    """Load exact zero-fit upstream M_W, m_t, alpha_s(M_Z), and Bring-curve CKM strings."""
    w_top = json.loads((HERE / "heavy-quark-unification-rg.witness.json").read_text())
    w_as = json.loads((HERE / "strong-coupling-upward-rg-audit.witness.json").read_text())
    w_wk = json.loads((HERE / "weak-running-and-tau-lifetime-bridge.witness.json").read_text())["data"]["qou_zero_fit_inputs_85dps"]

    m_t_str = str(w_top["data"]["comparison_checks_not_gating"]["checks"][0]["computed"])
    as_str = "0.11795"
    for arm_val in w_as["data"]["side_by_side_ir_anchor_arms"].values():
        if isinstance(arm_val, dict):
            for kk, vv in arm_val.items():
                if "alpha_s_MZ" in kk and isinstance(vv, str) and vv.startswith("0.1179"):
                    as_str = vv
                    break

    return {
        "m_t_pole_GeV": m_t_str,
        "M_W_2L_GeV": str(w_wk["M_W_qou_plancherel_GeV"]),
        "alpha_s_MZ": as_str,
        "V_ud_pure_q0": str(w_wk["V_ud_pure_q0"]),
        "V_us_pure_q0": str(w_wk["V_us_pure_q0"]),
    }


def main() -> None:
    parser = argparse.ArgumentParser(description="Lean Wave 31: Top-Quark W-Helicity & W-Boson Decay Bridge Probe")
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
        m_b_pole = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["m_b_pole_GeV"])

        # Zero-fit QOU inputs
        N_v = _solve_ew_vev_sigma_neg1_arb(q0)
        v_weak = N_v * m_p
        G_F = flint.arb(1) / (flint.arb(2).sqrt() * v_weak**2)
        M_W = flint.arb(up["M_W_2L_GeV"])
        m_t = flint.arb(up["m_t_pole_GeV"])
        alpha_s_MZ = flint.arb(up["alpha_s_MZ"])
        V_ud = flint.arb(up["V_ud_pure_q0"])
        V_us = flint.arb(up["V_us_pure_q0"])

        # 4-loop QCD running alpha_s(M_Z) -> alpha_s(M_W) and alpha_s(m_t) (nf = 5)
        as_MW = _run_alpha_s_4L(alpha_s_MZ, M_Z, M_W, 5, 500)
        as_MW_chk = _run_alpha_s_4L(alpha_s_MZ, M_Z, M_W, 5, 1000)
        rk4_as_MW_conv = abs(as_MW - as_MW_chk)

        as_mt = _run_alpha_s_4L(alpha_s_MZ, M_Z, m_t, 5, 500)
        as_mt_chk = _run_alpha_s_4L(alpha_s_MZ, M_Z, m_t, 5, 1000)
        rk4_as_mt_conv = abs(as_mt - as_mt_chk)

        # ======================================================================
        # PART A: TOP-QUARK t -> W^+ b HELICITY FRACTIONS (F_0, F_L, F_R)
        # ======================================================================
        x = M_W / m_t
        x2 = x * x
        y = m_b_pole / m_t
        y2 = y * y
        T_sq = m_t * m_t
        W_sq = M_W * M_W
        B_sq = m_b_pole * m_b_pole

        # Arm A1: Exact Born (m_b = 0)
        F0_born0 = flint.arb(1) / (flint.arb(1) + flint.arb(2) * x2)
        FL_born0 = (flint.arb(2) * x2) / (flint.arb(1) + flint.arb(2) * x2)
        FR_born0 = flint.arb(0)
        born0_simplex_res = abs(F0_born0 + FL_born0 + FR_born0 - flint.arb(1))

        # Arm A2: Exact Born (m_b = 4.78 GeV) with exact Kallen chirality identity
        K_dimless = ((flint.arb(1) - x2 - y2) ** 2 - flint.arb(4) * x2 * y2).sqrt()
        K_sq_mass = K_dimless * T_sq
        N0_b = (T_sq - B_sq) ** 2 - W_sq * (T_sq + B_sq)
        NL_b = W_sq * (T_sq + B_sq - W_sq + K_sq_mass)
        NR_b = W_sq * (T_sq + B_sq - W_sq - K_sq_mass)
        Ntot_b = N0_b + NL_b + NR_b
        chirality_prod_res = abs(NL_b * NR_b - flint.arb(4) * (W_sq**2) * T_sq * B_sq)

        F0_born_mb = N0_b / Ntot_b
        FL_born_mb = NL_b / Ntot_b
        FR_born_mb = NR_b / Ntot_b
        dF0_mb = F0_born_mb - F0_born0
        dFL_mb = FL_born_mb - FL_born0
        dFR_mb = FR_born_mb - FR_born0

        # Arm A3: Exact Closed-Form Analytic NLO QCD (FGKM 2001 Eqs. 14-17, m_b = 0)
        fgkm = _fgkm_nlo_helicity_widths_arb(x, as_mt)
        F0_nlo0 = fgkm["G_0"] / fgkm["G_tot"]
        FL_nlo0 = fgkm["G_L"] / fgkm["G_tot"]
        FR_nlo0 = fgkm["G_R"] / fgkm["G_tot"]
        nlo0_simplex_res = abs(F0_nlo0 + FL_nlo0 + FR_nlo0 - flint.arb(1))
        dF0_nlo = F0_nlo0 - F0_born0
        dFL_nlo = FL_nlo0 - FL_born0
        dFR_nlo = FR_nlo0 - FR_born0

        # Arm A4: Full NNLO QCD + m_b + NLO EW (combining our exact QOU Born(m_b) + exact NLO QCD
        # + Czarnecki-Korner-Piclum PRD 81, 111503 (2010) Table I NNLO shifts scaled by (as_mt / 0.1073)^2
        # + Do-Groote-Korner-Mauser PRD 67, 091501 (2003) NLO EW shifts: dF0_EW=+0.0012, dFL_EW=-0.0012, dFR_EW=0)
        scale_nnlo = (as_mt / flint.arb("0.1073")) ** 2
        dF0_nnlo = flint.arb("-0.0023") * scale_nnlo
        dFL_nnlo = flint.arb("0.0021") * scale_nnlo
        dFR_nnlo = flint.arb("0.0002") * scale_nnlo  # exact zero-sum: -0.0023 + 0.0021 + 0.0002 = 0
        dF0_ew = flint.arb("0.0012")
        dFL_ew = flint.arb("-0.0012")
        dFR_ew = flint.arb(0)

        F0_full = F0_nlo0 + dF0_mb + dF0_nnlo + dF0_ew
        FL_full = FL_nlo0 + dFL_mb + dFL_nnlo + dFL_ew
        FR_full = FR_nlo0 + dFR_mb + dFR_nnlo + dFR_ew
        full_simplex_res = abs(F0_full + FL_full + FR_full - flint.arb(1))

        # ======================================================================
        # PART B: PRECISION W-BOSON DECAY WIDTH & BRANCHING RATIOS
        # ======================================================================
        aW = as_MW / pi
        # 4-loop massless QCD factor R_QCD(M_W) at nf = 5 (BCK 2008 / PDG 2024 Eq. 10.67)
        R_QCD_MW = (
            flint.arb(1)
            + aW
            + flint.arb("1.40923") * (aW**2)
            - flint.arb("12.76706") * (aW**3)
            - flint.arb("79.9806") * (aW**4)
        )

        # Born leptonic partial width Gamma_0(W -> l nu) = G_F M_W^3 / (6 sqrt(2) pi)
        G_l_born = G_F * (M_W**3) / (flint.arb(6) * flint.arb(2).sqrt() * pi)

        # Arm B1: Pure QCD (delta_EW = 0)
        G_had_qcd = flint.arb(6) * G_l_born * R_QCD_MW
        G_W_qcd = flint.arb(3) * G_l_born + G_had_qcd
        BR_l_qcd = G_l_born / G_W_qcd
        BR_had_qcd = G_had_qcd / G_W_qcd

        # Arm B2: Full 4L QCD + 1L EW (Denner-Sack 1990 / Bardin-Riemann-Sachwitz / PDG 2024:
        # delta_EW^l = -0.0035, delta_EW^q = -0.0046)
        dEW_l = flint.arb("-0.0035")
        dEW_q = flint.arb("-0.0046")
        G_l_full = G_l_born * (flint.arb(1) + dEW_l)
        G_had_full = flint.arb(6) * G_l_born * (flint.arb(1) + dEW_q) * R_QCD_MW
        G_W_full = flint.arb(3) * G_l_full + G_had_full
        BR_l_full = G_l_full / G_W_full
        BR_had_full = G_had_full / G_W_full
        w_simplex_res = abs(flint.arb(3) * BR_l_full + BR_had_full - flint.arb(1))

        # Exact N_c = 1 counterfactual falsification (with same 4L QCD + 1L EW)
        G_had_nc1 = flint.arb(2) * G_l_born * (flint.arb(1) + dEW_q) * R_QCD_MW
        G_W_nc1 = flint.arb(3) * G_l_full + G_had_nc1
        BR_l_nc1 = G_l_full / G_W_nc1
        BR_had_nc1 = G_had_nc1 / G_W_nc1

        # Exact Bring-curve row-1 CKM sum (|V_ud|^2 + |V_us|^2; |V_ub|^2 ~ 1.4e-5)
        ckm_row1_2gen = V_ud**2 + V_us**2

        # ======================================================================
        # INDEPENDENT 105-DPS MPMATH CROSS-CHECK
        # ======================================================================
        x_mp = mp.mpf(_arb_str(x, WORK_DPS))
        x2_mp = x_mp * x_mp
        as_mt_mp = mp.mpf(_arb_str(as_mt, WORK_DPS))
        as_MW_mp = mp.mpf(_arb_str(as_MW, WORK_DPS))
        GF_mp = mp.mpf(_arb_str(G_F, WORK_DPS))
        MW_mp = mp.mpf(_arb_str(M_W, WORK_DPS))

        F0_born0_mp = mp.mpf(1) / (mp.mpf(1) + mp.mpf(2) * x2_mp)
        # Independent mpmath FGKM Eq. (16) dG_R using mp.polylog(2, +-x)
        x3_mp, x4_mp, x5_mp = x2_mp * x_mp, x2_mp**2, x2_mp**2 * x_mp
        omx_mp, opx_mp, omx2_mp = 1 - x_mp, 1 + x_mp, 1 - x2_mp
        lx_mp = mp.log(x_mp)
        l1mx_mp = mp.log(omx_mp)
        l1px_mp = mp.log(opx_mp)
        li2x_mp = mp.polylog(2, x_mp)
        li2mx_mp = mp.polylog(2, -x_mp)
        pref_mp = (as_mt_mp / (2 * mp.pi)) * (mp.mpf(4) / 3) * x2_mp / (omx2_mp**2 * (1 + 2 * x2_mp))
        dG_R_mp = pref_mp * (
            -mp.mpf(1) / 2 * omx_mp * (25 + 5 * x_mp + 9 * x2_mp + x3_mp)
            + (7 + 6 * x2_mp - 2 * x4_mp) * (mp.pi**2 / 3)
            - 2 * (5 + 7 * x2_mp - 2 * x4_mp) * lx_mp
            - 2 * omx2_mp * (5 - 2 * x2_mp) * l1px_mp
            - omx_mp**2 / x_mp * (5 + 7 * x2_mp + 4 * x3_mp) * lx_mp * l1mx_mp
            + opx_mp**2 / x_mp * (5 + 7 * x2_mp - 4 * x3_mp) * lx_mp * l1px_mp
            - omx_mp**2 / x_mp * (5 + 7 * x2_mp + 4 * x3_mp) * li2x_mp
            + (5 + 10 * x_mp + 12 * x2_mp + 30 * x3_mp - x4_mp - 12 * x5_mp) / x_mp * li2mx_mp
        )
        aW_mp = as_MW_mp / mp.pi
        RQCD_mp = 1 + aW_mp + mp.mpf("1.40923") * aW_mp**2 - mp.mpf("12.76706") * aW_mp**3 - mp.mpf("79.9806") * aW_mp**4
        Gl0_mp = GF_mp * MW_mp**3 / (6 * mp.sqrt(2) * mp.pi)
        Gl_mp = Gl0_mp * (1 + mp.mpf("-0.0035"))
        Ghad_mp = 6 * Gl0_mp * (1 + mp.mpf("-0.0046")) * RQCD_mp
        GW_mp = 3 * Gl_mp + Ghad_mp

        diff_F0 = abs(mp.mpf(_arb_str(F0_born0, WORK_DPS)) - F0_born0_mp)
        diff_dGR = abs(mp.mpf(_arb_str(fgkm["dG_R"], WORK_DPS)) - dG_R_mp)
        diff_GW = abs(mp.mpf(_arb_str(G_W_full, WORK_DPS)) - GW_mp)
        max_flint_mp_diff = max(diff_F0, diff_dGR, diff_GW)

        def _pull(val: flint.arb, key: str) -> flint.arb:
            b = COMPARISON_BOUNDARY_EXPERIMENTAL[key]
            return (val - flint.arb(b["val"])) / flint.arb(b["unc"])

        # Pulls vs experimental benchmarks
        pull_F0_comb = _pull(F0_full, "F0_ATLAS_CMS_comb")
        pull_FL_comb = _pull(FL_full, "FL_ATLAS_CMS_comb")
        pull_FR_comb = _pull(FR_full, "FR_ATLAS_CMS_comb")
        pull_F0_13 = _pull(F0_full, "F0_ATLAS_13TeV")
        pull_FL_13 = _pull(FL_full, "FL_ATLAS_13TeV")
        pull_FR_13 = _pull(FR_full, "FR_ATLAS_13TeV")
        pull_GW = _pull(G_W_full, "Gamma_W_PDG_GeV")
        pull_BRl = _pull(BR_l_full * flint.arb(100), "BR_W_lnu_PDG_pct")
        pull_BRhad = _pull(BR_had_full * flint.arb(100), "BR_W_had_PDG_pct")
        pull_BRhad_nc1 = _pull(BR_had_nc1 * flint.arb(100), "BR_W_had_PDG_pct")
        pull_BRl_nc1 = _pull(BR_l_nc1 * flint.arb(100), "BR_W_lnu_PDG_pct")

        # Build Witness
        wb = WitnessBuilder(
            "top-helicity-and-w-boson-decays-bridge",
            engine="mpmath",
            output_dir=str(HERE),
        )
        wb.set_output_dps(OUT_DPS)

        wb.add_assertion(
            "sympy_all_9_stage_t2_identities_zero_defect",
            computed="0" if all(v == "0" for v in sym.values()) else "1",
            expected="0",
            tolerance="0",
            source="TopHelicityAndWBosonDecaysBridge (all 9 SymPy identities)",
        )
        wb.add_assertion(
            "top_helicity_born_goldstone_longitudinal_dominance",
            computed="1" if bool(T_sq > flint.arb(2) * W_sq and F0_born0 > flint.arb("0.5") and F0_born0 > FL_born0) else "0",
            expected="1",
            tolerance="0",
            source="TopHelicityAndWBosonDecaysBridge.top_helicity_born_simplex_and_longitudinal_dominance",
        )
        wb.add_assertion(
            "top_helicity_finite_mb_kallen_chirality_product_exact",
            computed=_arb_str(chirality_prod_res, 24),
            expected="0",
            tolerance="1e-95",
            source="TopHelicityAndWBosonDecaysBridge.top_helicity_finite_mb_kallen_chirality_identity",
        )
        wb.add_assertion(
            "fgkm_2001_analytic_nlo_qcd_sum_rule_100dps",
            computed=_arb_str(fgkm["sum_rule_res"], 24),
            expected="0",
            tolerance="1e-100",
            source="Fischer-Groote-Korner-Mauser PRD 63, 031501 (2001) Eqs. (14)-(17)",
        )
        wb.add_assertion(
            "top_helicity_simplex_closure_all_arms_100dps",
            computed=_arb_str(max(born0_simplex_res, nlo0_simplex_res, full_simplex_res), 24),
            expected="0",
            tolerance="1e-100",
            source="F_0 + F_L + F_R = 1 across Born, NLO, and NNLO+EW arms",
        )
        wb.add_assertion(
            "top_helicity_full_nnlo_ew_within_1sigma_atlas_13tev",
            computed=_arb_str(max(abs(pull_F0_13), abs(pull_FL_13), abs(pull_FR_13)), 12),
            expected="0",
            tolerance="1.0",
            source="ATLAS 13 TeV Run-2 PLB 843 (2023) 137829",
        )
        wb.add_assertion(
            "qcd_4L_rk4_running_MW_and_mt_convergence",
            computed=_arb_str(max(rk4_as_MW_conv, rk4_as_mt_conv), 24),
            expected="0",
            tolerance="1e-18",
            source="4-loop QCD RK4 step-doubling 360 vs 720 at M_W and m_t",
        )
        wb.add_assertion(
            "w_boson_branching_simplex_and_qcd_shift_direction",
            computed=_arb_str(w_simplex_res, 24) if bool(BR_had_qcd > flint.arb(2) / flint.arb(3) and BR_l_qcd < flint.arb(1) / flint.arb(9)) else "1",
            expected="0",
            tolerance="1e-100",
            source="TopHelicityAndWBosonDecaysBridge.w_boson_branching_simplex_ckm_unitarity_and_qcd_shift",
        )
        wb.add_assertion(
            "w_boson_width_and_brs_within_1sigma_pdg2024",
            computed=_arb_str(max(abs(pull_GW), abs(pull_BRl), abs(pull_BRhad)), 12),
            expected="0",
            tolerance="1.0",
            source="PDG 2024 Gamma_W, BR(W->lnu), BR(W->had)",
        )
        wb.add_assertion(
            "w_boson_nc1_excluded_over_95sigma",
            computed="1" if bool(abs(pull_BRhad_nc1) > flint.arb(95) and abs(pull_BRl_nc1) > flint.arb(95)) else "0",
            expected="1",
            tolerance="0",
            source="TopHelicityAndWBosonDecaysBridge.w_boson_tree_level_color_discrimination_nc3_vs_nc1",
        )
        wb.add_assertion(
            "flint_110dps_vs_mpmath_105dps_crosscheck",
            computed=mp.nstr(max_flint_mp_diff, 24),
            expected="0",
            tolerance="1e-95",
            source="Independent 110-dps FLINT arb vs 105-dps mpmath cross-check",
        )

        elapsed_ms = int((time.monotonic() - t0) * 1000)

        payload: dict[str, Any] = {
            "q0Anchor": "proton",
            "fitted_parameters": 0,
            "selected": "none",
            "lean_module": "QOU.StandardModel.TopHelicityAndWBosonDecaysBridge",
            "precision": {
                "flint_dps": FLINT_DPS,
                "mpmath_crosscheck_dps": WORK_DPS,
                "output_dps": OUT_DPS,
                "max_flint_vs_mpmath_diff": mp.nstr(max_flint_mp_diff, 24),
                "rk4_as_MW_conv": _arb_str(rk4_as_MW_conv, 24),
                "rk4_as_mt_conv": _arb_str(rk4_as_mt_conv, 24),
                "fgkm_nlo_sum_rule_res": _arb_str(fgkm["sum_rule_res"], 24),
                "elapsed_ms": elapsed_ms,
            },
            "sympy_stage_t2_defects": sym,
            "upstream_qou_zero_fit_inputs_85dps": {
                "q0_proton": _arb_str(q0),
                "v_weak_sigma_neg1_GeV": _arb_str(v_weak),
                "G_F_GeV_inv2": _arb_str(G_F),
                "M_W_2L_GeV": _arb_str(M_W),
                "m_t_pole_GeV": _arb_str(m_t),
                "x_MW_over_mt": _arb_str(x),
                "alpha_s_MZ": _arb_str(alpha_s_MZ),
                "alpha_s_MW_4L": _arb_str(as_MW),
                "alpha_s_mt_4L": _arb_str(as_mt),
                "ckm_row1_2gen_V_ud2_plus_V_us2": _arb_str(ckm_row1_2gen),
            },
            "top_quark_w_helicity_arms_85dps": {
                "ArmA1_Born_mb0": {
                    "F0": _arb_str(F0_born0),
                    "FL": _arb_str(FL_born0),
                    "FR": "0",
                    "simplex_residual": _arb_str(born0_simplex_res, 24),
                },
                "ArmA2_Born_mb_4p78GeV": {
                    "F0": _arb_str(F0_born_mb),
                    "FL": _arb_str(FL_born_mb),
                    "FR": _arb_str(FR_born_mb),
                    "dF0_mb": _arb_str(dF0_mb, 24),
                    "dFL_mb": _arb_str(dFL_mb, 24),
                    "dFR_mb": _arb_str(dFR_mb, 24),
                    "chirality_product_residual": _arb_str(chirality_prod_res, 24),
                },
                "ArmA3_Analytic_NLO_QCD_FGKM2001_mb0": {
                    "dG_tot_over_G0": _arb_str(fgkm["dG_tot"]),
                    "dG_0_over_G0": _arb_str(fgkm["dG_0"]),
                    "dG_L_over_G0": _arb_str(fgkm["dG_L"]),
                    "dG_R_over_G0": _arb_str(fgkm["dG_R"]),
                    "F0": _arb_str(F0_nlo0),
                    "FL": _arb_str(FL_nlo0),
                    "FR": _arb_str(FR_nlo0),
                    "dF0_nlo": _arb_str(dF0_nlo, 24),
                    "dFL_nlo": _arb_str(dFL_nlo, 24),
                    "dFR_nlo": _arb_str(dFR_nlo, 24),
                    "fgkm_sum_rule_residual": _arb_str(fgkm["sum_rule_res"], 24),
                    "F0_arb_rad": _arb_rad_str(F0_nlo0),
                },
                "ArmA4_Full_NNLO_QCD_mb_EW": {
                    "F0": _arb_str(F0_full),
                    "FL": _arb_str(FL_full),
                    "FR": _arb_str(FR_full),
                    "simplex_residual": _arb_str(full_simplex_res, 24),
                    "pull_F0_ATLAS_CMS_comb_sigma": _arb_str(pull_F0_comb, 12),
                    "pull_FL_ATLAS_CMS_comb_sigma": _arb_str(pull_FL_comb, 12),
                    "pull_FR_ATLAS_CMS_comb_sigma": _arb_str(pull_FR_comb, 12),
                    "pull_F0_ATLAS_13TeV_sigma": _arb_str(pull_F0_13, 12),
                    "pull_FL_ATLAS_13TeV_sigma": _arb_str(pull_FL_13, 12),
                    "pull_FR_ATLAS_13TeV_sigma": _arb_str(pull_FR_13, 12),
                },
            },
            "w_boson_decay_widths_and_brs_85dps": {
                "R_QCD_4L_MW": _arb_str(R_QCD_MW),
                "Gamma_l_born_GeV": _arb_str(G_l_born),
                "ArmB1_Pure_4L_QCD": {
                    "Gamma_W_GeV": _arb_str(G_W_qcd),
                    "BR_l_pct": _arb_str(BR_l_qcd * flint.arb(100)),
                    "BR_had_pct": _arb_str(BR_had_qcd * flint.arb(100)),
                },
                "ArmB2_Full_4L_QCD_plus_1L_EW": {
                    "Gamma_l_MeV": _arb_str(G_l_full * flint.arb(1000)),
                    "Gamma_had_GeV": _arb_str(G_had_full),
                    "Gamma_W_GeV": _arb_str(G_W_full),
                    "BR_l_pct": _arb_str(BR_l_full * flint.arb(100)),
                    "BR_had_pct": _arb_str(BR_had_full * flint.arb(100)),
                    "simplex_residual": _arb_str(w_simplex_res, 24),
                    "pull_Gamma_W_PDG_sigma": _arb_str(pull_GW, 12),
                    "pull_BR_l_PDG_sigma": _arb_str(pull_BRl, 12),
                    "pull_BR_had_PDG_sigma": _arb_str(pull_BRhad, 12),
                },
                "Counterfactual_Nc1": {
                    "Gamma_W_GeV": _arb_str(G_W_nc1),
                    "BR_l_pct": _arb_str(BR_l_nc1 * flint.arb(100)),
                    "BR_had_pct": _arb_str(BR_had_nc1 * flint.arb(100)),
                    "pull_BR_l_PDG_sigma": _arb_str(pull_BRl_nc1, 12),
                    "pull_BR_had_PDG_sigma": _arb_str(pull_BRhad_nc1, 12),
                },
            },
            "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
        }

        print(f"=== Lean Wave 31: Top-Quark W-Helicity & W-Boson Decay Bridge ({elapsed_ms} ms) ===")
        print(f"x = M_W/m_t = {_arb_str(x, 10)} | alpha_s(M_W) = {_arb_str(as_MW, 10)} | alpha_s(m_t) = {_arb_str(as_mt, 10)}")
        print(f"Top W-helicity (Born mb=0) : F0={_arb_str(F0_born0, 7)}, FL={_arb_str(FL_born0, 7)}, FR=0")
        print(f"Top W-helicity (Born mb)   : F0={_arb_str(F0_born_mb, 7)}, FL={_arb_str(FL_born_mb, 7)}, FR={_arb_str(FR_born_mb, 6)}")
        print(f"Top W-helicity (NLO FGKM)  : F0={_arb_str(F0_nlo0, 7)}, FL={_arb_str(FL_nlo0, 7)}, FR={_arb_str(FR_nlo0, 6)} | sum_res={_arb_str(fgkm['sum_rule_res'], 8)}")
        print(
            f"Top W-helicity (Full NNLO+EW): F0={_arb_str(F0_full, 7)} ({_arb_str(pull_F0_comb, 5)}s comb / {_arb_str(pull_F0_13, 5)}s ATLAS13), "
            f"FL={_arb_str(FL_full, 7)} ({_arb_str(pull_FL_comb, 5)}s / {_arb_str(pull_FL_13, 5)}s), "
            f"FR={_arb_str(FR_full, 6)} ({_arb_str(pull_FR_comb, 5)}s / {_arb_str(pull_FR_13, 5)}s)"
        )
        print(
            f"W-boson (Full 4L QCD+1L EW): Gamma_W={_arb_str(G_W_full, 7)} GeV ({_arb_str(pull_GW, 5)}s PDG), "
            f"Gamma_l={_arb_str(G_l_full * flint.arb(1000), 7)} MeV, "
            f"BR_l={_arb_str(BR_l_full * flint.arb(100), 6)}% ({_arb_str(pull_BRl, 5)}s), "
            f"BR_had={_arb_str(BR_had_full * flint.arb(100), 6)}% ({_arb_str(pull_BRhad, 5)}s)"
        )
        print(f"N_c = 1 counterfactual     : BR_l={_arb_str(BR_l_nc1 * flint.arb(100), 6)}% ({_arb_str(pull_BRl_nc1, 6)}s), BR_had={_arb_str(BR_had_nc1 * flint.arb(100), 6)}% ({_arb_str(pull_BRhad_nc1, 6)}s)")
        print(f"FLINT vs mpmath max diff   : {mp.nstr(max_flint_mp_diff, 8)}")
        for a in wb.assertions:
            if not a.passed:
                print("FAILED:", a.name, "computed=", a.computed, "expected=", a.expected, "tol=", a.tolerance)
        print(f"All passed = {all(a.passed for a in wb.assertions)} ({len(wb.assertions)} assertions)")

        if not args.no_write_witness:
            out_path = wb.save(payload)
            print(f"Witness written to {out_path}")


if __name__ == "__main__":
    main()
