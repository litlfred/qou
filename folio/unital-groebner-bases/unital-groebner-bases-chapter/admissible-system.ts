import { definition } from "../../schema/builders";

export default definition({
  label: "def:admissible-system",
  title: "Definition 3.5 (admissible system)",
  lean: {
    ref: "ugb:UGB.GrobnerShirshov.AdmissibleOrder",
    validation: "not_checked",
  },
  tags: ["groebner-basis", "admissible-system"],
  meta: {
    paperNumber: "3.5",
    paperLocation: "§2, p. 4",
    formalStatus: "related-different-statement",
  },
  uses: ["def:monomial-ordering"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), Definition 3.5, on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "**Formal status: the linked Lean is a related statement, not this definition.** As for Definition 3.4: `AdmissibleOrder` is a multiplicative well-order on a free monoid, not a monomial ordering on a basis $\\mathcal{B}$ of $A$ in the paper's sense.",
    },
  ],
});
