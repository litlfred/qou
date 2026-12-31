import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:sm-completeness-from-generic-qou",
  title: "Standard Model completeness as a specialization of generic-QOU completeness",
  proofs: ["prf:sm-completeness-from-generic-qou"],
  lean: {
    ref: "qou:QOU.Foundations.GeneralTowerMasterSelectionFunnelAndNonSMUniverseAtlasBridge.general_tower_unique_sm_qou_slice",
    validation: "leanok",
  },
  uses: [
    "def:standard-model",
    "prop:sm-constituents-complete",
    "meqou-foundations:thm:generic-qou-completeness",
    "meqou-foundations:rem:generic-qou-unwanted-terms-ledger",
    "meqou-foundations:rem:generic-qou-completeness-reader-guide",
  ],
  tags: [
    "completeness",
    "standard-model",
    "specialization",
    "operator-exhaustion",
    "unwanted-terms",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Clean corollarial specialization of Foundations thm:generic-qou-completeness and rem:generic-qou-unwanted-terms-ledger to (D = 4, r_V = 3, r_W = 2, N_g = 3, N_H = 1), without duplicating the foundational proofs.",
    },
  ],
});
