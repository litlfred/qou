import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gm-primitive-distribution",
  title: "The primitive distribution of the multiplicative formal group is dual to the logarithm",
  lean: { ref: "qou:FormalGroups.pair_conv_deltaOne",
    validation: "not_checked",
  },
  uses: ["prop:distribution-algebra", "prop:gm-formal-logarithm"],
  proofs: ["prf:gm-primitive-distribution"],
  tags: ["formal-group", "distributions", "invariant-derivation", "logarithm"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "New block for the Lean module QOU/LiftingDescent/GmDistPrimitive.lean: mulLaw_pow, coeff_subst_mulLaw, pair_conv_deltaOne, pair_conv_deltaOne_formalLog, pair_conv_deltaOne_log (bean qou-658f; owner tapped \"Style is good, do the rest\" on 2026-12-25). No sorry, no axiom." },
  ],
});
