import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:coupled-qou-beyond-sm-predictive-system",
  lean: {
    ref: "qou:QOU.StandardModel.CoupledBeyondSmPredictiveSystem.coupled_beyond_sm_predictive_system_package",
    validation: "leanok",
  },
  title:
    "Coupled three-stage beyond-Standard-Model gauge, Yukawa, and dimension-five Weinberg-operator threshold algebra and opposite-sign neutral-atomic decay rearrangement dichotomy",
  uses: ["meqou-foundations:def:aether-parameter"],
  cites: [
    "georgi-quinn-weinberg1974",
    "pendleton-ross1981",
    "babu-leung-pantaleone1993",
    "antusch-drees-kersten-lindner-ratz2001",
    "thomas1927-tf",
    "scott1952",
    "schwinger1981",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/standard_model/coupled_qou_beyond_sm_predictive_probe.py",
    witness: "computations/standard_model/coupled-qou-beyond-sm-predictive.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  proofs: ["prf:coupled-qou-beyond-sm-predictive-system"],
  tags: [
    "renormalization-group",
    "weinberg-angle",
    "bottom-quark-mass",
    "neutrino-masses",
    "beta-decay",
    "alpha-decay",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Proved item-by-item at Stage T2 over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `[Field]`, `0` `ℝ`/`ℂ`/`ℚ`/`Float`, importing `QOU.Core.OperatorAndMultipoleCompleteness`) in `QOU/StandardModel/CoupledBeyondSmPredictiveSystem.lean` (`h2_decoupling_cleared30_gauge_slope_shift`, `three_stage_gqw_telescoping_and_h2_shift`, `three_stage_weinberg_strict_monotonicity_in_LH2`, `coupled_yukawa_and_weinberg_dim5_threshold_algebra`, `alpha_atomic_qalpha_decomposition`, `opposite_sign_atomic_boundary_dichotomy`, `polynomial_atomic_binding_superadditivity`, `tfsd_cube_sum_superadditivity_identity`, `tfsd_superadditive_and_lowers_neutral_qalpha`, `tfsd_strictly_increasing_and_lifts_neutral_qbeta`, `coupled_beyond_sm_predictive_system_package`). Certified at 85 dps (`WORK_DPS = 95`, `fitted_parameters = 0`, `selected = 'none'`) in `computations/standard_model/coupled-qou-beyond-sm-predictive.witness.json`.",
    },
  ],
});
