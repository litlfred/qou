import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quark-mass-array-rank-and-off-diagonal-isospectrality",
  title: "A two-term quark mass operator separates charm from strange only if both factors are independent, and a weight-changing mass gives equal up and down spectra",
  lean: { ref: "qou:QOU.StandardModel.QuarkMassOperatorRank.minor_two_terms_ne_zero_iff" },
  uses: ["prop:quark-crossing-mixed-channels", "def:labelled-mass-trace"],
  tags: ["quarks", "charm-strange", "mass-matrix", "jacobson"],
  proofs: ["prf:quark-mass-array-rank-and-off-diagonal-isospectrality"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r clusters F-M). Covers QuarkMassOperatorRank (route 3 of the charm/strange gap, 2026-12-18). Commutative ring, a domain for part 2; part 3 in any algebra over a commutative ring. Sorry-free, no measured value." },
  ],
});
