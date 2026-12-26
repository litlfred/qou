import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:mirror-frobenius-from-antipode",
  title: "The two one-sided forms of the Frobenius relation, exchanged by an involution",
  lean: { ref: "qou:QOU.MassTheory.MirrorFrobeniusFromAntipode.mirror_of_antipode",
    validation: "not_checked",
  },
  uses: ["prop:frobenius-relation"],
  proofs: ["prf:mirror-frobenius-from-antipode"],
  tags: ["frobenius-relation", "antipode", "involution"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "New block for a TwistedFrobeniusHopf Lean module with no block (bean qou-j1fx, epic qou-qm2d; owner card 2026-12-25 18:04Z \"Write all 21, plus fix the 2 copies\"), in the style of the U_q(sl2) sample (PR 19426). The module has no sorry and no axiom. Module: lean/TwistedFrobeniusHopf/MirrorFrobeniusFromAntipode.lean." },
  ],
});
