import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:vacuum-loop-extension",
  title: "The vacuum extension of a loop value",
  tags: ["aether-parameter", "ground-ring", "vacuum-ring", "chirality"],
  lean: {
    ref: "qou:QOU.Core.VacuumLoopExtension.q_mem_span_one_h_iff",
    validation: "not_checked",
  },
  uses: ["prop:loop-parameter-lift", "def:aether-parameter"],
  proofs: ["prf:vacuum-loop-extension"],
  authorNotes: [
    { kind: "note", date: "2026-12-13", body: "Owner 2026-12-13: \"lean prove/add paper\". Lean on PR 14117 (issue 14116), sorry-free, standard axioms. Audit: docs/audits/2026-12-13-vacuum-loop-extension-and-half-twist.md. The loop value is written δ here, ahead of the δ sweep (ν stays Nakayama, D the derivative)." },
  ],
});
