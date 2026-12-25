import { remark } from "../../schema/builders";

export default remark({
  label: "rem:jones-mobius-diagonal-normalisation",
  title: "The Jones form of the Möbius diagonal, and what the converse map loses",
  interprets: "lem:jones-mobius-diagonal",
  uses: [
    "lem:jones-mobius-diagonal",
    "prop:markov-pair-z2",
    "thm:jones-markov-trace",
  ],
});
