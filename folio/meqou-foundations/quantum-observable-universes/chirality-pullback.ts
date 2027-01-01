import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:chirality-pullback",
  title: "Chirality descent pulled back to the quantum universe",
  tags: ["chirality", "causal-filtration", "sheaf", "pre-transcription"],
  lean: {
    ref: "qou:QOU.PreTranscription.T2CausalChiralitySheaf.VacuumPresheaf.chirality_pullback",
    validation: "not_checked",
  },
  uses: ["prop:causal-chirality-sheaf"],
  cites: ["johnstone2002", "milne2013"],
  proofs: ["prf:chirality-pullback"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.PreTranscription.T2CausalChiralitySheaf.VacuumPresheaf.chirality_pullback. Axioms propext, Classical.choice, Quot.sound at most. Issue #21150." },
    { kind: "note", date: "2026-12-13", body: "Owner 2026-12-13: card \"QU site, QU-model axioms\" and \"pullback as far as you can on each.  lean prove all\". Lean: QOU/PreTranscription/T0ChiralityPullback.lean, sorry-free, axioms propext and Quot.sound. PR 14117." },
  ],
});
