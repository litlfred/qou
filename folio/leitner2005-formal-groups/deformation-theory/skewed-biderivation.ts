import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:skewed-biderivation",
  title: "Proposition 2.2.3",
  proofs: ["prf:skewed-biderivation"],
  tags: ["bi-derivation", "skewed-poisson"],
  uses: ["skewed-bracket-formula"],
  cites: ["leitner2005"],
});
