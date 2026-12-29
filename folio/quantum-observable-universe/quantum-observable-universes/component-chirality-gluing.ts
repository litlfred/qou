import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:component-chirality-gluing",
  title: "Chirality per component, and the gluing obstruction",
  tags: ["chirality", "multi-fusion", "ground-ring", "filtration"],
  lean: {
    ref: "qou:QOU.Core.ComponentChirality.component_chirality_gluing",
    validation: "not_checked",
  },
  uses: ["prop:tl-braiding-quadratic"],
  proofs: ["prf:component-chirality-gluing"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Core.ComponentChirality.component_chirality_gluing. Axioms propext, Classical.choice, Quot.sound at most. Issue #21094." },
    { kind: "note", date: "2026-12-13", body: "Owner 2026-12-13: \"lean prove/add paper\". Lean on PR 14117 (issue 14116), sorry-free, standard axioms. Audit: docs/audits/2026-12-13-vacuum-loop-extension-and-half-twist.md. The loop value is written δ here, ahead of the δ sweep (ν stays Nakayama, D the derivative). Owner 2026-12-13: End(1) is not Z[δ] in general; one root per connected component, with a compatibility requirement when components merge later in the filtration." },
  ],
});
