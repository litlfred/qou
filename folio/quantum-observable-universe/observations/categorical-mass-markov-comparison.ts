import { remark } from "../../schema/builders";

export default remark({
  label: "rem:categorical-mass-markov-comparison",
  interprets: "prop:categorical-mass-markov",
  title: "Comparison of the Markov-trace mass with measurement",
  uses: ["tbl:knot-particle-dictionary-table1-data", "prop:categorical-mass-markov"],
});
