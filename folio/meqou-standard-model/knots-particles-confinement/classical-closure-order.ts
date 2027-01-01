import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:classical-closure-order",
  title: "At the classical point a word's Markov value returns to the identity's exactly at multiples of its order",
  lean: { ref: "qou:QOU.ClassicalClosureOrder.classical_closure_order_every_item" },
  uses: ["prop:twist-block-constraints", "def:confined-particle"],
  cites: ["jones1987"],
  tags: ["confinement", "ilp", "markov-trace", "symmetric-group", "classical-limit", "twist-cost"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.ClassicalClosureOrder.classical_closure_order_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21205." },
    { kind: "status", date: "2026-12-22", body: "The value t(pi) = z^cost(pi) at q = 1 is now proved, over any commutative ring and for every z: `QOU.ClassicalClosureOrder.tr_word` in `BraidKnotOctonion/ClassicalMarkovTrace.lean`. This supersedes the word \"cited\" in the 2026-12-14 note." },
    {
      kind: "note",
      date: "2026-12-14",
      body: "Drum follow-up (owner, 2026-12-14: \"A B\", card option \"Twist cost as a proposition\"). Lean `QOU.ClassicalClosureOrder` (Mathlib cycle types): `cost_eq_zero_iff`, `cost_pow_eq_zero_iff`, `markov_pow_eq_one_iff`. The value t(pi) = z^cost(pi) of the Ocneanu trace at q = 1 is cited (jones1987), and the selection of m = 2 near q = 1 stays an observation of the exploratory twist-exponent probe.",
    },
  ],
});
