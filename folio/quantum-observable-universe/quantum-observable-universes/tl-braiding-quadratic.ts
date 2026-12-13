import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tl-braiding-quadratic",
  title: "Braidings on Temperley–Lieb as roots of the loop quadratic",
  tags: ["temperley-lieb", "braiding", "chirality", "ground-ring"],
  lean: {
    ref: "qou:QOU.Core.TLBraidingQuadratic.stdRep_braid_iff",
    validation: "not_checked",
  },
  uses: ["prop:vacuum-loop-extension", "def:categorical-trace"],
  proofs: ["prf:tl-braiding-quadratic"],
  authorNotes: [
    { kind: "note", date: "2026-12-13", body: "Owner 2026-12-13: \"lean prove/add paper\". Lean on PR 14117 (issue 14116), sorry-free, standard axioms. Audit: docs/audits/2026-12-13-vacuum-loop-extension-and-half-twist.md. The loop value is written δ here, ahead of the δ sweep (ν stays Nakayama, D the derivative). Owner review 2026-12-13 (Gap A)." },
  ],
});
