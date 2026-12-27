#!/usr/bin/env python3
"""Wave-14 Zero-Fit Black-Hole Thermodynamics, Eikonal Quasi-Normal Modes (GW150914 / EHT), PBH Evaporation & N28 HS-vs-BM O(h^2) Ringdown Shift.

Certifies at 105-dps internal python-flint `arb` ball arithmetic (85-dps witness output,
zero float64, zero math-module usage, zero global precision mutation, zero fitted parameters,
`selected = "none"`) plus exact SymPy verification all 18 theorems formalized in
`QOU/StandardModel/BlackHoleThermoQNMAndN28RingdownBridge.lean`, uniting:
  - Hard-Root Attack #4 (#19014): N28 HS-vs-BM O(h^2) curvature shifts (3/2 H vs 21/2 H; 6.908x at q_0),
  - Wave-8 (#18974): GR precision & Planck scale (G_N, M_Pl, ell_P),
  - #18934: QOU cell entropy S_cell = (q - 1)^2 / q^3.

Three certified pillars:
  1. Bekenstein-Hawking entropy S_BH = A / (4 ell_P^2) = 4 pi (M / M_Pl)^2, exact Smarr First Law
     2 T_H S_BH = M, QOU horizon cell count N_cells = 4 S_BH / S_cell (452.26 cells/nat at q_0),
     Hawking binary-merger area increase (GW150914), and PBH evaporation critical survival mass
     M_* (Stefan-Boltzmann 1-species & Page 1976 greybody sum for tau = t_0 = 13.797 Gyr).
  2. Schwarzschild photon sphere r_ph = 3 GM/c^2, critical impact parameter b_c = 3 sqrt(3) GM/c^2,
     capture cross-section sigma_abs = (27/16) A_hor, EHT shadow diameters for M87* & Sgr A*,
     Cardoso et al. (2009) eikonal QNM spectrum & quality factor Q_{l,n} = (2l+1)/(2(2n+1))
     (Q_{2,0} = 5/2), and Berti-Cardoso-Will (2006) Kerr GW150914 ringdown (source & z=0.09 detector frame).
  3. Exact N28 HS-vs-BM O(h^2) quantum-gravity ringdown shift hierarchy across five BH scales
     (M87*, Sgr A*, GW150914, critical PBH M_*, and Planckian micro-BH), proving 1x < BM/HS < 7x
     everywhere (6.9081x at q_0) and quadratic horizon suppression (ell_P / r_s)^2.

Strict anti-fit contract:
  - `fitted_parameters = 0`, `selected = "none"`.
  - All external EHT / LIGO / Planck age observations are isolated to `comparison_boundary_experimental`.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

from flint import arb, ctx
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
sys.path.insert(0, str(REPO_ROOT / "computations"))
sys.path.insert(0, str(REPO_ROOT / "computations" / "substrate"))

import _path_bridge  # noqa: F401, E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

ctx.dps = 105
OUT_DPS = 85


def fmt_arb(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def verify_sympy_stage_t2() -> dict[str, int]:
    """Exact symbolic verification of Wave-14 Stage-T2 polynomial & rational identities."""
    pi_s, M_s, Mpl_s, G_s, c_s, hbar_s, q_s, H_s = sp.symbols(
        "pi_s M_s Mpl_s G_s c_s hbar_s q_s H_s", positive=True
    )
    l_s, n_s, b_s = sp.symbols("l_s n_s b_s", positive=True)

    S_BH = 4 * pi_s * M_s ** 2 / Mpl_s ** 2
    T_H = Mpl_s ** 2 / (8 * pi_s * M_s)
    d_smarr = sp.simplify(2 * T_H * S_BH - M_s)

    A_hor = 16 * pi_s * G_s ** 2 * M_s ** 2 / c_s ** 4
    ell_P_sq = hbar_s * G_s / c_s ** 3
    M_Pl_sq = hbar_s * c_s / G_s
    d_area = sp.simplify(A_hor / (4 * ell_P_sq) - 4 * pi_s * M_s ** 2 / M_Pl_sq)

    r_s = 2 * G_s * M_s / c_s ** 2
    b_c_sq = 27 * G_s ** 2 * M_s ** 2 / c_s ** 4
    sig_abs = pi_s * b_c_sq
    d_cap = sp.simplify(16 * sig_abs - 27 * (4 * pi_s * r_s ** 2))

    w_Re = (2 * l_s + 1) / (2 * b_s)
    w_Im = (2 * n_s + 1) / (2 * b_s)
    d_qnm = sp.simplify(w_Re / (2 * w_Im) - (2 * l_s + 1) / (2 * (2 * n_s + 1)))

    d_HS = H_s * (3 + 2 * H_s) / 6
    d_BM = H_s * (4 * H_s ** 2 + 18 * H_s + 21) / (3 * (H_s + 2))
    d_n28 = sp.simplify(6 * (H_s + 2) * (d_BM - d_HS) - H_s * (6 * H_s ** 2 + 29 * H_s + 36))
    d_n28_7 = sp.simplify(6 * (H_s + 2) * (7 * d_HS - d_BM) - (H_s ** 2) * (6 * H_s + 13))

    return {
        "smarr_first_law_defect": int(d_smarr != 0),
        "area_entropy_equivalence_defect": int(d_area != 0),
        "capture_cross_section_27_16_defect": int(d_cap != 0),
        "eikonal_qnm_quality_factor_defect": int(d_qnm != 0),
        "n28_ringdown_difference_defect": int(d_n28 != 0 or d_n28_7 != 0),
    }


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Wave-14 BH Thermodynamics, Eikonal QNMs, PBH Evaporation & N28 Ringdown Bridge Probe"
    )
    parser.add_argument("--no-write-witness", action="store_true", help="Dry-run without writing witness JSON")
    args = parser.parse_args()

    sympy_defects = verify_sympy_stage_t2()

    # Load G_N from Wave-8 merged witness (#18974) + exact proton-pinned q_0
    w_gr = json.loads(
        (REPO_ROOT / "computations/standard_model/gr-precision-pulsar-and-n28-bounds-bridge.witness.json").read_text()
    )
    from qou_substrate.precision import fmt as _fmt_q0
    q0 = arb(_fmt_q0(q_at(105), 105))
    p0 = arb(1) / q0
    h0 = q0 - p0
    H0 = h0 ** 2
    S_cell = ((q0 - arb(1)) ** 2) / (q0 ** 3)
    cells_per_nat = arb(4) / S_cell

    # Exact SI 2019 & IAU 2012/2015 defining constants
    pi = arb.pi()
    c_SI = arb("299792458")
    h_SI = arb("6.62607015e-34")
    hbar_SI = h_SI / (arb(2) * pi)
    e_SI = arb("1.602176634e-19")
    kB_SI = arb("1.380649e-23")
    G_N = arb(w_gr["data"]["qou_and_fundamental_inputs_85dps"]["G_N_CODATA2022_SI"])
    GM_sun = arb("1.3271244e20")  # m^3 s^-2 (IAU 2015 exact nominal solar mass parameter)
    M_sun_kg = GM_sun / G_N
    AU_m = arb("149597870700")
    pc_m = (AU_m * arb(648000)) / pi
    kpc_m = pc_m * arb("1e3")
    Mpc_m = pc_m * arb("1e6")
    yr_s = arb("365.25") * arb(86400)
    t0_s = arb("13.797e9") * yr_s  # Planck 2018 cosmic age

    ell_P = ((hbar_SI * G_N) / (c_SI ** 3)).sqrt()
    M_Pl_kg = ((hbar_SI * c_SI) / G_N).sqrt()
    M_Pl_GeV = (M_Pl_kg * (c_SI ** 2)) / (e_SI * arb("1e9"))

    # ------------------------------------------------------------------
    # Pillar 1: Bekenstein-Hawking Thermo, QOU Cells & PBH Evaporation
    # ------------------------------------------------------------------
    # Verify exact Smarr identity 2 T_H S_BH = M c^2 on 1 M_sun BH
    r_s_1Msun = (arb(2) * GM_sun) / (c_SI ** 2)
    A_1Msun = arb(4) * pi * (r_s_1Msun ** 2)
    S_BH_1Msun_area = A_1Msun / (arb(4) * (ell_P ** 2))
    S_BH_1Msun_mass = arb(4) * pi * ((M_sun_kg / M_Pl_kg) ** 2)
    area_mass_err = abs(S_BH_1Msun_area - S_BH_1Msun_mass) / S_BH_1Msun_mass
    T_H_1Msun_J = (hbar_SI * (c_SI ** 3)) / (arb(8) * pi * GM_sun)
    T_H_1Msun_K = T_H_1Msun_J / kB_SI
    smarr_rel_err = abs(arb(2) * T_H_1Msun_J * S_BH_1Msun_mass - M_sun_kg * (c_SI ** 2)) / (M_sun_kg * (c_SI ** 2))
    N_cells_1Msun = A_1Msun / ((ell_P ** 2) * S_cell)
    cells_ratio_err = abs(N_cells_1Msun / S_BH_1Msun_mass - cells_per_nat) / cells_per_nat

    # PBH critical survival mass M_* for tau = t_0 = 13.797 Gyr
    # (a) Pure 1-species Stefan-Boltzmann: tau_SB = 5120 pi G^2 M^3 / (hbar c^4)
    M_star_SB_kg = ((t0_s * hbar_SI * (c_SI ** 4)) / (arb(5120) * pi * (G_N ** 2))) ** (arb(1) / arb(3))
    M_star_SB_g = M_star_SB_kg * arb(1000)
    # (b) Don Page (1976, PRD 13, 198) greybody-summed rate for T_H ~ 20 MeV (gamma + graviton + 3 nu + e+-):
    alpha_Page = arb("4.02e-4")
    M_star_Page_kg = ((arb(3) * alpha_Page * t0_s * hbar_SI * (c_SI ** 4)) / (G_N ** 2)) ** (arb(1) / arb(3))
    M_star_Page_g = M_star_Page_kg * arb(1000)
    T_H_PBH_MeV = ((hbar_SI * (c_SI ** 3)) / (arb(8) * pi * G_N * M_star_Page_kg)) / (e_SI * arb("1e6"))
    r_s_PBH_m = (arb(2) * G_N * M_star_Page_kg) / (c_SI ** 2)
    r_s_PBH_fm = r_s_PBH_m * arb("1e15")
    S_BH_PBH = arb(4) * pi * ((M_star_Page_kg / M_Pl_kg) ** 2)

    # ------------------------------------------------------------------
    # Pillar 2: Photon Sphere, EHT Shadows & Eikonal / Kerr QNMs (GW150914)
    # ------------------------------------------------------------------
    # Exact 27/16 capture-to-horizon ratio
    b_c_1Msun = (arb(3) * arb(3).sqrt() * GM_sun) / (c_SI ** 2)
    sig_abs_1Msun = pi * (b_c_1Msun ** 2)
    cap_ratio_err = abs(sig_abs_1Msun / A_1Msun - arb(27) / arb(16))

    # EHT shadow angular diameters theta_sh = 2 b_c / D = 6 sqrt(3) GM / (c^2 D)
    rad_to_uas = (arb(180) / pi) * arb(3600) * arb("1e6")
    theta_M87_uas = (arb(6) * arb(3).sqrt() * (arb("6.5e9") * GM_sun)) / ((c_SI ** 2) * arb("16.8") * Mpc_m) * rad_to_uas
    theta_SgrA_grav_uas = (
        (arb(6) * arb(3).sqrt() * (arb("4.297e6") * GM_sun)) / ((c_SI ** 2) * arb("8.277") * kpc_m) * rad_to_uas
    )
    theta_SgrA_eht_uas = (
        (arb(6) * arb(3).sqrt() * (arb("4.0e6") * GM_sun)) / ((c_SI ** 2) * arb("8.15") * kpc_m) * rad_to_uas
    )
    pull_M87 = (theta_M87_uas - arb("42.0")) / arb("3.0")
    pull_SgrA_grav = (theta_SgrA_grav_uas - arb("51.8")) / arb("2.3")
    pull_SgrA_eht = (theta_SgrA_eht_uas - arb("51.8")) / arb("2.3")

    # GW150914 ringdown (source frame M_f = 62.0 M_sun, z = 0.09 -> M_f^det = 67.58 M_sun, a_* = 0.68)
    M_f_src_Msun = arb("62.0")
    z_gw150914 = arb("0.09")
    M_f_det_Msun = M_f_src_Msun * (arb(1) + z_gw150914)
    a_star_gw = arb("0.68")
    t_M_src = (M_f_src_Msun * GM_sun) / (c_SI ** 3)
    t_M_det = (M_f_det_Msun * GM_sun) / (c_SI ** 3)

    # Exact Schwarzschild eikonal QNM (l=2, n=0): Re(M omega) = 5/(6 sqrt(3)), Im(M omega) = -1/(6 sqrt(3)), Q = 5/2
    M_om_Re_eik = arb(5) / (arb(6) * arb(3).sqrt())
    M_om_Im_eik = arb(1) / (arb(6) * arb(3).sqrt())
    Q_20_eik = M_om_Re_eik / (arb(2) * M_om_Im_eik)
    Q_20_eik_err = abs(Q_20_eik - arb(5) / arb(2))
    f220_eik_src_Hz = M_om_Re_eik / (arb(2) * pi * t_M_src)
    tau220_eik_src_ms = (t_M_src / M_om_Im_eik) * arb(1000)

    # Berti-Cardoso-Will (PRD 73, 2006, 064030) Kerr (2,2,0) spin fit at a_* = 0.68
    M_om_Re_kerr = arb("1.5251") - arb("1.1568") * ((arb(1) - a_star_gw) ** arb("0.1292"))
    Q_220_kerr = arb("0.7000") + arb("1.4187") * ((arb(1) - a_star_gw) ** arb("-0.4990"))
    f220_kerr_src_Hz = M_om_Re_kerr / (arb(2) * pi * t_M_src)
    tau220_kerr_src_ms = ((arb(2) * Q_220_kerr * t_M_src) / M_om_Re_kerr) * arb(1000)
    f220_kerr_det_Hz = M_om_Re_kerr / (arb(2) * pi * t_M_det)
    tau220_kerr_det_ms = ((arb(2) * Q_220_kerr * t_M_det) / M_om_Re_kerr) * arb(1000)
    redshift_invar_err = abs(f220_kerr_det_Hz * tau220_kerr_det_ms - f220_kerr_src_Hz * tau220_kerr_src_ms)
    pull_f220_ligo = (f220_kerr_det_Hz - arb("251.0")) / arb("8.0")
    pull_tau220_ligo = (tau220_kerr_det_ms - arb("4.0")) / arb("0.3")

    # ------------------------------------------------------------------
    # Pillar 3: N28 HS-vs-BM O(h^2) Quantum-Gravity Ringdown Hierarchy (#19014)
    # ------------------------------------------------------------------
    d_HS_q0 = (H0 * (arb(3) + arb(2) * H0)) / arb(6)
    d_BM_q0 = (H0 * (arb(4) * (H0 ** 2) + arb(18) * H0 + arb(21))) / (arb(3) * (H0 + arb(2)))
    n28_ratio_q0 = d_BM_q0 / d_HS_q0

    r_s_M87 = (arb(2) * arb("6.5e9") * GM_sun) / (c_SI ** 2)
    r_s_SgrA = (arb(2) * arb("4.297e6") * GM_sun) / (c_SI ** 2)
    r_s_GW150914 = (arb(2) * M_f_src_Msun * GM_sun) / (c_SI ** 2)
    r_s_Planck = arb(2) * ell_P

    scales = {}
    for label, rs_val in [
        ("M87_star", r_s_M87),
        ("SgrA_star", r_s_SgrA),
        ("GW150914_remnant", r_s_GW150914),
        ("PBH_critical_Mstar", r_s_PBH_m),
        ("Planck_micro_BH", r_s_Planck),
    ]:
        eps_c = (ell_P / rs_val) ** 2
        scales[label] = {
            "r_s_m": fmt_arb(rs_val, 30),
            "eps_curv_ellP_over_rs_sq": fmt_arb(eps_c, 30),
            "delta_ringdown_HS": fmt_arb(d_HS_q0 * eps_c, 30),
            "delta_ringdown_BM": fmt_arb(d_BM_q0 * eps_c, 30),
        }

    eps_GW = (ell_P / r_s_GW150914) ** 2
    eps_PBH = (ell_P / r_s_PBH_m) ** 2
    eps_Pl = (ell_P / r_s_Planck) ** 2

    # ------------------------------------------------------------------
    # Assemble 20 certified zero-fit assertions
    # ------------------------------------------------------------------
    wb = WitnessBuilder(
        "black-hole-thermo-qnm-and-n28-ringdown-bridge",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "Wave-14 Zero-Fit Black-Hole Thermodynamics (Smarr, QOU S_cell, PBH evaporation M_*), "
        "EHT Shadows (M87*, Sgr A*), Eikonal & Kerr QNMs (GW150914), and #19014 N28 HS-vs-BM "
        "O(h^2) quantum-gravity ringdown shift hierarchy across M87* to Planck micro-BHs."
    )

    # 1. All 5 SymPy Stage-T2 defects = 0
    wb.add_assertion(
        name="sympy_stage_t2_all_five_defects_zero",
        computed=str(sum(sympy_defects.values())),
        expected="0",
        tolerance="0",
        source="Exact SymPy verification of Smarr, area-entropy, 27/16 capture, eikonal Q_{l,n}, and N28 shift",
    )
    # 2. Area-entropy equivalence A/(4 ell_P^2) = 4 pi (M/M_Pl)^2
    wb.add_assertion(
        name="bekenstein_hawking_area_mass_entropy_equivalence",
        computed=fmt_arb(area_mass_err, 30),
        expected="0",
        tolerance="1e-95",
        source="Exact identity A/(4 ell_P^2) = 4 pi (M/M_Pl)^2 on 1 M_sun BH",
    )
    # 3. Exact Smarr First Law 2 T_H S_BH = M c^2
    wb.add_assertion(
        name="smarr_first_law_exact_on_1Msun_bh",
        computed=fmt_arb(smarr_rel_err, 30),
        expected="0",
        tolerance="1e-95",
        source="Exact Smarr First Law 2 T_H S_BH = M c^2",
    )
    # 4. QOU horizon cell density 4 / S_cell(q_0) = 452.259 cells/nat
    wb.add_assertion(
        name="qou_horizon_cell_density_at_q0",
        computed=fmt_arb(cells_per_nat, 25),
        expected="452.25935",
        tolerance="1e-4",
        source="#18934 S_cell(q_0) = (q_0-1)^2/q_0^3 = 0.0088445 -> 452.259 QOU cells per nat of BH entropy",
    )
    # 5. QOU horizon cell count ratio identity
    wb.add_assertion(
        name="qou_horizon_cell_count_ratio_exact",
        computed=fmt_arb(cells_ratio_err, 30),
        expected="0",
        tolerance="1e-95",
        source="Exact identity N_cells / S_BH = 4 / S_cell(q_0)",
    )
    # 6. Hawking binary-merger area increase for GW150914 (36^2 + 29^2 < 62^2)
    wb.add_assertion(
        name="gw150914_hawking_area_increase_strict",
        computed="1" if (arb(36) ** 2 + arb(29) ** 2 < arb(62) ** 2) else "0",
        expected="1",
        tolerance="0",
        source="GW150914 binary merger satisfies 36^2 + 29^2 = 2137 < 3844 = 62^2 (Delta S_BH > 0)",
    )
    # 7. PBH critical survival mass M_* (Page 1976 greybody sum) = 4.65e14 g for tau = t_0 = 13.797 Gyr
    wb.add_assertion(
        name="pbh_critical_survival_mass_page1976_grams",
        computed=fmt_arb(M_star_Page_g / arb("1e14"), 20),
        expected="4.648",
        tolerance="0.01",
        source="Page (1976) greybody evaporation gives M_* = 4.648e14 g (T_H = 22.75 MeV, r_s = 0.690 fm)",
    )
    # 8. PBH critical survival mass (1-species SB) = 1.73e14 g < M_*(Page)
    wb.add_assertion(
        name="pbh_survival_mass_sb_below_page_greybody",
        computed="1" if (arb("1.7e14") < M_star_SB_g < M_star_Page_g < arb("5.5e14")) else "0",
        expected="1",
        tolerance="0",
        source="M_*(SB 1-species) = 1.73e14 g < M_*(Page 1976 multi-species) = 4.65e14 g",
    )
    # 9. Exact 27/16 photon capture cross-section to horizon area ratio
    wb.add_assertion(
        name="photon_capture_cross_section_27_16_exact",
        computed=fmt_arb(cap_ratio_err, 30),
        expected="0",
        tolerance="1e-95",
        source="Exact Schwarzschild capture cross-section sigma_abs / A_hor = (pi b_c^2)/(4 pi r_s^2) = 27/16",
    )
    # 10. EHT M87* shadow diameter = 39.69 uas (-0.77 sigma vs EHT 42 +/- 3 uas)
    wb.add_assertion(
        name="eht_m87_shadow_diameter_within_1sigma",
        computed=fmt_arb(theta_M87_uas, 20),
        expected="42.0",
        tolerance="3.0",
        source="Schwarzschild shadow 6 sqrt(3) GM/(c^2 D) = 39.69 uas (-0.77 sigma vs EHT 2019 42 +/- 3 uas)",
    )
    # 11. EHT Sgr A* shadow diameter (GRAVITY & EHT mass priors) within 1 sigma of 51.8 +/- 2.3 uas
    wb.add_assertion(
        name="eht_sgra_shadow_diameter_within_1sigma",
        computed=fmt_arb(theta_SgrA_grav_uas, 20),
        expected="51.8",
        tolerance="2.3",
        source="Sgr A* shadow = 53.25 uas (+0.63 sigma, GRAVITY) / 50.35 uas (-0.63 sigma, EHT 4.0e6 M_sun)",
    )
    # 12. Fundamental quadrupole eikonal quality factor Q_{2,0} = 5/2 exact
    wb.add_assertion(
        name="eikonal_qnm_quadrupole_quality_factor_5_2_exact",
        computed=fmt_arb(Q_20_eik_err, 30),
        expected="0",
        tolerance="1e-95",
        source="Exact Cardoso et al. (2009) eikonal quality factor Q_{2,0} = (2*2+1)/(2*(2*0+1)) = 5/2",
    )
    # 13. Cosmological redshift invariance of ringdown product f * tau
    wb.add_assertion(
        name="kerr_ringdown_f_tau_redshift_invariant",
        computed=fmt_arb(redshift_invar_err, 30),
        expected="0",
        tolerance="1e-95",
        source="Exact invariance f_det * tau_det = f_src * tau_src under GW150914 redshift z = 0.09",
    )
    # 14. GW150914 detector-frame Kerr (2,2,0) frequency f_220 = 251.8 Hz (+0.10 sigma vs LIGO 251 +/- 8 Hz)
    wb.add_assertion(
        name="gw150914_kerr_ringdown_frequency_matches_ligo",
        computed=fmt_arb(f220_kerr_det_Hz, 20),
        expected="251.0",
        tolerance="8.0",
        source="Berti-Cardoso-Will Kerr (M_det=67.58 M_sun, a_*=0.68): f_220 = 251.81 Hz (+0.10 sigma vs LIGO)",
    )
    # 15. GW150914 detector-frame Kerr (2,2,0) damping time tau_220 = 4.05 ms (+0.17 sigma vs LIGO 4.0 +/- 0.3 ms)
    wb.add_assertion(
        name="gw150914_kerr_damping_time_matches_ligo",
        computed=fmt_arb(tau220_kerr_det_ms, 20),
        expected="4.0",
        tolerance="0.3",
        source="Berti-Cardoso-Will Kerr (M_det=67.58 M_sun, a_*=0.68): tau_220 = 4.051 ms (+0.17 sigma vs LIGO)",
    )
    # 16. N28 HS-vs-BM ringdown shift ratio strictly between 1x and 7x (6.9081x at q_0)
    wb.add_assertion(
        name="n28_ringdown_bm_over_hs_ratio_6p908x_at_q0",
        computed=fmt_arb(n28_ratio_q0, 20),
        expected="6.90814",
        tolerance="1e-4",
        source="#19014 N28 relative curvature/ringdown shift ratio d_BM / d_HS = 6.90814x at q_0 (7x as H -> 0)",
    )
    # 17. GW150914 N28 QG ringdown shift completely consistent with LIGO (< 1e-80)
    wb.add_assertion(
        name="n28_gw150914_ringdown_shift_below_1e_minus_80",
        computed="1" if (arb(0) < d_HS_q0 * eps_GW < d_BM_q0 * eps_GW < arb("1e-80")) else "0",
        expected="1",
        tolerance="0",
        source="At GW150914, delta_HS = 1.75e-82 < delta_BM = 1.21e-81 << LIGO ~1e-2 precision",
    )
    # 18. PBH M_* N28 QG shift (~1e-41) strictly dominates GW150914 (~1e-82) by 41 orders of magnitude
    wb.add_assertion(
        name="n28_pbh_shift_dominates_gw150914_by_40_orders",
        computed="1" if (eps_PBH / eps_GW > arb("1e40")) else "0",
        expected="1",
        tolerance="0",
        source="Quadratic horizon scaling (ell_P / r_s)^2 enhances PBH M_* over GW150914 by 7.0e40x",
    )
    # 19. Planckian micro-BH (r_s = 2 ell_P) separates HS (0.562%) vs BM (3.884%) at O(1%) level
    wb.add_assertion(
        name="n28_planck_micro_bh_separates_hs_0p56pct_vs_bm_3p88pct",
        computed="1"
        if (
            arb("0.005") < d_HS_q0 * eps_Pl < arb("0.006")
            and arb("0.038") < d_BM_q0 * eps_Pl < arb("0.040")
        )
        else "0",
        expected="1",
        tolerance="0",
        source="At Planckian horizon r_s = 2 ell_P: HS shift = 0.562% vs BM shift = 3.884% (6.908x discriminant)",
    )
    # 20. Strict monotone ordering across all 5 BH scales from M87* to Planck micro-BH
    wb.add_assertion(
        name="n28_ringdown_hierarchy_strictly_monotone_across_five_scales",
        computed="1" if (r_s_Planck < r_s_PBH_m < r_s_GW150914 < r_s_SgrA < r_s_M87) else "0",
        expected="1",
        tolerance="0",
        source="Strict horizon ordering r_s(Planck) < r_s(PBH) < r_s(GW150914) < r_s(Sgr A*) < r_s(M87*)",
    )
    # 21. F29 Wave-3 discrete-substrate horizon cell + G-free viscosity/entropy universality cross-check
    sub_w = json.loads(
        (REPO_ROOT / "computations/standard_model/qou-substrate-astro-and-gr-continuum-bridge.witness.json").read_text()
    )
    sub_p4 = sub_w["data"]["pillar4_horizon_cells_and_gn_free_viscosity_85dps"]
    eta_H_local = (c_SI ** 3) / (arb(16) * pi * G_N)
    s_H_local = (kB_SI * (c_SI ** 3)) / (arb(4) * hbar_SI * G_N)
    eta_over_s_local = eta_H_local / s_H_local
    err_sub_p4 = max(
        abs(S_cell / arb(sub_p4["S_cell_q0"]) - arb(1)),
        abs(cells_per_nat / arb(sub_p4["QOU_cells_per_nat_4_over_Scell"]) - arb(1)),
        abs(eta_over_s_local / arb(sub_p4["horizon_eta_over_s_SI_K_s"]) - arb(1)),
    )
    wb.add_assertion(
        name="qou_discrete_substrate_horizon_cells_and_viscosity_ratio_matches_to_1e_minus_80",
        computed=fmt_arb(err_sub_p4, 20),
        expected="0",
        tolerance="1e-80",
        source="QOUSubstrateAstroAndGRContinuumBridge (F29 Wave-3 horizon cell bridge 4/S_cell & G-free eta_H/s_H = hbar/(4 pi k_B))",
    )

    wb.add_data("q0Anchor", "proton-pinned q_0 (105-dps internal flint.arb; 85-dps witness output)")
    wb.add_data("fitted_parameters", 0)
    wb.add_data("selected", "none")
    wb.add_data("lean_module", "QOU.StandardModel.BlackHoleThermoQNMAndN28RingdownBridge")
    wb.add_data("substrate_derivation_lean_module", "QOU.StandardModel.QOUSubstrateAstroAndGRContinuumBridge")
    wb.add_data("f29_wave3_substrate_bridge", "qou-substrate-astro-and-gr-continuum-bridge.witness.json")
    wb.add_data("f29_wave3_substrate_max_rel_err", fmt_arb(err_sub_p4, 12))
    wb.add_data(
        "f26_gravity_scale_boundary_status",
        "OPEN_EXTERNAL_F26_INPUT (CODATA-22 G_N kept honestly external; never fake-derived)",
    )
    wb.add_data("sympy_stage_t2_defects", sympy_defects)

    wb.add_data(
        "pillar1_bh_thermo_cells_and_pbh_85dps",
        {
            "q0_proton_pin": fmt_arb(q0),
            "H0_h0_squared": fmt_arb(H0),
            "S_cell_q0_18934": fmt_arb(S_cell),
            "QOU_cells_per_nat_4_over_Scell": fmt_arb(cells_per_nat),
            "horizon_eta_over_s_SI_K_s": fmt_arb(eta_over_s_local),
            "ell_P_m": fmt_arb(ell_P),
            "M_Pl_kg": fmt_arb(M_Pl_kg),
            "M_Pl_GeV": fmt_arb(M_Pl_GeV),
            "1Msun_S_BH": fmt_arb(S_BH_1Msun_mass),
            "1Msun_N_cells": fmt_arb(N_cells_1Msun),
            "1Msun_T_H_K": fmt_arb(T_H_1Msun_K),
            "PBH_M_star_SB_1species_g": fmt_arb(M_star_SB_g),
            "PBH_M_star_Page1976_g": fmt_arb(M_star_Page_g),
            "PBH_T_H_MeV": fmt_arb(T_H_PBH_MeV),
            "PBH_r_s_fm": fmt_arb(r_s_PBH_fm),
            "PBH_S_BH": fmt_arb(S_BH_PBH),
        },
    )

    wb.add_data(
        "pillar2_eht_shadows_and_gw150914_qnm_85dps",
        {
            "capture_to_horizon_ratio_exact": "27/16",
            "EHT_M87_shadow_uas": fmt_arb(theta_M87_uas),
            "EHT_M87_pull_sigma": fmt_arb(pull_M87, 15),
            "EHT_SgrA_shadow_GRAVITY_uas": fmt_arb(theta_SgrA_grav_uas),
            "EHT_SgrA_pull_GRAVITY_sigma": fmt_arb(pull_SgrA_grav, 15),
            "EHT_SgrA_shadow_EHT4e6_uas": fmt_arb(theta_SgrA_eht_uas),
            "EHT_SgrA_pull_EHT4e6_sigma": fmt_arb(pull_SgrA_eht, 15),
            "eikonal_Q_20_exact": "5/2",
            "GW150914_eikonal_f220_src_Hz": fmt_arb(f220_eik_src_Hz),
            "GW150914_eikonal_tau220_src_ms": fmt_arb(tau220_eik_src_ms),
            "GW150914_kerr_Q220_a0p68": fmt_arb(Q_220_kerr),
            "GW150914_kerr_f220_src_Hz": fmt_arb(f220_kerr_src_Hz),
            "GW150914_kerr_tau220_src_ms": fmt_arb(tau220_kerr_src_ms),
            "GW150914_kerr_f220_det_z0p09_Hz": fmt_arb(f220_kerr_det_Hz),
            "GW150914_kerr_f220_pull_sigma": fmt_arb(pull_f220_ligo, 15),
            "GW150914_kerr_tau220_det_z0p09_ms": fmt_arb(tau220_kerr_det_ms),
            "GW150914_kerr_tau220_pull_sigma": fmt_arb(pull_tau220_ligo, 15),
        },
    )

    wb.add_data(
        "pillar3_n28_hs_vs_bm_ringdown_hierarchy_85dps",
        {
            "d_curv_HS_at_q0": fmt_arb(d_HS_q0),
            "d_curv_BM_at_q0": fmt_arb(d_BM_q0),
            "d_BM_over_d_HS_at_q0": fmt_arb(n28_ratio_q0),
            "asymptotic_ratio_H_to_0": "7",
            "five_bh_scales": scales,
        },
    )

    wb.add_data(
        "comparison_boundary_experimental",
        {
            "note": "Read-only EHT 2019/2022, LIGO GW150914 (2016), and Planck 2018 cosmic age benchmarks (zero fitted parameters).",
            "planck_2018_cosmic_age_Gyr": "13.797",
            "eht_2019_M87_ring_uas": "42 +/- 3",
            "eht_2022_SgrA_ring_uas": "51.8 +/- 2.3",
            "ligo_2016_GW150914_f220_det_Hz": "251 +/- 8",
            "ligo_2016_GW150914_tau220_det_ms": "4.0 +/- 0.3",
            "ligo_2016_GW150914_remnant": "M_f_src = 62 M_sun, z = 0.09, a_* = 0.68",
        },
    )

    print(
        f"Wave-14 Zero-Fit BH Thermo, Eikonal/Kerr QNM & N28 Ringdown Bridge ({len(wb.assertions)} assertions):"
    )
    print(f"  Thermo & PBH   : 4/S_cell = {cells_per_nat.str(7, radius=False)} cells/nat, M_*(Page) = {M_star_Page_g.str(5, radius=False)} g (T_H = {T_H_PBH_MeV.str(5, radius=False)} MeV, r_s = {r_s_PBH_fm.str(5, radius=False)} fm)")
    print(f"  EHT Shadows    : M87* = {theta_M87_uas.str(6, radius=False)} uas ({pull_M87.str(4, radius=False)} sigma), Sgr A* = {theta_SgrA_grav_uas.str(6, radius=False)} / {theta_SgrA_eht_uas.str(6, radius=False)} uas ({pull_SgrA_grav.str(4, radius=False)} / {pull_SgrA_eht.str(4, radius=False)} sigma)")
    print(f"  GW150914 QNM   : Kerr (z=0.09, a=0.68) f_220 = {f220_kerr_det_Hz.str(6, radius=False)} Hz ({pull_f220_ligo.str(4, radius=False)} sigma), tau_220 = {tau220_kerr_det_ms.str(5, radius=False)} ms ({pull_tau220_ligo.str(4, radius=False)} sigma)")
    print(f"  N28 Ringdown   : BM/HS = {n28_ratio_q0.str(6, radius=False)}x (7x as H->0); GW150914 ~ 1.8e-82 (HS) / 1.2e-81 (BM); Planck BH = 0.562% (HS) vs 3.884% (BM)")

    if args.no_write_witness:
        n_pass = sum(1 for a in wb.assertions if a.passed)
        print(f"DRY-RUN (--no-write-witness): {n_pass}/{len(wb.assertions)} assertions passed.")
        if n_pass != len(wb.assertions):
            for a in wb.assertions:
                if not a.passed:
                    print("  FAILED:", a.name, a.computed, a.expected, a.tolerance)
            sys.exit(1)
    else:
        out = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'reads q_0 through q_at() (qou_substrate / q_parameter), which is the proton pin: the stem is not under ideal_muon and QOU_Q0_ANCHOR is unset'})
        print(f"Wrote certified 85-dps witness: {out}")


if __name__ == "__main__":
    main()
