import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:pbw",
  title: "Corollary 9 (PBW)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.cor_3_2_2_pbw", validation: "leanok" },
  tags: ["pbw", "universal-enveloping-algebra", "lie-algebra", "groebner-basis"],
  meta: {
    paperNumber: "9",
    paperLocation: "§2, p. 9",
    formalStatus: "none",
  },
  uses: ["thm:ugb-main", "thm:buchberger", "conj:buchberger-converse"],
  proofs: ["prf:pbw"],
  authorNotes: [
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
