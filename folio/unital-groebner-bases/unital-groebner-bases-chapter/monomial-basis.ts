import { definition } from "../../schema/builders";

export default definition({
  label: "def:monomial-basis",
  title: "Definition 3.2 (monomial basis)",
  lean: {
    ref: "ugb:UGB.GrobnerShirshov.AlgElement",
    validation: "not_checked",
  },
  tags: ["groebner-basis", "monomial-basis"],
  meta: {
    paperNumber: "3.2",
    paperLocation: "§2, p. 3",
    formalStatus: "related-different-statement",
  },
  uses: ["def:monomial"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), Definition 3.2, on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "**Formal status: the linked Lean is a related statement, not this definition.** `UGB.GrobnerShirshov.AlgElement` is a finite formal sum of words with coefficients, i.e. an element of the free algebra. It does not express that a set $\\mathcal{B}$ of words gives an $R$-basis of $A$.",
    },
  ],
});
