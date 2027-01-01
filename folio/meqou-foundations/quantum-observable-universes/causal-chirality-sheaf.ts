import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:causal-chirality-sheaf",
  title: "Chirality roots form a sheaf on the causal prefix site",
  tags: ["chirality", "causal-filtration", "sheaf", "pre-transcription"],
  lean: {
    ref: "qou:QOU.PreTranscription.T2CausalChiralitySheaf.VacuumPresheaf.causal_chirality_sheaf",
    validation: "not_checked",
  },
  uses: ["prop:component-chirality-gluing"],
  proofs: ["prf:causal-chirality-sheaf"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.PreTranscription.T2CausalChiralitySheaf.VacuumPresheaf.causal_chirality_sheaf. Axioms propext, Classical.choice, Quot.sound at most. Issue #21094." },
    { kind: "note", date: "2026-12-13", body: "Owner 2026-12-13: \"lean prove/add paper\". Lean on PR 14117 (issue 14116), sorry-free, standard axioms. Audit: docs/audits/2026-12-13-vacuum-loop-extension-and-half-twist.md. The loop value is written δ here, ahead of the δ sweep (ν stays Nakayama, D the derivative). Owner 2026-12-13: \"work on causality filration. cite prior art\"." },
  ],
});
