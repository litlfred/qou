import { remark } from "../../schema/builders";

export default remark({
  interprets: "conj:trace-ratio-observable",
  label: "rem:trace-ratio-interpretation",
  title: "Trace ratio computational results and the half-life formula",
  tags: [
    "markov-trace",
    "half-life",
    "matrix-element",
    "interpretation",
  ],
  uses: ["conj:trace-ratio-observable"],
});
