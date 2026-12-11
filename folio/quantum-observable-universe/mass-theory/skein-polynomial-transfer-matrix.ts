import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:skein-polynomial-transfer-matrix",
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Formalised on the genuine transfer matrices (owner ruling 2026-12-11, formalise now). The Lean sibling works in $R[q^{\\pm 1}]$ for any commutative ring $R$ containing $\\tfrac12$: it defines the crossing coefficients of the three pair types, the transfer matrices $T_j$, the products $M_i$ and the cleared factors $N_i = q^3 (M_i)_{11} + (q^2+1)(M_i)_{21}$, and `skein_polynomial_transfer_matrix_genuine` proves $(q^2+1)^{A-1} \\prod_i \\hat V_i = \\prod_i N_i$ in any ring where $q^2+1$ is invertible (so the denominator divides $(q^2+1)^{A-1}$), that every exponent of $\\prod_i N_i$ lies in an interval of length $(A-1)(A+3)$, and that $\\sum_i k_i = \\binom{A}{2}$. The identification of the product with the Markov trace of the nuclear braid is the cited factorization theorem. The context-class declaration `skein_polynomial_transfer_matrix` is kept." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration skein_polynomial_transfer_matrix returns the product form, a degree bound $(Z+N)^2 - 1$ and the count $\\binom{A}{2}$ as fields of the context class SkeinPolynomialTransferMatrixContext, so it assumes the conclusion; the denominator bound $(q^2+1)^{A-1}$ and the span bound $(A-1)(A+3)$ are not formalised. (Superseded 2026-12-11: see the note of that date.)" },
    { kind: "note", date: "2026-12-11", body: "Restated in the $z \\cdot a_i + b_i$ convention of thm:markov-trace-factorization (owner card, recommended option: restate to the Markov convention). The proof read $\\hat V_i = z (M_i)_{11} + (M_i)_{21}$, the first column, which is the chain $\\sigma_i X_i$ with one crossing too many (for one pp crossing it gave $zh + 1$ instead of $z$); the readout is the second row, $(a_i, b_i) = ((M_i)_{21}, (M_i)_{22})$. The grouping hypothesis of the factorization theorem is now stated. lean.ref moved from the context-class stub QOU.MassTheory.skein_polynomial_transfer_matrix (which assumed its conclusion) to the sibling SkeinTransfer.skein_transfer_matrix_product, ring-first; the readout is chain_readout. The span and denominator bounds and the count are proved there. Dependents checked: prop:skein-finiteness-bound carried the old readout and is restated to match." },
  ],
  title:
    "The nuclear Skein polynomial as a transfer matrix product in $q$",
  tags: [
    "skein-polynomial",
    "transfer-matrix",
    "polynomial",
    "jones-polynomial",
    "hecke-algebra",
    "nuclear",
    "q-variable",
    "factored-form",
  ],
  lean: { ref: "qou:QOU.Archimedean.SkeinTransfer.skein_transfer_matrix_product",
    validation: "not_checked",
  },
  uses: ["thm:markov-trace-factorization"],
});
