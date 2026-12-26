import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cp-image-mass-is-bar-image",
  title: "The CP image of a three-strand particle word has the bar image of the particle's mass, so it has the particle's mass only if that mass is bar invariant",
  lean: { ref: "qou:QOU.StandardModel.AntiparticleCPImageMass.massCP_eq_bar" },
  uses: ["def:antiparticle", "def:antiparticle-mass-readout", "def:mass-identity", "def:sector-labelled-mass"],
  tags: ["antiparticle", "cp-image", "bar-involution", "mass-identity"],
  proofs: ["prf:cp-image-mass-is-bar-image"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster M part 1). Covers AntiparticleCPImageMass. Commutative ring with q q^{-1} = 1. . Sorry-free, no measured value." },
  ],
});
