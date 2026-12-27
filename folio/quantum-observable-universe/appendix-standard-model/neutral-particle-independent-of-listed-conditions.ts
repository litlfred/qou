import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:neutral-particle-independent-of-listed-conditions",
  title: "The integrality, isospin and volume conditions on the five line charges neither prove nor refute that a nucleon or a doublet lepton is neutral",
  lean: { ref: "qou:QOU.StandardModel.NeutralParticleIndependence.neutral_particle_independent" },
  uses: ["prop:neutral-lepton-fixes-charges", "rem:weak-isospin-sign-scope"],
  tags: ["hypercharge", "charge-quantisation", "neutral-particle", "independence"],
  proofs: ["prf:neutral-particle-independent-of-listed-conditions"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster M part 2). Covers NeutralParticleIndependence. Integer arithmetic. . Sorry-free, no measured value." },
  ],
});
