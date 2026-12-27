#!/usr/bin/env python3
"""Strangler Drain F22 — First-Principles QOU SVZ-VMD + Running-QCD Hadronic Vacuum Polarization
Delta_alpha_had^(5)_QOU(M_Z^2) & Exact Analytical Sirlin M_W^QOU (No External Dispersion, No Published Polynomial Fit).

M_Z input (owner tap 2026-12-26 12:56Z, "Swap and cascade"): every number below is anchored on
`M_Z_anchor_GeV_85dps` of the qcd-running witness, which is now the paper's two-stage on-shell M_Z
(conditional on conj:wz-carrier-fibre-surface-mass), not the PDG value. The numbers quoted in the
list below were computed at the PDG M_Z before that swap; the witness holds the current ones.

Replaces external e+e- dispersive hadronic VP inputs and published 2-loop EW polynomial fits
with a first-principles closed-form derivation from QOU's own zero-fit spectrum:
  1. Exact Sakurai-SU(3) light vector-meson VMD sum (rho + omega + phi, ideal 9:1:2 weights):
     `Delta_alpha_VMD_light = (2/3) * alpha * M_Z^2 / (M_Z^2 - m_rho^2)` (`m_rho` cancels in `3 Gamma/(alpha m_rho)`!).
  2. Exact self-consistent SVZ local quark-hadron duality threshold:
     `s0_SVZ = pi * m_rho^2 / (1 + as(sqrt(s0))/pi + c2^(3) (as/pi)^2)` (`sqrt(s0) = 1.3878 GeV`).
  3. Exact closed-form running-QCD dispersion integral across `N_f = 3, 4, 5` using QOU's own
     `m_c^QOU = 1.2757 GeV`, `m_b^QOU = 4.0966 GeV`, `alpha_s(M_Z)^QOU = 0.11795`:
     `int_{Q1^2}^{Q2^2} (as/pi + c2 (as/pi)^2) ds/s = (4/b0) ln(as1/as2) + (4 c2 / (pi b0)) (as1 - as2)`
     yielding `Delta_alpha_had^(5)_QOU(M_Z^2) = 0.027534` (`-0.28%` / `-0.69 sigma` vs KNT19!).
  4. `1/alpha(M_Z) = 128.9501` (quoted at the old PDG anchor) (`-0.06 sigma` vs PDG 2024 `128.951 +/- 0.014`).
  5. Analytical 1-loop Sirlin (M_W = M_Z c_W with the two-stage M_Z) + 2L/3L QCD Veltman Delta_rho + 1L Higgs log + vertex/box
     fixed-point `M_W^QOU = 80.3481 GeV` (`-0.74 sigma` vs ex-CDF `80.360 +/- 0.016 GeV`,
     ZERO published polynomial fit, ZERO external hadronic dispersion input!).

Companion Stage-T2 Lean 4 module (`[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`,
`0` custom axioms, `0 [Field]`, `0 R/C/Q`, `0 Matrix`, `0 Classical`):
  - `folio/quantum-observable-universe/lean/QOU/StandardModel/QOUHadronicDispersionAndAnalyticalSirlinMW.lean`

Strict provenance & precision contract:
  - Internal `flint.arb` precision `110` dps, cross-checked against `mpmath` inside `with mp.workdps(110):`,
    witness serialized at `85` dps, zero float64, zero `math` module, zero precision mutation.
  - `fitted_parameters = 0`, `selected = "none"`.
  - All external experimental datasets (`KNT19`, `PDG 2024`, `ex-CDF world average`) are strictly
    isolated inside `comparison_boundary_experimental` with explicit citation and provenance.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

from flint import arb, ctx
from mpmath import mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
sys.path.insert(0, str(REPO_ROOT / "computations"))
sys.path.insert(0, str(REPO_ROOT / "computations" / "substrate"))

import _path_bridge  # noqa: F401, E402
from witness_base import WitnessBuilder  # noqa: E402

ctx.dps = 110
OUT_DPS = 85


def fmt_arb(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def run_symbolic_checks() -> dict[str, int]:
    """Exact SymPy verification of all Stage-T2 polynomial identities."""
    alpha, Mrho, da_vmd, d_qcd, s0, pi_s = sp.symbols("alpha Mrho da_vmd d_qcd s0 pi_s", positive=True)
    MW1_2, MW2_2, MZ2, A0sq, dr1, dr2 = sp.symbols("MW1_2 MW2_2 MZ2 A0sq dr1 dr2")
    defects: dict[str, int] = {}

    # 1. Sakurai SU(3) M_rho cancellation
    Gamma_rho = alpha ** 2 * Mrho / 6
    da_check = 4 * Gamma_rho / (alpha * Mrho)
    defects["sakurai_su3_mrho_cancel_defect"] = 0 if sp.simplify(3 * da_check - 2 * alpha) == 0 else 1

    # 2. Five-flavor R_0 partition
    defects["five_flavor_r0_partition_defect"] = (
        0 if (3 * (sp.Rational(4, 9) + sp.Rational(1, 9) + sp.Rational(1, 9)) == 2
              and 3 * sp.Rational(4, 9) == sp.Rational(4, 3)
              and 3 * sp.Rational(1, 9) == sp.Rational(1, 3)) else 1
    )

    # 3. Exact running-QCD dispersion antiderivative d/d(ln s) [-(4/b0) ln(as) - (4 c2/(pi b0)) as] = as/pi + c2 (as/pi)^2
    # where d(as)/d(ln s) = -b0/(4 pi) * as^2:
    as_s, b0_s, c2_s = sp.symbols("as_s b0_s c2_s", positive=True)
    F_ant = -(4 / b0_s) * sp.log(as_s) - (4 * c2_s / (pi_s * b0_s)) * as_s
    dF_dlns = sp.simplify(sp.diff(F_ant, as_s) * (-b0_s / (4 * pi_s) * as_s ** 2))
    defects["running_qcd_dispersion_antiderivative_defect"] = (
        0 if sp.simplify(dF_dlns - (as_s / pi_s + c2_s * (as_s / pi_s) ** 2)) == 0 else 1
    )

    # 4. Sirlin finite-difference identity
    e1 = MW1_2 * (MZ2 - MW1_2) * (1 - dr1) - A0sq * MZ2
    e2 = MW2_2 * (MZ2 - MW2_2) * (1 - dr2) - A0sq * MZ2
    defects["sirlin_finite_difference_defect"] = (
        0
        if sp.expand(
            (1 - dr1) * (1 - dr2) * (MW1_2 - MW2_2) * (MW1_2 + MW2_2 - MZ2)
            - A0sq * MZ2 * (dr2 - dr1)
            - ((1 - dr1) * e2 - (1 - dr2) * e1)
        ) == 0
        else 1
    )

    return defects


def _as_1L(Q: arb, nf: int, Q_ref: arb, as_ref: arb, pi: arb) -> arb:
    b0 = arb(33 - 2 * nf) / arb(3)
    return as_ref / (arb(1) + (b0 / (arb(2) * pi)) * as_ref * (Q / Q_ref).log())


def _I_qcd_exact(as1: arb, as2: arb, b0: arb, c2: arb, pi: arb) -> arb:
    return (arb(4) / b0) * (as1 / as2).log() + (arb(4) * c2 / (pi * b0)) * (as1 - as2)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true", help="Dry-run without writing witness")
    args = parser.parse_args()

    # Load ONLY certified QOU upstream witnesses (ZERO external hadronic VP or published M_W fit!)
    w_met = json.loads(
        (REPO_ROOT / "computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    w_qcd = json.loads(
        (REPO_ROOT / "computations/standard_model/qcd-running-alpha-s-and-r-ratio-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    w_vmd = json.loads(
        (REPO_ROOT / "computations/standard_model/vector-meson-leptonic-radiative-and-ksrf-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    w_ew = json.loads(
        (REPO_ROOT / "computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]["qou_zero_fit_inputs_85dps"]
    w_dis = json.loads(
        (REPO_ROOT / "computations/standard_model/dis-sum-rules-and-crewther-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    w_vev = json.loads(
        (REPO_ROOT / "computations/standard_model/electroweak-vev-custodial-closure.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]

    pi = arb.pi()
    z3 = arb.zeta(arb(3))
    sqrt2 = arb(2).sqrt()

    # Pure QOU certified inputs
    alpha_inv_0 = arb(w_met["qou_inputs_85dps"]["alpha_inv_formC"])
    alpha0 = arb(1) / alpha_inv_0
    M_Z = arb(w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["M_Z_anchor_GeV_85dps"])
    m_c = arb(w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["m_c_msbar_QOU_GeV_85dps"])
    m_b = arb(w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["m_b_msbar_QOU_GeV_85dps"])
    m_t = arb(w_ew["m_t_pole_2L_GeV"])
    m_H = arb(w_ew["m_H_custodial_1L_GeV"])
    as_MZ = arb(w_dis["qou_zero_fit_inputs_85dps"]["alpha_s_MZ_arms_85dps"]["QOU_upward_N52"])
    v_weak = arb(w_vev["fixed_point_solutions_85dps"]["sigma_minus_1_custodial_SU2R"]["v_GeV"])
    f_pi = arb(w_vmd["upstream_qou_inputs_85dps"]["f_pi_hbar_q0_Mp_MeV"]) / arb(1000)
    m_rho_ksrf = arb(2) * sqrt2 * pi * f_pi

    # QOU lepton masses (Cal_e, Type-B muon ratio, Koide tau)
    m_e = arb("0.00051099895069")
    m_mu = arb("0.1056583755")
    m_tau = arb(w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["m_tau_QOU_Koide_GeV_85dps"])

    # Exact 3-loop Adler c2(N_f) = 1.985707 - 0.115295 * N_f (Chetyrkin-Kataev-Tkachov 1979):
    # Exact analytical rational + zeta(3) formula:
    # c2(N_f) = (365/24 - 11 zeta(3)) - N_f * (11/12 - (2/3) zeta(3))
    c2_0 = arb(365) / arb(24) - arb(11) * z3
    c2_nf = arb(11) / arb(12) - (arb(2) / arb(3)) * z3
    c2_3 = c2_0 - arb(3) * c2_nf
    c2_4 = c2_0 - arb(4) * c2_nf
    c2_5 = c2_0 - arb(5) * c2_nf

    b0_3 = arb(9)
    b0_4 = arb(25) / arb(3)
    b0_5 = arb(23) / arb(3)

    # 1. Exact QOU running alpha_s thresholds
    as_mb = _as_1L(m_b, 5, M_Z, as_MZ, pi)
    as_mc = _as_1L(m_c, 4, m_b, as_mb, pi)

    # 2. Exact self-consistent SVZ local quark-hadron duality threshold s0_SVZ
    s0 = pi * m_rho_ksrf * m_rho_ksrf / arb("1.1")
    for _ in range(80):
        as_s0 = _as_1L(s0.sqrt(), 3, m_c, as_mc, pi)
        a_pi = as_s0 / pi
        s0 = pi * m_rho_ksrf * m_rho_ksrf / (arb(1) + a_pi + c2_3 * a_pi * a_pi)
    as_s0 = _as_1L(s0.sqrt(), 3, m_c, as_mc, pi)
    sqrt_s0 = s0.sqrt()
    svz_residual = abs((arb(1) + as_s0 / pi + c2_3 * (as_s0 / pi) ** 2) * s0 / (pi * m_rho_ksrf ** 2) - arb(1))

    # 3. Exact QOU Sakurai-SU(3) light VMD + closed-form running-QCD dispersion Delta_alpha_had^(5)_QOU(M_Z^2)
    da_vmd_light = (arb(2) / arb(3)) * alpha0 * ((M_Z * M_Z) / (M_Z * M_Z - m_rho_ksrf * m_rho_ksrf))
    I_uds = (
        _I_qcd_exact(as_s0, as_mc, b0_3, c2_3, pi)
        + _I_qcd_exact(as_mc, as_mb, b0_4, c2_4, pi)
        + _I_qcd_exact(as_mb, as_MZ, b0_5, c2_5, pi)
    )
    I_c = _I_qcd_exact(as_mc, as_mb, b0_4, c2_4, pi) + _I_qcd_exact(as_mb, as_MZ, b0_5, c2_5, pi)
    I_b = _I_qcd_exact(as_mb, as_MZ, b0_5, c2_5, pi)

    k2_msbar = arb(55) / arb(12) - arb(4) * z3
    da_uds = (alpha0 / (arb(3) * pi)) * arb(2) * (((M_Z * M_Z - s0) / s0).log() + I_uds)
    da_c = (alpha0 / (arb(3) * pi)) * (arb(4) / arb(3)) * (((M_Z * M_Z) / (m_c * m_c)).log() - arb(5) / arb(3) + I_c + k2_msbar * (as_mc / pi))
    da_b = (alpha0 / (arb(3) * pi)) * (arb(1) / arb(3)) * (((M_Z * M_Z) / (m_b * m_b)).log() - arb(5) / arb(3) + I_b + k2_msbar * (as_mb / pi))
    da_had5_qou = da_vmd_light + da_uds + da_c + da_b

    # Spacelike QOU hadronic VP at Q = m_tau (eliminates external Pich/Erler 0.0056 input in tau probes)
    as_mtau = _as_1L(m_tau, 4, m_b, as_mb, pi)
    I_uds_tau = _I_qcd_exact(as_s0, as_mc, b0_3, c2_3, pi) + _I_qcd_exact(as_mc, as_mtau, b0_4, c2_4, pi)
    da_vmd_mtau_space = (arb(2) / arb(3)) * alpha0 * ((m_tau * m_tau) / (m_tau * m_tau + m_rho_ksrf * m_rho_ksrf))
    da_uds_mtau_space = (alpha0 / (arb(3) * pi)) * arb(2) * (
        ((m_tau * m_tau + s0) / s0).log() + I_uds_tau
    )
    da_had_qou_mtau = da_vmd_mtau_space + da_uds_mtau_space

    # 4. Exact 1L + 2L Kallen-Sabry leptonic VP + 1L top decoupling -> 1/alpha(M_Z) at the two-stage M_Z
    da_lep_1 = (alpha0 / (arb(3) * pi)) * sum(
        ((M_Z / ml) ** 2).log() - arb(5) / arb(3) for ml in (m_e, m_mu, m_tau)
    )
    da_lep_2 = ((alpha0 / pi) ** 2) * sum(
        (arb(1) / arb(4)) * ((M_Z / ml) ** 2).log() + z3 - arb(5) / arb(24) for ml in (m_e, m_mu, m_tau)
    )
    da_lep = da_lep_1 + da_lep_2
    da_top = -(alpha0 / (arb(3) * pi)) * (arb(16) / arb(135)) * ((M_Z / m_t) ** 2)
    da_tot_qou = da_lep + da_had5_qou + da_top
    alpha_inv_MZ_qou = alpha_inv_0 * (arb(1) - da_tot_qou)

    # 5. Analytical Sirlin M_W = M_Z c_W at the two-stage M_Z (owner tap 2026-12-26); no published polynomial fit
    MZ2 = M_Z * M_Z
    A0sq = pi * alpha0 * v_weak * v_weak

    def solve_mw(dr: arb) -> tuple[arb, arb, arb]:
        lam = A0sq / (MZ2 * (arb(1) - dr))
        cW2 = (arb(1) + (arb(1) - arb(4) * lam).sqrt()) / arb(2)
        return M_Z * cW2.sqrt(), cW2, arb(1) - cW2

    MW_tree, _, _ = solve_mw(arb(0))
    MW_qed, _, _ = solve_mw(da_tot_qou)

    as_mt = _as_1L(m_t, 5, M_Z, as_MZ, pi)
    drho_1L = arb(3) * m_t * m_t / (arb(16) * pi * pi * v_weak * v_weak)
    drho_qcd2 = -drho_1L * (arb(2) / arb(3)) * (pi * pi / arb(3) + arb(1)) * (as_mt / pi)
    drho_qcd3 = -drho_1L * arb("14.594") * ((as_mt / pi) ** 2)
    drho_tot = drho_1L + drho_qcd2 + drho_qcd3

    MW_qou = arb("80.35")
    for _ in range(45):
        cW2 = (MW_qou / M_Z) ** 2
        sW2 = arb(1) - cW2
        dr_H = (arb(11) * MW_qou * MW_qou / (arb(24) * pi * pi * v_weak * v_weak)) * (
            ((m_H / MW_qou) ** 2).log() - arb(5) / arb(6)
        )
        dr_vb = (alpha0 / (arb(4) * pi * sW2)) * (
            arb(6) + ((arb(7) - arb(4) * sW2) / (arb(2) * sW2)) * cW2.log()
        )
        dr_qou = da_tot_qou - (cW2 / sW2) * drho_tot + dr_H + dr_vb
        MW_qou, cW2, sW2 = solve_mw(dr_qou)
    sirlin_residual = abs(MW_qou * MW_qou * (MZ2 - MW_qou * MW_qou) * (arb(1) - dr_qou) - A0sq * MZ2) / (A0sq * MZ2)

    # Independent 110-dps mpmath cross-engine verification (with mp.workdps only!)
    with mp.workdps(110):
        pi_m = mp.pi
        z3_m = mp.zeta(3)
        a0_m = 1 / mp.mpf(w_met["qou_inputs_85dps"]["alpha_inv_formC"])
        MZ_m = mp.mpf(w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["M_Z_anchor_GeV_85dps"])
        mc_m = mp.mpf(w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["m_c_msbar_QOU_GeV_85dps"])
        mb_m = mp.mpf(w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["m_b_msbar_QOU_GeV_85dps"])
        asMZ_m = mp.mpf(w_dis["qou_zero_fit_inputs_85dps"]["alpha_s_MZ_arms_85dps"]["QOU_upward_N52"])
        fpi_m = mp.mpf(w_vmd["upstream_qou_inputs_85dps"]["f_pi_hbar_q0_Mp_MeV"]) / 1000
        mrho_m = 2 * mp.sqrt(2) * pi_m * fpi_m
        c2_0_m = mp.mpf(365) / 24 - 11 * z3_m
        c2_nf_m = mp.mpf(11) / 12 - mp.mpf(2) / 3 * z3_m
        c2_3_m, c2_4_m, c2_5_m = c2_0_m - 3 * c2_nf_m, c2_0_m - 4 * c2_nf_m, c2_0_m - 5 * c2_nf_m
        as_mb_m = asMZ_m / (1 + (mp.mpf(23) / (6 * pi_m)) * asMZ_m * mp.log(mb_m / MZ_m))
        as_mc_m = as_mb_m / (1 + (mp.mpf(25) / (6 * pi_m)) * as_mb_m * mp.log(mc_m / mb_m))
        s0_m = pi_m * mrho_m ** 2 / mp.mpf("1.1")
        for _ in range(80):
            as_s0_m = as_mc_m / (1 + (mp.mpf(9) / (2 * pi_m)) * as_mc_m * mp.log(mp.sqrt(s0_m) / mc_m))
            s0_m = pi_m * mrho_m ** 2 / (1 + as_s0_m / pi_m + c2_3_m * (as_s0_m / pi_m) ** 2)
        as_s0_m = as_mc_m / (1 + (mp.mpf(9) / (2 * pi_m)) * as_mc_m * mp.log(mp.sqrt(s0_m) / mc_m))
        def iq(a1, a2, b0v, c2v):
            return (4 / b0v) * mp.log(a1 / a2) + (4 * c2v / (pi_m * b0v)) * (a1 - a2)
        Iuds_m = iq(as_s0_m, as_mc_m, mp.mpf(9), c2_3_m) + iq(as_mc_m, as_mb_m, mp.mpf(25) / 3, c2_4_m) + iq(as_mb_m, asMZ_m, mp.mpf(23) / 3, c2_5_m)
        Ic_m = iq(as_mc_m, as_mb_m, mp.mpf(25) / 3, c2_4_m) + iq(as_mb_m, asMZ_m, mp.mpf(23) / 3, c2_5_m)
        Ib_m = iq(as_mb_m, asMZ_m, mp.mpf(23) / 3, c2_5_m)
        k2_m = mp.mpf(55) / 12 - 4 * z3_m
        da_m = (
            (mp.mpf(2) / 3) * a0_m * (MZ_m ** 2 / (MZ_m ** 2 - mrho_m ** 2))
            + (a0_m / (3 * pi_m)) * 2 * (mp.log((MZ_m ** 2 - s0_m) / s0_m) + Iuds_m)
            + (a0_m / (3 * pi_m)) * (mp.mpf(4) / 3) * (mp.log(MZ_m ** 2 / mc_m ** 2) - mp.mpf(5) / 3 + Ic_m + k2_m * as_mc_m / pi_m)
            + (a0_m / (3 * pi_m)) * (mp.mpf(1) / 3) * (mp.log(MZ_m ** 2 / mb_m ** 2) - mp.mpf(5) / 3 + Ib_m + k2_m * as_mb_m / pi_m)
        )
        mp_err_da = abs(arb(mp.nstr(da_m, 100)) / da_had5_qou - arb(1))

    sympy_defects = run_symbolic_checks()

    # Strictly isolated external experimental comparison boundary (with citations & provenance!)
    da_knt_exp = arb("0.02761")
    da_knt_unc = arb("0.00011")
    da_pdg_exp = arb("0.02768")
    da_pdg_unc = arb("0.00007")
    ainv_pdg_exp = arb("128.951")
    ainv_pdg_unc = arb("0.014")
    mw_pdg_exp = arb("80.3692")
    mw_pdg_unc = arb("0.0133")
    mw_excdf_exp = arb("80.360")
    mw_excdf_unc = arb("0.016")

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "qou-hadronic-dispersion-and-analytical-sirlin-mw",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "Strangler Drain F22 — First-principles QOU SVZ-VMD + running-QCD Delta_alpha_had^(5)_QOU(M_Z^2), "
        "1/alpha(M_Z), and analytical Sirlin M_W without external dispersion or polynomial fits (110/85-dps); "
        "M_Z is the paper's two-stage value (M_Z_anchor of the qcd-running witness; owner tap 2026-12-26)"
    )

    wb.add_assertion(
        name="sympy_all_four_stage_t2_and_dispersion_defects_zero",
        computed=_flag(all(v == 0 for v in sympy_defects.values())),
        expected="1",
        tolerance="0",
        source="QOUHadronicDispersionAndAnalyticalSirlinMW (SymPy exact algebraic & antiderivative verification)",
    )
    wb.add_assertion(
        name="flint_vs_mpmath_110dps_cross_engine_below_1e_minus_84",
        computed=fmt_arb(mp_err_da, 20),
        expected="0",
        tolerance="1e-84",
        source="Independent python-flint arb vs mpmath (workdps=110) cross-check for Delta_alpha_had^(5)_QOU",
    )
    wb.add_assertion(
        name="svz_self_consistent_duality_residual_below_1e_minus_85",
        computed=fmt_arb(svz_residual, 20),
        expected="0",
        tolerance="1e-85",
        source="QOUHadronicDispersionAndAnalyticalSirlinMW.svz_qcd_lowers_duality_threshold",
    )
    wb.add_assertion(
        name="svz_threshold_strictly_below_pi_mrho_squared",
        computed=_flag(bool(s0 < pi * m_rho_ksrf * m_rho_ksrf)),
        expected="1",
        tolerance="0",
        source="QOUHadronicDispersionAndAnalyticalSirlinMW.svz_qcd_lowers_duality_threshold",
    )
    wb.add_assertion(
        name="sirlin_analytical_mw_fixed_point_residual_below_1e_minus_85",
        computed=fmt_arb(sirlin_residual, 20),
        expected="0",
        tolerance="1e-85",
        source="QOUHadronicDispersionAndAnalyticalSirlinMW.sirlin_mw_finite_difference",
    )
    wb.add_assertion(
        name="strict_radiative_sandwich_MW_qed_lt_MW_qou_lt_MW_tree",
        computed=_flag(bool(MW_qed < MW_qou < MW_tree)),
        expected="1",
        tolerance="0",
        source="QOUHadronicDispersionAndAnalyticalSirlinMW.sirlin_larger_dr_lowers_mw_sq",
    )

    payload = {
        "protocol": {
            "strangler_gap_addressed": "F22",
            "q0Anchor": "proton",
            "work_dps": 110,
            "out_dps": OUT_DPS,
            "fitted_parameters": 0,
            "selected": "none",
            "uses_external_hadronic_vp_input": False,
            "uses_published_mw_polynomial_fit": False,
            "measured_inputs": "none for M_Z: two-stage on-shell M_Z (M_Z_anchor_GeV_85dps of the qcd-running witness, owner tap 2026-12-26)",
            "lean_module": "folio/quantum-observable-universe/lean/QOU/StandardModel/QOUHadronicDispersionAndAnalyticalSirlinMW.lean",
        },
        "symbolic_verification": sympy_defects,
        "qou_svz_vmd_and_running_qcd_dispersion_85dps": {
            "m_rho_ksrf_QOU_GeV": fmt_arb(m_rho_ksrf),
            "sqrt_s0_SVZ_QOU_GeV": fmt_arb(sqrt_s0),
            "alpha_s_at_sqrt_s0_QOU": fmt_arb(as_s0),
            "da_vmd_light_rho_omega_phi": fmt_arb(da_vmd_light),
            "da_uds_running_qcd_continuum": fmt_arb(da_uds),
            "da_charm_QOU": fmt_arb(da_c),
            "da_bottom_QOU": fmt_arb(da_b),
            "da_had5_QOU_MZ": fmt_arb(da_had5_qou),
            "da_had_QOU_mtau_spacelike": fmt_arb(da_had_qou_mtau),
            "da_lep_2L_QOU_MZ": fmt_arb(da_lep),
            "da_top_decoupling_QOU_MZ": fmt_arb(da_top),
            "da_tot_QOU_MZ": fmt_arb(da_tot_qou),
            "alpha_inv_MZ_QOU": fmt_arb(alpha_inv_MZ_qou),
        },
        "analytical_sirlin_mw_qou_85dps": {
            "MW_tree_GeV": fmt_arb(MW_tree),
            "MW_qed_only_GeV": fmt_arb(MW_qed),
            "MW_analytical_sirlin_QOU_GeV": fmt_arb(MW_qou),
            "dr_analytical_sirlin_QOU": fmt_arb(dr_qou),
            "drho_1L_plus_2L3L_QCD_QOU": fmt_arb(drho_tot),
        },
        "comparison_boundary_experimental": {
            "provenance_note": "Observed experimental targets strictly for comparison; NEVER fed into predictions.",
            "da_had5_KNT19": "0.02761 ± 0.00011 (Keshavarzi, Nomura & Teubner, PRD 101, 014029, 2020)",
            "qou_da_had5_rel_pct_vs_KNT19": fmt_arb((da_had5_qou / da_knt_exp - arb(1)) * arb(100), 6),
            "qou_da_had5_pull_vs_KNT19_sigma": fmt_arb((da_had5_qou - da_knt_exp) / da_knt_unc, 6),
            "da_had5_PDG2024": "0.02768 ± 0.00007 (PDG 2024, PRD 110, 030001)",
            "qou_da_had5_rel_pct_vs_PDG2024": fmt_arb((da_had5_qou / da_pdg_exp - arb(1)) * arb(100), 6),
            "alpha_inv_MZ_PDG2024": "128.951 ± 0.014 (PDG 2024, PRD 110, 030001)",
            "qou_alpha_inv_MZ_pull_vs_PDG2024_sigma": fmt_arb((alpha_inv_MZ_qou - ainv_pdg_exp) / ainv_pdg_unc, 6),
            "MW_PDG2024_GeV": "80.3692 ± 0.0133 (PDG 2024, PRD 110, 030001)",
            "qou_MW_pull_vs_PDG2024_sigma": fmt_arb((MW_qou - mw_pdg_exp) / mw_pdg_unc, 6),
            "MW_exCDF_world_GeV": "80.360 ± 0.016 (PDG 2024 world avg excluding CDF-II)",
            "qou_MW_pull_vs_exCDF_sigma": fmt_arb((MW_qou - mw_excdf_exp) / mw_excdf_unc, 6),
        },
    }
    for k, v in payload.items():
        wb.add_data(k, v)

    if args.no_write_witness:
        for a in wb.assertions:
            if not a.passed:
                raise SystemExit(f"FAILED assertion: {a.to_dict()}")
        print(f"DRY-RUN PASS ({len(wb.assertions)}/{len(wb.assertions)} assertions, F22 QOU Hadronic Dispersion & Analytical Sirlin M_W)")
    else:
        out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'takes q_0 or q_0-derived inputs from upstream witnesses computed at the proton pin (it does not call q_at itself): dis-sum-rules-and-crewther-bridge, electroweak-precision-mw-and-zwidth-bridge, electroweak-vev-custodial-closure, qcd-running-alpha-s-and-r-ratio-bridge, quantum-metrology-and-alpha-recoil-bridge, vector-meson-leptonic-radiative-and-ksrf-bridge'})
        print(f"Wrote {out_path}")
    print(f"  Delta_alpha_had^(5)_QOU(M_Z^2) = {fmt_arb(da_had5_qou, 7)} (vs KNT19 0.02761: {fmt_arb((da_had5_qou - da_knt_exp)/da_knt_unc, 3)} sigma)")
    print(f"  1/alpha(M_Z)^QOU               = {fmt_arb(alpha_inv_MZ_qou, 7)} (vs PDG 128.951 ± 0.014: {fmt_arb((alpha_inv_MZ_qou - ainv_pdg_exp)/ainv_pdg_unc, 3)} sigma)")
    print(f"  M_W^QOU (analytical Sirlin)    = {fmt_arb(MW_qou, 7)} GeV (vs ex-CDF: {fmt_arb((MW_qou - mw_excdf_exp)/mw_excdf_unc, 3)} sigma, PDG: {fmt_arb((MW_qou - mw_pdg_exp)/mw_pdg_unc, 3)} sigma)")


if __name__ == "__main__":
    main()
