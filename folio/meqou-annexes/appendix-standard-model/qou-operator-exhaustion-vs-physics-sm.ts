import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:qou-operator-exhaustion-vs-physics-sm",
  lean: {
    ref: "qou:QOU.StandardModel.StandardModelCompletenessAndObstructions.qou_operator_exhaustion_vs_physics_sm_package",
    validation: "leanok",
  },
  title:
    "Set-theoretic comparison between the exhausted $\\Lambda^{\\mathrm{even}} K^5$ operator catalog $\\mathcal{O}_{\\mathrm{QOU}}$ and the $25$-term minimal and $27$-term massive-neutrino Physics Standard Model operator algebras",
  uses: [
    "prop:qou-flat-d4-operator-exhaustion",
    "prop:qou-full-tower-uv-and-curved-incompleteness-of-sm27",
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:def:gauge-action-groupoid",
    "prop:even-strand-generation",
    "meqou-foundations:prop:levi-grading-fermat-cubic",
    "thm:two-stage-weinberg-chiral-threshold-rg",
    "meqou-geometry-and-mass:thm:nearest-neighbor-skew-cayley-su3",
    "thm:weinberg-dim5-rg-and-chiral-ckm-alpha",
  ],
  cites: [
    "lohitsiri-tong2020-hypercharge-flt",
    "minkowski1977",
    "babu-leung-pantaleone1993",
    "amaldi-deboer-furstenau1991",
    "weinberg1979",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/standard_model/sm_completeness_and_obstructions_probe.py",
    witness:
      "computations/standard_model/sm-completeness-and-obstructions.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  proofs: ["prf:qou-operator-exhaustion-vs-physics-sm"],
  tags: [
    "appendix",
    "standard-model",
    "operator-completeness",
    "anomaly-cancellation",
    "weinberg-operator",
    "type-b-hecke",
    "strong-cp",
    "key-result",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Proved at Stage T2 over arbitrary `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `ModuleCat`, `0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ/ℂ`, `outside boundary: 0`) in `QOU/StandardModel/StandardModelCompletenessAndObstructions.lean` (`even_exterior_k5_weyl_count_16`, `anomaly_cancellation_cleared_identities`, `qou_vs_physics_sm_operator_set_comparison`, `exhaustive_matter_higgs_singlets_d4_and_d5`, `qou_minus_physics_sm27_type_b_second_doublet`, `qou_minus_physics_sm27_threshold_contact_jets`, `qou_minus_physics_sm27_local_q_skein_dispersion`, `qou_forbids_fourth_odd_torus_generation`, `nearest_neighbor_skew_cayley_real_det`, `qou_forbids_nonzero_tree_theta_qcd`, and bundled package `qou_operator_exhaustion_vs_physics_sm_package`). Certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64, `selected = none`) in `computations/standard_model/sm-completeness-and-obstructions.witness.json` for bean qou-w8a4.",
    },
  ],
});
