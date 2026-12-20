import { remark } from "../../schema/builders";

export default remark({
  interprets: "thm:markov-trace-ring-level",
  label: "rem:markov-moves-brane-tower",
  title: "Markov moves as horizontal and vertical components",
  tags: ["markov-trace", "brane-tower", "cosimplicial", "weight-decomposition"],
  uses: [
    "thm:markov-trace-ring-level",
    "thm:weight-decomposition-exists",
    "conj:cosimplicial-crossed-groupoid",
    "def:direct-limit-algebra",
  ],
});
