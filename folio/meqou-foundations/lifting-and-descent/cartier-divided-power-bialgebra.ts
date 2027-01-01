import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cartier-divided-power-bialgebra",
  title: "Cartier duality: a bialgebra with a divided-power basis is the distribution algebra of a formal group law",
  lean: { ref: "qou:FormalGroups.cartier",
    validation: "not_checked",
  },
  uses: ["prop:distribution-algebra", "prop:gm-formal-group-law"],
  proofs: ["prf:cartier-divided-power-bialgebra"],
  tags: ["formal-group", "cartier-duality", "distributions", "divided-powers", "bialgebra"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "New block for the Lean module QOU/LiftingDescent/Cartier.lean (leitner2005 Prop. 4.2.7): FormalGroupLaw.ofConv (separation), cartierP_add, cartierF, repr_mul, cartier (bean qou-658f; owner tapped \"Style is good, do the rest\" on 2026-12-25). No sorry, no axiom." },
  ],
});
