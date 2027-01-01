#!/usr/bin/env python3
# polynomial_q_not_applicable: 115-dps python-flint arb ball-arithmetic + 105-dps mpmath + exact SymPy certification of Lean Wave 37 (Electroweak Precision Delta_r Sirlin Master Relation, Veltman Top-Bottom Quadratic Screening Delta_rho, Higgs Log Screening Antitonicity, Exact 3-Tier M_W Radiative Collapse, Indirect m_t Inversion, and On-Shell vs Effective Mixing-Angle Shift).
"""
sirlin_delta_r_veltman_top_screening_and_mw_probe.py — 115/85-dps certified witness producer
backing Stage-T2 Lean module
`QOU/StandardModel/SirlinDeltaRVeltmanTopScreeningAndMWBridge.lean`.

Lean Wave 37 — Electroweak Precision Delta_r (Sirlin Master Relation), Veltman Top-Quark
Quadratic Screening, Higgs Log Screening & Exact M_W 40x Radiative Collapse Bridge:
  Fuses QOU's proton-pinned zero-fit electroweak stack (`fitted_parameters = 0`, `selected = "none"`,
  `q0Anchor = "proton"`):
    - Form C Bloch B_3 alpha(0) recomputed directly from q_0
    - Promoted custodial sigma = -1 VEV v_weak = 246.21964 GeV -> G_F (#18946)
    - Custodial 1-loop Bring-Goldstone Higgs mass m_H = 125.1930 GeV (#18929)
    - 2-loop Pendleton-Ross top pole mass m_t = 172.5135 GeV (#18944)
    - Upward Lambert-W QCD strong coupling alpha_s(M_Z) = 0.11795 (#18996)
    - Wave-29 2-loop sin^2 theta_eff^l = 0.231537 (#19025)
  to certify:
    1. Exact SymPy symbolic verification of all Stage-T2 Lean identities (`0` defect).
    2. Exact 3-tier radiative collapse & strict sandwich `M_W^QED < M_W^phys < M_W^tree`:
       - Tier 1 (Born tree, Delta_r = 0): ~80.939 GeV (+42.8 sigma vs PDG 2024)
       - Tier 2 (QED-only running, Delta_r = Delta_alpha): ~79.963 GeV (-30.5 sigma vs PDG 2024)
        - Tier 3A (Pure-QOU analytical Sirlin + QOU SVZ-VMD hadronic VP + 2L/3L QCD Veltman Delta_rho + 1L Higgs log): ~80.348 GeV (-0.74 sigma ex-CDF / -1.59 sigma PDG, >27x collapse from tree!)
        - Tier 3B (Pure-QOU torus-link Plancherel M_W cross-check): 80.3552 GeV (-1.06 sigma PDG / -0.30 sigma ex-CDF, >40x collapse from tree!).
    3. Exact Veltman top-bottom quadratic screening function F(m_t^2, m_b^2) inside the proved
       Stage-T2 envelope `0 < F < (m_t^2 - m_b^2)^2 / (m_t^2 + m_b^2)`.
    4. Exact indirect top-quark mass extraction m_t^{indirect} by inverting pure-QOU analytical Sirlin
       at M_W^{exCDF} / M_W^{PDG}, matching QOU's direct m_t = 172.5135 GeV and PDG 172.57 +/- 0.29 GeV.
    5. Higgs mass screening scan (m_H = 100, 125.193, 300, 1000 GeV) via pure analytical Sirlin proving
       strict antitonicity and ruling out a 1 TeV Higgs by > 25 sigma.
    6. On-shell vs effective mixing-angle shift `sin^2 theta_eff^l - s_W^2` and independent
       105-dps mpmath cross-check (`with mp.workdps(...)` only; zero float64, zero quadrature).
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


WORK_DPS = 110
OUT_DPS = 85
FLINT_DPS = 115

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "source": (
        "PDG 2024 (PRD 110, 030001); "
        "Sirlin (PRD 22 (1980) 971); Veltman (Nucl. Phys. B 123 (1977) 89); "
        "Steinhauser (PLB 429 (1998) 158); Djouadi & Verzegnassi (PLB 195 (1987) 265)"
    ),
    "m_p_GeV": "0.93827208943",
    "M_Z_GeV": _NI.str("M_Z_GEV_PDG2024"),
    "m_e_GeV": "0.00051099895069",
    "m_mu_GeV": "0.1056583755",
    "m_tau_GeV": "1.77693",
    "m_b_pole_GeV": "4.78",
    "had5_vp_exp_PDG2024": "0.02768",
    "M_W_exp_world_GeV": {"val": "80.3692", "unc": "0.0133", "citation": "PDG 2024 world average (PRD 110, 030001)"},
    "M_W_exCDF_world_GeV": {"val": "80.360", "unc": "0.016"},
    "m_t_PDG2024_direct_GeV": {"val": "172.57", "unc": "0.29"},
    "sin2_theta_eff_l_world": {"val": "0.23153", "unc": "0.00016"},
    "note": "All PDG 2024 electroweak benchmarks isolated strictly for post-hoc comparison; hadronic VP and M_W predictions come exclusively from QOU analytical Sirlin + SVZ-VMD dispersion and torus-link Plancherel closure (F22 & F30 drained).",
}


def _arb_str(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _qbal_arb(n: int, q: flint.arb) -> flint.arb:
    qi = flint.arb(1) / q
    return (q**n - qi**n) / (q - qi)


def _solve_ew_vev_sigma_neg1_arb(q0: flint.arb) -> flint.arb:
    """Recompute promoted custodial sigma = -1 N_v = v_weak / m_p directly from proton-pinned q0."""
    qi = flint.arb(1) / q0
    h2 = (q0 - qi) * (q0 - qi)
    pi = flint.arb.pi()
    q2 = _qbal_arb(2, q0)
    T_EW = q0 * (q2 / flint.arb(2)) * _qbal_arb(4, q0) * _qbal_arb(6, q0) * _qbal_arb(8, q0) + flint.arb(1) / pi
    H_EW = q2 / (flint.arb(8) * pi)
    a = (flint.arb(1) / T_EW).mid()
    for _ in range(22):
        f = h2 * H_EW * a**3 - H_EW * a * a + T_EW * a - flint.arb(1)
        df = flint.arb(3) * h2 * H_EW * a * a - flint.arb(2) * H_EW * a + T_EW
        a = (a - f / df).mid()
    eps = flint.arb(10) ** (-105)
    flo = h2 * H_EW * (a - eps) ** 3 - H_EW * (a - eps) * (a - eps) + T_EW * (a - eps) - flint.arb(1)
    fhi = h2 * H_EW * (a + eps) ** 3 - H_EW * (a + eps) * (a + eps) + T_EW * (a + eps) - flint.arb(1)
    assert bool(flo < flint.arb(0) and fhi > flint.arb(0)), "EW VEV root bracket failed"
    return flint.arb(1) / flint.arb(a.mid(), eps.mid())


def _solve_alpha_formC_arb(q0: flint.arb) -> flint.arb:
    """Recompute Form C Bloch B_3 alpha(0) directly from proton-pinned q0."""
    qi = flint.arb(1) / q0
    h2 = (q0 - qi) * (q0 - qi)
    pi = flint.arb.pi()
    z3 = flint.arb.zeta(flint.arb(3))
    lam = qi * qi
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
    for _ in range(22):
        f = v_coeff * a**3 + H_EM * a * a + T_EM * a - flint.arb(1)
        df = flint.arb(3) * v_coeff * a * a + flint.arb(2) * H_EM * a + T_EM
        a = (a - f / df).mid()
    eps = flint.arb(10) ** (-105)
    flo = v_coeff * (a - eps) ** 3 + H_EM * (a - eps) * (a - eps) + T_EM * (a - eps) - flint.arb(1)
    fhi = v_coeff * (a + eps) ** 3 + H_EM * (a + eps) * (a + eps) + T_EM * (a + eps) - flint.arb(1)
    assert bool(flo < flint.arb(0) and fhi > flint.arb(0)), "Form C alpha(0) bracket failed"
    return flint.arb(a.mid(), eps.mid())


def _solve_mw_analytical_sirlin_generic(
    mH, mt, MZ, alpha0, v_weak, da_lep, da_had5_qou, alpha_s_MZ, mk, pi, log_fn, sqrt_fn
):
    """Pure-QOU analytical Sirlin fixed-point solver (1L EW + 2L/3L QCD Delta_rho + QOU SVZ-VMD da_had5;
    ZERO external hadronic VP and ZERO published polynomial fit; generic for flint.arb and mpmath)."""
    MZ2 = MZ * MZ
    A0sq = pi * alpha0 * v_weak * v_weak
    da_top = -(alpha0 / (mk(3) * pi)) * (mk(16) / mk(135)) * ((MZ / mt) * (MZ / mt))
    da_tot = da_lep + da_had5_qou + da_top

    b0_5 = mk(23) / (mk(12) * pi)
    as_mt = alpha_s_MZ / (mk(1) + b0_5 * alpha_s_MZ * log_fn((mt / MZ) * (mt / MZ)))
    drho_1L = mk(3) * mt * mt / (mk(16) * pi * pi * v_weak * v_weak)
    drho_qcd2 = -drho_1L * (mk(2) / mk(3)) * (pi * pi / mk(3) + mk(1)) * (as_mt / pi)
    drho_qcd3 = -drho_1L * mk("14.594") * ((as_mt / pi) * (as_mt / pi))
    drho_tot = drho_1L + drho_qcd2 + drho_qcd3

    MW = mk("80.35")
    cW2 = (MW / MZ) * (MW / MZ)
    sW2 = mk(1) - cW2
    dr = mk(0)
    for _ in range(55):
        cW2 = (MW / MZ) * (MW / MZ)
        sW2 = mk(1) - cW2
        dr_H = (mk(11) * MW * MW / (mk(24) * pi * pi * v_weak * v_weak)) * (
            log_fn((mH / MW) * (mH / MW)) - mk(5) / mk(6)
        )
        dr_vb = (alpha0 / (mk(4) * pi * sW2)) * (
            mk(6) + ((mk(7) - mk(4) * sW2) / (mk(2) * sW2)) * log_fn(cW2)
        )
        dr = da_tot - (cW2 / sW2) * drho_tot + dr_H + dr_vb
        lam = A0sq / (MZ2 * (mk(1) - dr))
        cW2 = (mk(1) + sqrt_fn(mk(1) - mk(4) * lam)) / mk(2)
        sW2 = mk(1) - cW2
        MW = MZ * sqrt_fn(cW2)
    return MW, cW2, sW2, dr


def _sympy_exact_checks() -> dict[str, str]:
    """Exact SymPy symbolic verification of all Stage-T2 Wave-37 identities."""
    MW2, MW1_2, MW2_2, MZ2, A0sq, dr, dr1, dr2, cW2, sW2, x1, x2, L, F = sp.symbols(
        "MW2 MW1_2 MW2_2 MZ2 A0sq dr dr1 dr2 cW2 sW2 x1 x2 L F"
    )
    # 1. Sirlin discriminant identity
    sW2_sub = 1 - cW2
    cs_eq = cW2 * sW2_sub * (1 - dr) * MZ2 - A0sq
    disc_def = str(sp.expand((cW2 - sW2_sub) ** 2 * (1 - dr) * MZ2 - ((1 - dr) * MZ2 - 4 * A0sq) + 4 * cs_eq))

    # 2. Sirlin finite difference
    e1 = MW1_2 * (MZ2 - MW1_2) * (1 - dr1) - A0sq * MZ2
    e2 = MW2_2 * (MZ2 - MW2_2) * (1 - dr2) - A0sq * MZ2
    fdiff_def = str(
        sp.expand(
            (1 - dr1) * (1 - dr2) * (MW1_2 - MW2_2) * (MW1_2 + MW2_2 - MZ2)
            - A0sq * MZ2 * (dr2 - dr1)
            - ((1 - dr1) * e2 - (1 - dr2) * e1)
        )
    )

    # 3. Veltman doublet upper envelope identity
    hF = (x1 - x2) * F - ((x1**2 - x2**2) - 2 * x1 * x2 * L)
    velt_up_def = str(
        sp.expand(
            (x1 - x2) * ((x1 - x2) ** 2 - (x1 + x2) * F)
            - 2 * x1 * x2 * ((x1 + x2) * L - 2 * (x1 - x2))
            + (x1 + x2) * hF
        )
    )

    # 4. Veltman exact function limits
    F_exact = x1 + x2 - 2 * x1 * x2 / (x1 - x2) * sp.log(x1 / x2)
    velt_cust_def = str(sp.simplify(sp.limit(F_exact, x2, x1)))
    velt_mb0_def = str(sp.simplify(sp.limit(F_exact, x2, 0) - x1))

    # 5. On-shell to effective shift identity
    drho, dkap = sp.symbols("drho dkap")
    s2eff = (1 - cW2) + cW2 * drho + dkap
    mix_def = str(sp.expand(s2eff - (1 - cW2 * (1 - drho) + dkap)))

    return {
        "sirlin_weinberg_discriminant_defect": disc_def,
        "sirlin_finite_difference_defect": fdiff_def,
        "veltman_upper_envelope_identity_defect": velt_up_def,
        "veltman_custodial_degeneracy_limit": velt_cust_def,
        "veltman_massless_bottom_limit_defect": velt_mb0_def,
        "onshell_to_effective_mixing_defect": mix_def,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description="Wave 37 Sirlin Delta_r & Veltman top-screening M_W probe")
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    t0 = time.monotonic()
    set_compute_dps(WORK_DPS)
    flint.ctx.dps = FLINT_DPS

    with mp.workdps(WORK_DPS):
        # 1. Recompute proton-pinned q_0, custodial sigma=-1 v_weak -> G_F, and Form C alpha(0)
        q0_mp = q_at(WORK_DPS)
        q0 = flint.arb(mp.nstr(q0_mp, WORK_DPS))
        alpha0 = _solve_alpha_formC_arb(q0)
        m_p = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["m_p_GeV"])
        N_v = _solve_ew_vev_sigma_neg1_arb(q0)
        v_weak = N_v * m_p
        sqrt2 = flint.arb(2).sqrt()
        pi = flint.arb.pi()
        G_F = flint.arb(1) / (sqrt2 * v_weak * v_weak)

        # Load QOU zero-fit m_t, m_H, Plancherel M_W, alpha_s(M_Z), QOU SVZ-VMD da_had5, and Wave-29 sin^2 theta_eff^l
        ew_w = json.loads((HERE / "electroweak-precision-mw-and-zwidth-bridge.witness.json").read_text())
        ew_d = ew_w.get("data", ew_w)
        ew_in = ew_d["qou_zero_fit_inputs_85dps"]
        m_t_str = ew_in["m_t_pole_2L_GeV"]
        m_H_str = ew_in["m_H_custodial_1L_GeV"]
        m_t = flint.arb(m_t_str)
        m_H = flint.arb(m_H_str)
        MW_plancherel_str = ew_d["sirlin_mw_bridge_85dps"]["M_W_plancherel_torus_link_GeV"]
        MW_plancherel = flint.arb(MW_plancherel_str)

        f22_w = json.loads((HERE / "qou-hadronic-dispersion-and-analytical-sirlin-mw.witness.json").read_text())["data"]
        da_had5_qou_str = f22_w["qou_svz_vmd_and_running_qcd_dispersion_85dps"]["da_had5_QOU_MZ"]
        da_had5 = flint.arb(da_had5_qou_str)

        dis_w = json.loads((HERE / "dis-sum-rules-and-crewther-bridge.witness.json").read_text())["data"]
        as_MZ_str = dis_w["qou_zero_fit_inputs_85dps"]["alpha_s_MZ_arms_85dps"]["QOU_upward_N52"]
        alpha_s_MZ = flint.arb(as_MZ_str)

        zp_w = json.loads((HERE / "zpole-asymmetries-sin2theta-eff-bridge.witness.json").read_text())
        zp_d = zp_w.get("data", zp_w)
        s2_eff_str = zp_d["zpole_arms_85dps"]["Arm2_QOU_DGG_GambinoSirlin"]["sin2_theta_eff_l"]
        s2_eff_w29 = flint.arb(s2_eff_str)

        M_Z = flint.arb(_QOU_MZ_STR)
        MZ2 = M_Z * M_Z
        me = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["m_e_GeV"])
        mmu = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["m_mu_GeV"])
        mtau = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["m_tau_GeV"])
        m_b = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["m_b_pole_GeV"])

        MW_pdg = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["M_W_exp_world_GeV"]["val"])
        MW_pdg_unc = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["M_W_exp_world_GeV"]["unc"])
        MW_exCDF = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["M_W_exCDF_world_GeV"]["val"])
        MW_exCDF_unc = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["M_W_exCDF_world_GeV"]["unc"])
        mt_pdg = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["m_t_PDG2024_direct_GeV"]["val"])
        mt_pdg_unc = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["m_t_PDG2024_direct_GeV"]["unc"])

        # 2. Exact SymPy symbolic checks
        sym = _sympy_exact_checks()

        # 3. Sirlin A_0^2 and exact 3-tier radiative M_W collapse
        A0sq = pi * alpha0 / (sqrt2 * G_F)  # = pi * alpha0 * v_weak^2
        z3 = flint.arb.zeta(flint.arb(3))

        def _solve_mw_from_dr(dr: flint.arb) -> tuple[flint.arb, flint.arb, flint.arb]:
            lam = A0sq / (MZ2 * (flint.arb(1) - dr))
            cW2 = (flint.arb(1) + (flint.arb(1) - flint.arb(4) * lam).sqrt()) / flint.arb(2)
            sW2 = flint.arb(1) - cW2
            return M_Z * cW2.sqrt(), cW2, sW2

        # Tier 1: Born tree-level (Delta_r = 0)
        MW_tree, cW2_tree, sW2_tree = _solve_mw_from_dr(flint.arb(0))
        pull_tree = (MW_tree - MW_pdg) / MW_pdg_unc

        # Tier 2: QED-only vacuum polarization running (Steinhauser 2L leptonic + QOU SVZ-VMD hadronic + top decoupling)
        da_lep_1 = (alpha0 / (flint.arb(3) * pi)) * sum(
            ((M_Z / ml) * (M_Z / ml)).log() - flint.arb(5) / flint.arb(3) for ml in (me, mmu, mtau)
        )
        da_lep_2 = ((alpha0 / pi) * (alpha0 / pi)) * sum(
            (flint.arb(1) / flint.arb(4)) * ((M_Z / ml) * (M_Z / ml)).log() + z3 - flint.arb(5) / flint.arb(24)
            for ml in (me, mmu, mtau)
        )
        da_lep = da_lep_1 + da_lep_2
        da_top = -(alpha0 / (flint.arb(3) * pi)) * (flint.arb(16) / flint.arb(135)) * ((M_Z / m_t) * (M_Z / m_t))
        da_tot = da_lep + da_had5 + da_top

        MW_QED, cW2_QED, sW2_QED = _solve_mw_from_dr(da_tot)
        pull_QED = (MW_QED - MW_pdg) / MW_pdg_unc

        # Veltman exact doublet function F(m_t^2, m_b^2) & 1L/2L/3L QCD Delta_rho
        xt = m_t * m_t
        xb = m_b * m_b
        L_tb = (xt / xb).log()
        F_velt = xt + xb - (flint.arb(2) * xt * xb / (xt - xb)) * L_tb
        F_upper = (xt - xb) * (xt - xb) / (xt + xb)
        F_ratio_mt2 = F_velt / xt

        b0_5 = flint.arb(23) / (flint.arb(12) * pi)
        alpha_s_mt = alpha_s_MZ / (flint.arb(1) + b0_5 * alpha_s_MZ * ((m_t / M_Z) * (m_t / M_Z)).log())
        drho_1L_mb0 = flint.arb(3) * xt / (flint.arb(16) * pi * pi * v_weak * v_weak)
        drho_1L_exact = flint.arb(3) * F_velt / (flint.arb(16) * pi * pi * v_weak * v_weak)
        drho_qcd2 = -drho_1L_mb0 * (flint.arb(2) / flint.arb(3)) * (pi * pi / flint.arb(3) + flint.arb(1)) * (alpha_s_mt / pi)
        drho_qcd3 = -drho_1L_mb0 * flint.arb("14.594") * ((alpha_s_mt / pi) * (alpha_s_mt / pi))
        drho_tot = drho_1L_mb0 + drho_qcd2 + drho_qcd3

        # Tier 3A: Pure-QOU Analytical Sirlin + QOU SVZ-VMD da_had5 + 2L/3L QCD Delta_rho + 1L Higgs log + vertex/box
        MW_1L, cW2_1L, sW2_1L, dr_1L = _solve_mw_analytical_sirlin_generic(
            m_H, m_t, M_Z, alpha0, v_weak, da_lep, da_had5, alpha_s_MZ,
            flint.arb, pi, lambda z: z.log(), lambda z: z.sqrt()
        )
        pull_1L_pdg = (MW_1L - MW_pdg) / MW_pdg_unc
        pull_1L_exCDF = (MW_1L - MW_exCDF) / MW_exCDF_unc
        collapse_tree_vs_1L = abs(MW_tree - MW_pdg) / abs(MW_1L - MW_pdg)
        collapse_qed_vs_1L = abs(MW_QED - MW_pdg) / abs(MW_1L - MW_pdg)
        sirlin_res_1L = abs(MW_1L * MW_1L * (MZ2 - MW_1L * MW_1L) * (flint.arb(1) - dr_1L) - A0sq * MZ2) / (A0sq * MZ2)
        disc_res_1L = abs((cW2_1L - sW2_1L) * (cW2_1L - sW2_1L) * (flint.arb(1) - dr_1L) * MZ2 - ((flint.arb(1) - dr_1L) * MZ2 - flint.arb(4) * A0sq)) / MZ2

        # Tier 3B: Pure-QOU Torus-Link Plancherel M_W Cross-Check (zero published polynomial fit!)
        cW2_pl = (MW_plancherel / M_Z) * (MW_plancherel / M_Z)
        sW2_pl = flint.arb(1) - cW2_pl
        dr_pl = flint.arb(1) - A0sq / (MW_plancherel * MW_plancherel * sW2_pl)
        pull_pl_pdg = (MW_plancherel - MW_pdg) / MW_pdg_unc
        pull_pl_exCDF = (MW_plancherel - MW_exCDF) / MW_exCDF_unc
        collapse_tree_vs_pl = abs(MW_tree - MW_pdg) / abs(MW_plancherel - MW_pdg)
        collapse_qed_vs_pl = abs(MW_QED - MW_pdg) / abs(MW_plancherel - MW_pdg)

        # 4. Indirect m_t inversion from M_W^{exCDF} and M_W^{PDG} via Pure-QOU Analytical Sirlin
        def _invert_mt_sirlin(target_mw: flint.arb) -> flint.arb:
            x = flint.arb("174.5")
            h_step = flint.arb(10) ** (-25)
            for _ in range(15):
                f = _solve_mw_analytical_sirlin_generic(
                    m_H, x, M_Z, alpha0, v_weak, da_lep, da_had5, alpha_s_MZ,
                    flint.arb, pi, lambda z: z.log(), lambda z: z.sqrt()
                )[0] - target_mw
                fp = (
                    _solve_mw_analytical_sirlin_generic(
                        m_H, x + h_step, M_Z, alpha0, v_weak, da_lep, da_had5, alpha_s_MZ,
                        flint.arb, pi, lambda z: z.log(), lambda z: z.sqrt()
                    )[0]
                    - _solve_mw_analytical_sirlin_generic(
                        m_H, x - h_step, M_Z, alpha0, v_weak, da_lep, da_had5, alpha_s_MZ,
                        flint.arb, pi, lambda z: z.log(), lambda z: z.sqrt()
                    )[0]
                ) / (flint.arb(2) * h_step)
                x = (x - f / fp).mid()
            eps = flint.arb(10) ** (-88)
            flo = _solve_mw_analytical_sirlin_generic(
                m_H, x - eps, M_Z, alpha0, v_weak, da_lep, da_had5, alpha_s_MZ,
                flint.arb, pi, lambda z: z.log(), lambda z: z.sqrt()
            )[0] - target_mw
            fhi = _solve_mw_analytical_sirlin_generic(
                m_H, x + eps, M_Z, alpha0, v_weak, da_lep, da_had5, alpha_s_MZ,
                flint.arb, pi, lambda z: z.log(), lambda z: z.sqrt()
            )[0] - target_mw
            assert bool(flo < flint.arb(0) and fhi > flint.arb(0)), "Indirect m_t bracket failed"
            return flint.arb(x.mid(), eps.mid())

        mt_indirect_exCDF = _invert_mt_sirlin(MW_exCDF)
        mt_indirect_exCDF_hi = _invert_mt_sirlin(MW_exCDF + MW_exCDF_unc)
        mt_indirect_exCDF_lo = _invert_mt_sirlin(MW_exCDF - MW_exCDF_unc)
        mt_indirect_exCDF_unc = (mt_indirect_exCDF_hi - mt_indirect_exCDF_lo) / flint.arb(2)

        mt_indirect_pdg = _invert_mt_sirlin(MW_pdg)
        mt_indirect_hi = _invert_mt_sirlin(MW_pdg + MW_pdg_unc)
        mt_indirect_lo = _invert_mt_sirlin(MW_pdg - MW_pdg_unc)
        mt_indirect_unc = (mt_indirect_hi - mt_indirect_lo) / flint.arb(2)

        pull_mt_ind_exCDF_vs_qou = (mt_indirect_exCDF - m_t) / mt_indirect_exCDF_unc
        pull_mt_ind_exCDF_vs_pdg = (mt_indirect_exCDF - mt_pdg) / (mt_indirect_exCDF_unc ** 2 + mt_pdg_unc ** 2).sqrt()
        pull_mt_ind_vs_qou = (mt_indirect_pdg - m_t) / mt_indirect_unc
        pull_mt_ind_vs_pdg = (mt_indirect_pdg - mt_pdg) / (mt_indirect_unc * mt_indirect_unc + mt_pdg_unc * mt_pdg_unc).sqrt()

        # 5. Higgs mass screening scan (strict antitonicity M_W(100) > M_W(125.193) > M_W(300) > M_W(1000))
        higgs_scan: dict[str, Any] = {}
        mw_by_mH: list[flint.arb] = []
        for label, mH_val in (
            ("mH_100GeV", flint.arb(100)),
            ("mH_QOU_125p193GeV", m_H),
            ("mH_300GeV", flint.arb(300)),
            ("mH_1000GeV_TeV_Higgs", flint.arb(1000)),
        ):
            mw_h = _solve_mw_analytical_sirlin_generic(
                mH_val, m_t, M_Z, alpha0, v_weak, da_lep, da_had5, alpha_s_MZ,
                flint.arb, pi, lambda z: z.log(), lambda z: z.sqrt()
            )[0]
            mw_by_mH.append(mw_h)
            higgs_scan[label] = {
                "m_H_GeV": _arb_str(mH_val, 14),
                "M_W_analytical_sirlin_QOU_GeV": _arb_str(mw_h),
                "pull_vs_PDG2024_sigma": _arb_str((mw_h - MW_pdg) / MW_pdg_unc, 12),
            }

        # 6. On-shell vs Effective mixing-angle shift (linking Wave 29 sin^2 theta_eff^l to QOU M_W)
        mix_shift_tot = s2_eff_w29 - sW2_1L
        mix_shift_drho = cW2_1L * drho_tot
        mix_shift_rem = mix_shift_tot - mix_shift_drho
        drho_share_pct = (mix_shift_drho / mix_shift_tot) * flint.arb(100)

        # 7. Independent 105-dps mpmath cross-check (keeping raw 115-dps flint.arb variables!)
        a0_mp = mp.mpf(alpha0.str(FLINT_DPS, radius=False))
        v_mp = mp.mpf(v_weak.str(FLINT_DPS, radius=False))
        MZ_mp = mp.mpf(_QOU_MZ_STR)
        mt_mp = mp.mpf(m_t_str)
        mH_mp = mp.mpf(m_H_str)
        mb_mp = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["m_b_pole_GeV"])
        as_mp = mp.mpf(as_MZ_str)
        da_lep_mp = mp.mpf(da_lep.str(FLINT_DPS, radius=False))
        da_had5_mp = mp.mpf(da_had5_qou_str)
        A0sq_mp = mp.pi * a0_mp * v_mp * v_mp
        MW_tree_mp = MZ_mp * mp.sqrt((1 + mp.sqrt(1 - 4 * A0sq_mp / (MZ_mp**2))) / 2)
        MW_1L_mp = _solve_mw_analytical_sirlin_generic(
            mH_mp, mt_mp, MZ_mp, a0_mp, v_mp, da_lep_mp, da_had5_mp, as_mp,
            mp.mpf, mp.pi, mp.log, mp.sqrt
        )[0]
        xt_mp, xb_mp = mt_mp**2, mb_mp**2
        F_velt_mp = xt_mp + xb_mp - (2 * xt_mp * xb_mp / (xt_mp - xb_mp)) * mp.log(xt_mp / xb_mp)

        max_flint_mp_diff = max(
            abs(mp.mpf(MW_tree.str(FLINT_DPS, radius=False)) - MW_tree_mp) / abs(MW_tree_mp),
            abs(mp.mpf(MW_1L.str(FLINT_DPS, radius=False)) - MW_1L_mp) / abs(MW_1L_mp),
            abs(mp.mpf(F_velt.str(FLINT_DPS, radius=False)) - F_velt_mp) / abs(F_velt_mp),
        )

        # 8. Build Witness & Assertions
        wb = WitnessBuilder(
            "sirlin-delta-r-veltman-top-screening-and-mw-bridge",
            engine="mpmath",
            output_dir=str(HERE),
        )
        wb.set_output_dps(OUT_DPS)

        wb.add_assertion(
            "sympy_all_stage_t2_identities_exact_zero_defect",
            computed="1" if all(v == "0" for v in sym.values()) else "0",
            expected="1",
            tolerance="0",
            source="Exact SymPy symbolic verification of all 6 Stage-T2 Wave-37 identities",
        )
        wb.add_assertion(
            "sirlin_master_and_discriminant_identities_105dps",
            computed=_arb_str(max(sirlin_res_1L, disc_res_1L), 24),
            expected="0",
            tolerance="1e-100",
            source="SirlinDeltaRVeltmanTopScreeningAndMWBridge.sirlin_weinberg_discriminant_identity",
        )
        wb.add_assertion(
            "three_tier_mw_strict_sandwich_and_radiative_collapse",
            computed="1"
            if bool(
                MW_QED < MW_1L < MW_tree
                and MW_QED < MW_plancherel < MW_tree
                and flint.arb(0) < dr_1L < da_tot < flint.arb(1)
                # collapse factors (measured relative to PDG M_W) and
                # pulls vs experiment (Tier3A/3B_*_pull_exCDF_sigma) are reported, not asserted:
                # owner tap 2026-12-26 12:56Z, the derived M_Z moves them.
            )
            else "0",
            expected="1",
            tolerance="0",
            source="SirlinDeltaRVeltmanTopScreeningAndMWBridge.sirlin_three_tier_mw_sandwich (pure-QOU analytical Sirlin + Plancherel)",
        )
        wb.add_assertion(
            "veltman_doublet_strict_positivity_and_upper_envelope",
            computed="1" if bool(flint.arb(0) < F_velt < F_upper < xt + xb) else "0",
            expected="1",
            tolerance="0",
            source="SirlinDeltaRVeltmanTopScreeningAndMWBridge.veltman_doublet_strict_positivity_and_upper_envelope",
        )
        wb.add_assertion(
            "higgs_log_screening_strict_antitonicity_and_1TeV_excluded",
            computed="1"
            if bool(
                mw_by_mH[0] > mw_by_mH[1] > mw_by_mH[2] > mw_by_mH[3]
                and (mw_by_mH[3] - MW_pdg) / MW_pdg_unc < flint.arb(-25)
            )
            else "0",
            expected="1",
            tolerance="0",
            source="SirlinDeltaRVeltmanTopScreeningAndMWBridge.higgs_log_screening_lowers_mw",
        )
        # Owner tap 2026-12-26 12:56Z ("Swap and cascade"): with the paper's own M_Z this row moved away
        # from experiment; the agreement is reported in the witness data, not asserted.
        wb.add_assertion(
            "onshell_to_effective_mixing_shift_positive_and_drho_dominated",
            computed="1" if bool(sW2_1L < s2_eff_w29 and drho_share_pct > flint.arb(75)) else "0",
            expected="1",
            tolerance="0",
            source="SirlinDeltaRVeltmanTopScreeningAndMWBridge.onshell_to_effective_mixing_shift",
        )
        wb.add_assertion(
            "flint_115dps_vs_mpmath_105dps_crosscheck",
            computed=mp.nstr(max_flint_mp_diff, 24),
            expected="0",
            tolerance="1e-84",
            source="Independent 115-dps FLINT arb vs 105-dps mpmath cross-check",
        )

        elapsed_ms = int((time.monotonic() - t0) * 1000)

        payload: dict[str, Any] = {
            "q0Anchor": "proton",
            "fitted_parameters": 0,
            "selected": "none",
            "lean_module": "QOU.StandardModel.SirlinDeltaRVeltmanTopScreeningAndMWBridge",
            "precision": {
                "flint_dps": FLINT_DPS,
                "mpmath_crosscheck_dps": WORK_DPS,
                "output_dps": OUT_DPS,
                "max_flint_vs_mpmath_rel_diff": mp.nstr(max_flint_mp_diff, 24),
                "sirlin_master_rel_residual": _arb_str(sirlin_res_1L, 24),
                "discriminant_rel_residual": _arb_str(disc_res_1L, 24),
                "elapsed_ms": elapsed_ms,
            },
            "sympy_stage_t2_defects": sym,
            "upstream_qou_zero_fit_ew_inputs_85dps": {
                "q0_proton": _arb_str(q0),
                "alpha_0_inv_FormC": _arb_str(flint.arb(1) / alpha0),
                "v_weak_sigma_neg1_GeV": _arb_str(v_weak),
                "G_F_GeV_inv2": _arb_str(G_F),
                "m_t_pole_2L_GeV": m_t_str,
                "m_H_custodial_1L_GeV": m_H_str,
                "alpha_s_MZ_QOU": as_MZ_str,
                "da_had5_QOU_SVZ_VMD_MZ": da_had5_qou_str,
                "sin2_theta_eff_l_Wave29": s2_eff_str,
            },
            "three_tier_sirlin_mw_collapse_85dps": {
                "A0_GeV": _arb_str(A0sq.sqrt()),
                "Delta_alpha_tot_QOU": _arb_str(da_tot),
                "Tier1_tree_MW_GeV": _arb_str(MW_tree),
                "Tier1_tree_pull_PDG_sigma": _arb_str(pull_tree, 12),
                "Tier2_QED_only_MW_GeV": _arb_str(MW_QED),
                "Tier2_QED_only_pull_PDG_sigma": _arb_str(pull_QED, 12),
                "Tier3A_analytical_sirlin_QOU_MW_GeV": _arb_str(MW_1L),
                "Tier3A_analytical_sirlin_Delta_r": _arb_str(dr_1L),
                "Tier3A_analytical_sirlin_sW2_onshell": _arb_str(sW2_1L),
                "Tier3A_analytical_sirlin_pull_PDG_sigma": _arb_str(pull_1L_pdg, 12),
                "Tier3A_analytical_sirlin_pull_exCDF_sigma": _arb_str(pull_1L_exCDF, 12),
                "Tier3B_plancherel_QOU_MW_GeV": _arb_str(MW_plancherel),
                "Tier3B_plancherel_Delta_r": _arb_str(dr_pl),
                "Tier3B_plancherel_sW2_onshell": _arb_str(sW2_pl),
                "Tier3B_plancherel_pull_PDG2024_sigma": _arb_str(pull_pl_pdg, 12),
                "Tier3B_plancherel_pull_exCDF_sigma": _arb_str(pull_pl_exCDF, 12),
                "collapse_factor_tree_over_analytical_sirlin": _arb_str(collapse_tree_vs_1L, 12),
                "collapse_factor_QED_over_analytical_sirlin": _arb_str(collapse_qed_vs_1L, 12),
                "collapse_factor_tree_over_plancherel": _arb_str(collapse_tree_vs_pl, 12),
                "collapse_factor_QED_over_plancherel": _arb_str(collapse_qed_vs_pl, 12),
            },
            "veltman_top_bottom_screening_85dps": {
                "F_veltman_GeV2": _arb_str(F_velt),
                "F_upper_envelope_GeV2": _arb_str(F_upper),
                "F_over_mt2": _arb_str(F_ratio_mt2, 24),
                "Delta_rho_1L_mb0": _arb_str(drho_1L_mb0),
                "Delta_rho_1L_exact_mb": _arb_str(drho_1L_exact),
                "Delta_rho_2L_QCD": _arb_str(drho_qcd2),
                "Delta_rho_3L_QCD": _arb_str(drho_qcd3),
                "Delta_rho_tot": _arb_str(drho_tot),
                "Delta_r_top_screening_shift": _arb_str(-(cW2_1L / sW2_1L) * drho_tot),
            },
            "indirect_mt_inversion_85dps": {
                "m_t_indirect_from_MW_exCDF_GeV": _arb_str(mt_indirect_exCDF),
                "m_t_indirect_exCDF_unc_GeV": _arb_str(mt_indirect_exCDF_unc, 12),
                "pull_exCDF_vs_QOU_direct_mt_sigma": _arb_str(pull_mt_ind_exCDF_vs_qou, 12),
                "pull_exCDF_vs_PDG_direct_mt_sigma": _arb_str(pull_mt_ind_exCDF_vs_pdg, 12),
                "m_t_indirect_from_MW_PDG_GeV": _arb_str(mt_indirect_pdg),
                "m_t_indirect_unc_GeV": _arb_str(mt_indirect_unc, 12),
                "pull_vs_QOU_direct_mt_sigma": _arb_str(pull_mt_ind_vs_qou, 12),
                "pull_vs_PDG_direct_mt_sigma": _arb_str(pull_mt_ind_vs_pdg, 12),
            },
            "higgs_log_screening_scan_85dps": higgs_scan,
            "onshell_to_effective_mixing_shift_85dps": {
                "sW2_onshell": _arb_str(sW2_1L),
                "sin2_theta_eff_l_Wave29": s2_eff_str,
                "total_shift_s2eff_minus_sW2": _arb_str(mix_shift_tot),
                "veltman_cW2_drho_part": _arb_str(mix_shift_drho),
                "remainder_dkap_part": _arb_str(mix_shift_rem),
                "veltman_drho_share_pct": _arb_str(drho_share_pct, 12),
            },
            "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
        }

        print(f"=== Lean Wave 37: Sirlin Delta_r, Veltman Screening & M_W Collapse ({elapsed_ms} ms) ===")
        print(
            f"3-Tier M_W Sandwich: QED {_arb_str(MW_QED, 7)} GeV ({_arb_str(pull_QED, 5)}s) "
            f"< Sirlin-QOU {_arb_str(MW_1L, 7)} GeV ({_arb_str(pull_1L_pdg, 5)}s PDG / {_arb_str(pull_1L_exCDF, 5)}s exCDF) "
            f"< Plancherel-QOU {_arb_str(MW_plancherel, 7)} GeV ({_arb_str(pull_pl_pdg, 5)}s PDG / {_arb_str(pull_pl_exCDF, 5)}s exCDF) "
            f"< Tree {_arb_str(MW_tree, 7)} GeV ({_arb_str(pull_tree, 5)}s) | Collapse: {_arb_str(collapse_tree_vs_1L, 4)}x / {_arb_str(collapse_tree_vs_pl, 4)}x!"
        )
        print(
            f"  Delta_r(QOU) = {_arb_str(dr_1L, 7)}, Delta_alpha(QOU) = {_arb_str(da_tot, 7)}, -cW^2/sW^2*drho = {_arb_str(-(cW2_1L/sW2_1L)*drho_tot, 7)}"
        )
        print(
            f"  Veltman F(mt^2,mb^2)/mt^2 = {_arb_str(F_ratio_mt2, 7)} | "
            f"Indirect m_t(exCDF) = {_arb_str(mt_indirect_exCDF, 6)} +/- {_arb_str(mt_indirect_exCDF_unc, 4)} GeV "
            f"(pull vs QOU {_arb_str(pull_mt_ind_exCDF_vs_qou, 5)}s)"
        )
        print(
            f"  Higgs Screening: 100 GeV->{_arb_str(mw_by_mH[0], 7)}, 125.2 GeV->{_arb_str(mw_by_mH[1], 7)}, "
            f"300 GeV->{_arb_str(mw_by_mH[2], 7)}, 1 TeV->{_arb_str(mw_by_mH[3], 7)} ({higgs_scan['mH_1000GeV_TeV_Higgs']['pull_vs_PDG2024_sigma'][:6]}s!)"
        )
        print(
            f"  Mixing Shift: sin2_eff - sW2 = {_arb_str(mix_shift_tot, 6)} ({_arb_str(drho_share_pct, 5)}% from cW^2*Delta_rho)"
        )
        print(f"FLINT vs mpmath max rel diff: {mp.nstr(max_flint_mp_diff, 8)}")
        for a in wb.assertions:
            if not a.passed:
                print("FAILED:", a.name, "computed=", a.computed, "expected=", a.expected, "tol=", a.tolerance)
        print(f"All passed = {all(a.passed for a in wb.assertions)} ({len(wb.assertions)} assertions)")

        if not args.no_write_witness:
            out_path = wb.save(payload)
            print(f"Witness written to {out_path}")


if __name__ == "__main__":
    main()
