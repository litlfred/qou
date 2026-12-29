import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:enstrophy-step-bounds",
  title: "Growth bounds for the enstrophy in discrete time",
  lean: { ref: "qou:QOU.FluidDynamics.LowModeBlock.enstrophy_step_bounds" },
  proofs: ["prf:enstrophy-step-bounds"],
  uses: ["prop:enstrophy-band-and-tail"],
  tags: ["enstrophy", "gronwall", "riccati", "threshold"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.FluidDynamics.LowModeBlock.enstrophy_step_bounds. Axioms propext, Classical.choice, Quot.sound at most. Issue #21145." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `surreal_enstrophy_finite_modes` (`discrete_gronwall`, `gronwall_finite_horizon`, `local_bootstrap`, `local_persistence`, `global_persistence_subthreshold`, `global_finiteness_subthreshold`, `riccati_lower_growth`, `split_gronwall`, `split_persistence`, `damping_threshold`)." },
  ],
});
