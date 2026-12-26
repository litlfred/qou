import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:viscous-core-overlap-before-collision",
  title: "Viscous growth alone makes the cores of a pair overlap before they collide",
  lean: { ref: "qou:QOU.FluidDynamics.PairViscousRace.viscous_race_won" },
  proofs: ["prf:viscous-core-overlap-before-collision"],
  uses: ["prop:pair-approach-riccati-law", "rem:crow-approach-amplification"],
  cites: ["saffman1992"],
  tags: ["vortex-pair", "lamb-oseen", "viscosity"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `pair_viscous_core_race` (`tOverlap_pos`, `tOverlap_lt_collision`, `core_meets_sep_at_tOverlap`, `sep_pos_at_tOverlap`, `viscous_race_won`)." },
  ],
});
