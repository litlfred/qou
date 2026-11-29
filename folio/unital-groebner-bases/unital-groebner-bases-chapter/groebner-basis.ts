import { definition } from "../../schema/builders";

export default definition({
  label: "def:groebner-basis",
  title: "Definition 5.1 (Gröbner basis)",
  lean: {
    ref: "ugb:UGB.GrobnerShirshov.IsGrobnerShirshovBasis",
    validation: "not_checked",
  },
  tags: ["groebner-basis"],
  meta: {
    paperNumber: "5.1",
    paperLocation: "§2, p. 5",
    formalStatus: "related-different-statement",
  },
  uses: ["def:admissible-system", "def:leading-term-data"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), Definition 5.1, on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "**Formal status: the linked Lean is a related statement, not this definition.** `UGB.GrobnerShirshov.IsGrobnerShirshovBasis` says that every overlap and inclusion composition of a rewriting system reduces to zero. That is the composition (Shirshov–Bokut) criterion, which is the condition of Theorem 8, not Definition 5.1's bounded representation of every $h \\in I$.",
    },
  ],
});
