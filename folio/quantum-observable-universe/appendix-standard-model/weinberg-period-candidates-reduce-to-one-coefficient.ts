import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weinberg-period-candidates-reduce-to-one-coefficient",
  title: "The three candidate Weinberg running periods four, the square of the quantum two and the quantum four are bar even, strictly ordered for q above one, and shift the one loop boundary by explicit amounts",
  lean: { ref: "qou:QOU.StandardModel.WeinbergPeriodFamilyReduction.strict_order" },
  uses: ["conj:weinberg-angle-categorical"],
  tags: ["weinberg-angle", "period", "quantum-integer", "bar-involution"],
  proofs: ["prf:weinberg-period-candidates-reduce-to-one-coefficient"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster C part 2). Covers WeinbergPeriodFamilyReduction. Any commutative ring with a unit q; strictly ordered commutative rings for the order statements. Sorry-free, no measured value." },
  ],
});
