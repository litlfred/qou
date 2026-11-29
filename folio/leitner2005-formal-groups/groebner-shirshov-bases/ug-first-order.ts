import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ug-first-order",
  title: "Proposition 3.2.3",
  proofs: ["prf:ug-first-order"],
  tags: ["pbw", "first-order-deformation", "skewed-poisson"],
  uses: ["ug-lambda", "skewed-bracket-formula", "prop:skewed-biderivation"],
  cites: ["leitner2005"],
});
