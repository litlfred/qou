import { definition } from "../../schema/builders";

/**
 * Hypothesis behind the conditional row binding_pauli_ladder_edge_share (coordinator relay 2026-12-06).
 * Axiomatised as a content-bearing Lean class with no instance (compiled lean-direct, axioms propext,
 * Classical.choice, Quot.sound only).
 */
export default definition({
  label: "def:edge-share-markov-power-uncapped",
  renamedFrom: ["conj:edge-share-markov-power-uncapped"],
  title: "Edge share as an uncapped Markov power of completed cells",
  lean: { ref: "qou:QOU.Nuclear.EdgeShareIsMarkovPowerOfCellsUncapped" },
  tags: ["nuclear-binding", "edge-share"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Kind conjecture -> definition under the owner's cards of 2027-01-01: \"A Yes, one rule (Recommended)\" (a choice becomes a definition) and \"B Relabel both together\" (the block and the accuracy rows that rest on it change at once; a row that rests on a choice is Selected, by the rule of 2026-12-10). No number changed. The Lean class is kept as the formal statement of the choice: it defines a free symbol by an equation and has no instance on the production evaluator. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-accuracy-choices/`." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `EdgeShareIsMarkovPowerOfCellsUncapped` and theorem `uncapped_eq_capped_of_le` in [`EdgeShareUncappedCapped.lean`](../../quantum-observable-universe/lean/QOU/Core/EdgeShareUncappedCapped.lean) (the class itself is in [`EdgeShareIsMarkovPowerOfCellsUncapped.lean`](../../quantum-observable-universe/lean/QOU/Transcendental/Nuclear/EdgeShareIsMarkovPowerOfCellsUncapped.lean))." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-c2y3: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
