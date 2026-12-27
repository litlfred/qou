import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:haar-energy-budget-q-laplacian",
  title: "The energy budget of the q-Laplacian on O_q(SU(2))",
  lean: { ref: "qou:QOU.FluidDynamics.HaarBudgetFull.haarState_budget_full" },
  proofs: ["prf:haar-energy-budget-q-laplacian"],
  uses: ["prop:oq-su2-haar-bi-invariance"],
  cites: ["woronowicz1987-twisted-su2"],
  tags: ["energy-budget", "q-laplacian", "quantum-su2", "dissipation"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `q_ns_haar_budget_full` (`haarState_ibp_plus`, `haarState_ibp_minus`, `haarState_ibp_zero`, `lap_torus`, `haarState_budget_full`, `haarState_lap_mul`, `energy_rate_full`, `energy_rate_full_of_fixed`, `energy_rate_full_dissipates`), `q_ns_block_viscous_dissipation` (`block_viscous_energy_rate`, `haarState_block_lap_nonneg`, `block_eigenmode_energy_rate`), `q_ns_block_haar_ibp` (`haarState_block_ibp`, the block form over weaker hypotheses). The commutator identity in the discussion is `q_ns_spin_chain.comm_rel`; the Lean theorem of (d) also assumes a square root of q^{-1}, which the proof in the text does not need; the comparison with the Casimir of prop:quantum-peter-weyl-casimir is computed in the text, not in Lean." },
  ],
});
