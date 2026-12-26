import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:conjugate-sector-mass-determinant",
  title: "On every three-strand braid the sector masses of opposite weight differ by a power of q, so the conjugate-sector mass determinants have nonnegative product",
  lean: { ref: "qou:QOU.StandardModel.ConjugateSectorMass.det_sector_nonneg" },
  uses: ["def:sector-labelled-mass", "prop:quark-word-mass-determinant"],
  tags: ["strong-cp", "sector-mass", "quark-mass-determinant", "weight-sector"],
  proofs: ["prf:conjugate-sector-mass-determinant"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster M part 1). Covers ConjugateSectorMass. Commutative ring; the sign statement over an ordered commutative ring. Three strands only. . Sorry-free, no measured value." },
  ],
});
