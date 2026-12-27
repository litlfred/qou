import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:complex-bit-is-convention-up-to-weyl",
  title: "The complex bit is the charge-sign convention composed with the weak Weyl reflection, an inner gauge element, and the time bit is a naming of the root up to one relative bit",
  lean: { ref: "qou:QOU.StandardModel.SignBitsAreConventions.cBit_eq_n37_comp_weyl" },
  uses: ["prop:chirality-sign-is-hypercharge-sign", "def:antiparticle-mass-readout"],
  tags: ["sign-bits", "convention", "weyl-reflection", "bar-involution"],
  proofs: ["prf:complex-bit-is-convention-up-to-weyl"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster M part 2). Covers SignBitsAreConventions. Commutative ring; ordered ring for the last part. . Sorry-free, no measured value." },
  ],
});
