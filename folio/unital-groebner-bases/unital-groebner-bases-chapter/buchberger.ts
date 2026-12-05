import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:buchberger",
  title: "Theorem 8 (Buchberger)",
  lean: { ref: "leitner2005:Leitner2005.DistPresentation.compositionDiamond_of_unit_lc", validation: "leanok" },
  tags: ["groebner-basis", "buchberger", "s-polynomial"],
  meta: {
    paperNumber: "8",
    paperLocation: "§2, p. 8",
    formalStatus: "related-different-statement",
  },
  uses: [
    "def:admissible-system",
    "def:unital",
    "def:groebner-basis",
    "def:s-polynomial",
    "def:division-algorithm",
  ],
  proofs: ["prf:buchberger"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), Theorem 8, on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "*Superseded 2026-12-04 by the next note; kept as the record of the 2026-11-28 state.* **Formal status: no formal proof.** No Lean statement formalizes Theorem 8, so the block carries no `lean` link. The library declarations `UGB.UnitalGroebner.buchberger` and `UGB.BuchbergerPBW.buchberger_theorem`, removed on 2026-11-28 because no block linked them, stated confluence of reduction for a system that already satisfies `IsGrobnerShirshovBasis` (the S-polynomial condition); neither direction of the paper's equivalence was stated.",
    },
    {
      kind: "caveat",
      date: "2026-12-04",
      body: "**Formal status: related statement linked.** Lean (related statement): `Leitner2005.DistPresentation.compositionDiamond_of_unit_lc` (sorry-free) proves, for the free algebra $k\\langle G\\rangle$ over a commutative ring and a rewriting system with unit leading coefficients, that all compositions (S-polynomials) reduce to zero if and only if the normal-form monomials are a $k$-basis of the quotient (Composition-Diamond lemma, Bokut-Chen-Li 2011 Thm. 4.4). This is Buchberger's criterion with 'Gröbner basis' read as 'normal forms are a basis of $A/I$'; the equivalence with the representation condition of the Gröbner-basis definition, and a general $A$ with an admissible system, are not formalised.",
    },
  ],
});
