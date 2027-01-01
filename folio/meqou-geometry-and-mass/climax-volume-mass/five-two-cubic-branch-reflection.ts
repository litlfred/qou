import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:five-two-cubic-branch-reflection",
  title: "Branch data of the $5_2$ cubic $y^3 - 2y^2 + 3y - 1 = 0$ and the Rogers reflection sum",
  lean: {
    ref: "qou:QOU.QBeta.FiveTwoComplexPentagon.branch_data_and_reflection_sum",
    validation: "leanok",
  },
  uses: ["lem:rogers-dilogarithm-reflection"],
  proofs: ["prf:five-two-cubic-branch-reflection"],
  cites: ["garoufalidis-gu-marino2023peacock"],
  tags: ["five-two", "dilogarithm", "reflection", "branch-data", "saddle"],
});
