import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-logarithm-unique",
  renamedFrom: ["conj:q-logarithm-unique"],
  title: "Uniqueness of the $q$-logarithm primitive",
  lean: { ref: "qou:QOU.QLogarithm.GradedCompletion.eq_of_series_eq",
    validation: "not_checked",
  },
  uses: ["def:q-logarithm", "def:q-exponential", "prop:q-logarithm-exists"],
  proofs: ["prf:q-logarithm-unique"],
  tags: ["uniqueness", "q-logarithm", "primitive", "hopf-algebra"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Proved in ring-first Lean and restored to a proposition (owner card 2026-12-15, option A \"Prove all four, restore propositions\"; issue #14544; bean qou-y3q5). The Lean models the completion as GradedCompletion A (degree projections that determine an element, with the Cauchy product rule; no commutativity) and proves eq_of_series_eq: for coefficients c with c_1 = 1, two elements without degree-0 part with equal series are equal. powerSeriesGradedCompletion shows the structure is inhabited. Primitivity is not needed beyond the vanishing degree-0 part, which is why the earlier search for a Milnor-Moore rigidity hypothesis was unnecessary. The library theorem QLogarithm.unique_of_prim_rigid and its counterexample file are unchanged. The conjecture form, its notes and the former Lean are in the Recycle Bin at fsh-guts/retired-blocks/quantum-observable-universes/2026-12-15-qlog-qheat-conjecture-form/." },
  ],
});
