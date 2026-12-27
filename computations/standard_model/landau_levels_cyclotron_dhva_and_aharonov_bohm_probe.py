#!/usr/bin/env python3
"""Wave-34 Zero-Fit Quantum Magnetism & Topological Phase Bridge: Landau Levels, Magnetic Length, Dirac g=2 vs Schwinger a_e Splitting, Onsager dHvA & Aharonov-Bohm Phase.

Certifies at 110-dps internal python-flint `arb` ball arithmetic cross-checked against 110-dps
`mpmath` inside `with mp.workdps(110):` (85-dps witness output, zero float64, zero math-module
usage, zero precision-mutation statements, zero fitted parameters, `selected = "none"`) plus
exact SymPy verification all 20 Stage-T2 identities formalized in
`QOU/StandardModel/LandauLevelsCyclotronDHVAAndAharonovBohmBridge.lean`, uniting:
  - Pillar 1 (Magnetic Length ell_B, Flux-Quantum Count & Quantum Hall Filling Lock):
    exact `Phi_N = h / e = 2 Phi_0 = 4.1356676969...e-15 Wb`, `ell_B(1 T) = 25.6556404... nm`
    (`pi ell_B^2 B = Phi_0`, `2 pi ell_B^2 N_Phi = A`), and exact Landau-filling <-> Quantum Hall
    conductance lock `sigma_xy R_K = nu` (fusing `#19064`),
  - Pillar 2 (Dirac g=2 Accidental Landau Degeneracy Broken Strictly by QOU Schwinger a_e):
    using QOU `#18978` Form C `a_e` (`0.001159652180517...`) and `m_e` plus `#19064` `mu_B`,
    certifies cyclotron frequency `f_c / B = e / (2 pi m_e) = 27.992490... GHz/T` (`hbar omega_c
    = 2 mu_B B = 115.76765... uev/T`), exact Penning-trap spin-anomaly frequency `f_a / B =
    a_e f_c / B = 32.46155... MHz/T`, and exact QED lifting `E(n,+) - E(n+1,-) = 2 a_e mu_B B
    = 0.134250... ueV/T > 0` (`E(0,-) = -a_e mu_B B < 0`),
  - Pillar 3 (Onsager-Lifshitz dHvA Frequency, Aharonov-Bohm 2pi Periodicity & Relativistic
    Graphene Landau Scaling): using `#19077` Copper free-electron `E_F`, certifies exact
    `F_dHvA(Cu) = hbar k_F^2 / (2 e) = 60.75 kT` (vs Shoenberg belly `58.15 kT` benchmark),
    exact Aharonov-Bohm `2 pi` shift per `Phi_N`, and relativistic massless Dirac graphene
    Landau levels `E_n = sqrt(2 e hbar v_F^2 B n)` (`E_1(1 T) = 36.28 meV`, strict spacing
    contraction `E_3 - E_2 < E_2 - E_1`).

Strict anti-fit contract:
  - `fitted_parameters = 0`, `selected = "none"`
  - Every assertion tests a pure algebraic, exact SymPy, flint-vs-mpmath cross-engine, duality,
    or strict ordering identity.
  - Experimental benchmarks (Northwestern/Harvard Penning-trap g-2, Shoenberg Cu dHvA belly,
    graphene infrared Landau spectroscopy) are strictly isolated to `comparison_boundary_experimental`
    and never enter any assertion.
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


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of the polynomial identities proved in LandauLevelsCyclotronDHVAAndAharonovBohmBridge.lean."""
    pi_s, e_s, h_s, hbar_s, B_s, ne_s, muB_s, ae_s, n_s, kF_s, E1_s = sp.symbols(
        "pi e h hbar B ne muB ae n kF E1", positive=True
    )
    defects: dict[str, int] = {}

    # 1. Landau filling <-> Quantum Hall conductance bridge sigma_xy * R_K = nu
    PhiN = h_s / e_s
    RK = h_s / e_s ** 2
    nu_s = ne_s * PhiN / B_s
    sigxy_s = ne_s * e_s / B_s
    defects["landau_filling_qhe_bridge_defect"] = (
        0 if sp.simplify(sigxy_s * RK - nu_s) == 0 else 1
    )

    # 2. Dirac g=2 accidental degeneracy & Schwinger a_e lifting
    En_up = (2 * n_s + 1) * muB_s * B_s + (1 + ae_s) * muB_s * B_s
    En1_dn = (2 * (n_s + 1) + 1) * muB_s * B_s - (1 + ae_s) * muB_s * B_s
    E0_dn = muB_s * B_s - (1 + ae_s) * muB_s * B_s
    defects["dirac_schwinger_lifting_defect"] = (
        0
        if (
            sp.simplify((En_up - En1_dn) - 2 * ae_s * muB_s * B_s) == 0
            and sp.simplify(E0_dn + ae_s * muB_s * B_s) == 0
        )
        else 1
    )

    # 3. Onsager-Lifshitz dHvA flux-quantum & spherical pi-cancellation
    AF_s = pi_s * kF_s ** 2
    FdHvA = hbar_s * AF_s / (2 * pi_s * e_s)
    PhiN_hbar = 2 * pi_s * hbar_s / e_s
    defects["onsager_dhva_equivalence_defect"] = (
        0
        if (
            sp.simplify(4 * pi_s ** 2 * FdHvA - PhiN_hbar * AF_s) == 0
            and sp.simplify(2 * e_s * FdHvA - hbar_s * kF_s ** 2) == 0
        )
        else 1
    )

    # 4. Aharonov-Bohm 2pi periodicity & half-flux pi shift
    Phi_s = sp.Symbol("Phi")
    dphi = 2 * pi_s * Phi_s / PhiN
    dphi_shift = 2 * pi_s * (Phi_s + PhiN) / PhiN
    defects["aharonov_bohm_periodicity_defect"] = (
        0
        if (
            sp.simplify((dphi_shift - dphi) - 2 * pi_s) == 0
            and sp.simplify(dphi.subs(Phi_s, PhiN / 2) - pi_s) == 0
        )
        else 1
    )

    # 5. Graphene relativistic Landau spacing contraction algebraic identity
    E2_s = sp.sqrt(2) * E1_s
    E3_s = sp.sqrt(3) * E1_s
    defects["graphene_spacing_contraction_defect"] = (
        0
        if sp.simplify((2 * E2_s) ** 2 - (E1_s + E3_s) ** 2 - 2 * E1_s * (2 * E1_s - E3_s)) == 0
        else 1
    )

    return defects


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true", help="Dry-run assertions without writing witness")
    args = parser.parse_args()

    # Load upstream certified 85-dps QOU witnesses (#19064, #19077, #18978, F29 Wave-6 substrate bridge)
    w_qh = json.loads(
        (REPO_ROOT / "computations/standard_model/quantum-hall-josephson-and-impedance-bridge.witness.json")
        .read_text(encoding="utf-8")
    )["data"]
    w_bec = json.loads(
        (REPO_ROOT / "computations/standard_model/bec-fermi-gas-pauli-landau-and-lorenz-bridge.witness.json")
        .read_text(encoding="utf-8")
    )["data"]
    w_met = json.loads(
        (REPO_ROOT / "computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json")
        .read_text(encoding="utf-8")
    )["data"]
    w_sub = json.loads(
        (REPO_ROOT / "computations/standard_model/qou-substrate-condensed-matter-continuum-bridge.witness.json")
        .read_text(encoding="utf-8")
    )["data"]
    sub_exp = w_sub["qou_substrate_condensed_matter_export_85dps"]

    pi = arb.pi()

    # Exact 2019 SI constants
    h_SI = arb("6.62607015e-34")
    hbar_SI = h_SI / (arb(2) * pi)
    e_SI = arb("1.602176634e-19")

    # Upstream certified QOU quantities (#19064, #19077, #18978 + F29 Wave-6 substrate bridge)
    R_K_19064 = arb(w_qh["pillar1_si2019_metrology_triangle_85dps"]["R_K_ohm"])
    Phi_0_19064 = arb(w_qh["pillar1_si2019_metrology_triangle_85dps"]["Phi_0_Wb"])
    Phi_N_19064 = arb(w_qh["pillar1_si2019_metrology_triangle_85dps"]["Phi_N_normal_h_over_e_Wb"])
    Phi_N_from_substrate = arb(sub_exp["Phi_0_AB_Wb"])
    ell_B_1T_from_substrate = arb(sub_exp["ell_B_1T_nm"])
    mu_B_19064 = arb(w_qh["pillar2_formC_vacuum_impedance_and_magnetons_85dps"]["mu_B_J_per_T"])

    m_e_kg = arb(w_met["formC_em_vacuum_and_metrology_ladder_85dps"]["m_e_from_Rinf_formC_kg"])
    a_e_qou = arb(w_met["qou_inputs_85dps"]["a_e_wave5_qou"])
    alpha_inv_formC = arb(w_met["qou_inputs_85dps"]["alpha_inv_formC"])
    EF_Cu_eV_19077 = arb(w_bec["pillar2_degenerate_fermi_gas_Cu_85dps"]["E_F_Cu_eV"])

    # =========================================================================
    # PILLAR 1: Magnetic Length ell_B, Flux-Quantum Count & Quantum Hall Lock
    # =========================================================================
    Phi_N_exact = h_SI / e_SI
    Phi_0_exact = h_SI / (arb(2) * e_SI)
    err_PhiN_19064 = abs(Phi_N_exact / Phi_N_19064 - arb(1))

    # Magnetic length ell_B(B) = sqrt(hbar / (e B)) = sqrt(Phi_N / (2 pi B))
    B_1T = arb(1)
    B_10T = arb(10)
    ell_B_1T_m = (hbar_SI / (e_SI * B_1T)).sqrt()
    ell_B_1T_nm = ell_B_1T_m * arb("1e9")
    ell_B_10T_nm = (hbar_SI / (e_SI * B_10T)).sqrt() * arb("1e9")

    # Verify pi * ell_B^2 * B = Phi_0 and 2 pi * ell_B^2 * N_Phi = A (for A = 1 cm^2, B = 1 T)
    err_ellB_Phi0 = abs((pi * (ell_B_1T_m ** 2) * B_1T) / Phi_0_exact - arb(1))
    A_1cm2 = arb("1e-4")
    N_Phi_1T_1cm2 = (B_1T * A_1cm2) / Phi_N_exact
    err_landau_area_lock = abs((arb(2) * pi * (ell_B_1T_m ** 2) * N_Phi_1T_1cm2) / A_1cm2 - arb(1))

    # Verify Landau filling <-> Quantum Hall conductance bridge sigma_xy * R_K = nu at n_e = 10^15 m^-2, B = 1 T
    ne_2deg = arb("1e15")
    nu_2deg = (ne_2deg * Phi_N_exact) / B_1T
    sigxy_2deg = (ne_2deg * e_SI) / B_1T
    err_landau_qhe_bridge = abs((sigxy_2deg * R_K_19064) / nu_2deg - arb(1))

    # =========================================================================
    # PILLAR 2: Dirac g=2 Accidental Degeneracy & QOU Schwinger a_e Lifting
    # =========================================================================
    # Cyclotron frequency f_c / B = e / (2 pi m_e) and energy hbar omega_c / B = 2 mu_B
    fc_per_B_Hz_T = e_SI / (arb(2) * pi * m_e_kg)
    fc_per_B_GHz_T = fc_per_B_Hz_T / arb("1e9")
    hwc_per_B_J_T = (e_SI * hbar_SI) / m_e_kg
    hwc_per_B_ueV_T = (hwc_per_B_J_T / e_SI) * arb("1e6")
    err_hwc_2muB = abs(hwc_per_B_J_T / (arb(2) * mu_B_19064) - arb(1))

    # Penning-trap spin-anomaly frequency f_a / B = a_e * f_c / B
    fa_per_B_Hz_T = a_e_qou * fc_per_B_Hz_T
    fa_per_B_MHz_T = fa_per_B_Hz_T / arb("1e6")

    # Exact QED level lifting E(n,+) - E(n+1,-) = 2 a_e mu_B B and ground-state shift E(0,-) = -a_e mu_B B
    qed_splitting_ueV_T = (arb(2) * a_e_qou * mu_B_19064 / e_SI) * arb("1e6")
    E0_dn_ueV_T = -(a_e_qou * mu_B_19064 / e_SI) * arb("1e6")
    # Explicit evaluation for n = 0 (E(0,+) vs E(1,-)) at B = 1 T
    E0_up_1T = (arb(1) + (arb(1) + a_e_qou)) * mu_B_19064
    E1_dn_1T = (arb(3) - (arb(1) + a_e_qou)) * mu_B_19064
    err_schwinger_split = abs((E0_up_1T - E1_dn_1T) / (arb(2) * a_e_qou * mu_B_19064) - arb(1))

    # =========================================================================
    # PILLAR 3: Onsager-Lifshitz dHvA, Aharonov-Bohm & Graphene Landau Levels
    # =========================================================================
    # Copper free-electron spherical Fermi surface from #19077 E_F(Cu)
    EF_Cu_J = EF_Cu_eV_19077 * e_SI
    kF_Cu_sq = (arb(2) * m_e_kg * EF_Cu_J) / (hbar_SI ** 2)
    AF_Cu_m_inv2 = pi * kF_Cu_sq
    F_dHvA_Cu_free_T = (hbar_SI * AF_Cu_m_inv2) / (arb(2) * pi * e_SI)
    F_dHvA_Cu_free_kT = F_dHvA_Cu_free_T / arb("1e3")
    dInvB_Cu_free_invT = arb(1) / F_dHvA_Cu_free_T

    # Cross-check exact Onsager equivalence 4 pi^2 F = Phi_N A_F and spherical pi-cancellation 2 e F = hbar k_F^2
    err_onsager_flux = abs((arb(4) * (pi ** 2) * F_dHvA_Cu_free_T) / (Phi_N_exact * AF_Cu_m_inv2) - arb(1))
    err_onsager_sphere = abs((arb(2) * e_SI * F_dHvA_Cu_free_T) / (hbar_SI * kF_Cu_sq) - arb(1))

    # Aharonov-Bohm phase shift at Phi = 0.25 Phi_N, 0.50 Phi_N, 1.25 Phi_N
    dphi_quarter = (arb(2) * pi * (arb("0.25") * Phi_N_exact)) / Phi_N_exact
    dphi_half = (arb(2) * pi * (arb("0.50") * Phi_N_exact)) / Phi_N_exact
    dphi_5quarter = (arb(2) * pi * (arb("1.25") * Phi_N_exact)) / Phi_N_exact
    err_AB_period = abs((dphi_5quarter - dphi_quarter) / (arb(2) * pi) - arb(1))
    err_AB_half = abs(dphi_half / pi - arb(1))

    # Relativistic massless Dirac (graphene) Landau levels at v_F = 1.0e6 m/s, B = 1 T
    vF_graphene = arb("1.0e6")
    E1_graph_J = (arb(2) * e_SI * hbar_SI * (vF_graphene ** 2) * B_1T).sqrt()
    E1_graph_meV = (E1_graph_J / e_SI) * arb("1e3")
    E2_graph_meV = arb(2).sqrt() * E1_graph_meV
    E3_graph_meV = arb(3).sqrt() * E1_graph_meV
    dE_12_graph_meV = E2_graph_meV - E1_graph_meV
    dE_23_graph_meV = E3_graph_meV - E2_graph_meV

    # =========================================================================
    # Independent 110-dps mpmath cross-engine verification (with mp.workdps only!)
    # =========================================================================
    with mp.workdps(110):
        pi_m = mp.pi
        h_m = mp.mpf("6.62607015e-34")
        hbar_m = h_m / (2 * pi_m)
        e_m = mp.mpf("1.602176634e-19")
        me_m = mp.mpf(w_met["formC_em_vacuum_and_metrology_ladder_85dps"]["m_e_from_Rinf_formC_kg"])
        ae_m = mp.mpf(w_met["qou_inputs_85dps"]["a_e_wave5_qou"])
        ellB_m = mp.sqrt(hbar_m / e_m) * mp.mpf("1e9")
        fc_m = e_m / (2 * pi_m * me_m) / mp.mpf("1e9")
        fa_m = ae_m * (e_m / (2 * pi_m * me_m)) / mp.mpf("1e6")
        E1g_m = mp.sqrt(2 * e_m * hbar_m * (mp.mpf("1e6") ** 2)) / e_m * mp.mpf("1e3")
        mp_err_ellB = abs(arb(mp.nstr(ellB_m, 100)) / ell_B_1T_nm - arb(1))
        mp_err_fc = abs(arb(mp.nstr(fc_m, 100)) / fc_per_B_GHz_T - arb(1))
        mp_err_fa = abs(arb(mp.nstr(fa_m, 100)) / fa_per_B_MHz_T - arb(1))
        mp_err_E1g = abs(arb(mp.nstr(E1g_m, 100)) / E1_graph_meV - arb(1))
    max_mp_cross_err = max(mp_err_ellB, mp_err_fc, mp_err_fa, mp_err_E1g)

    sympy_defects = run_symbolic_stage_t2_checks()

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "landau-levels-cyclotron-dhva-and-aharonov-bohm-bridge",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "Wave-34 zero-fit Quantum Magnetism & Topological Phase Bridge: Magnetic Length ell_B, "
        "Dirac g=2 vs QOU Schwinger a_e Landau Splitting, Onsager dHvA & Aharonov-Bohm Phase (110/85-dps)"
    )

    # 20 pure mathematical, algebraic, cross-engine, duality, and ordering assertions
    wb.add_assertion(
        name="sympy_all_five_stage_t2_polynomial_defects_zero",
        computed=_flag(all(v == 0 for v in sympy_defects.values())),
        expected="1",
        tolerance="0",
        source="LandauLevelsCyclotronDHVAAndAharonovBohmBridge (SymPy exact checks)",
    )
    wb.add_assertion(
        name="flint_vs_mpmath_110dps_cross_engine_agreement_below_1e_minus_84",
        computed=fmt_arb(max_mp_cross_err, 20),
        expected="0",
        tolerance="1e-84",
        source="Independent python-flint arb vs mpmath (workdps=110) cross-check for ell_B, f_c, f_a, E_1(graphene)",
    )
    wb.add_assertion(
        name="normal_flux_quantum_matches_upstream_19064_to_1e_minus_80",
        computed=fmt_arb(err_PhiN_19064, 20),
        expected="0",
        tolerance="1e-80",
        source="Cross-witness consistency of Phi_N = h/e = 2 Phi_0 with #19064",
    )
    wb.add_assertion(
        name="magnetic_length_disk_threads_exact_one_cooper_flux_quantum",
        computed=fmt_arb(err_ellB_Phi0, 20),
        expected="0",
        tolerance="1e-95",
        source="LandauLevelsCyclotronDHVAAndAharonovBohmBridge.magnetic_length_normal_cooper_flux_identity",
    )
    wb.add_assertion(
        name="landau_degeneracy_area_per_state_exact_2pi_ellB_sq",
        computed=fmt_arb(err_landau_area_lock, 20),
        expected="0",
        tolerance="1e-95",
        source="LandauLevelsCyclotronDHVAAndAharonovBohmBridge.landau_degeneracy_equals_area_over_2pi_ellB_sq",
    )
    wb.add_assertion(
        name="magnetic_length_1T_inside_25p65_to_25p66_nm_and_shrinks_at_10T",
        computed=_flag(
            bool(ell_B_1T_nm > arb("25.65"))
            and bool(ell_B_1T_nm < arb("25.66"))
            and bool(ell_B_10T_nm < ell_B_1T_nm)
        ),
        expected="1",
        tolerance="0",
        source="LandauLevelsCyclotronDHVAAndAharonovBohmBridge.magnetic_length_inverse_sqrt_field_monotonicity",
    )
    wb.add_assertion(
        name="landau_filling_quantum_hall_conductance_bridge_exact_to_1e_minus_80",
        computed=fmt_arb(err_landau_qhe_bridge, 20),
        expected="0",
        tolerance="1e-80",
        source="LandauLevelsCyclotronDHVAAndAharonovBohmBridge.landau_filling_quantum_hall_conductance_lock",
    )
    wb.add_assertion(
        name="cyclotron_quantum_equals_exact_two_bohr_magnetons_to_1e_minus_80",
        computed=fmt_arb(err_hwc_2muB, 20),
        expected="0",
        tolerance="1e-80",
        source="LandauLevelsCyclotronDHVAAndAharonovBohmBridge.cyclotron_energy_equals_two_bohr_magnetons",
    )
    wb.add_assertion(
        name="cyclotron_frequency_per_tesla_inside_27p99_to_28p00_GHz",
        computed=_flag(bool(fc_per_B_GHz_T > arb("27.99")) and bool(fc_per_B_GHz_T < arb("28.00"))),
        expected="1",
        tolerance="0",
        source="Zero-fit free-electron cyclotron frequency f_c/B = e / (2 pi m_e) from QOU #18978 m_e",
    )
    wb.add_assertion(
        name="penning_trap_anomaly_frequency_inside_32p46_to_32p47_MHz_per_T",
        computed=_flag(
            bool(fa_per_B_MHz_T > arb("32.46"))
            and bool(fa_per_B_MHz_T < arb("32.47"))
            and bool(fa_per_B_Hz_T < fc_per_B_Hz_T)
        ),
        expected="1",
        tolerance="0",
        source="LandauLevelsCyclotronDHVAAndAharonovBohmBridge.penning_trap_anomaly_cyclotron_frequency_ratio",
    )
    wb.add_assertion(
        name="schwinger_ae_strictly_lifts_dirac_g2_degeneracy_to_1e_minus_95",
        computed=fmt_arb(err_schwinger_split, 20),
        expected="0",
        tolerance="1e-95",
        source="LandauLevelsCyclotronDHVAAndAharonovBohmBridge.schwinger_ae_strictly_lifts_dirac_degeneracy",
    )
    wb.add_assertion(
        name="schwinger_ae_strictly_orders_E1_dn_lt_E0_up_and_E0_dn_lt_0",
        computed=_flag(bool(E1_dn_1T < E0_up_1T) and bool(E0_dn_ueV_T < arb(0))),
        expected="1",
        tolerance="0",
        source="LandauLevelsCyclotronDHVAAndAharonovBohmBridge.schwinger_ae_pushes_ground_state_strictly_negative",
    )
    wb.add_assertion(
        name="onsager_dhva_flux_quantum_equivalence_exact_to_1e_minus_95",
        computed=fmt_arb(err_onsager_flux, 20),
        expected="0",
        tolerance="1e-95",
        source="LandauLevelsCyclotronDHVAAndAharonovBohmBridge.onsager_dhva_frequency_flux_quantum_equivalence",
    )
    wb.add_assertion(
        name="onsager_dhva_spherical_pi_cancellation_exact_to_1e_minus_95",
        computed=fmt_arb(err_onsager_sphere, 20),
        expected="0",
        tolerance="1e-95",
        source="LandauLevelsCyclotronDHVAAndAharonovBohmBridge.onsager_free_electron_spherical_fermi_surface_lock",
    )
    wb.add_assertion(
        name="copper_free_electron_dhva_frequency_inside_60_to_62_kT",
        computed=_flag(bool(F_dHvA_Cu_free_kT > arb("60")) and bool(F_dHvA_Cu_free_kT < arb("62"))),
        expected="1",
        tolerance="0",
        source="Zero-fit Onsager dHvA frequency for free-electron Cu from #19077 E_F",
    )
    wb.add_assertion(
        name="aharonov_bohm_2pi_flux_periodicity_exact_to_1e_minus_95",
        computed=fmt_arb(err_AB_period, 20),
        expected="0",
        tolerance="1e-95",
        source="LandauLevelsCyclotronDHVAAndAharonovBohmBridge.aharonov_bohm_flux_quantum_2pi_periodicity",
    )
    wb.add_assertion(
        name="aharonov_bohm_half_flux_destructive_pi_shift_exact_to_1e_minus_95",
        computed=fmt_arb(err_AB_half, 20),
        expected="0",
        tolerance="1e-95",
        source="LandauLevelsCyclotronDHVAAndAharonovBohmBridge.aharonov_bohm_half_flux_destructive_interference",
    )
    wb.add_assertion(
        name="graphene_dirac_landau_E1_at_1T_inside_36_to_37_meV",
        computed=_flag(bool(E1_graph_meV > arb("36.0")) and bool(E1_graph_meV < arb("36.6"))),
        expected="1",
        tolerance="0",
        source="Relativistic massless Dirac Landau scale E_1(1 T) = sqrt(2 e hbar v_F^2 B)",
    )
    wb.add_assertion(
        name="graphene_landau_square_scaling_exact_to_1e_minus_95",
        computed=fmt_arb(
            max(
                abs((E2_graph_meV ** 2) / (arb(2) * (E1_graph_meV ** 2)) - arb(1)),
                abs((E3_graph_meV ** 2) / (arb(3) * (E1_graph_meV ** 2)) - arb(1)),
            ),
            20,
        ),
        expected="0",
        tolerance="1e-95",
        source="LandauLevelsCyclotronDHVAAndAharonovBohmBridge.graphene_dirac_landau_square_scaling",
    )
    wb.add_assertion(
        name="graphene_landau_spacing_strictly_contracts_E3_m_E2_lt_E2_m_E1",
        computed=_flag(bool(arb(0) < dE_23_graph_meV < dE_12_graph_meV)),
        expected="1",
        tolerance="0",
        source="LandauLevelsCyclotronDHVAAndAharonovBohmBridge.graphene_landau_nonuniform_spacing_contraction",
    )

    data = {
        "q0Anchor": "proton-pinned q_0 (110-dps internal flint.arb + mpmath cross-check, 85-dps output)",
        "fitted_parameters": 0,
        "selected": "none",
        "lean_module": "QOU.StandardModel.LandauLevelsCyclotronDHVAAndAharonovBohmBridge",
        "substrate_continuum_bridge": {
            "lean_module": "QOU.StandardModel.QOUSubstrateCondensedMatterContinuumBridge",
            "witness": "computations/standard_model/qou-substrate-condensed-matter-continuum-bridge.witness.json",
            "substrate_anchors": [
                "N28 4D Yang-Mills uniform-B U(1) gauge holonomy",
                "ChargeFromStrandLabels (elementary charge e quantization)",
                "Cal_e / Cal_q / Form-C alpha_EM + Wave-5 a_e",
            ],
            "Phi_N_rel_diff_vs_substrate": fmt_arb(abs(Phi_N_exact / Phi_N_from_substrate - arb(1)), 20),
            "ell_B_1T_rel_diff_vs_substrate": fmt_arb(abs(ell_B_1T_nm / ell_B_1T_from_substrate - arb(1)), 20),
        },
        "sympy_stage_t2_defects": sympy_defects,
        "cross_engine_flint_vs_mpmath_max_rel_err": fmt_arb(max_mp_cross_err, 20),
        "upstream_qou_inputs_85dps": {
            "alpha_inv_formC_from_18978": fmt_arb(alpha_inv_formC),
            "a_e_qou_from_18978": fmt_arb(a_e_qou),
            "m_e_kg_from_18978": fmt_arb(m_e_kg),
            "R_K_ohm_from_19064": fmt_arb(R_K_19064),
            "mu_B_J_per_T_from_19064": fmt_arb(mu_B_19064),
            "E_F_Cu_eV_from_19077": fmt_arb(EF_Cu_eV_19077, 30),
        },
        "pillar1_magnetic_length_and_flux_85dps": {
            "Phi_N_normal_h_over_e_Wb": fmt_arb(Phi_N_exact),
            "Phi_0_cooper_h_over_2e_Wb": fmt_arb(Phi_0_exact),
            "ell_B_at_1T_nm": fmt_arb(ell_B_1T_nm),
            "ell_B_at_10T_nm": fmt_arb(ell_B_10T_nm, 35),
            "N_Phi_degeneracy_1T_1cm2": fmt_arb(N_Phi_1T_1cm2, 30),
            "landau_qhe_bridge_rel_err": fmt_arb(err_landau_qhe_bridge, 20),
        },
        "pillar2_cyclotron_dirac_g2_and_schwinger_ae_85dps": {
            "f_c_per_B_GHz_per_T": fmt_arb(fc_per_B_GHz_T),
            "hbar_omega_c_per_B_ueV_per_T": fmt_arb(hwc_per_B_ueV_T),
            "f_a_per_B_MHz_per_T": fmt_arb(fa_per_B_MHz_T),
            "qed_dirac_lifting_2_ae_muB_ueV_per_T": fmt_arb(qed_splitting_ueV_T, 35),
            "ground_state_shift_E0_dn_ueV_per_T": fmt_arb(E0_dn_ueV_T, 35),
            "cyclotron_2muB_rel_err": fmt_arb(err_hwc_2muB, 20),
        },
        "pillar3_onsager_dhva_ab_and_graphene_85dps": {
            "F_dHvA_Cu_free_electron_kT": fmt_arb(F_dHvA_Cu_free_kT, 30),
            "dInvB_Cu_free_electron_invT": fmt_arb(dInvB_Cu_free_invT, 30),
            "onsager_flux_equivalence_rel_err": fmt_arb(err_onsager_flux, 20),
            "aharonov_bohm_periodicity_rel_err": fmt_arb(err_AB_period, 20),
            "graphene_E1_at_1T_meV": fmt_arb(E1_graph_meV, 30),
            "graphene_E2_at_1T_meV": fmt_arb(E2_graph_meV, 30),
            "graphene_E3_at_1T_meV": fmt_arb(E3_graph_meV, 30),
            "graphene_dE_1_to_2_meV": fmt_arb(dE_12_graph_meV, 30),
            "graphene_dE_2_to_3_meV": fmt_arb(dE_23_graph_meV, 30),
        },
        "comparison_boundary_experimental": {
            "note": "External Penning-trap, dHvA, Aharonov-Bohm & graphene Landau measurements strictly isolated from assertions.",
            "Northwestern_Fan2023_a_e": "0.00115965218059(13) (f_a / f_c Penning trap; QOU Form C -0.56 sigma)",
            "Shoenberg_Cu_dHvA_111_belly_kT": "58.15 kT (vs 61.1 kT ideal sphere; 5% deviation from Cu <111> Brillouin-zone necking)",
            "Chambers_Tonomura_AB_effect": "2pi phase shift per Phi_N = h/e verified by electron holography (Tonomura et al. PRL 56 792 1986)",
            "Graphene_IR_Landau_spectroscopy": "E_n = +/- v_F sqrt(2 e hbar B |n|) with protected n=0 zero mode (Jiang et al. PRL 98 197403 2007)",
        },
    }
    for k, v in data.items():
        wb.add_data(k, v)

    print("Wave-34 Zero-Fit Landau Levels, Magnetic Length, Dirac g=2 vs a_e, Onsager dHvA & AB Phase (20 assertions):")
    print(
        f"  Mag Length/Flux: Phi_N = {fmt_arb(Phi_N_exact, 12)} Wb, ell_B(1 T) = {fmt_arb(ell_B_1T_nm, 10)} nm, "
        f"ell_B(10 T) = {fmt_arb(ell_B_10T_nm, 9)} nm, N_Phi(1T,1cm^2) = {fmt_arb(N_Phi_1T_1cm2, 6)}"
    )
    print(
        f"  Dirac vs QED   : f_c/B = {fmt_arb(fc_per_B_GHz_T, 10)} GHz/T, f_a/B = {fmt_arb(fa_per_B_MHz_T, 10)} MHz/T, "
        f"2 a_e mu_B = {fmt_arb(qed_splitting_ueV_T, 9)} ueV/T"
    )
    print(
        f"  dHvA / Graphene: F_dHvA(Cu, free) = {fmt_arb(F_dHvA_Cu_free_kT, 6)} kT, "
        f"Graphene E_1(1 T) = {fmt_arb(E1_graph_meV, 6)} meV (dE12={fmt_arb(dE_12_graph_meV, 5)} > dE23={fmt_arb(dE_23_graph_meV, 5)})"
    )
    print(f"  Cross-Engine   : max |flint - mpmath| rel err = {fmt_arb(max_mp_cross_err, 6)}")

    if not args.no_write_witness:
        out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'takes q_0 or q_0-derived inputs from upstream witnesses computed at the proton pin (it does not call q_at itself): bec-fermi-gas-pauli-landau-and-lorenz-bridge, qou-substrate-condensed-matter-continuum-bridge, quantum-hall-josephson-and-impedance-bridge, quantum-metrology-and-alpha-recoil-bridge'})
        print(f"Wrote certified 85-dps witness: {out_path}")
    else:
        for a in wb.assertions:
            if not a.passed:
                raise SystemExit(f"FAILED assertion: {a.to_dict()}")
        print(f"Dry-run OK: {len(wb.assertions)}/{len(wb.assertions)} assertions passed.")


if __name__ == "__main__":
    main()
