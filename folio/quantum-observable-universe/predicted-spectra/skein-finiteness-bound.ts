import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:skein-finiteness-bound",
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Readout aligned with prop:skein-polynomial-transfer-matrix (owner card 2026-12-11): $\\hat V_i = z M_{21}^{(i)} + M_{22}^{(i)}$, the second row of the transfer-matrix product, as in thm:markov-trace-factorization. The old $z M_{11}^{(i)} + M_{21}^{(i)}$ read the first column, the chain with one extra crossing." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration skein_finiteness_bound proves that P = ∏_i V̂_i, that positivity of every V̂_i gives P > 0, and that the configurations with A ≤ A_max form a finite set." },
  ],
  title:
    "Finiteness of the nuclear chart: the Skein polynomial zero as stability boundary",
  tags: [
    "finiteness",
    "stability",
    "skein-polynomial",
    "transfer-matrix",
    "eigenvalue",
    "drip-line",
    "nuclear-chart",
  ],
  lean: { ref: "qou:QOU.Archimedean.skein_finiteness_bound_statement",
    validation: "not_checked",
  },
  uses: ["prop:shell-closure-normal-form"],
});
