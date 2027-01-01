import { theorem } from "../../schema/builders";

export default theorem({
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Reworded to what the cited Lean proves, a count of words: the words are reduced, as in the definition of the two rules, and the coefficients moved below the theorem. The Lean is about lists of generator indices; it uses no real numbers, so the next note does not apply. Bean qou-5q6x.",
    },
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
    validation: "leanok",
  },
  uses: [
    "meqou-standard-model:def:gs-quotient-ideals-I8-I9",
    "meqou-standard-model:prop:shell-closure-normal-form",
  ],
});
