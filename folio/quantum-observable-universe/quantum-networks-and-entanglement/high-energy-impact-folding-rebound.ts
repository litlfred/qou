import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:high-energy-impact-folding-rebound",
  lean: { ref: "qou:QOU.QuantumNetworks.high_energy_impact_folding_rebound" },
  title: "High-energy q-tetrahedron hinge folding, non-abelian Stokes folding cost, network-pleating stiffening, and two-stage rebound",
  uses: [
    "def:electrical-network",
    "prop:kron-reduction",
    "prop:kennelly-stellar-exact",
    "prop:electrical-collision-rewrite-bridge",
  ],
  cites: [
    "kennelly1899",
    "curtis-ingerman-morrow1998",
    "lam-pylyavskyy2015",
  ],
  proofs: ["prf:high-energy-impact-folding-rebound"],
  tags: [
    "electrical-network",
    "topological-folding",
    "non-abelian-stokes",
    "q-tetrahedron",
    "rebound-force",
    "restitution-staircase",
    "collision",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Lean, sorry-free over `[Group G]`, `[Ring A] [StarRing A]`, `[CommRing R]`, and `[Field K] [LinearOrder K] [IsStrictOrderedRing K]` in `MathlibExt/Electrical/TopologicalFoldingRebound.lean` and `QOU/Core/ElectricalFoldingRebound.lean`: `qTetrahedron_hinge_yekutieli_stokes`, `qTetrahedron_hinge_fold_cost`, `unitK4_hinge_pleat_conductance_jump`, `unitK4_hinge_anisotropy_tensor`, `chiral_qTetrahedron_stiffening_closed_forms`, `qTetrahedron_hinge_frob_stokes_bound`, `cayley_qTetrahedron_hinge_energy_closed_form`, `tetrahedron_yekutieli_kite_prod`, `yekutieli_kite_ring_telescoping`, `kron_yekutieli_tetrahedron_fold_cost`, `kron_apex_frob_stokes_bound`, `RNetwork.pleat_dirichlet_pullback_eq`, `Network.pleating_increases_effective_conductance`, `peak_force_amplification_iff`, `hecke_double_crossing_fold_rebound`, `folding_threshold_dichotomy`, `fold_then_rebound_turnaround`, `hysteresis_work_eq_folding_energy`, `multifold_restitution_staircase`, `qTetrahedron_hinge_restitution_from_stokes`, `four_regime_collision_classification`, `huygens_contact_origin_zero_and_amphichiral_offset_zero`, `bipyramid_yekutieli_holonomy_split`, `bipyramid_equatorial_kcl_equipotential_zero_abelian_current`, `bipyramid_conductance_and_pachner23_stiffening`, `huygens_equilateral_fig8_RL_bridge`, `huygens_tail_pure_rebound_holonomy_one`, `yekutieli_kite_folding_cost_tail_invariant`, `two_colliding_kites_relative_tail_alignment`, and `kite_tail_series_resistance_cancels_in_stiffening_drop`. Certified 80-dps witness: `computations/probes/high_energy_folding_rebound_probe.py` and `computations/probes/high-energy-folding-rebound.witness.json`.",
    },
  ],
});
