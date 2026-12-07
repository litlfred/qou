import { theorem } from "../../schema/builders";

export default theorem({
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Restricted to the support count (owner card 2026-12-07, 'Draft all fixes as PRs'). The old statement also claimed that the coefficients are c_i = V_i(q) (Markov-traced volumes) and that the GS normal form of every nucleus with N >= Z - 1 has a prefix-closed support containing every singleton; neither is proved, and the Lean carries the valley hypothesis without using it. Those claims moved to conj:optimal-normal-form-valley-coefficients. The theorem is now the combinatorial count that the Lean optimal_from_prefix_closed and standardBasis_not_absorbable establish." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "thm:optimal-normal-form-valley",
  title:
    "A prefix-closed normal-form support collapses to exactly $A$ terms under $I_8 + I_9$",
  tags: [
    "groebner-basis",
    "normal-form",
    "optimal-basis",
    "valley-of-stability",
    "transfer-matrix",
    "markov-trace",
    "nuclear-structure",
  ],
  lean: {
    ref: "qou:QOU.OptimalNF.optimal_nf_prefix_closed_count",
    validation: "stub",
  },
  uses: [
    "def:gs-quotient-ideals-I8-I9",
    "prop:shell-closure-normal-form",
  ],
});
