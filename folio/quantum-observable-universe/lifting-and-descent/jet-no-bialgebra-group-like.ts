import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jet-no-bialgebra-group-like",
  title: "Group-like and primitive elements obstruct a bialgebra on the jet object over any ring with 2 ≠ 0",
  lean: { ref: "qou:QOU.LiftingDescent.jet_laurent_no_bialgebra",
    validation: "not_checked",
  },
  uses: ["prop:jet-no-bialgebra-primitive", "lem:jet-prolongation-categorical-jet"],
  proofs: ["prf:jet-no-bialgebra-group-like"],
  tags: ["jet-bundle", "bialgebra", "group-like-element", "integral", "counterexample"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "New block for a TwistedFrobeniusHopf Lean module with no block (bean qou-j1fx, epic qou-qm2d; owner card 2026-12-25 18:04Z \"Write all 21, plus fix the 2 copies\"), in the style of the U_q(sl2) sample (PR 19426). The module has no sorry and no axiom. Module: lean/TwistedFrobeniusHopf/JetGroupLikeNoBialgebra.lean." },
  ],
});
