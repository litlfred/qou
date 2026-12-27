import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:cartan-criterion",
  title: "Cartan's criterion over a domain of characteristic zero",
  lean: { ref: "qou:LieAlgebra.CartanCriterion.isKilling_of_hasTrivialRadical_of_isDomain",
    validation: "not_checked",
  },
  cites: ["humphreys1972"],
  proofs: ["prf:cartan-criterion"],
  tags: ["cartan-criterion", "killing-form", "lie-algebra", "solvable", "semisimple"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "New block for a MathlibExt Lean module with no block (bean qou-9ckr, epic qou-qm2d). Module: lean/MathlibExt/CartanCriterionDomain.lean (with lean/MathlibExt/CartanCriterion.lean), no sorry and no axiom. Part 1 is isSolvable_of_traceForm_eq_zero (field case isSolvable_of_trace_eq_zero, key lemma isNilpotent_of_trace_eq_zero'); part 2 is isKilling_of_hasTrivialRadical_of_isDomain; the field corollary is isKilling_of_hasTrivialRadical and isKilling_of_isSemisimple. Mathlib proves only the converse (IsKilling implies semisimple); the module cites Mathlib issue #10068." },
  ],
});
