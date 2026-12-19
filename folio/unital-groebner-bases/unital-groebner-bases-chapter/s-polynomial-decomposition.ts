import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:s-polynomial-decomposition",
  title: "Proposition 7",
  lean: { ref: "ugb:UGB.UnitalGroebner.Prop7.s_polynomial_decomposition", validation: "leanok" },
  tags: ["groebner-basis", "s-polynomial", "cancellation"],
  meta: {
    paperNumber: "7",
    paperLocation: "§2, p. 7",
    formalStatus: "proved",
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
      body: "*Superseded 2026-12-15 by the status note below; kept as the record of the 2026-11-28 state.* **Formal status: no formal proof.** No Lean statement formalizes Proposition 7, so the block carries no `lean` link. The related `UGB.UnitalGroebner.s_polynomial_decomposition` and the library declaration `UGB.BuchbergerPBW.s_poly_decomposition` (removed on 2026-11-28 because no block linked it) cover only $n = 2$, over a `Field`, with nonzero leading coefficients in place of units of $R$.",
    },
    {
      kind: "status",
      date: "2026-12-15",
      body: "**Formal status: proved.** Co-located `s-polynomial-decomposition.lean` (`UGB.UnitalGroebner.Prop7.s_polynomial_decomposition`, compiled with `lean -DautoImplicit=false`; 0 `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`) proves Proposition 7 over any commutative ring $R$ and $R$-algebra $A$ free on a monomial basis $b$ with admissible monomial ordering `IsMonomialOrdering b`: from $\\mathrm{LM}(f_i) = \\alpha$, $a_i = \\mathrm{LC}(f_i) \\in R^\\times$, and $\\mathrm{LM}(\\sum c_i f_i) < \\alpha$, `lead_coeff_sum_eq_zero` derives the leading-coefficient cancellation $\\sum c_i a_i = 0$ (settled editorial note (b) of `prf:s-polynomial-decomposition`), and `s_polynomial_abel_telescope` telescopes $\\sum c_i f_i$ into $\\sum_{k < n} (\\sum_{j \\le k} c_j a_j) S_{k, k+1}$.",
    },
  ],
});
