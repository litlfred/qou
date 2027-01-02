import { proof } from "../../schema/builders";

export default proof({
  label: "prf:coupled-qou-beyond-sm-predictive-system",
  title:
    "Proof of coupled three-stage beyond-Standard-Model threshold algebra and opposite-sign neutral-atomic decay rearrangement dichotomy",
  of: "thm:coupled-qou-beyond-sm-predictive-system",
  uses: [
    "thm:coupled-qou-beyond-sm-predictive-system",
    "meqou-foundations:def:aether-parameter",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.CoupledBeyondSmPredictiveSystem.coupled_beyond_sm_predictive_system_package",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Part 1 corresponds to `h2_decoupling_cleared30_gauge_slope_shift`, `three_stage_gqw_telescoping_and_h2_shift`, and `three_stage_weinberg_strict_monotonicity_in_LH2`; Part 2 corresponds to `coupled_yukawa_and_weinberg_dim5_threshold_algebra`; Part 3 corresponds to `isobaric_atomic_qbeta_decomposition`, `alpha_atomic_qalpha_decomposition`, `opposite_sign_atomic_boundary_dichotomy`, `polynomial_atomic_binding_superadditivity`, `tfsd_cube_sum_superadditivity_identity`, `tfsd_superadditive_and_lowers_neutral_qalpha`, and `tfsd_strictly_increasing_and_lifts_neutral_qbeta`.",
    },
  ],
});
