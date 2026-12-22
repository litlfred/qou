import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:ugb-main",
  title: "Theorem 2",
  lean: { ref: "ugb:UGB.UnitalGroebner.NormalFormsRing.theorem2_unital", validation: "leanok" },
  tags: ["groebner-basis", "freeness", "main-result"],
  meta: {
    paperNumber: "2",
    paperLocation: "§1, p. 2",
  },
  uses: ["def:admissible-system", "def:groebner-basis", "def:unital"],
  proofs: ["prf:ugb-main"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), Theorem 2, on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "*Superseded 2026-12-04 by the next note; kept as the record of the 2026-11-28 state.* **Formal status: no formal proof.** No Lean statement formalizes Theorem 2, so the block carries no `lean` link. The library declarations `UGB.Introduction.main_theorem_statement` (existence of a normal form, unique up to `CoeffEq`, over a free algebra) and `UGB.UnitalGroebner.unital_groebner_decomposition` (over a `Field`, existence only), removed on 2026-11-28 because no block linked them, stated different and weaker results: neither gives the $R$-module isomorphism of (1) or the direct sum of (2) over an arbitrary commutative ring.",
    },
    {
      kind: "caveat",
      date: "2026-12-04",
      body: "*Superseded 2026-12-22 by the next note; kept as the record of the earlier state.* **Formal status: proved for the free algebra, sorry-free.** `UGB.UnitalGroebner.MainTheorem.theorem2_free` proves, for $A = k\\langle G\\rangle$ over a commutative ring $k$ and a rewriting system $\\mathcal{G}$ with unit leading coefficients whose compositions reduce to zero: the normal-form monomials are linearly independent, $A/I \\cong \\tilde{O}(\\mathcal{G})$ as $k$-modules (1), and $A = I \\oplus \\tilde{O}(\\mathcal{G})$ (2). $\\tilde{O}(\\mathcal{G})$ is the span of the monomials divisible by no leading monomial, the reading of note (c). Two differences from the paper: the hypothesis is the S-polynomial condition of Theorem 8, not Definition 5.1, and $A$ is the free algebra, not an arbitrary free $R$-algebra with an admissible system. `#print axioms`: propext, Classical.choice, Quot.sound.",
    },
    {
      kind: "status",
      date: "2026-12-22",
      body: "**Formal status: proved.** `UGB.UnitalGroebner.NormalFormsRing.theorem2_unital` proves (1) and (2) in the generality of the source: $R$ a nontrivial commutative ring, $A$ an $R$-algebra with a basis $\\mathcal{B}$ indexed by a well-ordered set, and $\\mathcal{G}$ a unital Gröbner basis in the sense of Definitions 5.1 and 5.2. $\\tilde{O}(\\mathcal{G})$ is read as in note (c), as the span of the basis elements that are the leading monomial of no element of $I$ (`remainderModuleTilde`, free by `remainderModuleTilde_free`). Of the monomial ordering only the well-ordering is used, and the absence of quasi-zeros is not used. `#print axioms`: propext, Classical.choice, Quot.sound.",
    },
  ],
});
