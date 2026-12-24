import { definition } from "../../schema/builders";

export default definition({
  label: "def:divisibility",
  title: "Definition 3.6 (divisibility)",
  lean: { ref: "ugb:UGB.UnitalGroebner.Defs.Divides", validation: "leanok" },
  tags: ["groebner-basis", "divisibility"],
  meta: {
    paperNumber: "3.6",
    paperLocation: "§2, p. 4",
    formalStatus: "states-definition",
  },
  uses: ["def:admissible-system", "def:leading-term-data"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), Definition 3.6, on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "*Superseded 2026-12-04 by the next note; kept as the record of the 2026-11-28 state.* **Formal status: the linked Lean is a placeholder record, not this definition.** `QOU.UnitalGroebner.Divides` records $u$, $v$ and a nonzero scalar but not the equation $\\lambda\\,\\mathbf{LT}(u\\cdot\\beta\\cdot v) = \\mathbf{LT}(f)$, so it does not define divisibility.",
    },
    {
      kind: "caveat",
      date: "2026-12-04",
      body: "**Formal status: the definition is stated in Lean, compiled sorry-free.** `UGB.UnitalGroebner.Defs.Divides` states Definition 3.6: $f \\ne 0$ and $\\lambda \\LT(u \\cdot \\beta \\cdot v) = \\LT(f)$ for some $u, v \\in \\mathcal{B}$, $\\lambda \\in R^{\\ast}$.",
    },
  ],
});
