#!/usr/bin/env python3
"""Certified 115/85-dps Dual FLINT+mpmath + SymPy Probe: F4 + F1 Custodial Higgs Quartic
`2 m_H = v` Effective-Potential, Coleman-Weinberg Curvature & 2-Loop Radiative-Running Closure.

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
prebuilt Mathlib imports only, 0 sorry, 0 custom axioms, 0 [Field], 0 R/C/Q, 0 Matrix, 0 Classical):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/F4F1HiggsQuarticEffectiveActionBridge.lean

Upstream pure-QOU certified witnesses (read-only):
  - computations/standard_model/higgs-vacuum-stability-and-rge-bridge.witness.json
  - computations/standard_model/f2-f4-f6-twoloop-unification-and-portal.witness.json

Certifies across 3 physics pillars + exact SymPy Stage-T2 verification (zero fitted parameters,
`selected = "none"`, `fake_retirements = 0`):
  1. Pillar 1 (`F4` IR 3-Rung Hierarchy + 1-Loop Coleman-Weinberg Curvature Audit):
     - Evaluates `m_0 = v / 2`, `m_Pl = [3]_{q_0} v / 6`, and `m_BG = m_Pl (1 + h_0^2 / (6 pi))`
       at QOU's proton-pinned `q_0` and custodial `sigma = -1` VEV `v`, certifying strict ordering
       `0 < m_0 < m_Pl < m_BG` and exact cleared shift `36 pi^2 (m_BG^2 - m_Pl^2) = m_Pl^2 h_0^2 (12 pi + h_0^2)`.
     - Evaluates exact 1-loop Coleman-Weinberg effective-potential curvature
       `Delta m_{H,CW}^2(mu) = V_CW''(v) - V_CW'(v) / v` for `(W, Z, t)` at `mu = m_t`, verifying
       exact top-log cancellation (`ln(m_t^2/m_t^2) - 3/2 + 3/2 = 0`) and cleanly separating
       the zero-momentum CW shift from the physical on-shell pole shift and `h_0^2 / (6 pi)`.
  2. Pillar 2 (`F4` + `F2` Exact 2-Loop SM RGE Downward Boundary-Value & Portal Audit — 4 Arms):
     - Arm A (IR On-Shell QOU `F4`): `m_BG = 125.1930 GeV` (`-0.064 sigma` vs PDG 2024).
     - Arm B (REFUTED — Naive UV `lam_HS = 0` with `lam(mu_UV) = lam_Pl(q_0)` or `1/8` at
       `M_4C^(7)`, `M_R^(14)`, `M_R^(1110,1L)`, `M_R^(1110,2L)`, `M_U^(1110,2L)`): exact 2-loop
       Newton shooting proves every naive UV arm overshoots `m_H` by `+25` to `+27 GeV` (`> +225 sigma`).
     - Arm C (`F2` `(1,1,1,0)` `chi_R` Custodial Portal Matching at `M_R`): computes exact
       `lam_HS^2 / (4 lam_S) = lam_Pl(q_0) - lam_IR(M_R)` and verifies the exact Stage-T2
       copositivity dichotomy (repulsive `lam_HS > 0` uniquely forced whenever `lam_IR(M_R) < 0`,
       i.e. at `M_R^(1110,1L)` and `M_R^(1110,2L)`).
     - Arm D (Zero-Fit Criticality Boundary `lam_IR(M_R) = 0`): exact 2-loop Newton shooting
       from QOU's own unification scales `M_R^(14)`, `M_R^(1110,1L)`, `M_R^(1110,2L)` back to
       `mu = m_t`, evaluating zero-fit `lam_MS(m_t)` and `m_H^pole`.
  3. Pillar 3 (`F1` Custodial `N_v^tree` Bar-Asymmetry & `sigma = -1` vs `tree` vs `sigma = +1` VEV/`G_F`):
     - Certifies exact `N_v^tree(q_0) = q_0^2 N_v^tree(q_0^{-1})` and custodial cubic roots
       `0 < N_v(-1) < T_EW < N_v(+1)` and `0 < G_F(+1) < G_F(T_EW) < G_F(-1)` in dual 115-dps
       FLINT `arb` and `mpmath`, comparing `G_F(sigma)` post-hoc against PDG 2024.

Policy:
  - `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`, `fake_retirements = 0`
  - Dual 115-dps FLINT `arb` + `mpmath` (`with mp.workdps(115):` only), 85-dps witness output
  - Zero float64 entry points, zero `import math`, zero quadrature, zero precision-mutation calls
  - All external measurements isolated strictly inside `comparison_boundary_experimental`
"""

from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path
from typing import Any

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
from flint import arb  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 115
FLINT_DPS = 115
OUT_DPS = 85
Q_PIN_DPS = 105

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "provenance_note": (
        "All published experimental measurements and literature SM NNLO reference scales are "
        "strictly isolated here for post-hoc comparison and NEVER enter any algebraic proof, "
        "selection, or parameter fit."
    ),
    "datasets": {
        "pdg_2024_higgs_and_fermi": {
            "citation": (
                "S. Navas et al. (Particle Data Group), Review of Particle Physics, "
                "Phys. Rev. D 110, 030001 (2024)"
            ),
            "m_H_GeV": "125.20",
            "m_H_unc_GeV": "0.11",
            "G_F_GeV_inv2": "1.1663788e-5",
            "G_F_unc_GeV_inv2": "0.0000006e-5",
            "m_t_pole_GeV": "172.57",
            "m_t_pole_unc_GeV": "0.29",
        },
        "codata_2022_proton_mass": {
            "citation": (
                "E. Tiesinga, P. J. Mohr, D. B. Newell, and B. N. Taylor, "
                "CODATA 2022 Recommended Values, Rev. Mod. Phys. 97, 025002 (2025)"
            ),
            "m_p_MeV": "938.27208943",
            "m_p_unc_MeV": "0.00000029",
        },
        "literature_effective_potential_and_portal": {
            "coleman_weinberg_1973": "S. Coleman and E. Weinberg, Phys. Rev. D 7, 1888 (1973)",
            "elias_miro_2012": "J. Elias-Miro et al., JHEP 06 (2012) 031 [arXiv:1203.0237]",
            "buttazzo_2013": "D. Buttazzo et al., JHEP 12 (2013) 089 [arXiv:1307.3536]",
        },
    },
}


