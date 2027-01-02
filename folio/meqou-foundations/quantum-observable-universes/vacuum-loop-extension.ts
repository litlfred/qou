import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:vacuum-loop-extension",
  title: "The vacuum extension of a loop value",
  tags: ["aether-parameter", "ground-ring", "vacuum-ring", "chirality"],
  lean: {
    ref: "qou:QOU.Core.VacuumLoopExtension.vacuum_loop_extension",
    validation: "not_checked",
  },
  uses: ["prop:loop-parameter-lift", "def:aether-parameter"],
  proofs: ["prf:vacuum-loop-extension"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: , in another normalisation); it is formalised as `QOU.Core.HeckeTranspose.transpose_isHecke`." },
    { kind: "note", date: "2026-12-13", body: "Owner 2026-12-13: \"lean prove/add paper\". Lean on PR 14117 (issue 14116), sorry-free, standard axioms. Audit: docs/audits/2026-12-13-vacuum-loop-extension-and-half-twist.md. The loop value is written δ here, ahead of the δ sweep (ν stays Nakayama, D the derivative)." },
    { kind: "refined-framing", date: "2026-12-13", body: "Statement narrowed to what the Lean proves (owner card 2026-12-13, option A: Narrow both statements). Item 6 read: \"... is an idempotent with ē = 1 − e, so S ≅ R × R and the mirror swaps the two factors\"; R was not said to be nontrivial. The isomorphism S ≅ R × R is not formalised; the basis (item 1) and item 4 need R nontrivial." },
  ],
});
