import { example } from "../../schema/builders";

export default example({
  label: "ex:overlapping-observations",
  title: "Two overlapping observations do not commute",
  tags: ["observation", "quantum-group", "hecke", "uncertainty", "example"],
  lean: {
    ref: "qou:MathlibExt.CategoricalObservation.overlap_commutator",
    validation: "not_checked",
  },
  uses: ["def:observation", "prop:observation-calculus", "prop:r-matrix-braiding-structure"],
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "Owner card 2026-12-28 17:00Z, option verbatim \"Yes, open the draft\". Lean (overlap_commutator) covers the step from a + bσ to the commutator b²[σ₁, σ₂], over any commutative ring. The values of a and b are derived by hand in the text and were checked by an exact computation in q on (C²)^⊗3; they are not in Lean." },
  ],
});
