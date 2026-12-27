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
      body: "Bean `qou-glcr`. Lean, sorry-free, no axiom beyond Lean's standard three. Items 1 to 4 are `gluing_criterion` in `QOU/Transcendental/HyperbolicVolume/Angled/Metric/GluingCriterion.lean`; the count of edges behind item 1 is `edgeSum_eq_of_le`, and that no edge is reversed is `noReversedEdge_of_wellFormed`, both in `QOU/Core/AngledGluingCount.lean`, the first over every linearly ordered commutative ring. The volume in item 3 is `finiteVolume_of_completeAtlas` in `Metric/CompleteAtlasVolume.lean`. Item 5 is `edgeProd_fiveTwo` and `fiveTwo_complete` in `Metric/FiveTwoGluingCriterion.lean`. The form with logarithms is `futer_gueritaud_proposition_2_5`.",
    },
  ],
});
