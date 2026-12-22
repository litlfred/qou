import { proof } from "../../schema/builders";

export default proof({
  sketch: false,
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Reviewed as a full proof (bean qou-skf0, 2026-12-18): the QA sketch-candidate flag was checked; any deferred step is written out here, or the flagged wording is commentary outside the proof." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): the Lean correspondence paragraph that closed the proof; original wording: \"In the Lean: Step 1 is `MurphySpanningRight.xComp_mul_Tw_mem_spanStd_sup`; Step 2 is `GarnirCompositionSort.exists_garnirMatch` with `CompositionIdeal.exists_xComp_swap`; the three moves of Step 3 are `MurphySpanning.left_mem`, `MurphySpanning.rowStd_mem`, and Lemma 3.9 (`CompositionDoubleCoset.mul_xComp_mul_mem`) inside `MurphySpanning.mul_xComp_mul_mem_spanMurphy`; the counting argument is `MurphyBasis.linearIndependent_murphyStarFamily`.\"" },
  ],
  label: "prf:murphy-basis",
  title: "Proof that the Murphy elements form a basis of $H_n(q)$",
  uses: ["prop:murphy-basis"],
  cites: ["murphy1995", "mathas1999"],
});
