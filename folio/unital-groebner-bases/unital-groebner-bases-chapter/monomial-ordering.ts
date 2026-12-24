import { definition } from "../../schema/builders";

export default definition({
  label: "def:monomial-ordering",
  title: "Definition 3.4 (monomial ordering)",
  lean: { ref: "ugb:UGB.UnitalGroebner.Defs.IsMonomialOrdering", validation: "leanok" },
  tags: ["groebner-basis", "monomial-ordering"],
  meta: {
    paperNumber: "3.4",
    paperLocation: "§2, pp. 3–4",
    formalStatus: "states-definition",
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
      body: "*Superseded 2026-12-04 by the next note; kept as the record of the 2026-11-28 state.* **Formal status: the linked Lean is a related statement, not this definition.** `UGB.GrobnerShirshov.AdmissibleOrder` is a well-founded order on the words of a free monoid that is compatible with multiplication on the left and on the right. The paper's conditions (1) and (2) are about products in $A$ of elements of a basis $\\mathcal{B}$ that need not be closed under multiplication; they are not modelled.",
    },
    {
      kind: "caveat",
      date: "2026-12-04",
      body: "**Formal status: the definition is stated in Lean, compiled sorry-free.** `UGB.UnitalGroebner.Defs.IsMonomialOrdering` states Definition 3.4 for an ordering of the monomial basis. Condition 1 is read as a comparison of leading monomials, $\\LM(r b s) < \\LM(r b' s)$ when both products are nonzero, since the printed $r \\cdot b \\cdot s < r \\cdot b' \\cdot s$ compares elements of $A$; this reading is a Reading, not settled by the author.",
    },
  ],
});
