import { remark } from "../../schema/builders";

export default remark({
  label: "rem:markov-curl-twist",
  title: "The curl is the time operator in a ribbon category",
  tags: ["category-theory", "braid", "ribbon", "markov"],
  interprets: "thm:markov-moves-trace-identities",
  uses: ["thm:markov-moves-trace-identities"],
  cites: ["turaev1994", "kassel1995", "egno2015"],
});
