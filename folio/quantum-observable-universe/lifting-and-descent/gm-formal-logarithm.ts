import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gm-formal-logarithm",
  title: "The formal logarithm is a homomorphism from the multiplicative to the additive formal group law",
  lean: { ref: "qou:FormalGroups.logOnePlus_subst_mulLaw",
    validation: "not_checked",
  },
  uses: ["prop:gm-formal-group-law", "prop:distribution-algebra"],
  proofs: ["prf:gm-formal-logarithm"],
  tags: ["formal-group", "logarithm", "multiplicative-group", "power-series"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "New block for the Lean modules QOU/LiftingDescent/GmFormalLog.lean (integ, formalLog, formalLog_mul, coeff_formalLog_one_add_X), GmLogMorphism.lean (the same on points, via the one-variable chain rule) and GmLogUniversal.lean (logOnePlus_subst_mulLaw, via Dist) (bean qou-658f; owner tapped \"Style is good, do the rest\" on 2026-12-25). No sorry, no axiom." },
  ],
});
