import { remark } from "../../schema/builders";

export default remark({
  label: "rem:weak-mixing-angle-what-is-missing",
  title: "What the weak mixing angle still needs",
  interprets: "prop:weak-mixing-bidoublet",
  uses: [
    "prop:weak-mixing-bidoublet",
    "prop:joint-volume-form-charges",
    "conj:wz-carrier-fibre-surface-mass",
    "ident:two-stage-weinberg-chiral-threshold-rg",
  ],
  cites: ["watts1997"],
  tags: ["electroweak", "weinberg-angle", "hypercharge", "unification", "open-problem"],
});
