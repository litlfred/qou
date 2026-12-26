import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:threshold-matching-does-not-fix-seesaw-exponent",
  title: "The two-stage threshold matching fixes the infrared interval only from given coupling differences, and alone allows every value",
  lean: { ref: "qou:QOU.StandardModel.MajoranaScaleThresholdMatching.threshold_tIR_realised" },
  uses: ["conj:majorana-condensate-scale", "thm:two-stage-weinberg-chiral-threshold-rg"],
  tags: ["majorana", "seesaw", "threshold", "renormalisation-group"],
  proofs: ["prf:threshold-matching-does-not-fix-seesaw-exponent"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r clusters F-M). Covers MajoranaScaleThresholdMatching (front ii, preregistered in docs/audits/2026-12-18-sm-conditional-pmns.md section 9). Commutative ring; the identification t_IR = k ell is archimedean and not used in any proof. Sorry-free, no measured value." },
  ],
});
