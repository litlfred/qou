import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jet-no-bialgebra-primitive",
  title: "A primitive element obstructs a bialgebra structure on the jet object",
  lean: { ref: "qou:QOU.LiftingDescent.jet_polynomial_no_bialgebra_ring",
    validation: "not_checked",
  },
  uses: ["lem:jet-prolongation-categorical-jet", "def:categorical-jet", "prop:jet-prolongation"],
  proofs: ["prf:jet-no-bialgebra-primitive"],
  tags: ["jet-bundle", "bialgebra", "primitive-element", "counterexample"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "New block for a TwistedFrobeniusHopf Lean module with no block (bean qou-j1fx, epic qou-qm2d; owner card 2026-12-25 18:04Z \"Write all 21, plus fix the 2 copies\"), in the style of the U_q(sl2) sample (PR 19426). The module has no sorry and no axiom. Module: lean/TwistedFrobeniusHopf/JetNoBialgebra.lean; part 4, for every ring with 2 ≠ 0, is jet_polynomial_no_bialgebra_ring in JetGroupLikeNoBialgebra.lean." },
  ],
});
