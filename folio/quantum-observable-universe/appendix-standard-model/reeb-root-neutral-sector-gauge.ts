import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:reeb-root-neutral-sector-gauge",
  title: "On a graded algebra the charge step at a primitive root fixes exactly the weights divisible by its order, and every primitive root of the same order fixes the same elements",
  lean: { ref: "qou:QOU.StandardModel.ReebRootNeutralSectorGauge.chargeStep_fixed_iff" },
  uses: ["def:categorical-reeb-derivation"],
  cites: ["washington1997"],
  tags: ["reeb", "charge-step", "root-of-unity", "gauge"],
  proofs: ["prf:reeb-root-neutral-sector-gauge"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster M part 2). Covers ReebRootNeutralSectorGauge. Commutative ring, Z-graded algebra without zero smul divisors. . Sorry-free, no measured value." },
  ],
});
