import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:artin-faithful-action",
  title: "Artin's theorem: the braid group acts faithfully on the free group",
  lean: { ref: "qou:QOU.StandardModel.BraidWordEquality.artin_theorem" },
  uses: ["def:braid-group"],
  proofs: ["prf:artin-faithful-action"],
  cites: ["artin1925"],
  tags: ["braid-group", "free-group", "artin-action", "faithful", "combing", "word-problem"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Issue #18335, bean qou-ar3f. Lean: `artin_theorem` in `QOU/StandardModel/BraidWordEquality.lean`; the injectivity is `artinRep_injective` in `QOU/BraidsAndKnots/ArtinFaithful.lean`." },
  ],
});
