import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:tmli-constituent-composite-agreement",
  lean: { ref: "qou:QOU.BraidKnot.MonotoneMarkov.monotone_markov_every_item",
    validation: "leanok",
  },
  title: "Constituent and composite Markov-trace evaluations agree exactly",
  tags: ["markov-trace", "iwahori-hecke", "pawlei-basis", "exact-identity"],
  uses: ["rem:knot-factorization", "meqou-geometry-and-mass:thm:markov-trace-product"],
  proofs: ["prf:tmli-constituent-composite-agreement"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.BraidKnot.MonotoneMarkov.monotone_markov_every_item (BraidKnotOctonion/MonotoneMarkovProduct.lean); before, it named tmli_constituent_composite_agreement only. Every generator-monotone word and every rotation of one is covered, with the constituents read off from the letters of the word, and the counterexample is proved. Axioms propext, Classical.choice, Quot.sound at most. Issue #21366." },
    { kind: "caveat", date: "2026-11-29", body: "(Superseded 2026-12-28.) The Lean declaration tmli_constituent_composite_agreement proves the equality of the constituent product and the composite trace for the constituents supplied by the context class TmliConstituentCompositeAgreementContext, by iterating the Markov peel; that every generator-monotone braid word yields such a context, and the counterexample for $\\sigma_0\\sigma_1\\sigma_0\\sigma_1$, are not formalised." },
  ],
});
