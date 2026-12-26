import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:crossing-energy-word-functional",
  title: "A crossing-additive functional is a braid invariant only if it is a multiple of the writhe, so the crossing energy depends on the written word unless q equals its inverse",
  lean: { ref: "qou:QOU.StandardModel.CrossingEnergyWordDependence.crossingEnergy_wellDefined_iff" },
  uses: ["def:crossing-energy", "prop:crossing-energy-decomposition"],
  tags: ["crossing-energy", "writhe", "braid-word"],
  proofs: ["prf:crossing-energy-word-functional"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 2). Covers CrossingEnergyWordDependence. Commutative ring. Sorry-free, no measured value." },
  ],
});
