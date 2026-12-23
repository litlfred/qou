import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:ugb-main",
  title: "Theorem 2",
  lean: { ref: "ugb:UGB.UnitalGroebner.NormalFormsRing.theorem2_unital", validation: "leanok" },
  tags: ["groebner-basis", "freeness", "main-result"],
  meta: {
    paperNumber: "2",
    paperLocation: "§1, p. 2",
    formalStatus: "proved",
  },
  uses: ["def:admissible-system", "def:groebner-basis", "def:unital", "def:remainder-module"],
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
      body: "*Superseded 2026-12-23 by the next note; kept as the record of the 2026-12-04 state.* **Formal status: proved for the free algebra, sorry-free.** `UGB.UnitalGroebner.MainTheorem.theorem2_free` proves, for $A = k\\langle G\\rangle$ over a commutative ring $k$ and a rewriting system $\\mathcal{G}$ with unit leading coefficients whose compositions reduce to zero: the normal-form monomials are linearly independent, $A/I \\cong \\tilde{O}(\\mathcal{G})$ as $k$-modules (1), and $A = I \\oplus \\tilde{O}(\\mathcal{G})$ (2). $\\tilde{O}(\\mathcal{G})$ is the span of the monomials divisible by no leading monomial, the reading of note (c). Two differences from the paper: the hypothesis is the S-polynomial condition of Theorem 8, not Definition 5.1, and $A$ is the free algebra, not an arbitrary free $R$-algebra with an admissible system. `#print axioms`: propext, Classical.choice, Quot.sound.",
    },
    {
      kind: "note",
      date: "2026-12-23",
      body: "**Formal status: proved in general, sorry-free.** The block now links `UGB.UnitalGroebner.NormalFormsRing.theorem2_unital` (owner's choice of 2026-12-23, which replaces the ruling of 2026-12-19 against relinking). For a commutative ring $R \\ne 0$, an $R$-algebra $A$ that is free as an $R$-module on a well-ordered basis, and a unital Gröbner basis $\\mathcal{G}$ (Definitions 5.1 and 5.2 as printed), it proves $A = I \\oplus \\tilde{O}(I)$ (2) and $A/I \\cong \\tilde{O}(I)$ as $R$-modules (1); `remainderModuleTilde_free` gives that $\\tilde{O}(I)$ is free. The statement defines $\\tilde{O}(\\mathcal{G})$ as $\\tilde{O}(I)$, the correction of note (c), settled by the owner on 2026-12-23. The free associative algebra of the statement, with its basis of words, is a special case; no hypothesis on quasi-zeros is used. `UGB.UnitalGroebner.MainTheorem.theorem2_free` remains as the version with the S-polynomial condition of Theorem 8 in place of Definition 5.1.",
    },
  ],
});
