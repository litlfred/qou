import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gm-primitive-distribution",
  title: "The primitive distribution of the multiplicative formal group is dual to the logarithm",
  lean: { ref: "qou:FormalGroups.gm_primitive_distribution",
    validation: "not_checked",
  },
  uses: ["prop:distribution-algebra", "prop:gm-formal-logarithm"],
  proofs: ["prf:gm-primitive-distribution"],
  tags: ["formal-group", "distributions", "invariant-derivation", "logarithm"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-crqg. lean.ref now names one theorem that states every item, in lean/QOU/LiftingDescent/GmPrimitiveStatements.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-25", body: "New block for the Lean module QOU/LiftingDescent/GmDistPrimitive.lean: mulLaw_pow, coeff_subst_mulLaw, pair_conv_deltaOne, pair_conv_deltaOne_formalLog, pair_conv_deltaOne_log (bean qou-658f; owner tapped \"Style is good, do the rest\" on 2026-12-25). No sorry, no axiom." },
  ],
});
