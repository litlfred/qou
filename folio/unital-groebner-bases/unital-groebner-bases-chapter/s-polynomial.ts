import { definition } from "../../schema/builders";

export default definition({
  label: "def:s-polynomial",
  title: "Definition 5.3 (S-polynomial)",
  lean: {
    ref: "ugb:UGB.UnitalGroebner.sPolynomial",
    validation: "not_checked",
  },
  tags: ["groebner-basis", "s-polynomial"],
  meta: {
    paperNumber: "5.3",
    paperLocation: "§2, p. 5",
    formalStatus: "related-different-statement",
  },
  uses: ["def:admissible-system", "def:leading-term-data"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), Definition 5.3, on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "**Formal status: the linked Lean is a related statement, not this definition.** `UGB.UnitalGroebner.sPolynomial` is the normalised difference $a_1^{-1}f_1 - a_2^{-1}f_2$ of two elements of a free algebra over a field, the special form used in Proposition 7. It does not express constructibility (the equation of leading terms with multipliers $u, u', v, v'$).",
    },
  ],
});
