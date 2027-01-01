import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:nilpotent-fixed-flag-count",
  title: "Complete flags fixed by a nilpotent matrix",
  proofs: ["prf:nilpotent-fixed-flag-count"],
  lean: { ref: "qou:QOU.Springer.card_fullFlag", validation: "leanok" },
  uses: ["meqou-foundations:prop:nilpotent-fixed-flag-point-count", ],
  tags: ["springer-fibre", "point-count", "a-function"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Added on the owner's card choice \"Add it, merge when checks pass\" (2026-12-23 01:50:01Z; bean qou-spg1). Lean: `HeckeTemperleyLieb/StrictFlagCount.lean`; `#print axioms` shows only propext, Classical.choice, Quot.sound." },
  ],
});
