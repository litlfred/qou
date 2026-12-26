import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:conjugate-weight-sectors-all-strands",
  title: "On the spin-chain representation of the Temperley-Lieb algebra on any number of strands, the weight-w and weight-minus-w sector masses differ by q to the 2w",
  lean: { ref: "qou:QOU.StandardModel.ConjugateSectorMassAllN.secTr_flip" },
  uses: ["def:mass-identity"],
  tags: ["temperley-lieb", "spin-chain", "sector-mass", "strong-cp"],
  proofs: ["prf:conjugate-weight-sectors-all-strands"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r clusters F-M). Covers ConjugateSectorMassAllN (bean qou-3aii); the three-strand case is ConjugateSectorMass. Commutative ring with q a unit; no square root of q is used. Sorry-free, no measured value." },
  ],
});
