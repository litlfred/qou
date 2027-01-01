import { theorem } from "../../schema/builders";

export default theorem({
  authorNotes: [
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
    "meqou-standard-model:def:gs-quotient-ideals-I8-I9",
    "meqou-standard-model:prop:shell-closure-normal-form",
  ],
});
