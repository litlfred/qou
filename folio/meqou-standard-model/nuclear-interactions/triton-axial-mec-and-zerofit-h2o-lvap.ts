import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:triton-axial-mec-and-zerofit-h2o-lvap",
  lean: {
    ref: "qou:QOU.Nuclear.TritonAxialMecAndRow2BondEnergy.triton_axial_mec_and_row2_bond_energy_package",
    validation: "leanok",
  },
  title:
    "Three-nucleon $K_3$ central $\\Delta(1232)$ Pauli cancellation, Blatt--Blin-Stoyle--Schiavilla Gamow--Teller quenching, Pauling hybrid ceiling, and Rydberg-scaled water latent-heat factorization",
  uses: [
    "prop:fujita-miyazawa-3n-bbn-qvalues",
    "prop:inner-gamma-w-radiative-box-beta-shift",
  ],
  cites: [
    "schiavilla1998",
    "baroni2016",
    "ericson-weise1988",
    "sirlin1967",
    "slater1930",
    "pauling1931",
    "cusachs1965",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/nuclear/triton_axial_mec_and_zerofit_h2o_lvap_probe.py",
    witness:
      "computations/nuclear/triton-axial-mec-and-zerofit-h2o-lvap.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  proofs: ["prf:triton-axial-mec-and-zerofit-h2o-lvap"],
  tags: [
    "tritium",
    "beta-decay",
    "gamow-teller",
    "meson-exchange-currents",
    "delta-isobar",
    "slater-screening",
    "covalent-bonding",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Proved at Stage T2 over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ`/`ℚ` imports, `0` `[Field]` binders, `0` `field_simp`, `0` `Matrix`, `0` `ModuleCat`, `0` `classical`) in `QOU/Nuclear/TritonAxialMecAndRow2BondEnergy.lean`: `triton_d_state_clebsch_gordan_spin_reversal`, `k3_triton_s_sprime_and_delta_mec_pauli_theorems`, `blatt_schiavilla_triton_gt_identities`, `triton_superallowed_inner_box_and_cabibbo_cancellation`, `triton_beff_pos_quenching_and_halflife_lengthening`, `coulson_ax2e2_conservation_and_pauling_sos`, `slater_oxygen_screening_and_covalent_radius_cleared`, `cusachs_secular_and_zerofit_lvap_rydberg_scaling`, `pauling_hybrid_ceiling_and_lvap_strict_pos`, `TritonAxialMecAndZeroFitLvapClass`, and `triton_axial_mec_and_row2_bond_energy_package`. Certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64, `0` empirical bond literals, `selected = 'none'`) in `computations/nuclear/triton-axial-mec-and-zerofit-h2o-lvap.witness.json` for bean `qou-w7a4`.",
    },
  ],
});
