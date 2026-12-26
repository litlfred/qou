import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:em-exponent-cartan-form",
  title: "The electromagnetic exponent is the charge-line part of the Cartan factor, and equal block parameters give a = 3/4",
  lean: { ref: "qou:QOU.StandardModel.EmExponentFromBraidParameters.four_a_eq_three_iff" },
  uses: ["prop:em-coupling-fixed-point", "prop:joint-volume-form-charges"],
  tags: ["electromagnetism", "em-exponent", "cartan-form", "weinberg-angle", "named-choice"],
  proofs: ["prf:em-exponent-cartan-form"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster B). Covers EmExponentTraceForm and EmExponentFromBraidParameters (bean qou-ov94; former N-table row F8, retired into N34). Commutative ring, division-free; part 3 needs no zero divisors and 3 ≠ 0; integer arithmetic for the trace values. Sorry-free." },
  ],
});
