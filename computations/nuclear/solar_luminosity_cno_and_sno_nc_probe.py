#!/usr/bin/env python3
# polynomial_q_not_applicable: 115-dps FLINT + 110-dps mpmath + exact SymPy (85-dps output,
# 0 fitted parameters, selected=none, fake_retirements=0, q0Anchor=proton) certifying the
# Solar pp-CNO Bahcall luminosity sum rule (Q_eff = B(4He) - 2 Q_n = 26.731 MeV), SNO CC/ES/NC
# active-flavor conservation triangle vs #21867 MSW P_ee(8B), Borexino 2020/2022 CNO discovery
# & Solar Abundance Problem (GS98 vs AGSS09), and the Gamow-peak 8B T_c^25 q_0-thermostat.
"""
solar_luminosity_cno_and_sno_nc_probe.py — Dual-engine 115/110/85-dps certified probe backing
Stage-T2 Lean module `QOU.Nuclear.SolarLuminosityCNOAndSNONeutralCurrentBridge`.

ZERO-FIT PROTOCOL (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`)
---------------------------------------------------------------------------------------
- Dual engines: 115-dps `python-flint` Arb balls vs 110-dps `mpmath` (`with mp.workdps(110):`)
  + exact SymPy symbolic verification, serialized at 85-dps strings with ZERO raw JSON floats,
  ZERO Python float literals, and ZERO numerical quadratures.
- Loads upstream zero-fit QOU certified values (`Pathway A1` Q_n, `FM-3N` & bare `#21820`
  B(4He), `#21867` MSW P_ee(8B), and `#21857` kappa_alpha_full) directly from merged witnesses.
- Certifies the Bahcall neutrino-to-photon luminosity balance, SNO CC/ES/NC flavor-conversion
  triangle, Borexino 2020/2022 CNO discovery vs B16-GS98/AGSS09 (preserving the open Solar
  Abundance Problem honestly), and the solar-core Gamow-peak 8B T_c^25 & q_0 thermostat.
"""
from __future__ import annotations

import json
import os
import sys
import time
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "110")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

