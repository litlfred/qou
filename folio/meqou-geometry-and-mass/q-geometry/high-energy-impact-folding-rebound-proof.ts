import { proof } from "../../schema/builders";

export default proof({
  label: "prf:high-energy-impact-folding-rebound",
  of: "prop:high-energy-impact-folding-rebound",
  title: "Proof of q-tetrahedron hinge Stokes cost, Rayleigh pleating stiffening, and two-stage fold-then-rebound",
  uses: [
    "prop:high-energy-impact-folding-rebound",
    "meqou-foundations:prop:kron-reduction",
    "meqou-foundations:prop:kennelly-stellar-exact",
    "meqou-foundations:prop:electrical-collision-rewrite-bridge",
  ],
  lean: { ref: "qou:QOU.QuantumNetworks.high_energy_impact_folding_rebound" },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Lean, sorry-free by item across `MathlibExt/Electrical/TopologicalFoldingRebound.lean` and `QOU/Core/ElectricalFoldingRebound.lean`: Item 1 (`qTetrahedron_hinge_yekutieli_stokes`, `qTetrahedron_hinge_fold_cost`, `unitK4_hinge_pleat_conductance_jump`, `qTetrahedron_hinge_frob_stokes_bound`, `cayley_qTetrahedron_hinge_energy_closed_form`); Item 2 (`tetrahedron_yekutieli_kite_prod`, `yekutieli_kite_ring_telescoping`, `kron_yekutieli_tetrahedron_fold_cost`, the unit-`K₄` star–mesh (`starMesh`) apex elimination proved in the sibling, `kron_apex_frob_stokes_bound`); Item 3 (`RNetwork.pleat_dirichlet_pullback_eq`, `Network.pleat_liouville`, `Network.pleat_effRes_le`, `Network.pleating_increases_effective_conductance`, `unitK4_hinge_anisotropy_tensor`, `chiral_qTetrahedron_stiffening_closed_forms`, `peak_force_amplification_iff`, `stiffened_rebound_force_and_penetration`); Item 4 (`hecke_double_crossing_fold_rebound`, `folding_threshold_dichotomy`, `folding_restitution_sq_dichotomy`, `fold_then_rebound_turnaround`, `hysteresis_work_eq_folding_energy`, `multifold_restitution_staircase`, `qTetrahedron_hinge_restitution_from_stokes`, `four_regime_collision_classification`); Item 5 (`huygens_contact_origin_zero_and_amphichiral_offset_zero`, `bipyramid_yekutieli_holonomy_split`, `bipyramid_equatorial_kcl_equipotential_zero_abelian_current`, `bipyramid_conductance_and_pachner23_stiffening`, `huygens_tail_pure_rebound_holonomy_one`, `yekutieli_kite_folding_cost_tail_invariant`, `two_colliding_kites_relative_tail_alignment`, `kite_tail_series_resistance_cancels_in_stiffening_drop`).",
    },
  ],
});
