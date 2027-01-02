import { proof } from "../../schema/builders";

export default proof({
  label: "prf:positive-trace-real-parameter",
  title: "Proof that a strictly positive Markov trace makes the deformation parameter real, and conversely",
  cites: ["bunyakovsky1859"],
  uses: ["prop:positive-trace-real-parameter", "thm:jones-markov-trace"],
  lean: { ref: "qou:QOU.MathlibExt.TemperleyLiebMarkov.positive_trace_and_real_parameter" },
});
