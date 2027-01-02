import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-standard-model:prop:trace-ratio-observable",
  label: "rem:trace-ratio-interpretation",
  title: "Trace ratio computational results, and why the ratio is not a matrix element",
  tags: [
    "markov-trace",
    "half-life",
    "matrix-element",
    "interpretation",
  ],
  uses: ["meqou-standard-model:prop:trace-ratio-observable", "meqou-standard-model:def:hadron-half-life"],
});
