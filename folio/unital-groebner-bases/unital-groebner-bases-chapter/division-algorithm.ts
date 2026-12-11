import { definition } from "../../schema/builders";

export default definition({
  label: "def:division-algorithm",
  title: "Division algorithm",
  lean: {
    ref: "ugb:UGB.GrobnerShirshov.reduce",
    validation: "not_checked",
  },
  tags: ["groebner-basis", "division", "algorithm"],
  meta: {
    paperLocation: "§2, pp. 4–5",
    formalStatus: "related-different-statement",
  },
  uses: ["def:admissible-system", "def:remainder-module", "def:divisibility"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), the unnumbered division algorithm, on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "**Formal status: the linked Lean is a related statement, not this definition.** `UGB.GrobnerShirshov.reduce` is reduction by a rewriting system over a free algebra. The paper's algorithm divides by an arbitrary subset $I \\subseteq A$ of an algebra with an admissible system, and leaves the choice of $h_i$, $u_i$, $v_i$ open.",
    },
  ],
});
