import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:five-two-branch-data-reflection-sum",
  title:
    "Branch data of the $5_2$ cubic, and the reflection sum over its three roots",
  tags: ["five-two", "dilogarithm", "reflection", "branch-data", "saddle"],
  lean: {
    ref: "qou:FiveTwo.sum_reflection_of_branch",
    validation: "leanok",
  },
  uses: ["lem:rogers-dilogarithm-reflection"],
  cites: ["garoufalidis-gu-marino2023peacock"],
});
