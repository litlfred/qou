import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:electrical-network-constructive-strata",
  lean: { ref: "qou:QOU.QuantumNetworks.electrical_network_constructive_strata" },
  title: "Algebraic and constructive strata of discrete electrical networks",
  uses: [
    "meqou-foundations:def:electrical-network",
    "meqou-foundations:prop:kron-reduction",
    "meqou-foundations:prop:kennelly-stellar-exact",
    "meqou-foundations:prop:kron-tower-resistance",
    "meqou-foundations:prop:kenyon-angle-divided-powers",
    "meqou-foundations:prop:kron-groebner-elimination",
    "meqou-foundations:prop:electrical-collision-rewrite-bridge",
    "thm:reeb-hodge-continuum-maxwell-limit",
  ],
  cites: [
    "biggs1993",
    "doyle-snell1984",
    "weyl1923",
    "lyons-peres2016",
    "kennelly1899",
  ],
  proofs: ["prf:electrical-network-constructive-strata"],
  tags: [
    "electrical-network",
    "constructive-strata",
    "commutative-ring",
    "kirchhoff-tree-polynomial",
    "rayleigh-monotonicity",
    "effective-resistance",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from the block prose by the jargon/voice drain (2026-12-14): the module-by-stratum table in `MathlibExt.Electrical.ConstructiveStrataClassification` records it as bookkeeping." },
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Bean qou-6rl2 (milestone qou-ifwe). Lean, sorry-free, standard axioms (`0` `ℝ`/`ℂ` imports): `MathlibExt/Electrical/ConstructiveStrataClassification.lean` (`discrete_electrical_needs_zero_real_completion`, `kvl_closed_walk_ring`, `kcl_kvl_and_buchberger_kron_commRing`, `clearedStarMesh_lap`, `kennelly_units_commRing`, `ratio_step_units_commRing`, `kirchhoffTreePoly_K2`, `kirchhoffTreePoly_K3_eq_kennelly_sum`, `lap_clearedPot_eq_treePoly_unitSrc`, `effResUnit_spec`, `OrdRingNetwork.doubledEnergy_eq_sum_sq`, `OrdRingNetwork.energy_nonneg_ordRing`, `OrdRingNetwork.liouville_of_connected_ordRing`, `OrdRingNetwork.cauchy_schwarz_dirichlet_ordRing`, `OrdRingNetwork.rayleigh_cleared_ordRing`, `cleared_rebound_turnaround_and_hysteresis_ordRing`, `kirchhoffTreePoly_ne_zero_of_liouville`, `effResComp_eq_effRes`), `LadderContinuedFraction.unknot_series_nonneg` (tightened to strict ordered fields), and sibling `electrical-network-constructive-strata.lean` (`QOU.QuantumNetworks.electrical_network_constructive_strata`).",
    },
  ],
});
