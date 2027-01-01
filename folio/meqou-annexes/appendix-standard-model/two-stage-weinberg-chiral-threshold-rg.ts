import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:two-stage-weinberg-chiral-threshold-rg",
  lean: {
    ref: "qou:QOU.StandardModel.TwoStageWeinbergThresholdRG.two_stage_weinberg_threshold_rg_package",
    validation: "leanok",
  },
  title:
    "Pre-fibre two-stage projective Weinberg threshold matching, Left--Right braided parity coupling-triangle shift, and fixed-$\\mathcal{F}t$ neutron-lifetime axial discriminator",
  uses: [
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "meqou-standard-model:prop:magnetic-axial-joint-closure",
    "meqou-standard-model:conj:weinberg-angle-categorical",
  ],
  cites: [
    "amaldi-deboer-furstenau1991",
    "pati-salam1974",
    "senjanovic-mohapatra1975",
    "mohapatra-senjanovic1980",
    "hardy-towner2020",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/standard_model/weinberg_two_stage_chiral_threshold_probe.py",
    witness:
      "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  proofs: ["prf:two-stage-weinberg-chiral-threshold-rg"],
  tags: [
    "appendix",
    "standard-model",
    "weinberg-angle",
    "renormalization-group",
    "left-right-symmetry",
    "beta-decay",
    "neutron-lifetime",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Proved at Stage T2 over arbitrary `[CommRing R]` and `[IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `ModuleCat`, `0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ`, `outside boundary: 0`) in `QOU/StandardModel/TwoStageWeinbergThresholdRG.lean` (`gqw_two_stage_threshold_identity`, `gqw_two_stage_vs_single_desert_shift`, `gqw_two_stage_routeB_uv_elimination`, `lr_hypercharge_embedding_slope_reduction`, `sm_and_lr_cleared30_beta_identities`, `two_stage_coupling_triangle_shift_law`, `two_stage_lr_strictly_lowers_invA3_vs_desert`, `fixed_ft_neutron_rate_axial_discriminator`, `bottle_vs_beam_reciprocal_bracket`, `twoStageWeinbergThresholdRG_consequences`, `twoStageWeinbergThresholdRG_consistent`, and bundled package `two_stage_weinberg_threshold_rg_package`). Certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64) in `computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json` for Wave-5 Phase 5C bean `qou-w5e5`.",
    },
  ],
});
