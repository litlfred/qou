import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:octonion-colour-triplet-splitting",
  title: "The colour stabiliser of an imaginary octonion unit acts faithfully and complex-linearly on a six-dimensional triplet",
  lean: { ref: "qou:QOU.StandardModel.su3ToEndTriplet_injective" },
  uses: ["def:octonion-algebra", "prop:color-su3-from-g2"],
  tags: ["colour", "octonions", "colour-triplet", "su3"],
  proofs: ["prf:octonion-colour-triplet-splitting"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D part 3). Covers OctonionColourTripletSplitting (namespace QOU.StandardModel). Base ring ℚ, exact linear algebra. Sorry-free, no measured value." },
  ],
});
