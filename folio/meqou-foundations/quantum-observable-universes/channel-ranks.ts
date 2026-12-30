import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:channel-ranks",
  title: "The channel ranks of the crossing",
  proofs: ["prf:channel-ranks"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.channel_ranks_items",
    validation: "not_checked",
  },
  uses: [
    "def:snake-identity",
    "def:quantum-observable-universe",
    "prop:transcription-fibre-rank-two",
    "thm:crossing-from-loop-value",
    "prop:fibre-functors-from-forms",
  ],
  tags: ["fundamental-object", "braiding", "loop-value", "fibre-functor"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.QuantumObservableUniverses.channel_ranks_items. Axioms propext, Classical.choice, Quot.sound at most. Issue #21150." },
    {
      kind: "status",
      date: "2026-12-27",
      body: "Proved over any commutative ring. Lean: items 1 and 2 are channels_of_self_dual (MathlibExt/FormChannels.lean, MathlibExt/QuantumSL2/CrossingChannels.lean), item 3 is channel_ranks, condition (N) for the ranks n^2 - 1 and 1 is rankNaturality_iff, and the example is channel_ranks_super; there the grading group is the weight lattice of QOU/Core/QFaithfulObservableUniverseWitness.lean, and the two vectors have the weights 0 and (1, 0). The Lean structure of a quantum observable universe does not carry two-strand chirality, so it is a hypothesis there. The statement that every rank n >= 2 occurs is prop:fibre-functors-from-forms, item 3.",
    },
  ],
});
