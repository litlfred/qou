import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gm-formal-exponential",
  title: "The formal exponential of the multiplicative formal group",
  lean: { ref: "qou:FormalGroups.GmLog.gmExp_formalLog",
    validation: "not_checked",
  },
  uses: ["prop:gm-formal-logarithm"],
  proofs: ["prf:gm-formal-exponential"],
  tags: ["formal-group", "exponential", "divided-powers", "multiplicative-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "New block for the Lean module QOU/LiftingDescent/GmFormalExp.lean (bean qou-a2ea): gmExpDP, gmExpDP_add, derivative_gmExpDP, gmExp, formalLog_gmExp, gmExp_formalLog, formalLog_injective, gmExp_C_mul_X_eq_dpow_exp (bean qou-658f; owner tapped \"Style is good, do the rest\" on 2026-12-25). No sorry, no axiom." },
  ],
});
