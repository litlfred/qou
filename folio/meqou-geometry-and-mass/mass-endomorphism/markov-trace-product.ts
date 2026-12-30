import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:markov-trace-product",
  title:
    "Product factorization of the Markov trace",
  tags: [
    "markov-trace",
    "factorization",
    "jones-polynomial",
    "hecke-algebra",
    "vertex-operator",
  ],
  lean: { ref: "qou:QOU.BraidKnot.MonotoneMarkov.monotone_markov_every_item",
    validation: "leanok",
  },
  uses: ["meqou-foundations:def:vertex-operator"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.BraidKnot.MonotoneMarkov.monotone_markov_every_item (BraidKnotOctonion/MonotoneMarkovProduct.lean); before, it named markov_trace_product only. The words are lists of signed generators over an arbitrary commutative ring and an arbitrary Markov parameter z; the rotations and the counterexample are now in the theorem. Axioms propext, Classical.choice, Quot.sound at most. Issue #21366." },
  ],
});
