import { proof } from "../../schema/builders";

export default proof({
  label: "prf:suq2-weitzenbock",
  of: "prop:suq2-weitzenbock",
  title: "Proof of the Weitzenböck identity on quantum $SU(2)$",
  uses: ["prop:suq2-weitzenbock", "prop:podles-spinor-curvature-trace"],
  cites: [],
  lean: { ref: "qou:QOU.QuantumGroup.SUq2Weitzenbock.casimir_lower" },
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "Lean: QOU/QuantumGroup/SUq2Weitzenbock.lean. Item 1 diracR_sq, counit_raise_beta, exists_counit_one, mixing_zero_iff, diagonal_iff; item 2 IsCasimirCoeff, casimir_raise, casimir_lower, exists_casimirCoeff; item 3 zpow_sector, weitzenbock. The commutation relation is PodlesFields.commutation. Ring-first, no division; axioms propext, Classical.choice, Quot.sound." },
  ],
});
