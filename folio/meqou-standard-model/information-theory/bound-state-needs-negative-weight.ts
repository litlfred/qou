import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bound-state-needs-negative-weight",
  title: "Necessary conditions for a knot gas to bind at zero pressure",
  lean: { ref: "qou:QOU.FluidDynamics.BoundKnotWeightLinear.bound_state_needs_negative_weight" },
  proofs: ["prf:bound-state-needs-negative-weight"],
  uses: ["rem:bound-knot-gas-law-stiffness"],
  tags: ["equation-of-state", "bound-state", "hecke-algebra", "lattice-gas"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.FluidDynamics.BoundKnotWeightLinear.bound_state_needs_negative_weight. Axioms propext, Classical.choice, Quot.sound at most. Issue #21147." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `LatticeBondNoGo` (`bound_condition_iff`, `no_bound_state_of_nonneg`, `bound_weight_negative`), `HeckeGibbsVolumeFactor` (`bound_condition_channels`, `single_channel_no_bound_state`, `second_channel_needed`), `BoundKnotWeightLinear` (`B_linear`, `equilibrium_linear`). The classes `TwoChannelGibbsFactor` and `DiatomicWeightIsChannelSum` have no instance: that a physical bond has one of these weights is open." },
  ],
});
