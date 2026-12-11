import { definition } from "../../schema/builders";

export default definition({
  label: "def:monomial",
  title: "Definition 3.1 (monomial)",
  lean: {
    ref: "ugb:UGB.GrobnerShirshov.Monomial",
    validation: "not_checked",
  },
  tags: ["groebner-basis", "monomial"],
  meta: {
    paperNumber: "3.1",
    paperLocation: "§2, p. 3",
    formalStatus: "related-different-statement",
  },
  uses: [],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), Definition 3.1, on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "**Formal status: the linked Lean is a related statement, not this definition.** `UGB.GrobnerShirshov.Monomial` is `List G`, a word over a generator type. It models the words $\\alpha$, not the ordered products $x^{\\alpha}$ in an $R$-algebra $A$ with chosen generators.",
    },
  ],
});
