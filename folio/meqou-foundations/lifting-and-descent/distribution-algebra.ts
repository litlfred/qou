import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:distribution-algebra",
  title: "The distribution algebra of a formal group law",
  lean: { ref: "qou:FormalGroups.distribution_algebra_every_item",
    validation: "not_checked",
  },
  uses: ["prop:gm-formal-group-law", "prop:formal-group-law-comultiplication"],
  proofs: ["prf:distribution-algebra"],
  tags: ["formal-group", "distributions", "convolution", "cartier-duality"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: FormalGroups.distribution_algebra_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21223." },
    { kind: "status", date: "2026-12-25", body: "New block for the Lean module QOU/LiftingDescent/Distributions.lean: Dist, pair, tensor, conv, conv_assoc, one_conv, conv_one (bean qou-658f; owner tapped \"Style is good, do the rest\" on 2026-12-25). No sorry, no axiom." },
  ],
});
