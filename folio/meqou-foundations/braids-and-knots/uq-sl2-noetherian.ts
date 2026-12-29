import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:uq-sl2-noetherian",
  title: "$\\mathcal{U}_q(\\mathfrak{su}(2))$ is Noetherian over a Noetherian ring",
  lean: { ref: "qou:QOU.UqSl2.isNoetherianRing",
    validation: "not_checked",
  },
  uses: ["prop:uq-sl2-normal-form"],
  proofs: ["prf:uq-sl2-noetherian"],
  tags: ["quantum-group", "noetherian", "g-algebra"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "New block for the Lean module QOU/LiftingDescent/UqSl2Noetherian.lean (bean qou-658f; owner tapped \"Style is good, do the rest\" on 2026-12-25). Left Noetherian is isNoetherianRing, right Noetherian is isNoetherianRing_op; the module has no sorry and no axiom." },
  ],
});
