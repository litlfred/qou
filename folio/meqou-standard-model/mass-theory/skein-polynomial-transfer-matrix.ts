import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:skein-polynomial-transfer-matrix",
  authorNotes: [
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
  uses: ["meqou-foundations:thm:markov-trace-generator-ordered-factorisation"],
});
