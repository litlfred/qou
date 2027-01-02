import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:miyazawa-mec-twostage-mb-and-cat6-pion-scales",
  lean: {
    ref: "qou:QOU.StandardModel.MiyazawaMagneticMecAndTwoStageBottomRG.miyazawa_mec_and_twostage_bottom_rg_package",
    validation: "leanok",
  },
  title:
    "Two-pion $G$-parity isovector magnetic-moment monotonicity, two-stage Higgs-doublet bottom--tau anomalous-dimension interpolation, and Borromean Tait-network pion-scale enclosures",
  uses: ["meqou-foundations:def:aether-parameter", "def:borromean-baryon"],
  cites: [
    "ericson-weise1988",
    "pendleton-ross1981",
    "lee-yang1956-gparity",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/standard_model/miyazawa_mu_twostage_mb_and_cat6_scales_probe.py",
    witness: "computations/standard_model/miyazawa-mu-twostage-mb-and-cat6-scales.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  proofs: ["prf:miyazawa-mec-twostage-mb-and-cat6-pion-scales"],
  tags: [
    "nucleon-magnetic-moments",
    "meson-exchange-currents",
    "bottom-quark-mass",
    "renormalization-group",
    "nucleon-scattering",
    "proton-polarizability",
    "deconfinement",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Proved item-by-item at Stage T2 over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `[Field]`, `0` `[LinearOrderedCommRing]`, `0` `ℝ`/`ℂ`/`ℚ`) in `QOU/StandardModel/MiyazawaMagneticMecAndTwoStageBottomRG.lean` (`g_parity_twopion_selects_isovector_magnetic_protects_gA`, `isoscalar_and_gA_conservation_under_mec`, `miyazawa_mec_cross_diff_eq`, `miyazawa_mec_strict_monotonicity`, `positivity_of_preregistered_mec_numerators`, `higgs_wavefunction_cancellation_and_2hdm_vs_1hdm_slope`, `two_stage_top_exponent_enclosure_and_monotonicity`, `miyazawa_mec_and_twostage_bottom_rg_package`) and `QOU/Observations/Category6Cal3PionScaleMap.lean` (`borromean_tait_laplacian_exact_solve`, `nn_scattering_dichotomy_and_core_pion_crossover`, `goldberger_treiman_hbchpt_polarizability_clearing`, `gyrator_sub_unity_and_polarizability_hierarchy`, `deconfinement_thresholds_and_tc_ordering`, `category6_cal3_pion_scale_map_package`). Certified at 85 dps (`WORK_DPS = 95`, `fitted_parameters = 0`, `selected = 'none'`) in `computations/standard_model/miyazawa-mu-twostage-mb-and-cat6-scales.witness.json`.",
    },
  ],
});