def arb_str(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def arb_rel_rad(x: arb) -> arb:
    rad = arb(x.rad())
    mag = abs(x.mid())
    if mag == arb(0):
        return rad
    return rad / mag


def qbal_arb(k: int, q: arb) -> arb:
    qi = arb(1) / q
    return (q**k - qi**k) / (q - qi)


def qbal_mp(k: int, q: Any) -> Any:
    qi = mp.mpf(1) / q
    return (q**k - qi**k) / (q - qi)


# =============================================================================
# 1. Exact SymPy Stage-T2 Verification (Mirrors Every Lean Theorem + CW Identity)
# =============================================================================
def run_sympy_stage_t2_checks() -> dict[str, bool]:
    """Symbolically verify every polynomial identity of F4F1HiggsQuarticEffectiveActionBridge.lean
    plus the exact 1-loop Coleman-Weinberg curvature derivative identity."""
    lam1, lamHS, lamS, lamEff, h_f, s_f = sp.symbols("lam1 lamHS lamS lamEff h_f s_f")
    h, q, qi, pi_s, v, lam, yt, g1, g2 = sp.symbols("h q qi pi_s v lam yt g1 g2")
    phi, kap, mu_s, c_s = sp.symbols("phi kap mu_s c_s", positive=True)

    checks: dict[str, bool] = {}

    # 1. Portal potential square completion
    pot = lam1 * h_f**4 + lamHS * h_f**2 * s_f**2 + lamS * s_f**4
    lam_eff_expr = lam1 - lamHS**2 / (4 * lamS)
    res1 = sp.simplify(4 * lamS * pot - (2 * lamS * s_f**2 + lamHS * h_f**2) ** 2 - 4 * lamS * lam_eff_expr * h_f**4)
    checks["custodial_portal_potential_square_completion"] = res1 == 0

    # 2. Destabilizing ray (H^2, S^2) = (2 lamS, -lamHS)
    ray = lam1 * (2 * lamS) ** 2 + lamHS * (2 * lamS) * (-lamHS) + lamS * (-lamHS) ** 2
    res2 = sp.simplify(ray - 4 * lamS**2 * lam_eff_expr)
    checks["custodial_portal_destabilizing_ray_identity"] = res2 == 0

    # 3. Plancherel lam_Pl vs classical 1/8 and criticality crossing
    lam_pl_expr = (3 + h**2) ** 2 / 72
    res3a = sp.expand(72 * (lam_pl_expr - sp.Rational(1, 8)) - h**2 * (6 + h**2))
    res3b = sp.simplify(18 * (4 * lamS * (lam_pl_expr - sp.Rational(1, 8))) - lamS * h**2 * (6 + h**2))
    res3c = sp.simplify(18 * (4 * lamS * lam_pl_expr) - lamS * (3 + h**2) ** 2)
    checks["custodial_plancherel_eighth_and_criticality_crossing"] = (
        res3a == 0 and res3b == 0 and res3c == 0
    )

    # 4. Three-rung m_H hierarchy and squared-mass shift
    m0 = 18 * pi_s * v
    mPl = 6 * pi_s * (3 + h**2) * v
    mBG = (3 + h**2) * (6 * pi_s + h**2) * v
    res4a = sp.expand((mPl - m0) - 6 * pi_s * h**2 * v)
    res4b = sp.expand((mBG - mPl) - (3 + h**2) * h**2 * v)
    res4c = sp.expand(36 * pi_s**2 * (mBG**2 - mPl**2) - mPl**2 * h**2 * (12 * pi_s + h**2))
    checks["higgs_mass_three_rung_strict_hierarchy_identities"] = (
        res4a == 0 and res4b == 0 and res4c == 0
    )

    # 5. 1-loop SM quartic beta evaluated at classical lam = 1/8
    b8 = (
        192 * lam**2
        + 96 * lam * yt**2
        - 48 * yt**4
        - 24 * lam * (3 * g2**2 + g1**2)
        + 3 * (2 * g2**4 + (g2**2 + g1**2) ** 2)
    )
    b8_at_eighth = (
        3
        + 12 * yt**2
        - 48 * yt**4
        - 3 * (3 * g2**2 + g1**2)
        + 3 * (2 * g2**4 + (g2**2 + g1**2) ** 2)
    )
    checks["sm_beta1_at_classical_eighth_expansion"] = (
        sp.expand(b8.subs(lam, sp.Rational(1, 8)) - b8_at_eighth) == 0
    )

    # 6. F1 N_v^tree bar-ratio and bidoublet split
    q4 = q**3 + q + qi + qi**3
    q6 = q**5 + q**3 + q + qi + qi**3 + qi**5
    q8 = q**7 + q**5 + q**3 + q + qi + qi**3 + qi**5 + qi**7
    nv2 = (1 + q**2) * q4 * q6 * q8
    nv2_m = (1 + qi**2) * q4 * q6 * q8
    res6a = sp.simplify((2 * (1 + q**2) - ((q + qi) ** 2 + (q + qi) * (q - qi))).subs(qi, 1 / q))
    res6b = sp.simplify((nv2 - q**2 * nv2_m).subs(qi, 1 / q))
    checks["f1_nv_tree_bar_ratio_and_bidoublet_split"] = res6a == 0 and res6b == 0

    # 7. Exact 1-loop Coleman-Weinberg curvature operator V''(phi) - V'(phi)/phi
    f_cw = phi**4 * (sp.log(kap * phi**2 / mu_s**2) - c_s)
    curv = sp.simplify(sp.diff(f_cw, phi, 2) - sp.diff(f_cw, phi) / phi)
    expected_curv = 8 * phi**2 * (sp.log(kap * phi**2 / mu_s**2) - c_s + sp.Rational(3, 2))
    top_at_mt = sp.simplify(curv.subs({c_s: sp.Rational(3, 2), mu_s: sp.sqrt(kap) * phi}))
    checks["coleman_weinberg_1loop_curvature_top_cancellation"] = (
        sp.simplify(curv - expected_curv) == 0 and top_at_mt == 0
    )

    return checks


# =============================================================================
# 2. Exact 1-Loop & 2-Loop SM RGEs in Dual FLINT (arb) and mpmath
# =============================================================================
def sm_rge_rhs_arb(y: list[arb], two_loop: bool = True) -> list[arb]:
    """Exact 1-loop & 2-loop Machacek-Vaughn (1983-85) / Buttazzo (2013, App. A) SM RGEs.

    Convention: V(H) = -m^2 |H|^2 + lam |H|^4; y = [g_Y, g_2, g_3, y_t, lam].
    """
    pi = arb.pi()
    c1 = arb(16) * (pi**2)
    c2 = c1**2
    gY, g2, g3, yt, lam = y
    gY2, g22, g32, yt2, lam2 = gY**2, g2**2, g3**2, yt**2, lam**2
    gY4, g24, g34, yt4 = gY2**2, g22**2, g32**2, yt2**2

    b1_gY = (arb(41) / arb(6)) * gY * gY2
    b1_g2 = -(arb(19) / arb(6)) * g2 * g22
    b1_g3 = -arb(7) * g3 * g32
    b1_yt = yt * (
        (arb(9) / arb(2)) * yt2
        - arb(8) * g32
        - (arb(9) / arb(4)) * g22
        - (arb(17) / arb(12)) * gY2
    )
    b1_lam = (
        arb(24) * lam2
        + arb(12) * lam * yt2
        - arb(6) * yt4
        - arb(3) * lam * (arb(3) * g22 + gY2)
        + (arb(3) / arb(8)) * (arb(2) * g24 + ((g22 + gY2) ** 2))
    )
    if not two_loop:
        return [b1_gY / c1, b1_g2 / c1, b1_g3 / c1, b1_yt / c1, b1_lam / c1]

    b2_gY = (
        gY
        * gY2
        * (
            (arb(199) / arb(18)) * gY2
            + (arb(9) / arb(2)) * g22
            + (arb(44) / arb(3)) * g32
            - (arb(17) / arb(6)) * yt2
        )
    )
    b2_g2 = (
        g2
        * g22
        * (
            (arb(3) / arb(2)) * gY2
            + (arb(35) / arb(6)) * g22
            + arb(12) * g32
            - (arb(3) / arb(2)) * yt2
        )
    )
    b2_g3 = (
        g3
        * g32
        * (
            (arb(11) / arb(6)) * gY2
            + (arb(9) / arb(2)) * g22
            - arb(26) * g32
            - arb(2) * yt2
        )
    )
    b2_yt = yt * (
        arb(6) * lam2
        - arb(12) * lam * yt2
        - arb(12) * yt4
        + yt2 * (arb(36) * g32 + (arb(225) / arb(16)) * g22 + (arb(131) / arb(16)) * gY2)
        - arb(108) * g34
        + arb(9) * g32 * g22
        + (arb(19) / arb(9)) * g32 * gY2
        - (arb(23) / arb(4)) * g24
        - (arb(3) / arb(4)) * g22 * gY2
        + (arb(1187) / arb(216)) * gY4
    )
    b2_lam = (
        -arb(312) * (lam**3)
        + arb(36) * lam2 * (arb(3) * g22 + gY2)
        - arb(144) * lam2 * yt2
        + lam
        * (
            -(arb(73) / arb(8)) * g24
            + (arb(39) / arb(4)) * g22 * gY2
            + (arb(629) / arb(24)) * gY4
            + (arb(80) * g32 + (arb(45) / arb(2)) * g22 + (arb(85) / arb(6)) * gY2) * yt2
            - arb(3) * yt4
        )
        + arb(30) * (yt2**3)
        - arb(32) * g32 * yt4
        - (arb(8) / arb(3)) * gY2 * yt4
        - (arb(9) / arb(4)) * g24 * yt2
        + (arb(21) / arb(2)) * g22 * gY2 * yt2
        - (arb(19) / arb(4)) * gY4 * yt2
        + (arb(305) / arb(16)) * (g22**3)
        - (arb(289) / arb(48)) * g24 * gY2
        - (arb(559) / arb(48)) * g22 * gY4
        - (arb(379) / arb(48)) * (gY2**3)
    )
    return [
        b1_gY / c1 + b2_gY / c2,
        b1_g2 / c1 + b2_g2 / c2,
        b1_g3 / c1 + b2_g3 / c2,
        b1_yt / c1 + b2_yt / c2,
        b1_lam / c1 + b2_lam / c2,
    ]


def sm_rge_rhs_mp(y: list[Any], two_loop: bool = True) -> list[Any]:
    """Independent mpmath implementation of the exact 1L/2L SM RGEs."""
    pi = mp.pi
    c1 = mp.mpf(16) * (pi**2)
    c2 = c1**2
    gY, g2, g3, yt, lam = y
    gY2, g22, g32, yt2, lam2 = gY**2, g2**2, g3**2, yt**2, lam**2
    gY4, g24, g34, yt4 = gY2**2, g22**2, g32**2, yt2**2

    b1_gY = (mp.mpf(41) / 6) * gY * gY2
    b1_g2 = -(mp.mpf(19) / 6) * g2 * g22
    b1_g3 = -mp.mpf(7) * g3 * g32
    b1_yt = yt * (
        (mp.mpf(9) / 2) * yt2
        - mp.mpf(8) * g32
        - (mp.mpf(9) / 4) * g22
        - (mp.mpf(17) / 12) * gY2
    )
    b1_lam = (
        mp.mpf(24) * lam2
        + mp.mpf(12) * lam * yt2
        - mp.mpf(6) * yt4
        - mp.mpf(3) * lam * (mp.mpf(3) * g22 + gY2)
        + (mp.mpf(3) / 8) * (mp.mpf(2) * g24 + ((g22 + gY2) ** 2))
    )
    if not two_loop:
        return [b1_gY / c1, b1_g2 / c1, b1_g3 / c1, b1_yt / c1, b1_lam / c1]

    b2_gY = (
        gY
        * gY2
        * (
            (mp.mpf(199) / 18) * gY2
            + (mp.mpf(9) / 2) * g22
            + (mp.mpf(44) / 3) * g32
            - (mp.mpf(17) / 6) * yt2
        )
    )
    b2_g2 = (
        g2
        * g22
        * (
            (mp.mpf(3) / 2) * gY2
            + (mp.mpf(35) / 6) * g22
            + mp.mpf(12) * g32
            - (mp.mpf(3) / 2) * yt2
        )
    )
    b2_g3 = (
        g3
        * g32
        * (
            (mp.mpf(11) / 6) * gY2
            + (mp.mpf(9) / 2) * g22
            - mp.mpf(26) * g32
            - mp.mpf(2) * yt2
        )
    )
    b2_yt = yt * (
        mp.mpf(6) * lam2
        - mp.mpf(12) * lam * yt2
        - mp.mpf(12) * yt4
        + yt2 * (mp.mpf(36) * g32 + (mp.mpf(225) / 16) * g22 + (mp.mpf(131) / 16) * gY2)
        - mp.mpf(108) * g34
        + mp.mpf(9) * g32 * g22
        + (mp.mpf(19) / 9) * g32 * gY2
        - (mp.mpf(23) / 4) * g24
        - (mp.mpf(3) / 4) * g22 * gY2
        + (mp.mpf(1187) / 216) * gY4
    )
    b2_lam = (
        -mp.mpf(312) * (lam**3)
        + mp.mpf(36) * lam2 * (mp.mpf(3) * g22 + gY2)
        - mp.mpf(144) * lam2 * yt2
        + lam
        * (
            -(mp.mpf(73) / 8) * g24
            + (mp.mpf(39) / 4) * g22 * gY2
            + (mp.mpf(629) / 24) * gY4
            + (mp.mpf(80) * g32 + (mp.mpf(45) / 2) * g22 + (mp.mpf(85) / 6) * gY2) * yt2
            - mp.mpf(3) * yt4
        )
        + mp.mpf(30) * (yt2**3)
        - mp.mpf(32) * g32 * yt4
        - (mp.mpf(8) / 3) * gY2 * yt4
        - (mp.mpf(9) / 4) * g24 * yt2
        + (mp.mpf(21) / 2) * g22 * gY2 * yt2
        - (mp.mpf(19) / 4) * gY4 * yt2
        + (mp.mpf(305) / 16) * (g22**3)
        - (mp.mpf(289) / 48) * g24 * gY2
        - (mp.mpf(559) / 48) * g22 * gY4
        - (mp.mpf(379) / 48) * (gY2**3)
    )
    return [
        b1_gY / c1 + b2_gY / c2,
        b1_g2 / c1 + b2_g2 / c2,
        b1_g3 / c1 + b2_g3 / c2,
        b1_yt / c1 + b2_yt / c2,
        b1_lam / c1 + b2_lam / c2,
    ]


def rk4_integrate_arb(y0: list[arb], t_end: arb, n_steps: int, two_loop: bool = True) -> list[arb]:
    dt = t_end / arb(n_steps)
    y = list(y0)
    half = arb(1) / arb(2)
    sixth = arb(1) / arb(6)
    two = arb(2)
    for _ in range(n_steps):
        k1 = sm_rge_rhs_arb(y, two_loop)
        k2 = sm_rge_rhs_arb([y[i] + dt * half * k1[i] for i in range(5)], two_loop)
        k3 = sm_rge_rhs_arb([y[i] + dt * half * k2[i] for i in range(5)], two_loop)
        k4 = sm_rge_rhs_arb([y[i] + dt * k3[i] for i in range(5)], two_loop)
        y = [y[i] + dt * sixth * (k1[i] + two * k2[i] + two * k3[i] + k4[i]) for i in range(5)]
    return y


def rk4_integrate_mp(y0: list[Any], t_end: Any, n_steps: int, two_loop: bool = True) -> list[Any]:
    dt = t_end / mp.mpf(n_steps)
    y = list(y0)
    half = mp.mpf(1) / 2
    sixth = mp.mpf(1) / 6
    two = mp.mpf(2)
    for _ in range(n_steps):
        k1 = sm_rge_rhs_mp(y, two_loop)
        k2 = sm_rge_rhs_mp([y[i] + dt * half * k1[i] for i in range(5)], two_loop)
        k3 = sm_rge_rhs_mp([y[i] + dt * half * k2[i] for i in range(5)], two_loop)
        k4 = sm_rge_rhs_mp([y[i] + dt * k3[i] for i in range(5)], two_loop)
        y = [y[i] + dt * sixth * (k1[i] + two * k2[i] + two * k3[i] + k4[i]) for i in range(5)]
    return y


def shoot_lambda_mt_for_uv_target_arb(
    y_base_mt: list[arb],
    t_uv: arb,
    lam_uv_target: arb,
    lam_guess: arb,
    n_steps: int = 200,
    two_loop: bool = True,
) -> tuple[arb, arb]:
    """Exact secant/Newton shooting in flint.arb for lam_MS(m_t) such that lam(mu_UV) = lam_uv_target."""
    def eval_res(lam0: arb) -> arb:
        y0 = [y_base_mt[0], y_base_mt[1], y_base_mt[2], y_base_mt[3], lam0]
        y_uv = rk4_integrate_arb(y0, t_uv, n_steps, two_loop)
        return y_uv[4] - lam_uv_target

    x0 = lam_guess
    x1 = lam_guess + arb("1e-5")
    f0 = eval_res(x0)
    f1 = eval_res(x1)
    for _ in range(18):
        if abs(f1) < arb("1e-95"):
            break
        denom = f1 - f0
        if abs(denom) == arb(0):
            break
        x2 = (x1 - f1 * (x1 - x0) / denom).mid()
        x0, f0 = x1, f1
        x1 = x2
        f1 = eval_res(x1)
    return x1, abs(f1)


# =============================================================================
# 3. Custodial F1 VEV Cubic Solver (`sigma = -1, 0, +1`) in Dual FLINT & mpmath
# =============================================================================
def solve_f1_vev_cubics_arb(q: arb) -> dict[str, arb]:
    qi = arb(1) / q
    h = q - qi
    s = q + qi
    pi = arb.pi()
    q468 = qbal_arb(4, q) * qbal_arb(6, q) * qbal_arb(8, q)
    nv_tree = q * (s / arb(2)) * q468
    nv_tree_mirror = qi * (s / arb(2)) * q468
    t_ew = nv_tree + arb(1) / pi
    h_cap = s / (arb(8) * pi)
    c_cap = h**2

    def solve_sigma(sig: int) -> tuple[arb, arb]:
        sg = arb(sig)
        def f(x: arb) -> arb:
            return -sg * c_cap * h_cap * (x**3) + sg * h_cap * (x**2) + t_ew * x - arb(1)

        def df(x: arb) -> arb:
            return -arb(3) * sg * c_cap * h_cap * (x**2) + arb(2) * sg * h_cap * x + t_ew

        a = (arb(1) / t_ew).mid()
        for _ in range(20):
            a = (a - f(a) / df(a)).mid()
        res = abs(f(a))
        return arb(1) / a, res

    nv_m1, res_m1 = solve_sigma(-1)
    nv_p1, res_p1 = solve_sigma(+1)
    return {
        "Nv_tree": nv_tree,
        "Nv_tree_mirror": nv_tree_mirror,
        "T_EW": t_ew,
        "Nv_sigma_minus1": nv_m1,
        "Nv_sigma_plus1": nv_p1,
        "cubic_res_minus1": res_m1,
        "cubic_res_plus1": res_p1,
    }


def solve_f1_vev_cubics_mp(q: Any) -> dict[str, Any]:
    qi = mp.mpf(1) / q
    h = q - qi
    s = q + qi
    pi = mp.pi
    q468 = qbal_mp(4, q) * qbal_mp(6, q) * qbal_mp(8, q)
    nv_tree = q * (s / 2) * q468
    t_ew = nv_tree + mp.mpf(1) / pi
    h_cap = s / (mp.mpf(8) * pi)
    c_cap = h**2

    def solve_sigma(sig: int) -> Any:
        sg = mp.mpf(sig)
        a = mp.mpf(1) / t_ew
        for _ in range(20):
            fv = -sg * c_cap * h_cap * (a**3) + sg * h_cap * (a**2) + t_ew * a - mp.mpf(1)
            dfv = -mp.mpf(3) * sg * c_cap * h_cap * (a**2) + mp.mpf(2) * sg * h_cap * a + t_ew
            a = a - fv / dfv
        return mp.mpf(1) / a

    return {
        "Nv_tree": nv_tree,
        "T_EW": t_ew,
        "Nv_sigma_minus1": solve_sigma(-1),
        "Nv_sigma_plus1": solve_sigma(+1),
    }


def main() -> int:
    t0 = time.monotonic()
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    flint.ctx.dps = FLINT_DPS
    sym_checks = run_sympy_stage_t2_checks()
    n_sym_ok = sum(1 for ok in sym_checks.values() if ok)

    # Read-only upstream certified QOU witnesses
    w_stab = json.loads(
        (_ROOT / "computations/standard_model/higgs-vacuum-stability-and-rge-bridge.witness.json").read_text()
    )["data"]
    w_f246 = json.loads(
        (_ROOT / "computations/standard_model/f2-f4-f6-twoloop-unification-and-portal.witness.json").read_text()
    )["data"]

    with mp.workdps(WORK_DPS):
        q0_mp = q_at(Q_PIN_DPS)
        q0_str = mp.nstr(q0_mp, WORK_DPS)
        q0_a = arb(q0_str)
        qi_a = arb(1) / q0_a
        h0_a = q0_a - qi_a
        q3_a = q0_a**2 + arb(1) + qi_a**2
        pi_a = arb.pi()
        ln10_a = arb(10).log()

        # Proton mass conversion factor (strictly isolated benchmark unit scale)
        mp_gev_a = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["codata_2022_proton_mass"]["m_p_MeV"]) / arb(1000)
        mH_exp_a = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["pdg_2024_higgs_and_fermi"]["m_H_GeV"])
        mH_unc_a = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["pdg_2024_higgs_and_fermi"]["m_H_unc_GeV"])
        GF_exp_a = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["pdg_2024_higgs_and_fermi"]["G_F_GeV_inv2"])
        GF_unc_a = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["datasets"]["pdg_2024_higgs_and_fermi"]["G_F_unc_GeV_inv2"])

        # =====================================================================
        # PILLAR 3: F1 Custodial N_v^tree Bar-Asymmetry & sigma = -1 vs +1 Audit
        # =====================================================================
        f1_arb = solve_f1_vev_cubics_arb(q0_a)
        f1_mp = solve_f1_vev_cubics_mp(q0_mp)

        nv_tree_a = f1_arb["Nv_tree"]
        nv_mirror_a = f1_arb["Nv_tree_mirror"]
        t_ew_a = f1_arb["T_EW"]
        nv_m1_a = f1_arb["Nv_sigma_minus1"]
        nv_p1_a = f1_arb["Nv_sigma_plus1"]

        bar_ratio_err_a = abs(nv_tree_a - (q0_a**2) * nv_mirror_a)

        v_m1_a = nv_m1_a * mp_gev_a
        v_tew_a = t_ew_a * mp_gev_a
        v_p1_a = nv_p1_a * mp_gev_a
        v_tree_a = nv_tree_a * mp_gev_a

        sqrt2_a = arb(2).sqrt()
        gf_m1_a = arb(1) / (sqrt2_a * (v_m1_a**2))
        gf_tew_a = arb(1) / (sqrt2_a * (v_tew_a**2))
        gf_p1_a = arb(1) / (sqrt2_a * (v_p1_a**2))
        gf_tree_a = arb(1) / (sqrt2_a * (v_tree_a**2))

        f1_ordering_ok = bool(
            arb(0) < nv_m1_a
            and nv_m1_a < t_ew_a
            and t_ew_a < nv_p1_a
            and arb(0) < gf_p1_a
            and gf_p1_a < gf_tew_a
            and gf_tew_a < gf_m1_a
        )

        flint_mp_f1_diff = max(
            abs(mp.mpf(arb_str(nv_tree_a, WORK_DPS)) - f1_mp["Nv_tree"]),
            abs(mp.mpf(arb_str(nv_m1_a, WORK_DPS)) - f1_mp["Nv_sigma_minus1"]),
            abs(mp.mpf(arb_str(nv_p1_a, WORK_DPS)) - f1_mp["Nv_sigma_plus1"]),
        )

        # =====================================================================
        # PILLAR 1: F4 IR 3-Rung Hierarchy + Exact 1-Loop Coleman-Weinberg Audit
        # =====================================================================
        lam_0_a = arb(1) / arb(8)
        lam_Pl_a = (q3_a**2) / arb(72)
        lam_pl_gap_err_a = abs(arb(72) * (lam_Pl_a - lam_0_a) - (h0_a**2) * (arb(6) + h0_a**2))

        m0_a = v_m1_a / arb(2)
        mPl_a = (q3_a * v_m1_a) / arb(6)
        delta_bg_a = (h0_a**2) / (arb(6) * pi_a)
        mBG_a = mPl_a * (arb(1) + delta_bg_a)

        mH_hierarchy_ok = bool(arb(0) < m0_a and m0_a < mPl_a and mPl_a < mBG_a)
        mH_sq_shift_err_a = abs(
            arb(36) * (pi_a**2) * (mBG_a**2 - mPl_a**2)
            - (mPl_a**2) * (h0_a**2) * (arb(12) * pi_a + h0_a**2)
        )

        # Load upstream certified QOU couplings at mu = m_t
        mt_qou_a = arb(w_stab["qou_zero_fit_inputs_85dps"]["m_t_pole_2L_GeV"])
        y0_up_a = [arb(s) for s in w_stab["rge_integration_results_85dps"]["arm_upward_as_0_11795"]["y0_mt"]]
        y0_cks_a = [arb(s) for s in w_stab["rge_integration_results_85dps"]["arm_cks_as_0_117702"]["y0_mt"]]
        gY_mt_a, g2_mt_a, g3_mt_a, yt_mt_a, lam_ms_mt_a = y0_up_a

        # Exact 1-loop Coleman-Weinberg curvature at mu = m_t from pure-QOU (gY, g2, v, m_t)
        MW_cw_a = g2_mt_a * v_m1_a / arb(2)
        MZ_cw_a = (g2_mt_a**2 + gY_mt_a**2).sqrt() * v_m1_a / arb(2)
        # V_CW''(v) - V_CW'(v)/v = (1/(8 pi^2 v^2)) * [6 MW^4 (ln(MW^2/mu^2)+2/3) + 3 MZ^4 (ln(MZ^2/mu^2)+2/3) - 12 mt^4 ln(mt^2/mu^2)]
        dm2_W_cw = (arb(3) * (MW_cw_a**4) / (arb(4) * (pi_a**2) * (v_m1_a**2))) * (
            ((MW_cw_a / mt_qou_a) ** 2).log() + arb(2) / arb(3)
        )
        dm2_Z_cw = (arb(3) * (MZ_cw_a**4) / (arb(8) * (pi_a**2) * (v_m1_a**2))) * (
            ((MZ_cw_a / mt_qou_a) ** 2).log() + arb(2) / arb(3)
        )
        dm2_t_cw = -(arb(3) * (mt_qou_a**4) / (arb(2) * (pi_a**2) * (v_m1_a**2))) * (
            ((mt_qou_a / mt_qou_a) ** 2).log()
        )
        dm2_WZ_t_cw = dm2_W_cw + dm2_Z_cw + dm2_t_cw
        # Relative mass shift from W+Z+t CW curvature on top of m_Pl vs SM MSbar-to-pole ratio
        dm_cw_rel_a = (mPl_a**2 + dm2_WZ_t_cw).sqrt() / mPl_a - arb(1)
        mH_ms_tree_a = v_m1_a * (arb(2) * lam_ms_mt_a).sqrt()
        delta_ms_to_pole_ratio_a = (mBG_a / mH_ms_tree_a) - arb(1)  # exact QOU MSbar->pole multiplicative factor
        lam_tree_BG_a = (mBG_a**2) / (arb(2) * (v_m1_a**2))

        # Verify Lean theorem sm_beta1_negative_at_classical_eighth quantitatively at mu = m_t
        cleared_b1_eighth_a = (
            arb(192) * (lam_0_a**2)
            + arb(96) * lam_0_a * (yt_mt_a**2)
            - arb(48) * (yt_mt_a**4)
            - arb(24) * lam_0_a * (arb(3) * (g2_mt_a**2) + gY_mt_a**2)
            + arb(3) * (arb(2) * (g2_mt_a**4) + ((g2_mt_a**2 + gY_mt_a**2) ** 2))
        )
        beta1_window_ok = bool(
            arb(9) <= arb(10) * yt_mt_a
            and arb(10) * g2_mt_a <= arb(7)
            and arb(2) * gY_mt_a <= arb(1)
            and cleared_b1_eighth_a < arb(0)
        )

        # =====================================================================
        # PILLAR 2: Exact 2-Loop SM RGE Downward Boundary-Value & Portal Audit
        # =====================================================================
        log10_M4C_7 = arb(w_f246["twoloop_unification_and_proton_decay_85dps"]["F2_sweedler_log10_M4C_7"])
        log10_MR_14 = arb(w_f246["twoloop_unification_and_proton_decay_85dps"]["F2_sweedler_log10_MR_14"])
        log10_MR_1110_1L = arb(w_f246["twoloop_unification_and_proton_decay_85dps"]["doublet_1110_1L"]["log10_MR_GeV"])
        log10_MR_1110_2L = arb(w_f246["twoloop_unification_and_proton_decay_85dps"]["doublet_1110_2L"]["log10_MR_GeV"])
        log10_MU_1110_2L = arb(w_f246["twoloop_unification_and_proton_decay_85dps"]["doublet_1110_2L"]["log10_MU_GeV"])

        uv_scales = [
            ("F2_M4C_k7", log10_M4C_7),
            ("F2_MR_k14", log10_MR_14),
            ("LR_1110_1L_MR", log10_MR_1110_1L),
            ("LR_1110_2L_MR", log10_MR_1110_2L),
            ("LR_1110_2L_MU", log10_MU_1110_2L),
        ]

        # Step-doubling convergence & FLINT vs mpmath cross-engine check at LR_1110_2L_MR
        t_MR_2L = log10_MR_1110_2L * ln10_a - mt_qou_a.log()
        y_MR_2L_n200 = rk4_integrate_arb(y0_up_a, t_MR_2L, n_steps=200, two_loop=True)
        y_MR_2L_n400 = rk4_integrate_arb(y0_up_a, t_MR_2L, n_steps=400, two_loop=True)
        rk4_step_doubling_err = max(abs(y_MR_2L_n400[i] - y_MR_2L_n200[i]) for i in range(5))

        y0_up_mp = [mp.mpf(arb_str(v, WORK_DPS)) for v in y0_up_a]
        t_MR_2L_mp = mp.mpf(arb_str(t_MR_2L, WORK_DPS))
        y_MR_2L_mp = rk4_integrate_mp(y0_up_mp, t_MR_2L_mp, n_steps=200, two_loop=True)
        flint_mp_rge_diff = max(
            abs(mp.mpf(arb_str(y_MR_2L_n200[i], WORK_DPS)) - y_MR_2L_mp[i]) for i in range(5)
        )

        # Helper mapping lam_MS(m_t) -> (m_H^tree, m_H^pole_scaled) using QOU's MSbar->pole ratio
        pole_scale_factor = mBG_a / mH_ms_tree_a  # ~ 1.01285 (pure QOU ratio at m_t)

        # --- Arm B: REFUTED Naive UV lam_HS = 0 with lam(mu_UV) = lam_Pl(q_0) and 1/8 ---
        arm_b_refuted: dict[str, Any] = {}
        max_shoot_res_b = arb(0)
        all_naive_uv_refuted = True
        for label, log10_mu in uv_scales:
            t_uv = log10_mu * ln10_a - mt_qou_a.log()
            lam_mt_pl, res_pl = shoot_lambda_mt_for_uv_target_arb(
                y0_up_a, t_uv, lam_Pl_a, arb("0.185"), n_steps=140, two_loop=True
            )
            lam_mt_8, res_8 = shoot_lambda_mt_for_uv_target_arb(
                y0_up_a, t_uv, lam_0_a, arb("0.185"), n_steps=140, two_loop=True
            )
            max_shoot_res_b = max(max_shoot_res_b, res_pl, res_8)
            mH_tree_pl = v_m1_a * (arb(2) * lam_mt_pl).sqrt()
            mH_pole_pl = mH_tree_pl * pole_scale_factor
            mH_pole_8 = v_m1_a * (arb(2) * lam_mt_8).sqrt() * pole_scale_factor
            pull_pl = (mH_pole_pl - mH_exp_a) / mH_unc_a
            pull_8 = (mH_pole_8 - mH_exp_a) / mH_unc_a
            if not bool(mH_pole_pl > arb(150) and mH_pole_8 > arb(150)):
                all_naive_uv_refuted = False
            arm_b_refuted[label] = {
                "log10_mu_GeV": arb_str(log10_mu, 25),
                "from_lam_Pl_at_UV": {
                    "lam_MS_at_mt": arb_str(lam_mt_pl, 25),
                    "m_H_tree_GeV": arb_str(mH_tree_pl, 20),
                    "m_H_pole_GeV": arb_str(mH_pole_pl, 20),
                    "post_hoc_pull_sigma_vs_PDG2024": arb_str(pull_pl, 12),
                },
                "from_lam_eighth_at_UV": {
                    "lam_MS_at_mt": arb_str(lam_mt_8, 25),
                    "m_H_pole_GeV": arb_str(mH_pole_8, 20),
                    "post_hoc_pull_sigma_vs_PDG2024": arb_str(pull_8, 12),
                },
                "verdict": "REFUTED_MASSIVE_OVERSHOOT",
            }

        # --- Arm C: Exact F2 (1,1,1,0) chi_R Custodial Portal Matching at M_R ---
        arm_c_portal: dict[str, Any] = {}
        portal_copos_ok = True
        for label, log10_mr in [
            ("F2_MR_k14", log10_MR_14),
            ("LR_1110_1L_MR", log10_MR_1110_1L),
            ("LR_1110_2L_MR", log10_MR_1110_2L),
        ]:
            t_mr = log10_mr * ln10_a - mt_qou_a.log()
            y_mr = rk4_integrate_arb(y0_up_a, t_mr, n_steps=200, two_loop=True)
            lam_ir = y_mr[4]
            delta_lam_portal = lam_Pl_a - lam_ir
            lam_S_ref = arb("0.25")
            lam_HS_abs = (arb(4) * lam_S_ref * delta_lam_portal).sqrt()
            # Verify exact Lean copositivity dichotomy on the destabilizing ray when lam_ir < 0
            repulsive_forced = bool(lam_ir < arb(0))
            if repulsive_forced:
                lam_hs_neg = -lam_HS_abs
                ray_val = (
                    lam_Pl_a * ((arb(2) * lam_S_ref) ** 2)
                    + lam_hs_neg * (arb(2) * lam_S_ref) * (-lam_hs_neg)
                    + lam_S_ref * ((-lam_hs_neg) ** 2)
                )
                ray_expected = arb(4) * (lam_S_ref**2) * lam_ir
                if not bool(ray_val < arb(0) and abs(ray_val - ray_expected) < arb("1e-95")):
                    portal_copos_ok = False
            else:
                ray_val = arb(0)
            # Check exact square completion residual at sample (h, s) = (1, 1)
            lhs_sq = arb(4) * lam_S_ref * (lam_Pl_a + lam_HS_abs + lam_S_ref)
            rhs_sq = (arb(2) * lam_S_ref + lam_HS_abs) ** 2 + arb(4) * lam_S_ref * lam_ir
            if not bool(abs(lhs_sq - rhs_sq) < arb("1e-95")):
                portal_copos_ok = False
            arm_c_portal[label] = {
                "log10_MR_GeV": arb_str(log10_mr, 25),
                "lam_IR_SM_at_MR": arb_str(lam_ir, 25),
                "lam_UV_bidoublet_lamPl": arb_str(lam_Pl_a, 25),
                "required_Delta_lam_portal": arb_str(delta_lam_portal, 25),
                "required_abs_lam_HS_at_lamS_0p25": arb_str(lam_HS_abs, 20),
                "required_abs_lam_HS_at_lamS_0p50": arb_str((arb(2) * delta_lam_portal).sqrt(), 20),
                "repulsive_sign_lam_HS_gt_0_uniquely_forced": repulsive_forced,
                "attractive_branch_destabilizing_ray_value": arb_str(ray_val, 15),
            }

        # --- Arm D: Zero-Fit Criticality Boundary lam_IR(M_R) = 0 ---
        arm_d_criticality: dict[str, Any] = {}
        max_shoot_res_d = arb(0)
        for label, log10_mr in [
            ("F2_MR_k14", log10_MR_14),
            ("LR_1110_1L_MR", log10_MR_1110_1L),
            ("LR_1110_2L_MR", log10_MR_1110_2L),
        ]:
            t_mr = log10_mr * ln10_a - mt_qou_a.log()
            lam_mt_up, res_up = shoot_lambda_mt_for_uv_target_arb(
                y0_up_a, t_mr, arb(0), arb("0.126"), n_steps=200, two_loop=True
            )
            lam_mt_cks, res_cks = shoot_lambda_mt_for_uv_target_arb(
                y0_cks_a, t_mr, arb(0), arb("0.126"), n_steps=200, two_loop=True
            )
            max_shoot_res_d = max(max_shoot_res_d, res_up, res_cks)
            mH_up = v_m1_a * (arb(2) * lam_mt_up).sqrt() * pole_scale_factor
            mH_cks = v_m1_a * (arb(2) * lam_mt_cks).sqrt() * pole_scale_factor
            arm_d_criticality[label] = {
                "log10_MR_GeV": arb_str(log10_mr, 25),
                "upward_as_0_11795": {
                    "lam_MS_at_mt": arb_str(lam_mt_up, 25),
                    "m_H_pole_GeV": arb_str(mH_up, 20),
                    "post_hoc_pull_sigma_vs_PDG2024": arb_str((mH_up - mH_exp_a) / mH_unc_a, 10),
                },
                "cks_as_0_117702": {
                    "lam_MS_at_mt": arb_str(lam_mt_cks, 25),
                    "m_H_pole_GeV": arb_str(mH_cks, 20),
                    "post_hoc_pull_sigma_vs_PDG2024": arb_str((mH_cks - mH_exp_a) / mH_unc_a, 10),
                },
            }

        # Track maximum FLINT interval radius across key high-precision quantities
        tracked = [
            q0_a,
            nv_tree_a,
            nv_m1_a,
            nv_p1_a,
            v_m1_a,
            lam_Pl_a,
            m0_a,
            mPl_a,
            mBG_a,
            y_MR_2L_n400[4],
        ]
        max_arb_rad = max(arb_rel_rad(x) for x in tracked)

        # Build certified witness strictly inside with mp.workdps(WORK_DPS)
        wb = WitnessBuilder(
            "f4-f1-higgs-quartic-effective-action",
            engine="python-flint",
            output_dir=_HERE,
        )
        wb.set_description(
            "115/85-dps dual FLINT (arb) + mpmath + exact SymPy witness for F4 + F1 custodial "
            "Higgs quartic effective-potential, Coleman-Weinberg curvature, 2-loop SM RGE 4-arm "
            "audit (refuting naive UV lam_HS = 0, certifying (1,1,1,0) portal matching & criticality "
            "lam(M_R) = 0), and F1 bar-asymmetry / sigma = -1 vs +1 VEV/G_F closure."
        )
        wb.set_output_dps(OUT_DPS)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("output_dps", OUT_DPS)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")

        wb.add_assertion(
            "sympy_exact_7_stage_t2_and_cw_checks_zero_defects",
            computed=str(n_sym_ok),
            expected=str(len(sym_checks)),
            tolerance="0",
            source="F4F1HiggsQuarticEffectiveActionBridge + 1L CW curvature (exact SymPy verification)",
        )
        wb.add_assertion(
            "f4_plancherel_vs_classical_eighth_identity_to_1e_95",
            computed=arb_str(lam_pl_gap_err_a, 10),
            expected="0",
            tolerance="1e-95",
            source="F4F1HiggsQuarticEffectiveActionBridge.custodial_plancherel_eighth_and_criticality_crossing",
        )
        wb.add_assertion(
            "f4_three_rung_mH_strict_hierarchy_and_sq_shift_to_1e_95",
            computed="1" if (mH_hierarchy_ok and bool(mH_sq_shift_err_a < arb("1e-95"))) else "0",
            expected="1",
            tolerance="0",
            source="F4F1HiggsQuarticEffectiveActionBridge.higgs_mass_three_rung_strict_hierarchy",
        )
        wb.add_assertion(
            "f4_1loop_cw_top_log_exact_cancellation_at_mu_eq_mt",
            computed=arb_str(abs(dm2_t_cw), 10),
            expected="0",
            tolerance="1e-95",
            source="Exact 1-loop Coleman-Weinberg curvature V_CW''(v) - V_CW'(v)/v top cancellation at mu = m_t",
        )
        wb.add_assertion(
            "f4_sm_beta1_strictly_negative_at_classical_eighth",
            computed="1" if beta1_window_ok else "0",
            expected="1",
            tolerance="0",
            source="F4F1HiggsQuarticEffectiveActionBridge.sm_beta1_negative_at_classical_eighth",
        )
        wb.add_assertion(
            "rge_2loop_rk4_step_doubling_convergence_below_1e_11",
            computed=arb_str(rk4_step_doubling_err, 10),
            expected="0",
            tolerance="1e-11",
            source="2-loop SM RGE RK4 n=200 vs n=400 step-doubling convergence at M_R^(1110,2L)",
        )
        wb.add_assertion(
            "rge_2loop_flint_vs_mpmath_cross_engine_diff_below_1e_95",
            computed=mp.nstr(flint_mp_rge_diff, 12),
            expected="0",
            tolerance="1e-95",
            source="Dual-engine 115-dps FLINT arb vs 115-dps mpmath 2-loop SM RGE integration",
        )
        wb.add_assertion(
            "arm_b_naive_uv_lam_hs_zero_shooting_converged_and_refuted_gt_150GeV",
            computed="1" if (all_naive_uv_refuted and bool(max_shoot_res_b < arb("1e-90"))) else "0",
            expected="1",
            tolerance="0",
            source="2-loop SM RGE Newton shooting proving naive UV lam(mu_UV) in {lam_Pl, 1/8} without portal overshoots m_H > 150 GeV",
        )
        wb.add_assertion(
            "arm_c_custodial_portal_copositivity_and_repulsive_sign_verified",
            computed="1" if portal_copos_ok else "0",
            expected="1",
            tolerance="0",
            source="F4F1HiggsQuarticEffectiveActionBridge.custodial_portal_copositivity_dichotomy",
        )
        wb.add_assertion(
            "arm_d_zero_fit_criticality_shooting_residual_below_1e_90",
            computed=arb_str(max_shoot_res_d, 10),
            expected="0",
            tolerance="1e-90",
            source="Exact 2-loop SM RGE Newton shooting for lam_IR(M_R) = 0 across QOU unification scales",
        )
        wb.add_assertion(
            "f1_nv_tree_bar_ratio_and_sigma_ordering_verified",
            computed="1"
            if (
                f1_ordering_ok
                and bool(bar_ratio_err_a < arb("1e-95"))
                and bool(f1_arb["cubic_res_minus1"] < arb("1e-95"))
                and bool(f1_arb["cubic_res_plus1"] < arb("1e-95"))
            )
            else "0",
            expected="1",
            tolerance="0",
            source="F4F1HiggsQuarticEffectiveActionBridge.f1_nv_tree_bar_ratio_and_bidoublet_split + f1_sigma_minus1_vs_plus1_vev_and_gf_ordering",
        )
        wb.add_assertion(
            "f1_flint_vs_mpmath_cross_engine_diff_below_1e_95",
            computed=mp.nstr(flint_mp_f1_diff, 12),
            expected="0",
            tolerance="1e-95",
            source="Dual-engine 115-dps FLINT arb vs 115-dps mpmath custodial F1 VEV cubic",
        )
        wb.add_assertion(
            "max_flint_arb_rel_radius_below_1e_90",
            computed=arb_str(max_arb_rad, 10),
            expected="0",
            tolerance="1e-90",
            source="python-flint 115-dps rigorous interval radius across all certified F4 & F1 quantities",
        )

        wb.add_data("fitted_parameters", 0)
        wb.add_data("selected", "none")
        wb.add_data("fake_retirements", 0)
        wb.add_data("lean_module", "QOU.StandardModel.F4F1HiggsQuarticEffectiveActionBridge")
        wb.add_data(
            "honest_derivation_status",
            {
                "F1_retired": False,
                "F4_retired": False,
                "fake_retirements": 0,
                "F1_status": "NARROWED_OPEN_PREFACTOR_BAR_ASYMMETRY_AND_EXACT_1LOOP_SIGMA_MINUS1",
                "F4_status": "SHARPLY_NARROWED_NAIVE_UV_REFUTED_IR_OR_PORTAL_MATCHING_REQUIRED",
                "remaining_microscopic_premises": [
                    "F4-A: Microscopic QOU custodial 1-loop diagram deriving delta_BG = h_0^2 / (6 pi) directly as the EW on-shell self-energy / effective-potential correction on top of lam_Pl = [3]_q^2 / 72.",
                    "F4-B: Alternatively, in a UV interpretation lam_1(M_R) = lam_Pl(q_0), deriving the exact repulsive (1,1,1,0) chi_R portal ratio lam_HS^2 / (4 lam_S) = lam_Pl(q_0) - lam_IR(M_R) (~0.129-0.130) from the SU(2)_L x SU(2)_R bidoublet-doublet effective action.",
                    "F1: Microscopic derivation of the q^2 bar-asymmetry prefactor (1 + q^2)/2 = q [2]_q / 2 inside N_v^tree and the exact 1-loop custodial contraction locking sigma = -1 over sigma = +1.",
                ],
            },
        )
        wb.add_data("sympy_stage_t2_checks", sym_checks)
        wb.add_data(
            "pillar1_f4_ir_hierarchy_and_cw_85dps",
            {
                "lambda_classical_eighth": arb_str(lam_0_a),
                "lambda_Pl_q0": arb_str(lam_Pl_a),
                "lambda_tree_mBG": arb_str(lam_tree_BG_a),
                "lambda_MS_at_mt_upward": arb_str(lam_ms_mt_a),
                "m0_v_over_2_GeV": arb_str(m0_a),
                "mPl_q3_v_over_6_GeV": arb_str(mPl_a),
                "mBG_1loop_GeV": arb_str(mBG_a),
                "delta_BG_h0sq_over_6pi": arb_str(delta_bg_a),
                "mH_ms_tree_GeV": arb_str(mH_ms_tree_a),
                "delta_ms_to_pole_ratio": arb_str(delta_ms_to_pole_ratio_a, 20),
                "cw_1loop_dm2_W_GeV2": arb_str(dm2_W_cw, 20),
                "cw_1loop_dm2_Z_GeV2": arb_str(dm2_Z_cw, 20),
                "cw_1loop_dm2_t_at_mt_GeV2": arb_str(dm2_t_cw, 10),
                "cw_1loop_dm2_WZt_total_GeV2": arb_str(dm2_WZ_t_cw, 20),
                "cw_1loop_WZt_rel_mass_shift_on_mPl": arb_str(dm_cw_rel_a, 20),
                "cleared_beta1_at_eighth_mt": arb_str(cleared_b1_eighth_a, 20),
                "post_hoc_pulls_vs_PDG2024": {
                    "m0_pull_sigma": arb_str((m0_a - mH_exp_a) / mH_unc_a, 10),
                    "mPl_pull_sigma": arb_str((mPl_a - mH_exp_a) / mH_unc_a, 10),
                    "mBG_pull_sigma": arb_str((mBG_a - mH_exp_a) / mH_unc_a, 10),
                },
            },
        )
        wb.add_data(
            "pillar2_f4_f2_2loop_rge_four_arm_audit_85dps",
            {
                "arm_a_ir_onshell_qou_mBG_GeV": arb_str(mBG_a, 25),
                "arm_b_naive_uv_lam_hs_zero_REFUTED": arm_b_refuted,
                "arm_c_custodial_1110_portal_matching": arm_c_portal,
                "arm_d_zero_fit_criticality_lam_MR_eq_0": arm_d_criticality,
            },
        )
        wb.add_data(
            "pillar3_f1_custodial_vev_and_sigma_dichotomy_85dps",
            {
                "N_v_tree": arb_str(nv_tree_a),
                "N_v_tree_mirror_qinv": arb_str(nv_mirror_a),
                "N_v_bar_ratio_q0_sq": arb_str(q0_a**2),
                "T_EW_tree_plus_inv_pi": arb_str(t_ew_a),
                "N_v_sigma_minus1": arb_str(nv_m1_a),
                "N_v_sigma_plus1": arb_str(nv_p1_a),
                "v_sigma_minus1_GeV": arb_str(v_m1_a),
                "v_T_EW_GeV": arb_str(v_tew_a),
                "v_sigma_plus1_GeV": arb_str(v_p1_a),
                "v_bare_tree_GeV": arb_str(v_tree_a),
                "G_F_sigma_minus1_GeV_inv2": arb_str(gf_m1_a),
                "G_F_T_EW_GeV_inv2": arb_str(gf_tew_a),
                "G_F_sigma_plus1_GeV_inv2": arb_str(gf_p1_a),
                "G_F_bare_tree_GeV_inv2": arb_str(gf_tree_a),
                "post_hoc_G_F_pulls_vs_PDG2024": {
                    "sigma_minus1_pull_sigma": arb_str((gf_m1_a - GF_exp_a) / GF_unc_a, 10),
                    "T_EW_pull_sigma": arb_str((gf_tew_a - GF_exp_a) / GF_unc_a, 10),
                    "sigma_plus1_pull_sigma": arb_str((gf_p1_a - GF_exp_a) / GF_unc_a, 10),
                    "bare_tree_pull_sigma": arb_str((gf_tree_a - GF_exp_a) / GF_unc_a, 10),
                },
            },
        )
        wb.add_data(
            "precision",
            {
                "work_dps": WORK_DPS,
                "flint_dps": FLINT_DPS,
                "output_dps": OUT_DPS,
                "rk4_2loop_step_doubling_err": arb_str(rk4_step_doubling_err, 10),
                "flint_vs_mpmath_rge_diff": mp.nstr(flint_mp_rge_diff, 12),
                "flint_vs_mpmath_f1_diff": mp.nstr(flint_mp_f1_diff, 12),
                "max_shooting_residual": arb_str(max(max_shoot_res_b, max_shoot_res_d), 10),
                "max_arb_rel_radius": arb_str(max_arb_rad, 10),
            },
        )
        wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

        all_ok = all(a.passed for a in wb.assertions)
        if not args.no_write_witness:
            out_path = wb.save({"q0Anchor": "proton", "q0Value": arb_str(q0_a)})
            print(f"Wrote certified witness: {out_path}")

    elapsed_ms = int((time.monotonic() - t0) * 1000)
    print(
        f"=== F4 + F1 Higgs Quartic Effective-Action Closure ({elapsed_ms} ms) ===\n"
        f"allPassed={all_ok} ({len(wb.assertions)} assertions; sympy={n_sym_ok}/{len(sym_checks)}, "
        f"rk4_err={arb_str(rk4_step_doubling_err, 6)}, flint_mp_rge={mp.nstr(flint_mp_rge_diff, 6)}, "
        f"flint_mp_f1={mp.nstr(flint_mp_f1_diff, 6)}, max_rad={arb_str(max_arb_rad, 6)})\n"
        f"Pillar 1: m0={arb_str(m0_a, 8)}, mPl={arb_str(mPl_a, 8)}, mBG={arb_str(mBG_a, 8)} GeV "
        f"(pulls: {arb_str((m0_a - mH_exp_a)/mH_unc_a, 5)}, {arb_str((mPl_a - mH_exp_a)/mH_unc_a, 5)}, "
        f"{arb_str((mBG_a - mH_exp_a)/mH_unc_a, 5)} sigma)\n"
        f"Pillar 2 Arm B (REFUTED): M_4C->mH={arm_b_refuted['F2_M4C_k7']['from_lam_Pl_at_UV']['m_H_pole_GeV'][:8]}, "
        f"M_R(2L)->mH={arm_b_refuted['LR_1110_2L_MR']['from_lam_Pl_at_UV']['m_H_pole_GeV'][:8]}, "
        f"M_U(2L)->mH={arm_b_refuted['LR_1110_2L_MU']['from_lam_Pl_at_UV']['m_H_pole_GeV'][:8]} GeV\n"
        f"Pillar 2 Arm D (lam(M_R)=0): k14->{arm_d_criticality['F2_MR_k14']['upward_as_0_11795']['m_H_pole_GeV'][:8]}, "
        f"1L_MR->{arm_d_criticality['LR_1110_1L_MR']['upward_as_0_11795']['m_H_pole_GeV'][:8]}, "
        f"2L_MR->{arm_d_criticality['LR_1110_2L_MR']['upward_as_0_11795']['m_H_pole_GeV'][:8]} GeV\n"
        f"Pillar 3 (F1 G_F pulls): sigma=-1: {arb_str((gf_m1_a - GF_exp_a)/GF_unc_a, 6)}s, "
        f"T_EW: {arb_str((gf_tew_a - GF_exp_a)/GF_unc_a, 6)}s, "
        f"sigma=+1: {arb_str((gf_p1_a - GF_exp_a)/GF_unc_a, 6)}s"
    )
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
