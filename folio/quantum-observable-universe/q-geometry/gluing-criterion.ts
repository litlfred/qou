import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gluing-criterion",
  title: "Shapes that solve the gluing equations give a hyperbolic structure",
  lean: { ref: "qou:QOU.HyperbolicVolume.Angled.gluing_criterion" },
  proofs: ["prf:gluing-criterion"],
  uses: [],
  cites: ["futer-gueritaud-angled", "martelli2016", "thurston1978"],
  tags: ["gluing-equations", "ideal-triangulation", "hyperbolic-structure", "completeness", "holonomy", "five-two"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Bean `qou-glcr`. Lean, sorry-free, no axiom beyond Lean's standard three. Items 1 to 4 are `gluing_criterion` in `QOU/Transcendental/HyperbolicVolume/Angled/Metric/GluingCriterion.lean`; the count of edges behind item 1 is `edgeSum_eq_of_le`, and that no edge is reversed is `noReversedEdge_of_wellFormed`, both in `QOU/Core/AngledGluingCount.lean`, the first over every linearly ordered commutative ring. The volume in item 3 is `finiteVolume_of_completeAtlas` in `Metric/CompleteAtlasVolume.lean`. Item 5 is `edgeProd_fiveTwo` in `QOU/Core/FiveTwoEdgeProduct.lean`, over every commutative ring, and `fiveTwo_complete` in `Metric/FiveTwoGluingCriterion.lean`. The form with logarithms is `futer_gueritaud_proposition_2_5`. The steps of the proof, in its order: `noReversedEdge_of_wellFormed`, `edgeSum_eq_of_le`, `edgeEquations_of_prod`, `exists_isPairing`, `isHyperbolicAtlas_devAtlas`, `devAtlas_isometry`, `holonomy_mem_of_spans`, `exists_horospheres`, `bijective_of_uniform_sections`, `conditions_of_completenessEquations`, `isCompleteAtlas_devAtlas`, `cross_face`, `not_invariant_of_one_lt`, `completenessEquations_of_completeAtlas`, `completenessEquations_iff_prod`, `vol_range_of_isIdealTet`, `finiteVolume_of_completeAtlas`, `label_eq`, `holonomy_eq_zero_of_simple`, `exists_lattice_basis`, `exists_simple_pairs`, `edgeProd_fiveTwo`, `fiveTwo_complete`.",
    },
  ],
});
