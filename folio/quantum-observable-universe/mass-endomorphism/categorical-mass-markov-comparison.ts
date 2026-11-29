import { remark } from "../../schema/builders";

export default remark({
  label: "rem:categorical-mass-markov-comparison",
  interprets: "prop:categorical-mass-markov",
  title: "Comparison of the Markov-trace mass with measurement",
  uses: ["prop:categorical-mass-markov"],
});