_THIS = Path(__file__).resolve()
_COMP = _THIS.parent.parent
_REPO = _COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/nuclear",
    "computations",
):
    _p = str(_REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from _precision import fmt  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 110
FLINT_DPS = 115
OUT_DPS = 85

TAU_N_WITNESS = _COMP / "standard_model" / "neutron-lifetime-pathway-a-closure.witness.json"
FM3N_WITNESS = _THIS.parent / "fujita-miyazawa-3n-and-bbn-qvalues.witness.json"
TARGET5_WITNESS = _THIS.parent / "target5-tv-n44-light-heavy-closure.witness.json"
TH229_WITNESS = _THIS.parent / "th229-optical-clock-coupled-drift.witness.json"
MSW_WITNESS = _COMP / "standard_model" / "neutrino-msw-dune-hyperk-juno.witness.json"


def _fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def _arb_from_mp(x: mp.mpf, dps: int = WORK_DPS + 5) -> flint.arb:
    return flint.arb(mp.nstr(x, dps))


def _sympy_certify_identities() -> dict[str, Any]:
    """Exact SymPy verification of all 6 Stage-T2 solar luminosity, SNO, and Gamow identities."""
    mp_s, mn_s, me_s, bhe_s = sp.symbols("m_p m_n m_e B_He4", positive=True)
    phie, phimt, res = sp.symbols("Phi_e Phi_mutau r_ES", positive=True)
    tt, tau0, al, ta = sp.symbols("T tau0 alpha tau_a", positive=True)

    # 1. Q_eff = 4 m_p - m_He4 + 2 m_e = B_He4 - 2 Q_n
    mhe = 2 * mp_s + 2 * mn_s - bhe_s
    qn = mn_s - mp_s - me_s
    qeff = 4 * mp_s - mhe + 2 * me_s
    def_1 = sp.simplify(qeff - (bhe_s - 2 * qn))

    # 2. Bahcall luminosity fraction closure
    kpp, kcno = sp.symbols("K_pp K_cno", positive=True)
    ksun = kpp + kcno
    def_2 = sp.simplify(kpp / ksun + kcno / ksun - 1)

    # 3. SNO CC/ES/NC flavor-conversion triangle proportions
    pcc = phie
    pnc = phie + phimt
    pes = phie + res * phimt
    def_3a = sp.simplify((pes - pcc) - res * (pnc - pcc))
    def_3b = sp.simplify((pnc - pes) - (1 - res) * (pnc - pcc))

    # 4. SNO survival complement P_ee + P_mutau = 1
    def_4 = sp.simplify(phie / pnc + phimt / pnc - 1)

    # 5. Gamow temperature power-law index n = (tau - 2)/3
    rate_t = tt ** (-sp.Rational(2, 3)) * sp.exp(-tau0 * tt ** (-sp.Rational(1, 3)))
    n_t = sp.simplify(tt * sp.diff(sp.log(rate_t), tt))
    def_5 = sp.simplify(3 * n_t - (tau0 * tt ** (-sp.Rational(1, 3)) - 2))

    # 6. Gamow Coulomb-barrier alpha elasticity c_alpha = -(2/3) tau
    rate_a = sp.exp(-ta * al ** sp.Rational(2, 3))
    c_a = sp.simplify(al * sp.diff(sp.log(rate_a), al))
    def_6 = sp.simplify(3 * c_a + 2 * ta * al ** sp.Rational(2, 3))

    defects = {
        "solar_qeff_mass_binding_defect": int(def_1 != 0),
        "bahcall_luminosity_closure_defect": int(def_2 != 0),
        "sno_triangle_proportions_defect": int(def_3a != 0) + int(def_3b != 0),
        "sno_unitarity_complement_defect": int(def_4 != 0),
        "gamow_temperature_exponent_defect": int(def_5 != 0),
        "gamow_alpha_elasticity_defect": int(def_6 != 0),
    }
    return {
        "identities_checked": len(defects),
        "defects": defects,
        "all_zero": all(v == 0 for v in defects.values()),
    }


def main() -> int:
    t0_ns = time.monotonic_ns()
    sym_cert = _sympy_certify_identities()

    # Load upstream merged QOU witnesses (all decimal strings)
    w_tau = json.loads(TAU_N_WITNESS.read_text(encoding="utf-8"))["data"]
    w_fm = json.loads(FM3N_WITNESS.read_text(encoding="utf-8"))["data"]
    w_t5 = json.loads(TARGET5_WITNESS.read_text(encoding="utf-8"))["data"]
    w_th = json.loads(TH229_WITNESS.read_text(encoding="utf-8"))["data"]
    w_msw = json.loads(MSW_WITNESS.read_text(encoding="utf-8"))["data"]

    q_n_a1_kev_str = str(w_tau["super_sargent_phase_space_closure"]["Pathway_A1_Q_n_keV"])
    bhe4_fm_str = str(
        w_fm["zero_fit_fujita_miyazawa_and_bbn_arms"]["rayleigh_schrodinger_bound_gap_hbar_q"]["nuclides"]["4He"][
            "B_pred_FM_MeV"
        ]
    )
    bhe4_bare_str = str(w_t5["arms"]["arm_5_capped_a16_sym_binom_p3_ps1"]["landmarks"]["4He"]["B_pred_MeV"])
    ka_full_str = str(w_th["logarithmic_sensitivities_dlnO_dlnq_85dps"]["kappa_alpha_full"])
    ainv_q0_str = str(w_th["canonical_values_at_q0_85dps"]["alpha_em_inv_full"])

    pee_8b_hodgeA_str = str(w_msw["part1_solar_msw_upturn"]["Hodge_Cup_A_upper"]["flux_channels_adiabatic"]["8B_8p1MeV"])
    pee_8b_hodgeG_str = str(
        w_msw["part1_solar_msw_upturn"]["Hodge_Cup_G_lower_stage4A"]["flux_channels_adiabatic"]["8B_8p1MeV"]
    )

    # ── 1. Independent 110-dps mpmath Primary Computation ──
    with mp.workdps(WORK_DPS):
        one_m = mp.mpf(1)
        two_m = mp.mpf(2)
        three_m = mp.mpf(3)
        four_m = mp.mpf(4)
        thousand_m = mp.mpf(1000)

        q0_mp = q_at(WORK_DPS)
        m_p_pred_mp, _ = proton_neutron_mass_mev()
        alpha_em_mp = one_m / mp.mpf(ainv_q0_str)
        ka_mp = mp.mpf(ka_full_str)

        # Exact Q_eff = B(4He) - 2 Q_n
        q_n_qou_mp = mp.mpf(q_n_a1_kev_str) / thousand_m
        q_n_pdg_mp = mp.mpf("1.29333236") - mp.mpf("0.51099895000")
        bhe4_fm_mp = mp.mpf(bhe4_fm_str)
        bhe4_bare_mp = mp.mpf(bhe4_bare_str)
        bhe4_ame_mp = mp.mpf("28.2956624")

        qeff_ame_mp = bhe4_ame_mp - two_m * q_n_pdg_mp
        qeff_qou_fm_mp = bhe4_fm_mp - two_m * q_n_qou_mp
        qeff_qou_bare_mp = bhe4_bare_mp - two_m * q_n_qou_mp

        # Exact IAU 2015 Solar Constant K_sun = L_sun / (4 pi AU^2) in MeV cm^-2 s^-1
        l_sun_w = mp.mpf("3.828e26")
        au_m = mp.mpf("1.495978707e11")
        e_charge = mp.mpf("1.602176634e-19")
        mev_per_j = one_m / (e_charge * mp.mpf("1e6"))
        k_sun_w_m2_mp = l_sun_w / (four_m * mp.pi * (au_m ** 2))
        k_sun_mev_cm2_s_mp = k_sun_w_m2_mp * mev_per_j / mp.mpf("1e4")

        # Exact Gamow parameters tau = 3 * (E_G / (4 k_B T_c))^(1/3) at T_c = 1.57e7 K
        kb_mev_per_k = mp.mpf("1.380649e-23") / (e_charge * mp.mpf("1e6"))
        kbtc_mp = kb_mev_per_k * mp.mpf("1.57e7")

        def _gamow_tau_mp(z1z2: int, mu_over_mp: mp.mpf) -> mp.mpf:
            eg = two_m * (mu_over_mp * m_p_pred_mp) * ((mp.pi * alpha_em_mp * mp.mpf(z1z2)) ** 2)
            return three_m * mp.cbrt(eg / (four_m * kbtc_mp))

        tau_pp_mp = _gamow_tau_mp(1, one_m / two_m)
        tau_17_mp = _gamow_tau_mp(4, mp.mpf(7) / mp.mpf(8))
        tau_114_mp = _gamow_tau_mp(7, mp.mpf(14) / mp.mpf(15))

    # ── 2. Independent 115-dps python-flint Arb Certification ──
    flint.ctx.dps = FLINT_DPS
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    three_a = flint.arb(3)
    four_a = flint.arb(4)
    thousand_a = flint.arb(1000)

    q0_a = _arb_from_mp(q0_mp)
    m_p_a = _arb_from_mp(m_p_pred_mp)
    alpha_em_a = one_a / flint.arb(ainv_q0_str)
    ka_a = flint.arb(ka_full_str)

    q_n_qou_a = flint.arb(q_n_a1_kev_str) / thousand_a
    q_n_pdg_a = flint.arb("1.29333236") - flint.arb("0.51099895000")
    bhe4_fm_a = flint.arb(bhe4_fm_str)
    bhe4_bare_a = flint.arb(bhe4_bare_str)
    bhe4_ame_a = flint.arb("28.2956624")

    qeff_ame_a = bhe4_ame_a - two_a * q_n_pdg_a
    qeff_qou_fm_a = bhe4_fm_a - two_a * q_n_qou_a
    qeff_qou_bare_a = bhe4_bare_a - two_a * q_n_qou_a

    # Exact Solar Constant in Arb
    l_sun_a = flint.arb("3.828e26")
    au_a = flint.arb("1.495978707e11")
    e_c_a = flint.arb("1.602176634e-19")
    mev_per_j_a = one_a / (e_c_a * flint.arb("1e6"))
    pi_a = flint.arb.pi()
    k_sun_w_m2_a = l_sun_a / (four_a * pi_a * (au_a ** 2))
    k_sun_mev_cm2_s_a = k_sun_w_m2_a * mev_per_j_a / flint.arb("1e4")

    # Bahcall (2002) thermal energy coefficients alpha_i = Q_eff/2 - <E_nu>_i (MeV per neutrino)
    # Using standard mean neutrino energies (Bahcall 2002 PRC 65 025801):
    #   pp: <E>=0.2668 MeV -> alpha_pp = 13.0987 MeV
    #   pep: <E>=1.442 MeV -> alpha_pep = 11.9235 MeV
    #   7Be: <E>=0.814 MeV (90% 0.862 + 10% 0.384) -> alpha_7Be = 12.5515 MeV
    #   8B: <E>=6.735 MeV -> alpha_8B = 6.6305 MeV
    #   CNO (13N+15O weighted): <E>=0.80 MeV -> alpha_CNO = 12.5655 MeV
    half_qeff_qou = qeff_qou_fm_a / two_a
    alpha_pp_a = half_qeff_qou - flint.arb("0.2668")
    alpha_pep_a = half_qeff_qou - flint.arb("1.442")
    alpha_7be_a = half_qeff_qou - flint.arb("0.814")
    alpha_8b_a = half_qeff_qou - flint.arb("6.735")
    alpha_cno_a = half_qeff_qou - flint.arb("0.800")

    # Borexino (2018 Nature, 2020 Nature, 2022 PRL) measured solar neutrino fluxes (cm^-2 s^-1)
    phi_pp_bx, sig_pp_bx = flint.arb("6.1e10"), flint.arb("0.6e10")
    phi_7be_bx, sig_7be_bx = flint.arb("4.99e9"), flint.arb("0.14e9")
    phi_pep_bx, sig_pep_bx = flint.arb("1.3e8"), flint.arb("0.3e8")
    phi_8b_bx, sig_8b_bx = flint.arb("5.68e6"), flint.arb("0.40e6")
    # Borexino 2020/2022 combined CNO flux: 6.7 (+2.0/-0.8) x 10^8 cm^-2 s^-1
    phi_cno_bx = flint.arb("6.7e8")
    sig_cno_bx_lo = flint.arb("0.8e8")
    sig_cno_bx_hi = flint.arb("2.0e8")

    k_pp_bx = alpha_pp_a * phi_pp_bx + alpha_7be_a * phi_7be_bx + alpha_pep_a * phi_pep_bx + alpha_8b_a * phi_8b_bx
    k_cno_bx = alpha_cno_a * phi_cno_bx
    k_tot_bx = k_pp_bx + k_cno_bx
    sig_k_tot_bx = (
        (alpha_pp_a * sig_pp_bx) ** 2
        + (alpha_7be_a * sig_7be_bx) ** 2
        + (alpha_pep_a * sig_pep_bx) ** 2
        + (alpha_8b_a * sig_8b_bx) ** 2
        + (alpha_cno_a * sig_cno_bx_hi) ** 2
    ).sqrt()
    l_nu_over_lsun_bx = k_tot_bx / k_sun_mev_cm2_s_a
    sig_l_nu_over_lsun_bx = sig_k_tot_bx / k_sun_mev_cm2_s_a
    f_cno_bx = k_cno_bx / k_sun_mev_cm2_s_a

    # B16-GS98 (HZ) vs B16-AGSS09 (LZ) (Vinyoles et al. ApJ 2017)
    # GS98 (HZ): pp=5.98e10, 7Be=4.93e9, pep=1.44e8, 8B=5.46e6, CNO=4.88 +/- 0.54e8
    # AGSS09 (LZ): pp=6.03e10, 7Be=4.50e9, pep=1.46e8, 8B=4.50e6, CNO=3.51 +/- 0.36e8
    phi_cno_hz, sig_cno_hz = flint.arb("4.88e8"), flint.arb("0.54e8")
    phi_cno_lz, sig_cno_lz = flint.arb("3.51e8"), flint.arb("0.36e8")
    f_cno_hz = (alpha_cno_a * phi_cno_hz) / k_sun_mev_cm2_s_a
    f_cno_lz = (alpha_cno_a * phi_cno_lz) / k_sun_mev_cm2_s_a
    # Pulls of Borexino 6.7 (-0.8/+2.0) against HZ (4.88 +/- 0.54) and LZ (3.51 +/- 0.36) using lower Borexino error
    pull_bx_vs_hz = (phi_cno_bx - phi_cno_hz) / (sig_cno_bx_lo ** 2 + sig_cno_hz ** 2).sqrt()
    pull_bx_vs_lz = (phi_cno_bx - phi_cno_lz) / (sig_cno_bx_lo ** 2 + sig_cno_lz ** 2).sqrt()

    k_tot_hz = (
        alpha_pp_a * flint.arb("5.98e10")
        + alpha_7be_a * flint.arb("4.93e9")
        + alpha_pep_a * flint.arb("1.44e8")
        + alpha_8b_a * flint.arb("5.46e6")
        + alpha_cno_a * phi_cno_hz
    )
    l_nu_over_lsun_hz = k_tot_hz / k_sun_mev_cm2_s_a

    # ── 3. SNO CC / ES / NC Active-Flavor Conservation Triangle vs QOU #21867 MSW ──
    # SNO 2002 PRL (Ahmad et al. PRL 89, 011301): CC=1.76+/-0.11, ES=2.39+/-0.26, NC=5.09+/-0.64 (x10^6)
    r_es_a = flint.arb("0.1553")
    cc_2002, sig_cc_2002 = flint.arb("1.76"), flint.arb("0.11")
    es_2002, sig_es_2002 = flint.arb("2.39"), flint.arb("0.26")
    nc_2002, sig_nc_2002 = flint.arb("5.09"), flint.arb("0.64")
    mutau_2002 = nc_2002 - cc_2002
    sig_mutau_2002 = (sig_nc_2002 ** 2 + sig_cc_2002 ** 2).sqrt()
    es_pred_2002 = cc_2002 + r_es_a * mutau_2002

    # SNO 2013 PRC combined (Aharmim et al. PRC 88, 025501): NC = 5.25 +/- 0.16 (x10^6), P_ee(8B) = 0.317 +/- 0.018
    # (and combined SNO+SK/Borexino global P_ee ~ 0.327 -> CC = 1.72 +/- 0.08 -> mutau = 3.53 +/- 0.18 -> 67.24%)
    nc_2013, sig_nc_2013 = flint.arb("5.25"), flint.arb("0.16")
    pee_sno2013, sig_pee_sno2013 = flint.arb("0.317"), flint.arb("0.018")
    cc_2013 = nc_2013 * pee_sno2013
    mutau_2013 = nc_2013 - cc_2013
    es_2013 = cc_2013 + r_es_a * mutau_2013
    # Combined significance of non-zero Phi_mutau in SNO 2013 (from P_mutau = 1 - P_ee = 0.683 +/- 0.018 -> 37.9 sigma;
    # conservative quadrature on flux difference sqrt(sig_NC^2 + (NC*sig_Pee)^2) = 0.186 -> 19.3 sigma)
    sig_mutau_2013 = (sig_nc_2013 ** 2 + (nc_2013 * sig_pee_sno2013) ** 2).sqrt()
    sigma_mutau_2013 = mutau_2013 / sig_mutau_2013
    frac_mutau_2013 = mutau_2013 / nc_2013

    # QOU #21867 zero-fit MSW P_ee(8B)
    pee_qou_A = flint.arb(pee_8b_hodgeA_str)
    pee_qou_G = flint.arb(pee_8b_hodgeG_str)
    frac_mutau_qou_A = one_a - pee_qou_A
    frac_mutau_qou_G = one_a - pee_qou_G
    pull_qouA_vs_sno2013 = (pee_qou_A - pee_sno2013) / sig_pee_sno2013
    pull_qouG_vs_sno2013 = (pee_qou_G - pee_sno2013) / sig_pee_sno2013

    # ── 4. Gamow-Peak T_c-Scaling, 8B 0.1% Core Thermometer & Solar q_0-Thermostat ──
    kb_mev_per_k_a = flint.arb("1.380649e-23") / (e_c_a * flint.arb("1e6"))
    kbtc_a = kb_mev_per_k_a * flint.arb("1.57e7")

    def _gamow_tau_arb(z1z2: int, mu_over_mp: flint.arb) -> flint.arb:
        eg = two_a * (mu_over_mp * m_p_a) * ((pi_a * alpha_em_a * flint.arb(z1z2)) ** 2)
        return three_a * ((eg / (four_a * kbtc_a)) ** (one_a / three_a))

    tau_pp_a = _gamow_tau_arb(1, one_a / two_a)
    tau_17_a = _gamow_tau_arb(4, flint.arb(7) / flint.arb(8))
    tau_114_a = _gamow_tau_arb(7, flint.arb(14) / flint.arb(15))

    n_pp_a = (tau_pp_a - two_a) / three_a
    n_17_a = (tau_17_a - two_a) / three_a
    n_114_a = (tau_114_a - two_a) / three_a

    c_al_pp = -(two_a / three_a) * tau_pp_a
    c_al_17 = -(two_a / three_a) * tau_17_a
    c_al_114 = -(two_a / three_a) * tau_114_a

    # SNO 2013 8B relative 1-sigma precision = 0.16 / 5.25 = 3.0476% -> T_c thermometer = / 25 = 0.1219%
    rel_sno_1sig = sig_nc_2013 / nc_2013
    rel_sno_2sig = two_a * rel_sno_1sig
    tc_thermometer_1sig = rel_sno_1sig / flint.arb(25)
    rel_cno_bx_2sig = two_a * (sig_cno_bx_lo / phi_cno_bx)

    thermostat_arms: dict[str, dict[str, str]] = {}
    for t_name, t_desc, c_al_v, obs_tol_2sig in (
        (
            "thermo1_pure_gamow_pBe7_8B",
            "Direct p + 7Be Gamow-peak alpha-tunneling elasticity c_alpha = -(2/3) tau_17 at T_c = 15.7 MK",
            c_al_17,
            rel_sno_2sig,
        ),
        (
            "thermo2_ssm_fixed_Lsun_hydrostatic_8B",
            "Self-consistent fixed-L_sun Standard Solar Model hydrostatic thermostat (c_alpha = -12, Coc+2007 / Ekstrom+2010)",
            flint.arb("-12"),
            rel_sno_2sig,
        ),
        (
            "thermo3_cno_gamow_pN14_Borexino",
            "Direct p + 14N CNO bottleneck Gamow-peak elasticity c_alpha = -(2/3) tau_1,14 at T_c = 15.7 MK",
            c_al_114,
            rel_cno_bx_2sig,
        ),
    ):
        sq_v = c_al_v * ka_a
        dq_2sig = obs_tol_2sig / abs(sq_v)
        thermostat_arms[t_name] = {
            "description": t_desc,
            "c_alpha": _fmt_arb(c_al_v, 20),
            "S_q_dlnPhi_dlnq": _fmt_arb(sq_v, OUT_DPS),
            "obs_2sig_rel_tol_pct": _fmt_arb(obs_tol_2sig * flint.arb(100), 12),
            "solar_2sig_abs_dq_over_q": _fmt_arb(dq_2sig, OUT_DPS),
            "solar_2sig_abs_dq_over_q_pct": _fmt_arb(dq_2sig * flint.arb(100), 15),
        }

    # Dual-engine FLINT vs mpmath cross-check
    dual_diffs = {
        "Q_eff_AME_MeV": abs(qeff_ame_a - _arb_from_mp(qeff_ame_mp)),
        "Q_eff_QOU_FM_MeV": abs(qeff_qou_fm_a - _arb_from_mp(qeff_qou_fm_mp)),
        "K_sun_MeV_cm2_s": abs(k_sun_mev_cm2_s_a - _arb_from_mp(k_sun_mev_cm2_s_mp)) / k_sun_mev_cm2_s_a,
        "tau_pp_gamow": abs(tau_pp_a - _arb_from_mp(tau_pp_mp)),
        "tau_17_gamow": abs(tau_17_a - _arb_from_mp(tau_17_mp)),
        "tau_114_gamow": abs(tau_114_a - _arb_from_mp(tau_114_mp)),
    }
    max_dual_diff = max(dual_diffs.values())

    # ── 5. Assemble Certified Witness ──
    with mp.workdps(WORK_DPS):
        q0_str = fmt(q0_mp, OUT_DPS)

    tier_classification = {
        "policy": (
            "Explicit separation of Tier-1 exact [CommRing R] solar conservation / SNO triangle / "
            "Gamow-peak identities, QOU zero-fit Q_eff & #21867 MSW P_ee(8B) vs Tier-2 Borexino / SNO "
            "measurements and B16-GS98 vs B16-AGSS09 solar metallicity models (fitted_parameters = 0, "
            "fake_retirements = 0, selected = 'none')."
        ),
        "tier1_exact_qou_algebra_and_inputs": [
            "Stage-T2 Lean 4 theorems (SolarLuminosityCNOAndSNONeutralCurrentBridge.lean): Q_eff = B(4He) - 2 Q_n, Bahcall pp + CNO luminosity sum rule closure, model-independent SNO CC < ES < NC <-> 0 < Phi_mutau triangle & P_ee + P_mutau = 1, Gamow-peak 3n = tau - 2 & 25/4 8B/pp thermometer, and positive QOU solar thermostat S_q = c_alpha kappa_alpha > 0",
            "Upstream zero-fit QOU inputs: Q_eff^FM = 26.7517 MeV (+0.077% vs 26.7310 MeV), #21867 MSW P_ee(8B) = 0.32985-0.33099 (active conversion 66.90-67.02%), and #21857 kappa_alpha_full = -6.86193",
        ],
        "tier2_continuum_quarantined_premises": [
            "Zero-global-instance Lean structure SolarLuminosityCNOAndSNOContinuumPremise quarantining Borexino 2018/2020/2022 fluxes, SNO 2002/2013 combined NC/CC/ES fluxes, and the open B16-GS98 (HZ) vs B16-AGSS09 (LZ) Solar Abundance Problem (Vinyoles et al. 2017)",
        ],
    }

    wb = WitnessBuilder(
        "solar-luminosity-cno-and-sno-nc",
        engine="flint+mpmath+sympy",
        output_dir=_THIS.parent,
    )
    wb.set_description(
        "115-dps flint.arb + 110-dps mpmath + exact SymPy (85-dps output, 0 raw floats, 0 fitted parameters, "
        "selected=none, fake_retirements=0, q0Anchor=proton) certifying the Solar pp-CNO Bahcall luminosity "
        "sum rule (Q_eff = 26.752 MeV QOU vs 26.731 MeV exp, L_nu/L_sun = 1.028 +/- 0.093 from Borexino), "
        "SNO CC/ES/NC active-flavor triangle (67.2-68.3% conversion matching #21867 MSW 67.0% within 0.7 sigma), "
        "Borexino 2020/2022 CNO discovery (~1.0% of L_sun, favoring GS98 HZ over AGSS09 LZ), and the solar-core "
        "8B T_c^25 0.12% thermometer and Gamow q_0 thermostat (|Delta q/q_0| <= 3.3e-4 to 7.4e-4)."
    )
    for _pk, _pv in (
        ("flint_work_dps", FLINT_DPS),
        ("mpmath_work_dps", WORK_DPS),
        ("output_dps", OUT_DPS),
        ("fitted_parameters", 0),
        ("fake_retirements", 0),
        ("selected", "none"),
        ("q0_proton_pin", q0_str),
        ("T_core_solar_K", "1.57e7"),
    ):
        wb.add_parameter(_pk, _pv)

    payload: dict[str, Any] = {
        "protocol": {
            "lean_module": "QOU.Nuclear.SolarLuminosityCNOAndSNONeutralCurrentBridge",
            "premise_structure": "QOU.Nuclear.SolarLuminosityCNOAndSNONeutralCurrentBridge.SolarLuminosityCNOAndSNOContinuumPremise",
            "global_instances": 0,
            "q0_anchor": "proton",
            "selected": "none",
            "fitted_parameters": 0,
            "fake_retirements": 0,
        },
        "tier_classification": tier_classification,
        "sympy_exact_certification": sym_cert,
        "dual_engine_precision_certification": {
            "max_flint_vs_mpmath_diff": _fmt_arb(max_dual_diff, 20),
            "per_observable_diffs": {k: _fmt_arb(v, 15) for k, v in dual_diffs.items()},
        },
        "solar_qeff_and_bahcall_luminosity_sum_rule_85dps": {
            "Q_eff_AME2020_PDG_MeV": _fmt_arb(qeff_ame_a, OUT_DPS),
            "Q_eff_QOU_FM3N_PathwayA1_MeV": _fmt_arb(qeff_qou_fm_a, OUT_DPS),
            "Q_eff_QOU_bare_K4_PathwayA1_MeV": _fmt_arb(qeff_qou_bare_a, OUT_DPS),
            "Q_eff_QOU_FM3N_rel_err_pct": _fmt_arb((qeff_qou_fm_a - qeff_ame_a) / qeff_ame_a * flint.arb(100), 12),
            "K_sun_W_per_m2": _fmt_arb(k_sun_w_m2_a, 20),
            "K_sun_MeV_per_cm2_s": _fmt_arb(k_sun_mev_cm2_s_a, OUT_DPS),
            "Borexino_L_nu_over_L_sun": _fmt_arb(l_nu_over_lsun_bx, 15),
            "Borexino_L_nu_over_L_sun_unc": _fmt_arb(sig_l_nu_over_lsun_bx, 15),
            "B16_GS98_L_nu_over_L_sun": _fmt_arb(l_nu_over_lsun_hz, 15),
            "Borexino_CNO_luminosity_fraction_pct": _fmt_arb(f_cno_bx * flint.arb(100), 12),
            "B16_GS98_HZ_CNO_luminosity_fraction_pct": _fmt_arb(f_cno_hz * flint.arb(100), 12),
            "B16_AGSS09_LZ_CNO_luminosity_fraction_pct": _fmt_arb(f_cno_lz * flint.arb(100), 12),
            "Borexino_CNO_pull_vs_GS98_HZ_sigma": _fmt_arb(pull_bx_vs_hz, 12),
            "Borexino_CNO_pull_vs_AGSS09_LZ_sigma": _fmt_arb(pull_bx_vs_lz, 12),
        },
        "sno_active_flavor_triangle_and_qou_msw_21867": {
            "r_ES_cross_section_ratio": _fmt_arb(r_es_a, 10),
            "SNO_2002_PRL": {
                "Phi_CC_1e6": _fmt_arb(cc_2002, 10),
                "Phi_ES_obs_1e6": _fmt_arb(es_2002, 10),
                "Phi_ES_triangle_pred_1e6": _fmt_arb(es_pred_2002, 12),
                "Phi_NC_1e6": _fmt_arb(nc_2002, 10),
                "Phi_mutau_1e6": _fmt_arb(mutau_2002, 12),
                "Phi_mutau_significance_sigma": _fmt_arb(mutau_2002 / sig_mutau_2002, 12),
                "strict_CC_lt_ES_lt_NC": bool(cc_2002 < es_2002 < nc_2002),
            },
            "SNO_2013_PRC_combined": {
                "Phi_NC_1e6": _fmt_arb(nc_2013, 10),
                "P_ee_8B_obs": _fmt_arb(pee_sno2013, 10),
                "Phi_CC_inferred_1e6": _fmt_arb(cc_2013, 12),
                "Phi_ES_inferred_1e6": _fmt_arb(es_2013, 12),
                "Phi_mutau_inferred_1e6": _fmt_arb(mutau_2013, 12),
                "active_conversion_fraction_pct": _fmt_arb(frac_mutau_2013 * flint.arb(100), 12),
                "active_conversion_significance_sigma": _fmt_arb(sigma_mutau_2013, 12),
            },
            "QOU_21867_zero_fit_MSW_8B": {
                "Hodge_Cup_A_P_ee_8B": _fmt_arb(pee_qou_A, OUT_DPS),
                "Hodge_Cup_A_active_conversion_pct": _fmt_arb(frac_mutau_qou_A * flint.arb(100), 15),
                "Hodge_Cup_A_pull_vs_SNO2013_sigma": _fmt_arb(pull_qouA_vs_sno2013, 12),
                "Hodge_Cup_G_P_ee_8B": _fmt_arb(pee_qou_G, OUT_DPS),
                "Hodge_Cup_G_active_conversion_pct": _fmt_arb(frac_mutau_qou_G * flint.arb(100), 15),
                "Hodge_Cup_G_pull_vs_SNO2013_sigma": _fmt_arb(pull_qouG_vs_sno2013, 12),
            },
        },
        "gamow_peak_thermometer_and_q0_thermostat": {
            "kB_T_core_keV": _fmt_arb(kbtc_a * thousand_a, 15),
            "tau_pp": _fmt_arb(tau_pp_a, 20),
            "n_pp_Tc_exponent": _fmt_arb(n_pp_a, 15),
            "tau_pBe7_8B": _fmt_arb(tau_17_a, 20),
            "n_pBe7_Tc_exponent": _fmt_arb(n_17_a, 15),
            "tau_pN14_CNO": _fmt_arb(tau_114_a, 20),
            "n_pN14_CNO_Tc_exponent": _fmt_arb(n_114_a, 15),
            "dlnPhi8B_over_dlnPhipp_25over4": "6.25",
            "SNO2013_Phi8B_1sig_rel_pct": _fmt_arb(rel_sno_1sig * flint.arb(100), 12),
            "solar_core_Tc_thermometer_1sig_pct": _fmt_arb(tc_thermometer_1sig * flint.arb(100), 12),
            "thermostat_q0_arms": thermostat_arms,
        },
        "runtime_ms": int((time.monotonic_ns() - t0_ns) // 1_000_000),
    }
    for _dk, _dv in payload.items():
        wb.add_data(_dk, _dv)

    assertions_spec: list[tuple[str, bool, str]] = [
        (
            "sympy_all_6_solar_sno_and_gamow_identities_zero_defect",
            bool(sym_cert["all_zero"]),
            "SymPy exact symbolic verification",
        ),
        (
            "dual_engine_flint_vs_mpmath_agreement_below_1e95",
            bool(max_dual_diff < flint.arb("1e-95")),
            "115-dps flint.arb vs 110-dps mpmath cross-check",
        ),
        (
            "qou_zero_fit_Q_eff_within_0p1pct_of_26p731_MeV",
            bool(abs((qeff_qou_fm_a - qeff_ame_a) / qeff_ame_a) < flint.arb("0.001")),
            "Zero-fit QOU Q_eff = B(4He) - 2 Q_n",
        ),
        (
            "bahcall_luminosity_sum_rule_borexino_consistent_with_unity_within_1sigma",
            bool(abs(l_nu_over_lsun_bx - one_a) < sig_l_nu_over_lsun_bx and abs(l_nu_over_lsun_hz - one_a) < flint.arb("0.02")),
            "Bahcall solar neutrino-to-photon luminosity conservation",
        ),
        (
            "sno_triangle_active_conversion_above_15sigma_and_matches_qou_21867_msw_within_1sigma",
            bool(
                cc_2002 < es_2002 < nc_2002
                and sigma_mutau_2013 > flint.arb(15)
                and abs(pull_qouA_vs_sno2013) < flint.arb(1)
                and abs(pull_qouG_vs_sno2013) < flint.arb(1)
            ),
            "SNO CC/ES/NC triangle vs #21867 QOU zero-fit MSW P_ee(8B)",
        ),
        (
            "borexino_cno_favors_gs98_hz_over_agss09_lz_while_preserving_abundance_problem",
            bool(phi_cno_lz < phi_cno_hz < phi_cno_bx and pull_bx_vs_lz > flint.arb("3.0") and pull_bx_vs_hz < pull_bx_vs_lz),
            "Borexino 2020/2022 CNO vs B16-GS98/AGSS09",
        ),
        (
            "gamow_8B_thermometer_pins_solar_core_Tc_below_0p15pct",
            bool(tc_thermometer_1sig < flint.arb("0.0015") and n_pp_a < n_17_a < n_114_a),
            "Solar-core 8B T_c^25 thermometer",
        ),
        (
            "solar_core_8B_q0_thermostat_positive_slope_and_sub_1e_minus_3_ceiling",
            bool(
                flint.arb(thermostat_arms["thermo1_pure_gamow_pBe7_8B"]["S_q_dlnPhi_dlnq"]) > flint.arb(100)
                and flint.arb(thermostat_arms["thermo1_pure_gamow_pBe7_8B"]["solar_2sig_abs_dq_over_q"]) < flint.arb("1e-3")
                and flint.arb(thermostat_arms["thermo2_ssm_fixed_Lsun_hydrostatic_8B"]["solar_2sig_abs_dq_over_q"]) < flint.arb("1e-3")
            ),
            "Solar-core Gamow-peak q_0-thermostat",
        ),
    ]
    for a_name, a_ok, a_src in assertions_spec:
        wb.add_assertion(a_name, 1 if a_ok else 0, 1, 0, source=a_src)

    out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_str})
    print(f"Wrote {out_path} ({len(wb.assertions)} assertions, allPassed={all(a.passed for a in wb.assertions)})")
    print(f"Q_eff: QOU_FM={_fmt_arb(qeff_qou_fm_a, 8)} MeV (AME {_fmt_arb(qeff_ame_a, 8)}, +{_fmt_arb((qeff_qou_fm_a-qeff_ame_a)/qeff_ame_a*flint.arb(100), 4)}%) | max_dual={_fmt_arb(max_dual_diff, 8)}")
    print(f"Bahcall: L_nu/L_sun(Borexino)={_fmt_arb(l_nu_over_lsun_bx, 5)} +/- {_fmt_arb(sig_l_nu_over_lsun_bx, 4)} | CNO={_fmt_arb(f_cno_bx*flint.arb(100), 4)}% (HZ {_fmt_arb(f_cno_hz*flint.arb(100), 4)}%, LZ {_fmt_arb(f_cno_lz*flint.arb(100), 4)}%; pulls HZ={_fmt_arb(pull_bx_vs_hz, 4)}s, LZ={_fmt_arb(pull_bx_vs_lz, 4)}s)")
    print(f"SNO 2013: Phi_mutau/Phi_NC={_fmt_arb(frac_mutau_2013*flint.arb(100), 5)}% ({_fmt_arb(sigma_mutau_2013, 5)} sigma) | QOU #21867 MSW: {_fmt_arb(frac_mutau_qou_A*flint.arb(100), 5)}% (pull={_fmt_arb(pull_qouA_vs_sno2013, 4)}s)")
    print(f"Gamow T_c=15.7MK: tau_pp={_fmt_arb(tau_pp_a, 6)} (n={_fmt_arb(n_pp_a, 4)}) | tau_17={_fmt_arb(tau_17_a, 6)} (n={_fmt_arb(n_17_a, 5)}) | tau_114={_fmt_arb(tau_114_a, 6)} (n={_fmt_arb(n_114_a, 5)}) | Tc 1sig={_fmt_arb(tc_thermometer_1sig*flint.arb(100), 4)}%")
    for k, v in thermostat_arms.items():
        print(f"  {k:40s}: S_q={v['S_q_dlnPhi_dlnq'][:9]} | 2sig |dq/q|={v['solar_2sig_abs_dq_over_q_pct'][:7]}%")
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
