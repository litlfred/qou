import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:skein-polynomial-transfer-matrix",
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Formalised on the genuine transfer matrices (owner ruling 2026-12-11, formalise now). The Lean sibling works in $R[q^{\\pm 1}]$ for any commutative ring $R$ containing $\\tfrac12$: it defines the crossing coefficients of the three pair types, the transfer matrices $T_j$, the products $M_i$ and the cleared factors $N_i = q^3 (M_i)_{11} + (q^2+1)(M_i)_{21}$, and `skein_polynomial_transfer_matrix_genuine` proves $(q^2+1)^{A-1} \\prod_i \\hat V_i = \\prod_i N_i$ in any ring where $q^2+1$ is invertible (so the denominator divides $(q^2+1)^{A-1}$), that every exponent of $\\prod_i N_i$ lies in an interval of length $(A-1)(A+3)$, and that $\\sum_i k_i = \\binom{A}{2}$. The identification of the product with the Markov trace of the nuclear braid is the cited factorization theorem. The context-class declaration `skein_polynomial_transfer_matrix` is kept." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration skein_polynomial_transfer_matrix returns the product form, a degree bound $(Z+N)^2 - 1$ and the count $\\binom{A}{2}$ as fields of the context class SkeinPolynomialTransferMatrixContext, so it assumes the conclusion; the denominator bound $(q^2+1)^{A-1}$ and the span bound $(A-1)(A+3)$ are not formalised. (Superseded 2026-12-11: see the note of that date.)" },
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
  lean: { ref: "qou:QOU.MassTheory.SkeinTransfer.skein_polynomial_transfer_matrix_genuine",
    validation: "not_checked",
  },
  uses: ["thm:markov-trace-factorization"],
});
