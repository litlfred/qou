import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:electrical-collision-rewrite-bridge",
  lean: { ref: "qou:QOU.QuantumNetworks.electrical_collision_rewrite_bridge" },
  title: "Elastic Kron invariance, Thomson bridge localization, and rebound forces from inward compliance saturation",
  uses: [
    "def:electrical-network",
    "prop:kron-reduction",
    "prop:kennelly-stellar-exact",
  ],
  cites: [
    "kennelly1899",
    "curtis-ingerman-morrow1998",
    "lam-pylyavskyy2015",
  ],
  proofs: ["prf:electrical-collision-rewrite-bridge"],
  tags: [
    "electrical-network",
    "kron-reduction",
    "kennelly",
    "thomson-principle",
    "collision",
    "rebound-force",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Lean, sorry-free over `[CommRing R]` and ordered fields `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`: `ToricConicOpt/ElectricalCollisionSaddle.lean` (`kennelly_star_triangle_r3_exact`, `kron_r3_star_to_triangle_exact`, `series_and_signed_parallel_r2_exact`, `conjugation_preserves_trace`, `writhe_invariant_r2_r3`, `thomson_edge_power_zero_iff_current_zero`, `dirichlet_rank_one_edge_perturbation`, `rebound_force_scalar_mode`, `rebound_force_from_cushion_saturation`, `restitution_regimes_from_unitarity`), together with `QOU/MassTheory/MTower/Cushion.lean` (`resolvent_convex`, `cushion_oneport_nogo`) and `QOU/MassTheory/MTower/CushionDrives.lean` (`sherman_morrison_R`). Certified numerical cross-check at 60 dps: `computations/probes/electrical_collision_network_probe.py` and `computations/probes/electrical-collision-network-probe.witness.json`.",
    },
  ],
});
