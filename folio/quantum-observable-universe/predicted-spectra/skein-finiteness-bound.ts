import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:skein-finiteness-bound",
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Wording fixed (owner card 2026-12-07, 'Draft all fixes as PRs'): 'P > 0, equivalently each V_i > 0' is false in one direction and is now 'in particular when'; the unproved 'each V_i > 0 for q > 1' is dropped; the A = 6 sign flip is attributed to the trace of the full normal form, not to P; the empirical 'nuclear chart to A ~ 300' sentence is removed. Lean follow-up: the axioms q_factorial_exceeds_at_5 / q_factorial_bounded_below_5 (stated for 1 < q < 2) can become theorems for all q > 1 by the argument in the proof." },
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
  lean: { ref: "qou:QOU.MassTheory.skein_finiteness_bound",
    validation: "not_checked",
  },
  uses: ["prop:shell-closure-normal-form"],
});
