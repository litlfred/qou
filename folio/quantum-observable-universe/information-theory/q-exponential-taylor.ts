import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-exponential-taylor",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration qExponentialTaylor proves that Σ x^n/[n]_q! is summable for real x and real q > 1; the identification of this series with the grouplike exp_q ∈ G(H_q) over a characteristic-zero ring R is not formalised." },
  ],
  title: "Taylor series of $\\exp_q$ (archimedean)",
  tags: ["q-exponential", "taylor-series", "archimedean"],
  lean: { ref: "qou:QOU.qExponentialTaylor",
    validation: "not_checked",
  },
  uses: [
    "def:q-exponential",
    "rem:archimedean-realisations",
  ],
});
