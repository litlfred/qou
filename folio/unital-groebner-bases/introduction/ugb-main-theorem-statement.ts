import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:ugb-main",
  title: "Theorem 2",
  tags: ["groebner-basis", "freeness", "main-result"],
  meta: {
    paperNumber: "2",
    paperLocation: "§1, p. 2",
    formalStatus: "none",
  },
  uses: ["def:admissible-system", "def:groebner-basis", "def:unital"],
  proofs: ["prf:ugb-main"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), Theorem 2, on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "**Formal status: no formal proof.** No Lean statement formalizes Theorem 2, so the block carries no `lean` link. The library declarations `UGB.Introduction.main_theorem_statement` (existence of a normal form, unique up to `CoeffEq`, over a free algebra) and `UGB.UnitalGroebner.unital_groebner_decomposition` (over a `Field`, existence only), removed on 2026-11-28 because no block linked them, stated different and weaker results: neither gives the $R$-module isomorphism of (1) or the direct sum of (2) over an arbitrary commutative ring.",
    },
  ],
});
