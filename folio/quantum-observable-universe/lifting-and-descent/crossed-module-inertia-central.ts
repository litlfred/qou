import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:crossed-module-inertia-central",
  title: "In a crossed module the kernel of the feedback is central",
  lean: { ref: "qou:QOU.LiftingDescent.CrossedModuleSurfaceHolonomy.eq_mul_center_of_feedback_eq",
    validation: "not_checked",
  },
  uses: ["lem:ccg-crossed-module-structure"],
  cites: ["yekutieli2015"],
  proofs: ["prf:crossed-module-inertia-central"],
  tags: ["crossed-module", "yekutieli", "surface-holonomy", "group-theory"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "New block for the Lean module QOU/LiftingDescent/CrossedModuleSurfaceHolonomy.lean (bean qou-20bk): ker_le_center, eq_mul_center_of_feedback_eq, exists_center_mul_of_feedback_eq, twist_boundary_eq_conj, classFn_factors_through_feedback. Pure group theory; the two-dimensional Stokes theorem is cited, not formalised (bean qou-658f; owner tapped \"Style is good, do the rest\" on 2026-12-25). No sorry, no axiom." },
  ],
});
