import { definition } from "../../schema/builders";

export default definition({
  label: "def:mtower-slot-ratio",
  title: "The Markov-tower slot ratios $R_k$ and the pairing fidelity $Z$",
  lean: { ref: "qou:QOU.MTowerF3e.MarkovTower.ratio", validation: "validated" },
  uses: ["meqou-foundations:rem:markov-trace-inductive-limit", "meqou-geometry-and-mass:def:mass-identity"],
  tags: ["mass-tower", "markov-trace"],
  authorNotes: [
    { kind: "status", date: "2026-11-30", body: "F9 (epic qou-mfx2, PR #10489); owner 2026-11-30 \"make sure written up in apper what is proeved/conjecrueded\"; claim table `computations/probes/mtower/f9_claim_table.md`. Lean re-verified 2026-11-30: lean-direct exit 0, no sorry, axioms propext/Classical.choice/Quot.sound. Lean: `QOU/MassTheory/MTower/Links12.lean` (`MarkovTower`, `ratio`); the tower axioms are the fields of the structure, so every result about it holds in any tower satisfying them." },
  ],
});
