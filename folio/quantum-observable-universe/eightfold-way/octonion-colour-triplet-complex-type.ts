import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:octonion-colour-triplet-complex-type",
  title: "The octonionic colour triple has no invariant bilinear pairing: Sym² of it has no singlet and it is not self-conjugate",
  lean: { ref: "qou:QOU.StandardModel.ColourTripletComplexType.colourTriple_not_selfConjugate" },
  uses: ["prop:octonion-colour-triplet-splitting", "prop:color-su3-from-g2"],
  tags: ["colour", "octonions", "frobenius-schur", "sym2-gate"],
  proofs: ["prf:octonion-colour-triplet-complex-type"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D part 3). Covers OctonionColourTripletComplexType (namespace QOU.StandardModel.ColourTripletComplexType). Base ring ℚ; the computation uses two explicit stabiliser elements and an exact elimination certificate. Sorry-free, no measured value." },
  ],
});
