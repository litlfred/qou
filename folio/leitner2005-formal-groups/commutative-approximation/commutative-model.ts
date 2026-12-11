import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:commutative-model",
  title: "Proposition 6.2.2 (The commutative algebra $C_x$)",
  proofs: ["prf:commutative-model"],
  tags: ["commutative-approximation"],
  uses: ["rem:no-biderivation", "thm:buchberger-criterion", "def:multiplicative-basis"],
  cites: ["leitner2005"],
});
