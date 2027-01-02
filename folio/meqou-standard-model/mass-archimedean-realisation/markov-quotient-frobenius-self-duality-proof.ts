import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-quotient-frobenius-self-duality",
  title: "Proof that the Markov quotient is a self-dual Frobenius algebra",
  uses: [
    "prop:markov-quotient-frobenius-self-duality",
    "meqou-geometry-and-mass:thm:hecke-radical-is-tl-kernel",
    "meqou-foundations:thm:jones-markov-trace",
    "meqou-geometry-and-mass:prop:markov-trace-gram-determinant",
    "meqou-foundations:prop:hecke-separable-quantum-integers",
  ],
});
