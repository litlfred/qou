import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:electroweak-carrier-word-bar-parts",
  title: "Bar odd and bar even parts of the carrier words, the triviality of the four carrier channel difference, and why no braid quantity supplies a factor one half",
  lean: { ref: "qou:QOU.StandardModel.ElectroweakCarrierBarParts.carrier_bar_parts" },
  uses: ["def:bar-involution", "ident:electroweak-higgs-torus-link-triplet"],
  tags: ["bar-involution", "carrier", "hecke-algebra", "vacuum"],
  proofs: ["prf:electroweak-carrier-word-bar-parts"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster C part 1). Covers ElectroweakCarrierBarParts. Any commutative ring with q q^{-1} = 1, with [2]_q a unit for parts 1 and 2. Sorry-free, no measured value." },
  ],
});
