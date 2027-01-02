import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:enstrophy-band-and-tail",
  title: "The enstrophy of a finite mode system: a fixed band and a tail",
  lean: { ref: "qou:QOU.FluidDynamics.LowModeUniformity.enstrophy_band_and_tail" },
  proofs: ["prf:enstrophy-band-and-tail"],
  uses: ["conj:regularity-breakdown"],
  tags: ["enstrophy", "energy-inequality", "spectral-tail"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.FluidDynamics.LowModeUniformity.enstrophy_band_and_tail. Axioms propext, Classical.choice, Quot.sound at most. Issue #21145." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `low_mode_block_global` (`energy_le_initial`, `block_global_enstrophy_bound`, `cumulative_enstrophy_bound`), `low_mode_block_uniformity` (`enstrophy_split`, `banded_enstrophy_le`, `uniformity_reduction`, `tail_le_total`, `leray_bound_scaling`)." },
  ],
});
