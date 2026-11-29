import { definition } from "../../schema/builders";

export default definition({
  label: "def:monomial-ordering",
  title: "Definition 3.4 (monomial ordering)",
  lean: {
    ref: "ugb:UGB.GrobnerShirshov.AdmissibleOrder",
    validation: "not_checked",
  },
  tags: ["groebner-basis", "monomial-ordering"],
  meta: {
    paperNumber: "3.4",
    paperLocation: "§2, pp. 3–4",
    formalStatus: "related-different-statement",
  },
  uses: ["def:monomial-basis", "def:leading-term-data"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), Definition 3.4, on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "**Formal status: the linked Lean is a related statement, not this definition.** `UGB.GrobnerShirshov.AdmissibleOrder` is a well-founded order on the words of a free monoid that is compatible with multiplication on the left and on the right. The paper's conditions (1) and (2) are about products in $A$ of elements of a basis $\\mathcal{B}$ that need not be closed under multiplication; they are not modelled.",
    },
  ],
});
