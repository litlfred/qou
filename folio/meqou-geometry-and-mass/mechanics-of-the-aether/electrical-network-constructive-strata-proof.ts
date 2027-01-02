import { proof } from "../../schema/builders";

export default proof({
  label: "prf:electrical-network-constructive-strata",
  of: "prop:electrical-network-constructive-strata",
  title: "Proof of the algebraic and constructive strata proposition for discrete electrical networks",
  uses: [
    "prop:electrical-network-constructive-strata",
    "meqou-foundations:def:electrical-network",
    "meqou-foundations:prop:kron-reduction",
  ],
  lean: {
    ref: "qou:MathlibExt.Electrical.ConstructiveStrata.effResComp_eq_effRes",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Lean, sorry-free by item in `MathlibExt/Electrical/ConstructiveStrataClassification.lean` and `electrical-network-constructive-strata.lean`: Item 1 (`kvl_closed_walk_ring`, `RingNet.sum_lap`, `clearedStarMesh_lap`, `kennelly_units_commRing`, `kirchhoffTreePoly_K2`, `kirchhoffTreePoly_K3_eq_kennelly_sum`, `lap_clearedPot_eq_treePoly_unitSrc`, `effResUnit_spec`), Item 2 (`OrdRingNetwork.doubledEnergy_eq_sum_sq`, `OrdRingNetwork.cauchy_schwarz_dirichlet_ordRing`, `OrdRingNetwork.rayleigh_cleared_ordRing`, `cleared_rebound_turnaround_and_hysteresis_ordRing`), Item 3 (`kirchhoffTreePoly_ne_zero_of_liouville`, `effResComp_eq_effRes`), Item 4 (`discrete_electrical_needs_zero_real_completion`).",
    },
  ],
});
