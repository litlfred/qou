import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:generation-twist-trace",
  title: "The generation twist acts on traces by a recurrence with eigenvalues q² and q⁻²",
  lean: { ref: "qou:QOU.MassTheory.GenerationTwistTrace.generation_twist_trace_every_item" },
  uses: ["prop:lepton-connector-monodromy", "prop:lepton-mass-rule-loop-form"],
  tags: ["muon", "tau", "lepton-generations", "hecke-algebra", "markov-trace", "ring-first"],
  proofs: ["prf:generation-twist-trace"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.MassTheory.GenerationTwistTrace.generation_twist_trace_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21262." },
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.MassTheory.GenerationTwistTrace.generation_twist_trace. Axioms propext, Classical.choice, Quot.sound at most. Issue #21145." },
    {
      kind: "status",
      date: "2026-12-15",
      body: "Owner, 2026-12-15 (thread \"Restate the muon premise pre-archimedean\"): \"we have generations already... there is a consistent form for each gneraetion?\", \"lean prove all assertions. write up results. keep going\". Lean `QOU/MassTheory/GenerationTwistTrace.lean`: lean-direct exit 0, sorry-free. The search it explains (no trace weight of this family reaches the tau) is in docs/audits/2026-12-15-tau-connector-bound.md.",
    },
  ],
});
