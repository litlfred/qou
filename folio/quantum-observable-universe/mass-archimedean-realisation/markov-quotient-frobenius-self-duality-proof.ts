import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-quotient-frobenius-self-duality",
  title: "Proof that the Markov quotient is a self-dual Frobenius algebra",
  uses: [
    "prop:markov-quotient-frobenius-self-duality",
    "thm:hecke-radical-is-tl-kernel",
    "thm:jones-markov-trace",
    "prop:markov-trace-gram-determinant",
    "prop:hecke-separable-quantum-integers",
  ],
});
