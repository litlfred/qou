import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gm-formal-group-law",
  title: "The multiplicative formal group law and its points",
  lean: { ref: "qou:FormalGroups.gm_formal_group_law",
    validation: "trivial",
  },
  uses: ["prop:aether-parameter-formal-group"],
  proofs: ["prf:gm-formal-group-law"],
  tags: ["formal-group", "multiplicative-group", "power-series"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "The Lean proof is `rfl`, `mul_assoc`, `one_mul`, `mul_one` and named lemmas from other declarations; it bundles them and adds nothing. Marked trivial after a hand check of the RT-3 blind-audit flag, under the owner ruling of 2026-12-22 and the owner card of 2026-12-29 17:39Z; bean qou-da6d." },
    { kind: "status", date: "2026-12-27", body: "Bean qou-swcp: lean.ref is now `gm_formal_group_law` (`lean/QOU/LiftingDescent/FormalGroupPoints.lean`), which states every item of the page; before, it named the theorem for one item." },
    { kind: "status", date: "2026-12-25", body: "New block for the Lean modules QOU/LiftingDescent/MultiplicativeFormalGroup.lean (multiplicative, multiplicative_isComm, one_add_mul_one_add) and FormalGroupPoints.lean (Pt, Pt.mul_comm, multiplicativePtEquiv) (bean qou-658f; owner tapped \"Style is good, do the rest\" on 2026-12-25). No sorry, no axiom." },
  ],
});
