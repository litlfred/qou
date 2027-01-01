import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:full-turn-reversal",
  title: "Word reversal fixes a full turn and the mirror inverts it",
  proofs: ["prf:full-turn-reversal"],
  lean: {
    ref: "qou:QOU.BraidsAndKnots.FullTurnReversal.reversal_and_mirror_of_turns",
    validation: "not_checked",
  },
  uses: ["def:braid-group"],
  cites: ["garside1969", "kassel2008"],
  tags: ["braid-group", "full-twist", "time-reversal", "parity", "arrow-of-time", "clock"],
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "Added with the time clean-up (owner card 2026-12-28 06:10Z, option verbatim \"All four, in order\"): it is the statement behind \"word reversal reverses the arrow, and the mirror reverses the clock\". Lean sorry-free; axioms propext, Classical.choice, Quot.sound." },
  ],
});
