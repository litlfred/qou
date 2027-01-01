import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:high-energy-impact-folding-rebound",
  lean: { ref: "qou:QOU.QuantumNetworks.high_energy_impact_folding_rebound" },
  title: "Network-pleating stiffening and two-stage fold-then-rebound",
  uses: [
    "meqou-foundations:def:electrical-network",
    "prop:qtetrahedron-hinge-fold-stokes",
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
    { kind: "note", date: "2026-12-29", body: "Split under the owner card of 2026-12-29 (\"All 8, one PR, record reviews\"; RT-3 rank 3, bean qou-da6d). This label keeps the pleating stiffening and the fold-then-rebound items (old items 3 and 4); old items 1, 2 and 5 are `prop:qtetrahedron-hinge-fold-stokes`, `prop:kron-apex-fold-stokes` and `prop:bipyramid-pachner-stiffening`; the lids are `prop:facet-lid-cone-conductance`; the Bring paragraph is `ex:bring-pentagonal-facet-lids`; the dynamic reading is `rem:high-energy-impact-folding-rebound-dynamic-reading`. The Hecke over-compression bullet ($T^2 = (q - q^{-1})T + 1$) was dropped from the statement; it stays as a conjunct of the Lean bundle `high_energy_impact_folding_rebound`. `lean.ref` names the bundle; conjuncts 2, 4, 6 and 15-21 carry these two items. A separate projection theorem was not added: restating these conjuncts would repeat `Matrix` in a new signature, which the matrix-use strangler forbids." },
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Lean, sorry-free over `[Group G]`, `[Ring A] [StarRing A]`, `[CommRing R]`, and `[Field K] [LinearOrder K] [IsStrictOrderedRing K]` in `MathlibExt/Electrical/TopologicalFoldingRebound.lean` and `QOU/Core/ElectricalFoldingRebound.lean`: `qTetrahedron_hinge_yekutieli_stokes`, `qTetrahedron_hinge_fold_cost`, `unitK4_hinge_pleat_conductance_jump`, `unitK4_hinge_anisotropy_tensor`, `chiral_qTetrahedron_stiffening_closed_forms`, `qTetrahedron_hinge_frob_stokes_bound`, `cayley_qTetrahedron_hinge_energy_closed_form`, `tetrahedron_yekutieli_kite_prod`, `yekutieli_kite_ring_telescoping`, `kron_yekutieli_tetrahedron_fold_cost`, `kron_apex_frob_stokes_bound`, `RNetwork.pleat_dirichlet_pullback_eq`, `Network.pleating_increases_effective_conductance`, `peak_force_amplification_iff`, `hecke_double_crossing_fold_rebound`, `folding_threshold_dichotomy`, `fold_then_rebound_turnaround`, `hysteresis_work_eq_folding_energy`, `multifold_restitution_staircase`, `qTetrahedron_hinge_restitution_from_stokes`, `four_regime_collision_classification`, `huygens_contact_origin_zero_and_amphichiral_offset_zero`, `bipyramid_yekutieli_holonomy_split`, `bipyramid_equatorial_kcl_equipotential_zero_abelian_current`, `bipyramid_conductance_and_pachner23_stiffening`, `huygens_tail_pure_rebound_holonomy_one`, `yekutieli_kite_folding_cost_tail_invariant`, `two_colliding_kites_relative_tail_alignment`, and `kite_tail_series_resistance_cancels_in_stiffening_drop`. The lids over a polygonal facet are proved, sorry-free over `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`, in `MathlibExt/Electrical/FacetLidCone.lean`: `lidCone_effRes`, `lidCone_effCond`, `lidCone_facet_equipotential`, `lidCone_centred_polygon`, `lidCone_axis_agree_iff`, `lidCone_swap` and `capCup_path_resistance` (the last two over any field); they are not yet in the conjunction witness of this block. The Bring count `W = 144` is checked exactly in `computations/probes/facet_lid_bipyramid/probe.py`. Certified 80-dps witness: `computations/probes/high_energy_folding_rebound_probe.py` and `computations/probes/high-energy-folding-rebound.witness.json`.",
    },
  ],
});
