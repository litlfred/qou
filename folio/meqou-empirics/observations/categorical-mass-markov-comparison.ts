import { remark } from "../../schema/builders";

export default remark({
  label: "rem:categorical-mass-markov-comparison",
  interprets: "meqou-geometry-and-mass:prop:categorical-mass-markov",
  title: "Comparison of the Markov-trace mass with measurement",
  uses: ["meqou-standard-model:tbl:knot-particle-dictionary-table1-data", "meqou-geometry-and-mass:prop:categorical-mass-markov"],
});
