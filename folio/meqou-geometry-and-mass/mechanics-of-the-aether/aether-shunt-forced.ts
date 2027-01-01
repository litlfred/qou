import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:aether-shunt-forced",
  lean: {
    ref: "qou:QOU.FluidDynamics.AetherFusionCited.aether_shunt_forced_every_item",
    validation: "not_checked",
  },
  title: "On a fusion graph the shunt to ground is forced: $m^2 = d_X - \\deg$",
  uses: [
    "prop:discrete-quantum-pressure",
    "meqou-foundations:prop:colour-ladder-massive-kenyon-chain",
  ],
  cites: ["lyons-peres2016", "kenyon2002", "jones1983", "goodman-delaharpe-jones1989"],
  tags: ["quantum-pressure", "fluid-dynamics", "electrical-network", "fusion-graph", "aether"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.FluidDynamics.AetherFusionCited.aether_shunt_forced_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21185." },
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Owner card 2026-12-07 18:48Z (\"Own PR, new block + Lean\"), issue #13070. Closes the " +
        "free shunt of the field-sum quantum pressure (PR #12980) on the fusion-graph network. " +
        "Lean, sorry-free, CommRing: `QOU/FluidDynamics/AetherNetworkShunt.lean` — " +
        "(a) `fieldSum_fusion_defect`; (b) `shunt_unique`, `shunt_not_uniform`; " +
        "(c) `sl2_shunt`, `sl2_halfLine_defect`, `sl2_shunt_unique`, `sl2_quantumDim_source`; " +
        "(d) `sl2_vacuum_green`, " +
        "`sl2_vacuum_green_step`; (e) `halfLine_green_identity`, `quantumDim_casoratian_step`, " +
        "`source_pairing_far_field` (owner card 2026-12-07 20:29Z, follow-up PR); " +
        "(f) `QOU.FluidDynamics.AetherFusionCited.qd_clebschGordan`, `vk_defect`, `vk_shunt_unique`, " +
        "`vk_wall_sources`, `vk_shunt_classical`; Jones at x = 1: `markov_paths`, `pairing_step`; " +
        "sl3 fundamental: `QOU.FluidDynamics.AetherFusionSl3.sl3_fund_fusion`, `sl3_fund_defect`, " +
        "`sl3_fund_wall_sources`; TL cell modules and branching (owner card 21:36Z): " +
        "`QOU.FluidDynamics.AetherTLCellTower.cellChar_incl`, `tlTower`, `tl_trace_incl`, " +
        "`tlTower_chi_one`; Markov property `AetherTLCellMarkov.tl_markov`; uniqueness " +
        "`AetherTLCellMarkovJW.tlTower_indicator`, `tl_weights_unique'` (owner 23:11Z); corpus MarkovTower: `AetherTLCellMarkovTower.aetherMarkovTower`, `tau_jw_two_routes`, `aether_nondegenerate` (owner 00:01Z) (owner 2026-12-07 20:30Z: all representations and their characters; " +
        "prove what is cited). Axioms: propext, Quot.sound (and Classical.choice for (c), (d)). " +
        "The sl3 wall sources of the closing paragraph are checked symbolically in " +
        "`computations/probes/aether_network_shunt/sl3_sources.py`, not in Lean. " +
        "Audit: `docs/audits/2026-12-07-aether-network-shunt.md`. Once #12980 merges, link " +
        "this block from prop:field-sum-quantum-pressure.",
    },
  ],
});
