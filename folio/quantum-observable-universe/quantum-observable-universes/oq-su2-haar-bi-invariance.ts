import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:oq-su2-haar-bi-invariance",
  title: "Invariance and uniqueness of the Haar functional of O_q(SU(2)), and its failure at roots of unity",
  lean: { ref: "qou:QOU.FluidDynamics.HaarCoproductInvariance.haar_bi_invariance" },
  proofs: ["prf:oq-su2-haar-bi-invariance"],
  uses: ["prop:oq-su2-haar-functional", "prop:oq-su2-pbw-basis"],
  cites: ["woronowicz1987-twisted-su2", "klimyk-schmudgen1997"],
  tags: ["quantum-su2", "haar-state", "left-invariant-field", "root-of-unity"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-frbn. lean.ref now names one theorem that states every item, in lean/CompactQuantumMetrics/HaarInvarianceStatement.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `q_ns_haar_field_invariance` (block cases), `q_ns_haar_field_invariance_full` (`haarState_fieldPlus_eq_zero`, `haarState_fieldMinus_eq_zero`, `haarState_fieldZero_eq_zero`), `q_ns_haar_coproduct_invariance` (`haarState_leftInvOp`, `haarState_leftConv`, `eq_smul_haarState`, `eq_smul_haarState_of_leftConv`, `qSqNum_ne_zero_of_fieldPlus`, `exists_fieldPlus_ne_zero_of_root`, `not_leftConv_invariant_of_root`)." },
  ],
});
