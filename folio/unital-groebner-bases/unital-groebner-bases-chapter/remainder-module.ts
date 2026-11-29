import { definition } from "../../schema/builders";

export default definition({
  label: "def:remainder-module",
  title: "Definition 4",
  lean: {
    ref: "ugb:UGB.GrobnerShirshov.isNormalForm",
    validation: "not_checked",
  },
  tags: ["groebner-basis", "remainder"],
  meta: {
    paperNumber: "4",
    paperLocation: "§2, p. 4",
    formalStatus: "related-different-statement",
  },
  uses: ["def:admissible-system", "def:leading-term-data"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), Definition 4, on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "**Formal status: the linked Lean is a related statement, not this definition.** `UGB.GrobnerShirshov.isNormalForm` says that no monomial of an element is reducible by a rewriting system. It is related to membership in $\\tilde{O}$, but it does not define the $R$-submodules $O(I)$ and $\\tilde{O}(I)$ of $A$ for an arbitrary subset $I$.",
    },
  ],
});
