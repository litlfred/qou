import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-trace-gram-determinant",
  title: "Proof of the Gram determinant of the Markov trace on $H_n(R, q)$",
  uses: ["prop:markov-trace-gram-determinant", "meqou-foundations:prop:hecke-separable-quantum-integers", "prop:markov-trace-recursive-reducer"],
  cites: ["jones1987", "tolmachov-zhylinskyi2025"],
});
