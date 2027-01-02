import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:matrix-block-higman-norm",
  title: "The Higman norm on a matrix block is the trace times the identity",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.matrix_block_higman_norm",
    validation: "not_checked",
  },
  proofs: ["prf:matrix-block-higman-norm"],
  uses: ["lem:higman-norm-map"],
  cites: ["higman1955", "geckpfeiffer2000"],
  tags: ["higman-norm", "matrix-units", "trace", "schur-element"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.AlgebraicSubstrate.matrix_block_higman_norm. Axioms propext, Classical.choice, Quot.sound at most. Issue #21145." },
    { kind: "status", date: "2026-12-25", body: "New block for a TwistedFrobeniusHopf Lean module with no block (bean qou-j1fx, epic qou-qm2d; owner card 2026-12-25 18:04Z \"Write all 21, plus fix the 2 copies\"), in the style of the U_q(sl2) sample (PR 19426). The module has no sorry and no axiom. Module: lean/TwistedFrobeniusHopf/FrobeniusSchurExpectationCancellation.lean." },
    { kind: "status", date: "2026-12-25", body: "Parts 1 and 2 are higman_matrix_sandwich_eq_trace_smul_one, scaledMatrixTrace_mul_comm, scaledMatrix_dual_left and scaledMatrix_dual_right; the cases of part 3 are schurWeightedNorm_one_eq_schur_mul_dim, schurWeightedNorm_zero_left and schurWeightedNorm_one_eq_zero_of_card_eq_zero, all in the same module; lean.ref named part 3's formula until 2026-12-28." },
  ],
});
