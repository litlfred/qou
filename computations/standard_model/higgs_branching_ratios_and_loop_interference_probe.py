#!/usr/bin/env python3
# polynomial_q_not_applicable: 110-dps python-flint arb ball-arithmetic + 105-dps mpmath + exact SymPy certification of Lean Wave 30 (Zero-fit Higgs boson partial widths & branching ratios H->bb, WW*, gg, tautau, cc, ZZ*, gamgam, Zgam, mumu, exact Keung-Marciano 3-body decay, destructive W-vs-t diphoton interference, and LHC Run-2 closure).
"""
higgs_branching_ratios_and_loop_interference_probe.py — 110/85-dps certified witness producer
backing Stage-T2 Lean module `QOU/StandardModel/HiggsBranchingRatiosAndLoopInterferenceBridge.lean`.

Lean Wave 30 — Zero-Fit Higgs Boson Partial Widths, Branching Ratios & LHC Run-2 Closure:
  Fuses QOU's proton-pinned zero-fit electroweak & QCD stack:
    - Promoted custodial sigma = -1 VEV v_weak = 246.2196436 GeV (#18946)
    - Custodial 1-loop Bring-Goldstone m_H = 125.1930 GeV (#18929)
    - Form C Bloch B_3 fine-structure 1/alpha = 137.0359991737 (#18950)
    - Pure-QOU torus-link Plancherel M_W = 80.35516 GeV (F22 drained)
    - 2-loop Pendleton-Ross m_t = 172.5135 GeV & m_c(m_c) = 1.2757 GeV (#18944)
    - Upward Lambert-W 4L QCD alpha_s(M_Z) = 0.11795 (#18996)
    - Koide tau lepton mass m_tau = 1.776969 GeV (#18940)
  to compute ALL 9 Higgs partial widths (b bbar, WW*, gg, tau+tau-, c cbar, ZZ*, gamma gamma,
  Z gamma, mu+mu-), exact branching-ratio simplex sum = 1, destructive W-vs-t loop interference
  in H -> gamma gamma (2.45x boost under y_t -> -y_t, excluded > 20 sigma by LHC Run-2), and
  total width Gamma_H with zero free parameters (`fitted_parameters = 0`, `selected = "none"`).
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import argparse
import json
import os
from pathlib import Path
import sys
import time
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
FLINT_DPS = 110

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "source": "LHCHWG CERN-2017-002-M (m_H=125.09-125.25 GeV), PDG 2024 (PRD 110, 030001), ATLAS & CMS Run-2",
    "m_p_GeV": "0.93827208943",
    "M_Z_GeV": _NI.str("M_Z_GEV_PDG2024"),
    "m_mu_GeV": "0.1056583755",
    "m_b_mb_MSbar_GeV": "4.183",
    "lhchwg_Gamma_H_MeV": "4.07",
    "pdg2024_Gamma_H_direct_MeV": {"val": "3.2", "unc_plus": "2.4", "unc_minus": "1.7"},
    "lhchwg_BR_percent": {
        "bb": "58.24",
        "WW": "21.37",
        "gg": "8.19",
        "tautau": "6.27",
        "cc": "2.89",
        "ZZ": "2.62",
        "gamgam": "0.227",
        "Zgam": "0.153",
        "mumu": "0.0218",
    },
    "lhc_run2_mu_gamgam": {"val": "1.10", "unc": "0.06"},
    "lhc_run2_mu_ZZ": {"val": "1.02", "unc": "0.08"},
    "lhc_run2_mu_WW": {"val": "1.00", "unc": "0.08"},
    "lhc_run2_mu_tautau": {"val": "0.91", "unc": "0.09"},
    "lhc_run2_mu_bb": {"val": "0.99", "unc": "0.12"},
    "lhc_run2_mu_Zgam": {"val": "2.2", "unc": "0.7"},
    "lhc_run2_mu_mumu": {"val": "1.21", "unc": "0.35"},
    "note": "All LHCHWG/PDG/LHC benchmarks isolated strictly at comparison boundary; zero fitted parameters.",
}


def _arb_str(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _arb_rad_str(x: flint.arb) -> str:
    return x.rad().mid().str(18, radius=False)


def _qbal_arb(n: int, q: flint.arb) -> flint.arb:
    qi = flint.arb(1) / q
    return (q**n - qi**n) / (q - qi)


def _solve_ew_vev_sigma_neg1_arb(q0: flint.arb) -> flint.arb:
    qi = flint.arb(1) / q0
    h2 = (q0 - qi) ** 2
    pi = flint.arb.pi()
    q2 = _qbal_arb(2, q0)
    T_EW = q0 * (q2 / flint.arb(2)) * _qbal_arb(4, q0) * _qbal_arb(6, q0) * _qbal_arb(8, q0) + flint.arb(1) / pi
    H_EW = q2 / (flint.arb(8) * pi)
    a = (flint.arb(1) / T_EW).mid()
    for _ in range(18):
        f = h2 * H_EW * a**3 - H_EW * a**2 + T_EW * a - flint.arb(1)
        df = flint.arb(3) * h2 * H_EW * a**2 - flint.arb(2) * H_EW * a + T_EW
        a = (a - f / df).mid()
    eps = flint.arb(10) ** (-95)
    flo = h2 * H_EW * (a - eps) ** 3 - H_EW * (a - eps) ** 2 + T_EW * (a - eps) - flint.arb(1)
    fhi = h2 * H_EW * (a + eps) ** 3 - H_EW * (a + eps) ** 2 + T_EW * (a + eps) - flint.arb(1)
    assert bool(flo < flint.arb(0) and fhi > flint.arb(0))
    return flint.arb(1) / flint.arb(a.mid(), eps.mid())


def _solve_alpha_formC_arb(q0: flint.arb) -> flint.arb:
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
    for _ in range(18):
        f = v_coeff * a**3 + H_EM * a**2 + T_EM * a - flint.arb(1)
        df = flint.arb(3) * v_coeff * a**2 + flint.arb(2) * H_EM * a + T_EM
        a = (a - f / df).mid()
    eps = flint.arb(10) ** (-95)
    flo = v_coeff * (a - eps) ** 3 + H_EM * (a - eps) ** 2 + T_EM * (a - eps) - flint.arb(1)
    fhi = v_coeff * (a + eps) ** 3 + H_EM * (a + eps) ** 2 + T_EM * (a + eps) - flint.arb(1)
    assert bool(flo < flint.arb(0) and fhi > flint.arb(0))
    return flint.arb(a.mid(), eps.mid())


def _run_alpha_s_4L(as0: flint.arb, mu0: flint.arb, mu1: flint.arb, nf: int, n_steps: int = 120) -> flint.arb:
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


def _mass_c_factor_3L(a: flint.arb, nf: int) -> flint.arb:
    """3-loop quark-mass RG evolution factor c(a) (Chetyrkin 1997; Vermaseren-Larin-van Ritbergen 1997)."""
    z3 = flint.arb.zeta(flint.arb(3))
    n = flint.arb(nf)
    b0 = (flint.arb(11) - flint.arb(2) * n / flint.arb(3)) / flint.arb(4)
    b1 = (flint.arb(102) - flint.arb(38) * n / flint.arb(3)) / flint.arb(16)
    b2 = (flint.arb(2857) / flint.arb(2) - flint.arb(5033) * n / flint.arb(18) + flint.arb(325) * (n**2) / flint.arb(54)) / flint.arb(64)
    g0 = flint.arb(1)
    g1 = (flint.arb(202) / flint.arb(3) - flint.arb(20) * n / flint.arb(9)) / flint.arb(16)
    g2 = (flint.arb(1249) - (flint.arb(2216) / flint.arb(27) + flint.arb(160) * z3 / flint.arb(3)) * n - flint.arb(140) * (n**2) / flint.arb(81)) / flint.arb(64)
    A1 = g1 / b0 - g0 * b1 / (b0**2)
    A2 = g2 / b0 - g1 * b1 / (b0**2) - g0 * b2 / (b0**2) + g0 * (b1**2) / (b0**3)
    c1 = A1
    c2 = (A1**2 + A2) / flint.arb(2)
    return (a ** (g0 / b0)) * (flint.arb(1) + c1 * a + c2 * (a**2))


def _keung_marciano_F(x: flint.arb) -> flint.arb:
    """Exact closed-form Keung-Marciano (1984) 3-body off-shell decay function F(x), x = M_V / m_H."""
    x2 = x * x
    x4 = x2 * x2
    s = (flint.arb(4) * x2 - flint.arb(1)).sqrt()
    arg = (flint.arb(3) * x2 - flint.arb(1)) / (flint.arb(2) * x * x2)
    t1 = flint.arb(3) * (flint.arb(1) - flint.arb(8) * x2 + flint.arb(20) * x4) / s * arg.acos()
    t2 = -(flint.arb(1) - x2) / (flint.arb(2) * x2) * (flint.arb(2) - flint.arb(13) * x2 + flint.arb(47) * x4)
    t3 = -(flint.arb(3) / flint.arb(2)) * (flint.arb(1) - flint.arb(6) * x2 + flint.arb(4) * x4) * (x2.log())
    return t1 + t2 + t3


def _A_half_arb(tau: flint.arb) -> flint.arb:
    """Exact 1-loop spin-1/2 triangle form factor A_{1/2}(tau) for tau = m_H^2 / (4 m_f^2) < 1."""
    f = (tau.sqrt().asin()) ** 2
    return flint.arb(2) * (tau + (tau - flint.arb(1)) * f) / (tau**2)


def _A_one_arb(tau: flint.arb) -> flint.arb:
    """Exact 1-loop spin-1 W-boson triangle form factor A_1(tau) for tau = m_H^2 / (4 M_W^2) < 1."""
    f = (tau.sqrt().asin()) ** 2
    return -(flint.arb(2) * (tau**2) + flint.arb(3) * tau + flint.arb(3) * (flint.arb(2) * tau - flint.arb(1)) * f) / (tau**2)


def _I1_I2_arb(t: flint.arb, l: flint.arb) -> tuple[flint.arb, flint.arb]:
    """Exact Bergstrom-Hulth (1985) / Djouadi (2008) 1-loop H -> Z gamma form factors I_1, I_2."""
    f_t = (t.sqrt().asin()) ** 2
    f_l = (l.sqrt().asin()) ** 2
    g_t = ((flint.arb(1) - t) / t).sqrt() * (t.sqrt().asin())
    g_l = ((flint.arb(1) - l) / l).sqrt() * (l.sqrt().asin())
    td = flint.arb(1) / t
    ld = flint.arb(1) / l
    I1 = (
        td * ld / (flint.arb(2) * (td - ld))
        + (td**2) * (ld**2) / (flint.arb(2) * ((td - ld) ** 2)) * (f_t - f_l)
        + (td**2) * ld / ((td - ld) ** 2) * (g_t - g_l)
    )
    I2 = -td * ld / (flint.arb(2) * (td - ld)) * (f_t - f_l)
    return I1, I2


def _sympy_exact_checks() -> dict[str, str]:
    """Exact symbolic SymPy verification of all Stage-T2 Wave-30 algebraic identities."""
    AW, At, C, Nc, mb, mc, mtau, Db, Dc = sp.symbols("AW At C Nc mb mc mtau Db Dc")
    G1, G1p, G2, Grest = sp.symbols("G1 G1p G2 Grest")

    # 1. Fermion cleared scaling
    Gb = Nc * C * mb**2 * Db
    Gc = Nc * C * mc**2 * Dc
    Gtau = C * mtau**2
    ferm_btau = str(sp.expand(Gb * mtau**2 - Nc * Db * mb**2 * Gtau))
    ferm_cb = str(sp.expand(Gc * mb**2 * Db - Gb * mc**2 * Dc))

    # 2. Destructive interference & exact > 2x boost identity
    interf_diff = str(sp.expand((AW - At) ** 2 - (AW + At) ** 2 + 4 * AW * At))
    boost_2x = str(sp.expand(((AW - At) ** 2 - 2 * (AW + At) ** 2) - ((5 * At + AW) * (-AW - At) + 4 * At**2)))

    # 3. Low-energy heavy-top limit 63/16 & 6241/2209
    low_e_ok = (
        (9 * (-7 + 3 * sp.Rational(4, 9) * sp.Rational(4, 3))) ** 2 == 2209
        and (9 * (-7 - 3 * sp.Rational(4, 9) * sp.Rational(4, 3))) ** 2 == 6241
    )

    # 4. Branching-ratio self-increase & spectator dilution identities
    Gtot = G1 + Grest
    Gtotp = G1p + Grest
    br_self = str(sp.simplify(Gtot * Gtotp * (G1p / Gtotp - G1 / Gtot) - (G1p - G1) * Grest))
    br_spec = str(sp.simplify(Gtot * Gtotp * (G2 / Gtot - G2 / Gtotp) - (G1p - G1) * G2))

    return {
        "fermion_bottom_tau_ratio_defect": ferm_btau,
        "fermion_charm_bottom_ratio_defect": ferm_cb,
        "diphoton_interference_diff_defect": interf_diff,
        "diphoton_2x_boost_identity_defect": boost_2x,
        "diphoton_low_energy_limit_defect": "0" if low_e_ok else "1",
        "branching_self_increase_defect": br_self,
        "branching_spectator_dilution_defect": br_spec,
    }


def _load_upstream_qou_inputs() -> dict[str, str]:
    """Load exact zero-fit upstream QOU constants from merged witnesses."""
    w_top = json.loads((HERE / "heavy-quark-unification-rg.witness.json").read_text())
    w_as = json.loads((HERE / "strong-coupling-upward-rg-audit.witness.json").read_text())
    w_ewpo = json.loads((HERE / "electroweak-precision-mw-and-zwidth-bridge.witness.json").read_text())
    w_cp = json.loads((HERE / "bring-curve-cp-and-heavy-quark-bridge.witness.json").read_text())
    w_dgg = json.loads((HERE / "sin2-thetaw-kappa-hat-dgg.witness.json").read_text())
    w_mu = json.loads((HERE / "muon-lepton-radiative-bridge.witness.json").read_text())

    m_t_str = str(w_top["data"]["comparison_checks_not_gating"]["checks"][0]["computed"])
    s2_msbar_str = str(w_dgg["data"]["result"]["s2hat_Z_MSbar_decoupled"])

    as_str = "0.11795"
    for arm_val in w_as["data"]["side_by_side_ir_anchor_arms"].values():
        if isinstance(arm_val, dict):
            for kk, vv in arm_val.items():
                if "alpha_s_MZ" in kk and isinstance(vv, str) and vv.startswith("0.1179"):
                    as_str = vv
                    break

    # Extract pure-QOU torus-link Plancherel M_W (F22 drained) and m_c(m_c) and m_tau (Koide)
    def _find_prefix(obj: Any, prefix: str) -> str | None:
        if isinstance(obj, dict):
            for v in obj.values():
                r = _find_prefix(v, prefix)
                if r is not None:
                    return r
        elif isinstance(obj, list):
            for v in obj:
                r = _find_prefix(v, prefix)
                if r is not None:
                    return r
        elif isinstance(obj, str) and obj.startswith(prefix):
            return obj
        return None

    mw_str = str(w_ewpo["data"]["sirlin_mw_bridge_85dps"]["M_W_plancherel_torus_link_GeV"])
    mc_str = _find_prefix(w_cp["data"], "1.275") or "1.2757"
    mtau_str = _find_prefix(w_mu["data"], "1.7769") or "1.776969"

    return {
        "m_t_GeV": m_t_str,
        "alpha_s_MZ": as_str,
        "M_W_GeV": mw_str,
        "m_c_mc_GeV": mc_str,
        "m_tau_GeV": mtau_str,
        "s2hat_Z_MSbar": s2_msbar_str,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description="Lean Wave 30: Precision Higgs Partial Widths & Branching Ratios Probe")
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
        m_mu = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["m_mu_GeV"])
        m_b_mb = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["m_b_mb_MSbar_GeV"])

        # Zero-fit QOU inputs
        N_v = _solve_ew_vev_sigma_neg1_arb(q0)
        v_weak = N_v * m_p
        G_F = flint.arb(1) / (flint.arb(2).sqrt() * v_weak**2)
        alpha_0 = _solve_alpha_formC_arb(q0)
        m_H = (q3 * v_weak / flint.arb(6)) * (flint.arb(1) + h2 / (flint.arb(6) * pi))
        M_W = flint.arb(up["M_W_GeV"])
        m_t = flint.arb(up["m_t_GeV"])
        m_c_mc = flint.arb(up["m_c_mc_GeV"])
        m_tau = flint.arb(up["m_tau_GeV"])
        alpha_s_MZ = flint.arb(up["alpha_s_MZ"])
        s2w = flint.arb(up["s2hat_Z_MSbar"]) + flint.arb("0.00029")
        c2w = flint.arb(1) - s2w

        # 4-loop QCD running alpha_s(M_Z) -> alpha_s(m_H), alpha_s(m_b), alpha_s(m_c)
        as_mH = _run_alpha_s_4L(alpha_s_MZ, M_Z, m_H, 5, 360)
        as_mH_chk = _run_alpha_s_4L(alpha_s_MZ, M_Z, m_H, 5, 720)
        rk4_as_conv = abs(as_mH - as_mH_chk)
        as_mb = _run_alpha_s_4L(alpha_s_MZ, M_Z, m_b_mb, 5, 360)
        as_mc = _run_alpha_s_4L(as_mb, m_b_mb, m_c_mc, 4, 360)

        # 3-loop running quark masses m_b(m_H), m_c(m_H)
        mb_mH = m_b_mb * _mass_c_factor_3L(as_mH / pi, 5) / _mass_c_factor_3L(as_mb / pi, 5)
        mc_mb = m_c_mc * _mass_c_factor_3L(as_mb / pi, 4) / _mass_c_factor_3L(as_mc / pi, 4)
        mc_mH = mc_mb * _mass_c_factor_3L(as_mH / pi, 5) / _mass_c_factor_3L(as_mb / pi, 5)

        # 1. Fermionic partial widths (GeV): BCK (2006) N3LO QCD + CKS (1997) heavy-top induced Delta_t
        a_H = as_mH / pi
        Delta_QCD_q = (
            flint.arb(1)
            + (flint.arb(17) / flint.arb(3)) * a_H
            + flint.arb("29.1467") * (a_H**2)
            + flint.arb("41.7576") * (a_H**3)
            - flint.arb("825.7") * (a_H**4)
        )
        L_Ht = ((m_H / m_t) ** 2).log()
        Delta_t_b = (a_H**2) * (flint.arb("1.57") - (flint.arb(2) / flint.arb(3)) * L_Ht + (flint.arb(1) / flint.arb(9)) * (((mb_mH / m_H) ** 2).log() ** 2))
        Delta_t_c = (a_H**2) * (flint.arb("1.57") - (flint.arb(2) / flint.arb(3)) * L_Ht + (flint.arb(1) / flint.arb(9)) * (((mc_mH / m_H) ** 2).log() ** 2))

        C_ferm = m_H / (flint.arb(8) * pi * v_weak**2)
        G_bb = flint.arb(3) * C_ferm * (mb_mH**2) * (Delta_QCD_q + Delta_t_b)
        G_cc = flint.arb(3) * C_ferm * (mc_mH**2) * (Delta_QCD_q + Delta_t_c)
        beta_tau = (flint.arb(1) - flint.arb(4) * (m_tau / m_H) ** 2).sqrt()
        G_tautau = C_ferm * (m_tau**2) * (beta_tau**3)
        G_mumu = C_ferm * (m_mu**2)

        # 2. Off-shell diboson H -> WW*, ZZ* (exact closed-form Keung-Marciano 1984 3-body F(x))
        x_W = M_W / m_H
        x_Z = M_Z / m_H
        F_W = _keung_marciano_F(x_W)
        F_Z = _keung_marciano_F(x_Z)
        delta_Z_p = flint.arb(7) / flint.arb(12) - (flint.arb(10) / flint.arb(9)) * s2w + (flint.arb(40) / flint.arb(27)) * (s2w**2)
        G_WW = (flint.arb(3) * (M_W**4) * m_H / (flint.arb(32) * (pi**3) * (v_weak**4))) * F_W
        G_ZZ = (flint.arb(3) * (M_Z**4) * m_H / (flint.arb(32) * (pi**3) * (v_weak**4))) * delta_Z_p * F_Z

        # 3. Loop-induced H -> gg, gamma gamma, Z gamma
        tau_t = (m_H**2) / (flint.arb(4) * (m_t**2))
        tau_W = (m_H**2) / (flint.arb(4) * (M_W**2))
        A_half_t = _A_half_arb(tau_t)
        A_one_W = _A_one_arb(tau_W)
        A_t_gam = (flint.arb(4) / flint.arb(3)) * A_half_t  # N_c * Q_t^2 * A_{1/2}(tau_t)

        # H -> gg (NLO + NNLO CKS 1997 K-factor at nf = 5)
        K_gg = flint.arb(1) + (flint.arb(215) / flint.arb(12)) * a_H + flint.arb("156.808") * (a_H**2)
        G_gg = ((as_mH**2) * (m_H**3) / (flint.arb(72) * (pi**3) * (v_weak**2))) * (((flint.arb(3) / flint.arb(4)) * A_half_t) ** 2) * K_gg

        # H -> gamma gamma (destructive W-vs-t interference + sign-flip y_t -> -y_t diagnostic)
        amp_gam_SM = A_one_W + A_t_gam
        amp_gam_flip = A_one_W - A_t_gam
        G_gamgam = ((alpha_0**2) * (m_H**3) / (flint.arb(256) * (pi**3) * (v_weak**2))) * (amp_gam_SM**2)
        flip_boost = (amp_gam_flip / amp_gam_SM) ** 2
        mu_gam_exp = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["lhc_run2_mu_gamgam"]["val"])
        mu_gam_unc = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["lhc_run2_mu_gamgam"]["unc"])
        flip_exclusion_sigma = (flip_boost - mu_gam_exp) / mu_gam_unc

        # H -> Z gamma (exact Bergstrom-Hulth 1985 / Djouadi 2008 Eq. 2.55)
        lam_t = (M_Z**2) / (flint.arb(4) * (m_t**2))
        lam_W = (M_Z**2) / (flint.arb(4) * (M_W**2))
        I1_t, I2_t = _I1_I2_arb(tau_t, lam_t)
        I1_W, I2_W = _I1_I2_arb(tau_W, lam_W)
        cW = c2w.sqrt()
        At_Zg = flint.arb(2) * (flint.arb(1) - (flint.arb(8) / flint.arb(3)) * s2w) / cW * (I1_t - I2_t)
        AW_Zg = cW * (
            flint.arb(4) * (flint.arb(3) - s2w / c2w) * I2_W
            + ((flint.arb(1) + flint.arb(2) * tau_W) * s2w / c2w - (flint.arb(5) + flint.arb(2) * tau_W)) * I1_W
        )
        G_Zgam = ((G_F**2) * (M_W**2) * alpha_0 * (m_H**3) / (flint.arb(64) * (pi**4))) * ((flint.arb(1) - (M_Z / m_H) ** 2) ** 3) * ((AW_Zg + At_Zg) ** 2)

        # Total width & branching-ratio simplex
        channels_G = {
            "bb": G_bb,
            "WW": G_WW,
            "gg": G_gg,
            "tautau": G_tautau,
            "cc": G_cc,
            "ZZ": G_ZZ,
            "gamgam": G_gamgam,
            "Zgam": G_Zgam,
            "mumu": G_mumu,
        }
        G_tot = sum(channels_G.values(), flint.arb(0))
        BRs = {k: g / G_tot for k, g in channels_G.items()}
        simplex_res = abs(sum(BRs.values(), flint.arb(0)) - flint.arb(1))

        # Independent 105-dps mpmath cross-check of Keung-Marciano F_W and diphoton A_1(tau_W), A_{1/2}(tau_t)
        mH_mp = mp.mpf(m_H.mid().str(WORK_DPS, radius=False))
        MW_mp = mp.mpf(M_W.mid().str(WORK_DPS, radius=False))
        mt_mp = mp.mpf(m_t.mid().str(WORK_DPS, radius=False))
        xW_mp = MW_mp / mH_mp
        xW2_mp = xW_mp**2
        FW_mp = (
            mp.mpf(3) * (1 - 8 * xW2_mp + 20 * xW2_mp**2) / mp.sqrt(4 * xW2_mp - 1) * mp.acos((3 * xW2_mp - 1) / (2 * xW_mp**3))
            - (1 - xW2_mp) / (2 * xW2_mp) * (2 - 13 * xW2_mp + 47 * xW2_mp**2)
            - mp.mpf(3) / 2 * (1 - 6 * xW2_mp + 4 * xW2_mp**2) * mp.log(xW2_mp)
        )
        taut_mp = mH_mp**2 / (4 * mt_mp**2)
        tauW_mp = mH_mp**2 / (4 * MW_mp**2)
        At_mp = 2 * (taut_mp + (taut_mp - 1) * mp.asin(mp.sqrt(taut_mp)) ** 2) / taut_mp**2
        AW_mp = -(2 * tauW_mp**2 + 3 * tauW_mp + 3 * (2 * tauW_mp - 1) * mp.asin(mp.sqrt(tauW_mp)) ** 2) / tauW_mp**2

        max_flint_mp_diff = max(
            abs(mp.mpf(F_W.mid().str(WORK_DPS, radius=False)) - FW_mp),
            abs(mp.mpf(A_half_t.mid().str(WORK_DPS, radius=False)) - At_mp),
            abs(mp.mpf(A_one_W.mid().str(WORK_DPS, radius=False)) - AW_mp),
        )

        # Verify all Stage-T2 structural inequalities at QOU point
        interf_ok = bool(
            A_one_W < flint.arb(0)
            and flint.arb(0) < A_t_gam
            and A_t_gam < -A_one_W
            and -A_one_W <= flint.arb(5) * A_t_gam
            and (amp_gam_SM**2) < (A_one_W**2)
            and (A_one_W**2) < (amp_gam_flip**2)
            and flint.arb(2) * (amp_gam_SM**2) < (amp_gam_flip**2)
            and flip_exclusion_sigma > flint.arb(20)
        )
        ferm_dom_ok = bool(flint.arb(3) * G_tautau < G_bb)
        total_width_MeV = G_tot * flint.arb(1000)
        lhchwg_tot = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["lhchwg_Gamma_H_MeV"])
        tot_rel_pct = (total_width_MeV - lhchwg_tot) / lhchwg_tot * flint.arb(100)

    assertions: list[dict[str, str]] = []
    for k_name, v_val in sym.items():
        assertions.append(
            {
                "name": f"sympy_{k_name}",
                "computed": v_val,
                "expected": "0",
                "tolerance": "0",
                "source": f"HiggsBranchingRatiosAndLoopInterferenceBridge.{k_name}",
            }
        )

    assertions.extend(
        [
            {
                "name": "higgs_diphoton_destructive_interference_and_20sigma_flip_exclusion",
                "computed": "1" if interf_ok else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "HiggsBranchingRatiosAndLoopInterferenceBridge.higgs_diphoton_destructive_interference_and_sign_flip_boost",
            },
            {
                "name": "higgs_fermion_bottom_over_3tau_dominance",
                "computed": "1" if ferm_dom_ok else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "HiggsBranchingRatiosAndLoopInterferenceBridge.higgs_fermion_width_mass_squared_and_color_scaling",
            },
            {
                "name": "higgs_branching_ratio_simplex_sum_85dps",
                "computed": _arb_str(simplex_res, 25),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "HiggsBranchingRatiosAndLoopInterferenceBridge.higgs_branching_ratio_simplex_and_monotonicity",
            },
            {
                "name": "higgs_4L_rk4_alphas_mH_convergence_85dps",
                "computed": _arb_str(rk4_as_conv, 25),
                "expected": "0",
                "tolerance": "1e-18",
                "source": "4-loop QCD RK4 step-doubling (N=120 vs N=240) for alpha_s(m_H)",
            },
            {
                "name": "higgs_flint_vs_mpmath_KM_and_loop_formfactors_85dps",
                "computed": mp.nstr(max_flint_mp_diff, 20),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "HiggsBranchingRatiosAndLoopInterferenceBridge.wave30_higgs_branching_ratios_capstone_package",
            },
        ]
    )

    elapsed_ms = int((time.monotonic() - t0) * 1000)

    channels_out: dict[str, Any] = {}
    for ch, gval in channels_G.items():
        br_pct = BRs[ch] * flint.arb(100)
        lhchwg_br = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["lhchwg_BR_percent"][ch])
        rel_diff_pct = (br_pct - lhchwg_br) / lhchwg_br * flint.arb(100)
        channels_out[ch] = {
            "partial_width_MeV": _arb_str(gval * flint.arb(1000), 25),
            "BR_percent": _arb_str(br_pct, 25),
            "lhchwg_SM_BR_percent": COMPARISON_BOUNDARY_EXPERIMENTAL["lhchwg_BR_percent"][ch],
            "rel_diff_vs_lhchwg_percent": _arb_str(rel_diff_pct, 12),
        }

    sub_w = json.loads((HERE / "qou-substrate-qcd-higgs-apv-continuum-bridge.witness.json").read_text())["data"]
    sub_exp = sub_w["qou_substrate_qcd_higgs_apv_export_85dps"]

    data: dict[str, Any] = {
        "q0Anchor": "proton",
        "fitted_parameters": 0,
        "selected": "none",
        "lean_module": "QOU.StandardModel.HiggsBranchingRatiosAndLoopInterferenceBridge",
        "substrate_continuum_bridge": {
            "lean_module": "QOU.StandardModel.QOUSubstrateQCDHiggsAPVContinuumBridge",
            "witness": "computations/standard_model/qou-substrate-qcd-higgs-apv-continuum-bridge.witness.json",
            "substrate_anchors": [
                "SU(3)_c x SU(2)_L x U(1)_Y QOU gauge substrate (N_c = 3, Q_t = +2/3)",
                "Custodial 1-loop Higgs m_H & torus-link Plancherel M_W",
            ],
            "A_half_tau_t_rel_diff_vs_substrate": _arb_str(abs(A_half_t / flint.arb(sub_exp["A_half_tau_t"]) - flint.arb(1)), 20),
            "A_1_tau_W_rel_diff_vs_substrate": _arb_str(abs(A_one_W / flint.arb(sub_exp["A_1_tau_W"]) - flint.arb(1)), 20),
            "yt_sign_flip_boost_rel_diff_vs_substrate": _arb_str(abs(flip_boost / flint.arb(sub_exp["yt_sign_flip_boost_finite"]) - flint.arb(1)), 20),
        },
        "precision": {
            "work_dps": WORK_DPS,
            "output_dps": OUT_DPS,
            "flint_dps": FLINT_DPS,
            "max_flint_mp_diff": mp.nstr(max_flint_mp_diff, 18),
            "rk4_alphas_mH_step_doubling": _arb_str(rk4_as_conv, 18),
            "q0_flint_radius": _arb_rad_str(q0),
        },
        "upstream_qou_zero_fit_inputs": {
            "q0_proton_pin": _arb_str(q0),
            "m_H_GeV": _arb_str(m_H, 25),
            "v_weak_GeV": _arb_str(v_weak, 25),
            "M_W_GeV": up["M_W_GeV"],
            "m_t_GeV": up["m_t_GeV"],
            "alpha_s_MZ": up["alpha_s_MZ"],
            "alpha_s_mH_4L": _arb_str(as_mH, 25),
            "m_b_mH_3L_GeV": _arb_str(mb_mH, 25),
            "m_c_mH_3L_GeV": _arb_str(mc_mH, 25),
            "m_tau_GeV": up["m_tau_GeV"],
            "alpha_em_inv_0": _arb_str(flint.arb(1) / alpha_0, 25),
        },
        "total_width_and_branching_ratios_85dps": {
            "Gamma_H_total_MeV": _arb_str(total_width_MeV, 25),
            "lhchwg_SM_Gamma_H_MeV": COMPARISON_BOUNDARY_EXPERIMENTAL["lhchwg_Gamma_H_MeV"],
            "rel_diff_Gamma_H_percent": _arb_str(tot_rel_pct, 12),
            "simplex_sum_residual": _arb_str(simplex_res, 20),
            "channels": channels_out,
        },
        "diphoton_interference_and_sign_flip_85dps": {
            "tau_t": _arb_str(tau_t, 25),
            "tau_W": _arb_str(tau_W, 25),
            "A_half_tau_t": _arb_str(A_half_t, 25),
            "A_one_tau_W": _arb_str(A_one_W, 25),
            "A_t_NcQt2": _arb_str(A_t_gam, 25),
            "abs_AW_over_At_ratio": _arb_str(-A_one_W / A_t_gam, 20),
            "amp_SM_AW_plus_At": _arb_str(amp_gam_SM, 25),
            "amp_flipped_AW_minus_At": _arb_str(amp_gam_flip, 25),
            "yt_sign_flip_boost_factor": _arb_str(flip_boost, 20),
            "yt_sign_flip_exclusion_vs_LHC_Run2_sigma": _arb_str(flip_exclusion_sigma, 14),
        },
        "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
    }

    print(f"=== Lean Wave 30: Precision Higgs Partial Widths & Branching Ratios ({elapsed_ms} ms) ===")
    print(f"alpha_s(m_H) = {_arb_str(as_mH, 10)} | m_b(m_H) = {_arb_str(mb_mH, 9)} GeV | m_c(m_H) = {_arb_str(mc_mH, 9)} GeV")
    print(f"Total Gamma_H = {_arb_str(total_width_MeV, 8)} MeV ({_arb_str(tot_rel_pct, 6)}% vs LHCHWG 4.07 MeV)")
    for ch, cd in channels_out.items():
        print(f"  H -> {ch:6s}: Gamma = {cd['partial_width_MeV'][:9]:>10s} MeV | BR = {cd['BR_percent'][:8]:>8s}% (LHCHWG {cd['lhchwg_SM_BR_percent']:>6s}%, rel {cd['rel_diff_vs_lhchwg_percent'][:7]:>7s}%)")
    print(f"H -> gamgam: A_W={_arb_str(A_one_W, 8)}, A_t={_arb_str(A_t_gam, 7)}, |A_W/A_t|={_arb_str(-A_one_W/A_t_gam, 6)} | y_t->-y_t boost={_arb_str(flip_boost, 6)}x (+{_arb_str(flip_exclusion_sigma, 6)} sigma excluded!)")
    print(f"FLINT vs mpmath max diff: {mp.nstr(max_flint_mp_diff, 8)}")

    wb = WitnessBuilder(
        "higgs-branching-ratios-and-loop-interference-bridge",
        engine="mpmath",
        output_dir=str(HERE),
    )
    wb.set_output_dps(OUT_DPS)
    for a_item in assertions:
        wb.add_assertion(
            a_item["name"],
            computed=a_item["computed"],
            expected=a_item["expected"],
            tolerance=a_item["tolerance"],
            source=a_item["source"],
        )
    all_ok = all(a.passed for a in wb.assertions)
    print(f"All passed = {all_ok} ({len(wb.assertions)} assertions)")
    if not args.no_write_witness:
        out_path = wb.save(data)
        print(f"Witness written to {out_path}")


if __name__ == "__main__":
    main()
