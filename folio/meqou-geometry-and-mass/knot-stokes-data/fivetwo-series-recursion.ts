import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fivetwo-series-recursion",
  renamedFrom: ["meqou-annexes:prop:fivetwo-series-recursion"],
  title: "The third-order recursion of the $5_2$ series, for every integer index",
  lean: { ref: "qou:QOU.QBeta.FiveTwoWSeries.H_rec" },
  proofs: ["prf:fivetwo-series-recursion"],
  uses: ["prop:fivetwo-stokes-unimodular"],
  cites: ["garoufalidis-gu-marino2023peacock"],
  tags: ["q-series", "q-difference-equation", "stokes", "five-two"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, tetrahedron-index cluster). Lean, sorry-free: `FiveTwoWSeries.H_rec` (the recursion, coefficient by coefficient), `comb_succ` and `ser_id` (equations 1 and 3), `comb_zero` (2). Lean defines `E1` and `E2n` by the divisor sums at n = 0 and the two difference equations used in the proof." },
  ],
});
