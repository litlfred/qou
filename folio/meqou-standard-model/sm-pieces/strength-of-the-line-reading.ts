import { remark } from "../../schema/builders";

export default remark({
  label: "rem:strength-of-the-line-reading",
  title: "What the strength of the line gives for the weak mixing angle",
  tags: ["standard-model", "hypercharge", "weak-mixing-angle", "interpretation"],
  interprets: "prop:strength-of-the-line",
  lean: { ref: "qou:QOU.StandardModel.exchange_numbers", validation: "leanok" },
  uses: ["prop:strength-of-the-line", "meqou-annexes:rem:weak-mixing-angle-what-is-missing"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card 2027-01-02, on adding to S1 the sentence 'In addition, V and W are bound to L with the charges y and x. This clause is an assumption of this paper.' and changing the pages that say the opposite: \"Yes, land it (Recommended)\". Lean: exchange_numbers in QOU/StandardModel/BoundToLine.lean for the numbers 6/5, 3/4 and 3/8; the exponents they come from are by hand. The last paragraph is the count in docs/audits/2027-01-02-strength-of-the-line-induced-by-matter.md (#22862)." },
  ],
});
