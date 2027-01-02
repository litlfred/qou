import { proof } from "../../schema/builders";

export default proof({
  label: "prf:torus-links-by-markov-moves",
  of: "prop:torus-links-by-markov-moves",
  title: "Proof: The torus links T(r, s) and T(s, r) by Markov moves",
  uses: ["prop:torus-links-by-markov-moves"],
  lean: { ref: "qou:QOU.Mass.QuantumSl2.Alg.torusBraid_markov" },
});
