import { proof } from "../../schema/builders";

export default proof({
  label: "prf:writhe-normalised-markov-invariance",
  title: "Proof that the writhe-normalised Markov trace is unchanged by the Markov moves",
  uses: ["prop:writhe-normalised-markov-invariance", "meqou-geometry-and-mass:prop:markov-trace-hecke-functional", "meqou-foundations:prop:markov-theorem"],
});
