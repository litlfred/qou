import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:five-two-cubic-branch-reflection",
  renamedFrom: ["prop:five-two-branch-data-reflection-sum"],
  title: "Branch data of the $5_2$ cubic, and the reflection sum over its three roots",
  tags: ["five-two", "dilogarithm", "reflection", "branch-data", "saddle"],
  lean: {
    ref: "qou:QOU.QBeta.FiveTwoComplexPentagon.branch_data_and_reflection_sum",
    validation: "leanok",
  },
  uses: ["lem:rogers-dilogarithm-reflection"],
  proofs: ["prf:five-two-cubic-branch-reflection"],
  cites: ["garoufalidis-gu-marino2023peacock"],
});
