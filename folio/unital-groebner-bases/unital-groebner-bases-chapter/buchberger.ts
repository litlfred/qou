import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:buchberger",
  title: "Theorem 8 (Buchberger)",
  tags: ["groebner-basis", "buchberger", "s-polynomial"],
  meta: {
    paperNumber: "8",
    paperLocation: "§2, p. 8",
    formalStatus: "none",
  },
  uses: [
    "def:admissible-system",
    "def:unital",
    "def:groebner-basis",
    "def:s-polynomial",
    "def:division-algorithm",
  ],
  proofs: ["prf:buchberger"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), Theorem 8, on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "**Formal status: no formal proof.** No Lean statement formalizes Theorem 8, so the block carries no `lean` link. The library declarations `UGB.UnitalGroebner.buchberger` and `UGB.BuchbergerPBW.buchberger_theorem`, removed on 2026-11-28 because no block linked them, stated confluence of reduction for a system that already satisfies `IsGrobnerShirshovBasis` (the S-polynomial condition); neither direction of the paper's equivalence was stated.",
    },
  ],
});
