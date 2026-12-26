import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-pure-braid-first-order-linking",
  title: "Twice the first-order part of a pure braid in the Hecke algebra is its signed crossing count; the Markov trace modulo $h$",
  lean: { ref: "qou:QOU.BraidsAndKnots.HeckeWordFirstOrderLinking.two_mul_firstOrder_pure",
    validation: "not_checked",
  },
  uses: ["thm:jones-markov-trace"],
  cites: ["jones1987"],
  proofs: ["prf:hecke-pure-braid-first-order-linking"],
  tags: ["hecke-algebra", "pure-braid", "h-adic-filtration", "linking-number", "markov-trace", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for QOU.BraidsAndKnots Lean modules with no block (bean qou-bun3, epic qou-qm2d). Modules: lean/QOU/BraidsAndKnots/HeckeWordFirstOrderLinking.lean and HeckeWordTransferAllLengths.lean (items 1 and 2), HeckeTraceMarkovCycles.lean (item 3); no sorry and no axiom in their import trees. Item 1 is `HeckeWordTransferAllLengths.eval_filtration_one` (with `eval_filtration_zero`; `step_quadratic` checks that the transfer step is the Hecke relation). Item 2 is the lean.ref `HeckeWordFirstOrderLinking.two_mul_firstOrder_pure` with `firstOrder_pure_eq_zero`, through `firstOrder_eq_coef`, `two_mul_coef_swap` and `coef_eq_zero_of_not_swap`. Item 3 is `HeckeTraceMarkovCycles.markov_trace_cycles`, a separate proved theorem, stated through the homomorphism `phi` from the Coxeter group of type A_n to the units of A/(h) and the descended functional `tbar`; the block states it for words, which is the same statement since `phi` sends each simple reflection to the class of its generator." },
    { kind: "note", date: "2026-12-26", body: "HeckeLowerCentralFiltration.lean and HeckeAugmentationFiltrationBorromean.lean (the lower central series lands in the h-adic filtration; the degree-2 symbol of a zero-linking pure 3-braid) are further corollaries in the same cluster; they are not stated here." },
  ],
});
