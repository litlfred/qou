import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ew-carrier-bar-parts",
  title: "The bar-odd difference of a carrier word is h[2k]ε, and the electroweak fixed point is a Dyson equation on the vacuum weight",
  lean: { ref: "qou:QOU.StandardModel.ElectroweakCarrierBarParts.carrier_bar_parts" },
  uses: ["ident:electroweak-higgs-torus-link-triplet", "prop:ew-carrier-vacuum-multiplicity-two"],
  tags: ["electroweak", "hecke-algebra", "bar-involution", "quantum-integer"],
  proofs: ["prf:ew-carrier-bar-parts"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster C). Covers ElectroweakCarrierBarParts (owner card 2026-12-14, option \"Draft PR, Lean + remark\"). Commutative ring, division-free. Sorry-free." },
  ],
});
