import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fivetwo-cubic-field",
  renamedFrom: ["meqou-annexes:prop:fivetwo-cubic-field"],
  title: "The field of the $5_2$ saddle cubic: discriminant $-23$, one quadratic resolvent",
  lean: { ref: "qou:QOU.FiveTwoCubicField.fivetwo_cubic_field" },
  uses: ["prop:fivetwo-trace-field"],
  tags: ["five-two", "trace-field", "cubic-field", "quadratic-resolvent"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Issue #18309. Lean: `fivetwo_cubic_field` in the sibling `.lean` for all six items; the places of K come from `fiveTwo_signature` in `MathlibExt/FiveTwoCubicSignature.lean`. General lemmas: `MathlibExt/SquarefreeDiscriminant.lean` (every monic f in Z[X] irreducible over Q with squarefree power-basis discriminant; the cubic discriminant formula) and `MathlibExt/CubicSplittingField.lean` (every irreducible rational cubic and every non-square d with a square root in the splitting field)." },
  ],
});
