import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:pbw",
  title: "Corollary 9 (PBW)",
  lean: { ref: "leitner2005:GroebnerShirshov.PBW.nonempty_equiv_symmetric", validation: "leanok" },
  tags: ["pbw", "universal-enveloping-algebra", "lie-algebra", "groebner-basis"],
  meta: {
    paperNumber: "9",
    paperLocation: "§2, p. 9",
    formalStatus: "proved",
  },
  uses: ["thm:ugb-main"],
  proofs: ["prf:pbw"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "**Formal status: proved (any basis).** `lean.ref` `GroebnerShirshov.PBW.nonempty_equiv_symmetric` (`Leitner2005/RingTheory/GroebnerShirshov/PBWUniversal.lean`): for a Lie algebra over a commutative ring that is free as a module, on a basis of any size, Mathlib's `UniversalEnvelopingAlgebra` and `SymmetricAlgebra` are isomorphic modules. Its parts: `equivUEA` (the presentation $T\\mathfrak{g}/J$ is Mathlib's enveloping algebra, from the two universal properties), `pbwBasisUEA` (the non-decreasing products are a basis, from `cor_3_2_2` in `PBW.lean`, any linearly ordered index), `pbwEquivSymmetric` and `pbwEquivSymmetric_apply` (the isomorphism sends each non-decreasing product to the product in $S\\mathfrak{g}$), and `free_of_free`. Compiled 2026-12-23 with `lean` 4.24.0; `#print axioms`: propext, Classical.choice, Quot.sound. This supersedes the notes below, which describe the earlier finite-basis proof (`cor_3_2_2_pbw`).",
    },
    {
      kind: "status",
      date: "2026-12-18",
      body: "**Formal status: proved (finite basis).** `lean.ref` `Leitner2005.Thesis.cor_3_2_2_pbw` is an alias of `GroebnerShirshov.lie_normalFormBasis_sorted` (`Leitner2005/RingTheory/GroebnerShirshov/LiePBW.lean`, which forwards to `QOU.GrobnerShirshov.Splay.lie_pbw`); compiled 2026-12-18 with `lean` 4.24.0, `#print axioms`: propext, Classical.choice, Quot.sound. It proves, for a Lie algebra over a nontrivial commutative ring with a finite basis of at least two elements, that the sorted words are a $k$-basis of $k\\langle G\\rangle/(xy - yx - [x,y])$: Jacobi gives trivial compositions (`LieConstants.jacobiCondition`, `lie_isGrobnerShirshovBasis`) and the Composition-Diamond lemma gives the basis (`SplayData.normalFormBasis`). The narrative proof follows that route and does not use conj:buchberger-converse. Not formalised: the last step, that a bijection of bases gives $U\\mathfrak{g} \\cong S\\mathfrak{g}$ (elementary), the identification of the quotient with Mathlib's `UniversalEnvelopingAlgebra`, and infinite bases. The caveats of 2026-11-28 and 2026-12-04 below are superseded by this note.",
    },
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), Corollary 9, on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "**Formal status: no formal proof.** No Lean statement formalizes Corollary 9, so the block carries no `lean` link. The library declaration `UGB.UnitalGroebner.pbw_corollary`, removed on 2026-11-28 because no block linked it, was the generic normal-form statement, and `QOU.BuchbergerPBW.ugb_pbw_corollary` (module `QOU.GrobnerShirshov.UqSu2PBWCorollary`) is about $U_q(\\mathfrak{su}(2))$ with q-Serre relations over a field; neither is PBW for a Lie algebra over a commutative ring. `QOU.GrobnerShirshov.LiePBW` (moved to the QOU package on 2026-11-28) treats a Lie algebra with a finite basis and was not reviewed against the paper's statement in this restoration.",
    },
    {
      kind: "caveat",
      date: "2026-12-04",
      body: "**Formal status: related statement linked.** `Leitner2005.Thesis.cor_3_2_2_pbw` (alias of `GroebnerShirshov.lie_normalFormBasis_sorted`, sorry-free) proves the corollary for a Lie algebra that is free on a finite basis: the sorted words are a $k$-basis of $T\\mathfrak{g}/J$. Infinite bases and the identification with Mathlib's `UniversalEnvelopingAlgebra` are not formalised. See editorial note (b) for the freeness hypothesis.",
    },
  ],
});
