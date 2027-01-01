import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-row-schur-weyl-markov-decomposition",
  title: "Proof of prop:two-row-schur-weyl-markov-decomposition",
  proves: "prop:two-row-schur-weyl-markov-decomposition",
  uses: ["prop:two-row-schur-weyl-markov-decomposition"],
  cites: ["jimbo1986", "macdonald1995", "jones1987"],
  tags: ["schur-weyl", "markov-trace", "two-row-partitions", "hecke-algebra"],
});
