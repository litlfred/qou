import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jones-braid-index-from-markov-kernel",
  title: "Proof: a braid in the kernel of $r_t$ has the fewest strands in its Markov class",
  uses: ["prop:jones-braid-index-from-markov-kernel"],
  cites: ["jones1985"],
});
