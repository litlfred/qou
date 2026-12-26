import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:negative-degree-coupling-inverts-masses",
  title: "When nonzero dimensionless couplings are units, a nonzero negative-degree coupling makes every nonzero positive-degree coupling invertible",
  lean: { ref: "qou:QOU.StandardModel.N63NegativeCouplingUnit.units_of_opposite_degrees" },
  uses: ["prop:power-counting-cut-is-finiteness"],
  tags: ["power-counting", "grading", "units", "named-choice"],
  proofs: ["prf:negative-degree-coupling-inverts-masses"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r clusters F-M). Covers N63NegativeCouplingUnit. Commutative ring without zero divisors. Sorry-free, no measured value." },
  ],
});
