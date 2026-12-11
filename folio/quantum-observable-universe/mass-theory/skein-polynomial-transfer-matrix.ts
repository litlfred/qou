import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:skein-polynomial-transfer-matrix",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration skein_polynomial_transfer_matrix returns the product form, a degree bound $(Z+N)^2 - 1$ and the count $\\binom{A}{2}$ as fields of the context class SkeinPolynomialTransferMatrixContext, so it assumes the conclusion; the denominator bound $(q^2+1)^{A-1}$ and the span bound $(A-1)(A+3)$ are not formalised." },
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
  lean: { ref: "qou:QOU.MassTheory.skein_polynomial_transfer_matrix",
    validation: "not_checked",
  },
  uses: ["thm:markov-trace-factorization"],
});
