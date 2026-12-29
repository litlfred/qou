import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ordered-word-trace-factorisation",
  title: "Proof that ordered words factorise under the Markov trace",
  of: "prop:ordered-word-trace-factorisation",
  uses: ["prop:ordered-word-trace-factorisation", "thm:markov-trace-ring-level"],
  lean: { ref: "qou:QOU.Archimedean.generator_volume_decomposition_ordered" },
});
