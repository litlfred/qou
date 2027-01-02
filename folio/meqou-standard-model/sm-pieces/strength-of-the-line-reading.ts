import { remark } from "../../schema/builders";

export default remark({
  label: "rem:strength-of-the-line-reading",
  title: "What the strength of the line gives for the weak mixing angle",
  tags: ["standard-model", "hypercharge", "weak-mixing-angle", "interpretation"],
  interprets: "prop:strength-of-the-line",
  uses: ["prop:strength-of-the-line", "meqou-annexes:rem:weak-mixing-angle-what-is-missing"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "DRAFT, waits for the owner's card on the exact wording. By hand: the exponents 6/5, 3/8 and 3/4. The last paragraph is the count in docs/audits/2027-01-02-strength-of-the-line-induced-by-matter.md (#22862)." },
  ],
});
