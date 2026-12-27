import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gm-formal-exponential",
  title: "The formal exponential of the multiplicative formal group",
  lean: { ref: "qou:FormalGroups.GmLog.gm_formal_exponential",
    validation: "not_checked",
  },
  uses: ["prop:gm-formal-logarithm"],
  proofs: ["prf:gm-formal-exponential"],
  tags: ["formal-group", "exponential", "divided-powers", "multiplicative-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "New block for the Lean module QOU/LiftingDescent/GmFormalExp.lean (bean qou-a2ea): gmExpDP, gmExpDP_add, derivative_gmExpDP, gmExp, formalLog_gmExp, gmExp_formalLog, formalLog_injective, gmExp_C_mul_X_eq_dpow_exp (bean qou-658f; owner tapped \"Style is good, do the rest\" on 2026-12-25). No sorry, no axiom." },
    { kind: "status", date: "2026-12-26", body: "Re-review fix 2026-12-26 (agreement fail: 'unique' in part 2 had no Lean): new eq_gmExp_of_derivative (E(0) = 1 and E' = h'E give E = gmExp h) and the bundle gm_formal_exponential (parts 1-3), whose part 3 goes through the uniqueness, as the narrative proof does." },
  ],
});
