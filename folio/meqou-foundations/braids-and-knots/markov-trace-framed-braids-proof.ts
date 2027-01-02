import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-trace-framed-braids",
  of: "prop:markov-trace-framed-braids",
  title: "Proof: The Markov trace for framed braids",
  uses: ["prop:markov-trace-framed-braids"],
  lean: { ref: "qou:YokonumaMarkov.chlouveraki_theorem_6_20" },
});
