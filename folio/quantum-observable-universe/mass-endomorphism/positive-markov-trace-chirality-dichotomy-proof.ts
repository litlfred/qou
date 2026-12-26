import { proof } from "../../schema/builders";

export default proof({
  label: "prf:positive-markov-trace-chirality-dichotomy",
  title: "Proof: positive Markov traces on $H_3(q)$ and the difference $y_{(3)} - y_{(1^3)}$",
  uses: ["prop:positive-markov-trace-chirality-dichotomy", "prop:h3-markov-wenzl-weights"],
});
