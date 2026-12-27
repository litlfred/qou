import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:electroweak-slot-mass-is-exponential",
  title: "The electroweak slot polynomial obeys a three-term recurrence and is a Laurent monomial pair in q, so slot masses grow exponentially in the slot index",
  lean: { ref: "qou:QOU.StandardModel.WZMassLaurent.twoP_laurent" },
  uses: ["conj:wz-carrier-fibre-surface-mass"],
  tags: ["electroweak", "mass-slot", "laurent-polynomial", "recurrence"],
  proofs: ["prf:electroweak-slot-mass-is-exponential"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster M part 2). Covers WZMassLaurent. Commutative ring; ordered commutative ring for the ratio bound. . Sorry-free, no measured value." },
  ],
});
