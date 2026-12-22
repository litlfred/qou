import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:buchberger",
  title: "Theorem 8 (Buchberger)",
  lean: { ref: "ugb:UGB.UnitalGroebner.BuchbergerConverse.isGroebnerBasis_iff_sPolysReduce", validation: "leanok" },
  tags: ["groebner-basis", "buchberger", "s-polynomial"],
  meta: {
    paperNumber: "8",
    paperLocation: "§2, p. 8",
    formalStatus: "proved",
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
      kind: "status",
      date: "2026-12-22",
      body: "**Restored as the equivalence** on the owner's card of 2026-12-22 (\"Restore Theorem 8 as the iff\"). The converse, conj:buchberger-converse since 2026-12-18 (bean `qou-bk8c`), is proved: `UGB.UnitalGroebner.BuchbergerConverse.buchberger_converse` (`UGB/UnitalGroebner/BuchbergerConverse.lean`, sorry-free, axioms propext/Classical.choice/Quot.sound), by descent on the top monomial of a representation. `lean.ref` points at `isGroebnerBasis_iff_sPolysReduce`, both directions for a unital $\\mathcal{G}$ over any commutative ring; the zero-remainder form of the forward direction stays `UGB.UnitalGroebner.Buchberger.buchberger_forward`. Non-vacuity: $\\mathcal{G} = \\{1\\}$ over $\\mathbb{Z}$. The statement forms S-polynomials and the division test from $\\mathrm{LT}(u \\cdot g \\cdot v)$; with $\\mathrm{LT}(u \\cdot \\mathrm{LT}(g) \\cdot v)$ as printed in Defs. 3.6 and 5.3 the equivalence is false (counterexamples in the editorial note, found by the independent agreement review of PR #17269 and checked exactly by `/mnt/project-files/agreement-review-2026-12-22/buchberger_17269_counterexamples.py`). The conjecture block is retired to fsh-guts (retired-blocks/unital-groebner-bases-chapter).",
    },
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
      kind: "status",
      date: "2026-12-18",
      body: "*Superseded 2026-12-22 by the first note.* **Statement narrowed to the direction that is proved** (owner standing rule 2026-12-11, applied under the owner's \"Fix all 14 (standing rule)\" card of 2026-12-18: keep the proved part). The block states the forward direction of the source's Theorem 8; the converse, which the source's proof argues, was conj:buchberger-converse, tracked by bean `qou-bk8c`, and the source's argument for it is kept verbatim in [Remark](#rem:buchberger-converse-source-argument). Lean (`UGB/UnitalGroebner/Buchberger.lean`, sorry-free, axioms propext/Classical.choice/Quot.sound): `buchberger_forward` proves, for a unital Gröbner basis over any commutative ring and any `A` free on a well-ordered monomial basis, that every S-polynomial of elements of $\\mathcal{G}$ has a division decomposition and that every such decomposition has remainder $0$; the key step is `remainder_eq_zero_of_isGroebnerBasis`. The former link `Leitner2005.DistPresentation.compositionDiamond_of_unit_lc` (Composition–Diamond lemma on the free algebra, both directions, with 'Gröbner basis' read as 'normal forms are a basis of the quotient') is a related statement, not this one.",
    },
    {
      kind: "caveat",
      date: "2026-12-04",
      body: "**Formal status: related statement linked.** Lean (related statement): `Leitner2005.DistPresentation.compositionDiamond_of_unit_lc` (sorry-free) proves, for the free algebra $k\\langle G\\rangle$ over a commutative ring and a rewriting system with unit leading coefficients, that all compositions (S-polynomials) reduce to zero if and only if the normal-form monomials are a $k$-basis of the quotient (Composition-Diamond lemma, Bokut-Chen-Li 2011 Thm. 4.4). This is Buchberger's criterion with 'Gröbner basis' read as 'normal forms are a basis of $A/I$'; the equivalence with the representation condition of the Gröbner-basis definition, and a general $A$ with an admissible system, are not formalised.",
    },
  ],
});
