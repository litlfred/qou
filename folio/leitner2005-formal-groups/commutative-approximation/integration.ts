import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:integration",
  title: "Proposition 6.2.13 (Integration)",
  lean: { ref: "leitner2005:Leitner2005.skew_poisson_integrates", validation: "leanok" },
  proofs: ["prf:integration"],
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean: `Leitner2005.skew_poisson_integrates` (`Leitner2005/Thesis/FormalGroups.lean`; there labelled Theorem 3.7 of \\cite{leitner2006}, the preprint's numbering of this result) proves, over a nontrivial commutative ring, that for a splay of divided-power commutative bialgebras with a strongly filtered, strongly multiplicative, counit-preserving Poisson structure, the quotient has an ordered-monomial basis and is the distribution algebra of a formal group law. Its hypotheses differ from SPL1's: it assumes a skew-symmetric Poisson bracket with the Jacobi identity on the splay and strong multiplicativity as a global identity, where the thesis assumes the Gröbner–Shirshov condition 6.2.4.1(a) and (6.2.7.1) on generators. A related result, not this statement; existing declaration, not re-checked." },
  ],
  tags: ["integration", "skew-poisson", "formal-group"],
  uses: ["def:spl1", "rem:bialgebra-on-cx", "lem:commutator-lemma", "prop:cartier-duality"],
  provedIn: { cite: "leitner2005", locator: "§6.2, Prop. 6.2.13" },
  tracking: ["qou-iehn"],
  cites: ["leitner2005", "leitner2006"],
});
