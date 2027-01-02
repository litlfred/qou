import { remark } from "../../schema/builders";

export default remark({
  label: "rem:markov-disambiguation",
  title: "Three uses of Markov in this paper",
  interprets: "thm:markov-trace-ring-level",
  uses: [
    "thm:markov-trace-ring-level",
  ],
  tags: [
    "notation",
    "markov",
    "disambiguation",
  ],
});
