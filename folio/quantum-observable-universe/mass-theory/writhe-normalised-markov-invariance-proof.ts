import { proof } from "../../schema/builders";

export default proof({
  label: "prf:writhe-normalised-markov-invariance",
  title: "Proof that the writhe-normalised Markov trace is unchanged by the Markov moves",
  uses: ["prop:writhe-normalised-markov-invariance", "prop:markov-trace-hecke-functional"],
  cites: ["markov1936", "birman1974"],
});
