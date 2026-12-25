import { remark } from "../../schema/builders";

export default remark({
  label: "rem:frobenius-pairing-exact-pairing",
  title: "A non-degenerate Frobenius pairing is an exact pairing",
  lean: { ref: "qou:QOU.FrobeniusHopfData.exactPairing_of_nondegenerate",
    validation: "not_checked",
  },
  uses: ["def:frobenius-pairing", "def:snake-identity", "def:rigid-monoidal-category"],
  tags: ["frobenius-pairing", "rigid-monoidal", "duality"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "New block for a TwistedFrobeniusHopf Lean module with no block (bean qou-j1fx, epic qou-qm2d; owner card 2026-12-25 18:04Z \"Write all 21, plus fix the 2 copies\"), in the style of the U_q(sl2) sample (PR 19426). The module has no sorry and no axiom. Module: lean/TwistedFrobeniusHopf/FrobeniusPairingCategorical.lean." },
  ],
});
