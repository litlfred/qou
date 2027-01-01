import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pair-approach-riccati-law",
  title: "The approach phase of a vortex pair is an exact Riccati flow",
  lean: { ref: "qou:QOU.FluidDynamics.PairPhase1.pair_approach_riccati_law" },
  proofs: ["prf:pair-approach-riccati-law"],
  uses: ["rem:townsend-biot-savart-strain", "prop:enstrophy-step-bounds", "rem:crow-approach-amplification"],
  tags: ["vortex-pair", "riccati", "biot-savart"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.FluidDynamics.PairPhase1.pair_approach_riccati_law. Axioms propext, Classical.choice, Quot.sound at most. Issue #21123." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `pair_phase1_riccati` (`d2_mul_Om_invariant`, `Om_closed_form`, `one_div_Om_sub`, `Om_mono`, `discrete_riccati_lower`, `Om_hits_every_level`, `overlap_at_small_separation`), `surreal_enstrophy_finite_modes.overlap_race_strict`. Lean states (d) with the time rescaled so that r = 1, which also covers a circulation that varies in time. Part (d) was first written for half the Townsend rate; it now has the full rate 2 alpha, as in PR 19962." },
  ],
});
