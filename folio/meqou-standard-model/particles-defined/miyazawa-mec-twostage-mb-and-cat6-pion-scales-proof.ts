import { proof } from "../../schema/builders";

export default proof({
  label: "prf:miyazawa-mec-twostage-mb-and-cat6-pion-scales",
  title:
    "Proof of two-pion $G$-parity magnetic-moment monotonicity, two-stage Higgs-doublet bottom--tau interpolation, and Borromean Tait-network pion-scale enclosures",
  of: "thm:miyazawa-mec-twostage-mb-and-cat6-pion-scales",
  uses: [
    "thm:miyazawa-mec-twostage-mb-and-cat6-pion-scales",
    "meqou-foundations:def:aether-parameter",
    "def:borromean-baryon",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.MiyazawaMagneticMecAndTwoStageBottomRG.miyazawa_mec_and_twostage_bottom_rg_package",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Item 1 corresponds to `g_parity_twopion_selects_isovector_magnetic_protects_gA`, `isoscalar_and_gA_conservation_under_mec`, `miyazawa_mec_cross_diff_eq`, and `miyazawa_mec_strict_monotonicity`; Item 2 corresponds to `higgs_wavefunction_cancellation_and_2hdm_vs_1hdm_slope` and `two_stage_top_exponent_enclosure_and_monotonicity`; Item 3 corresponds to `borromean_tait_laplacian_exact_solve`, `nn_scattering_dichotomy_and_core_pion_crossover`, `goldberger_treiman_hbchpt_polarizability_clearing`, `gyrator_sub_unity_and_polarizability_hierarchy`, and `deconfinement_thresholds_and_tc_ordering`.",
    },
  ],
});
