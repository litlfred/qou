import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gm-formal-group-law",
  title: "The multiplicative formal group law and its points",
  lean: { ref: "qou:FormalGroups.gm_formal_group_law",
    validation: "not_checked",
  },
  uses: ["prop:aether-parameter-formal-group"],
  proofs: ["prf:gm-formal-group-law"],
  tags: ["formal-group", "multiplicative-group", "power-series"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-swcp: lean.ref is now `gm_formal_group_law` (`lean/QOU/LiftingDescent/FormalGroupPoints.lean`), which states every item of the page; before, it named the theorem for one item." },
    { kind: "status", date: "2026-12-25", body: "New block for the Lean modules QOU/LiftingDescent/MultiplicativeFormalGroup.lean (multiplicative, multiplicative_isComm, one_add_mul_one_add) and FormalGroupPoints.lean (Pt, Pt.mul_comm, multiplicativePtEquiv) (bean qou-658f; owner tapped \"Style is good, do the rest\" on 2026-12-25). No sorry, no axiom." },
  ],
});
