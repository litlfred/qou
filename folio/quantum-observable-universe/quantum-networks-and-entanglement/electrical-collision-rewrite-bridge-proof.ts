import { proof } from "../../schema/builders";

export default proof({
  label: "prf:electrical-collision-rewrite-bridge",
  of: "prop:electrical-collision-rewrite-bridge",
  title: "Proof of elastic Kron invariance, Thomson bridge localization, and saturation rebound",
  uses: [
    "prop:electrical-collision-rewrite-bridge",
    "prop:kron-reduction",
    "prop:kennelly-stellar-exact",
  ],
  lean: { ref: "qou:QOU.QuantumNetworks.electrical_collision_rewrite_bridge" },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Lean, sorry-free by item in `ToricConicOpt/ElectricalCollisionSaddle.lean`: Item 1 (`kennelly_star_triangle_r3_exact`, `kron_r3_star_to_triangle_exact`, `series_and_signed_parallel_r2_exact`, `conjugation_preserves_trace`, `writhe_invariant_r2_r3`); Item 2 (`thomson_edge_power_zero_iff_current_zero`, `dirichlet_rank_one_edge_perturbation`); Item 3 (`rebound_force_scalar_mode`, `rebound_force_from_cushion_saturation`); Item 4 (`restitution_regimes_from_unitarity`).",
    },
  ],
});
