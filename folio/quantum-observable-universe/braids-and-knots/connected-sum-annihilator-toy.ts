import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:connected-sum-annihilator-toy",
  title: "First-order shift annihilators are not carried across pointwise products: a toy model",
  lean: { ref: "qou:QOU.Eightfold.ConnectedSumProbe.annihilator_not_monotone" },
  uses: ["prop:connected-sum-multiplicativity"],
  tags: ["connected-sum", "recurrence", "annihilator", "toy-model", "no-go"],
  proofs: ["prf:connected-sum-annihilator-toy"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 7). Covers ConnectedSumAnnihilator (namespace QOU.Eightfold.ConnectedSumProbe). Toy model: sequences N -> K over a commutative ring K, the shift L, and first-order operators a0 + a1 L only. The counterexample is over Q with f = 1, g = 2^n. No knot, coloured Jones polynomial or recurrence ideal of a knot appears in Lean. `product_order_strictly_larger` is only d1 < d1*d2 for d1, d2 >= 2; no higher-order elimination is formalised. Sorry-free; any commutative ring, counterexample over Q." },
  ],
});
