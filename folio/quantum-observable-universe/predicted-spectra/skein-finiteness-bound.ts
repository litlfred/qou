import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:skein-finiteness-bound",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration skein_finiteness_bound proves that P = ∏_i V̂_i, that positivity of every V̂_i gives P > 0, and that the configurations with A ≤ A_max form a finite set; that stability of N(p, n) requires P > 0 is not formalised." },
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
  lean: { ref: "qou:QOU.Archimedean.q_factorial_exceeds_iff",
    validation: "not_checked",
  },
  uses: ["prop:shell-closure-normal-form"],
});
