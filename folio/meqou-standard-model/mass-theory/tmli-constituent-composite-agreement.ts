import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:tmli-constituent-composite-agreement",
  lean: { ref: "qou:QOU.MassTheory.Backing.TmliConstituentCompositeAgreement.tmli_constituent_composite_agreement",
    validation: "not_checked",
  },
  title: "Constituent and composite Markov-trace evaluations agree exactly",
  tags: ["markov-trace", "iwahori-hecke", "pawlei-basis", "exact-identity"],
  uses: ["rem:knot-factorization", "meqou-geometry-and-mass:thm:markov-trace-product"],
  proofs: ["prf:tmli-constituent-composite-agreement"],
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration tmli_constituent_composite_agreement proves the equality of the constituent product and the composite trace for the constituents supplied by the context class TmliConstituentCompositeAgreementContext, by iterating the Markov peel; that every generator-monotone braid word yields such a context, and the counterexample for $\\sigma_0\\sigma_1\\sigma_0\\sigma_1$, are not formalised." },
  ],
});
