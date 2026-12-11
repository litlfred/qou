import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:s-polynomial-decomposition",
  title: "Proposition 7",
  tags: ["groebner-basis", "s-polynomial", "cancellation"],
  meta: {
    paperNumber: "7",
    paperLocation: "§2, p. 7",
    formalStatus: "none",
  },
  uses: ["def:admissible-system", "def:leading-term-data", "def:s-polynomial"],
  proofs: ["prf:s-polynomial-decomposition"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), Proposition 7, on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "**Formal status: no formal proof.** No Lean statement formalizes Proposition 7, so the block carries no `lean` link. The related `UGB.UnitalGroebner.s_polynomial_decomposition` and the library declaration `UGB.BuchbergerPBW.s_poly_decomposition` (removed on 2026-11-28 because no block linked it) cover only $n = 2$, over a `Field`, with nonzero leading coefficients in place of units of $R$.",
    },
  ],
});
