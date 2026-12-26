import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:formal-group-law-comultiplication",
  title: "The comultiplication of a formal group law",
  lean: { ref: "qou:FormalGroups.FormalGroupLaw.comul_coassoc",
    validation: "not_checked",
  },
  uses: ["prop:gm-formal-group-law", "prop:matrix-coefficient-coproducts"],
  proofs: ["prf:formal-group-law-comultiplication"],
  tags: ["formal-group", "coproduct", "hopf-algebra", "matrix-coefficients"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "New block for the Lean module QOU/LiftingDescent/FormalGroupLawComul.lean: comul, comul_X, comul_coassoc, comul_counit_left/right, affinePolyComul_unique (bean qou-658f; owner tapped \"Style is good, do the rest\" on 2026-12-25). No sorry, no axiom." },
  ],
});
