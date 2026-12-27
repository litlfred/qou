import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weight-block-ladder-q-laplacian",
  title: "The fields X_± shift weight blocks, and the q-Laplacian is bidiagonal on each",
  lean: { ref: "qou:QOU.FluidDynamics.BlockLadder.lap_block" },
  proofs: ["prf:weight-block-ladder-q-laplacian"],
  uses: ["prop:oq-su2-haar-bi-invariance", "prop:haar-energy-budget-q-laplacian"],
  cites: ["woronowicz1987-twisted-su2"],
  tags: ["q-laplacian", "weight-block", "quantum-su2", "ladder-operator"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `q_ns_block_ladder` (`fieldPlus_alphaGamma_pow`, `fieldPlus_ladder`, `block_mul`), `q_ns_block_ladder_negative` (`fieldMinus_betaDelta_pow`, `fieldMinus_ladder`, `block_mul_neg`), `q_ns_block_weight_lap` (`lap_alphaGamma_pow`, `lap_block`, `blockDiag`, `blockDiag_strictMono`), `q_ns_block_self_adjoint.bdiag_mul_eq` (closed form), `q_ns_block_pair_cascade` (`pair_zetaB_pow`, `pair_coeff_ge`)." },
  ],
});
