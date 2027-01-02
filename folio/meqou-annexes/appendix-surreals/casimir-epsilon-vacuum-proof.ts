import { proof } from "../../schema/builders";

export default proof({
  label: "prf:casimir-epsilon-vacuum",
  title: "Proof: the mode half-sum across a gap",
  uses: ["prop:casimir-epsilon-vacuum"],
  authorNotes: [
    { kind: "note", date: "2027-01-01", body: "Lean: the bounds are `QOU.Transcendental.Core.CasimirGapBounds.casimir_gap_bounds`, through `Real.cot_three_term_bounds`. The sine sum of the first step has no Lean statement." },
  ],
});
