import { proof } from "../../schema/builders";

export default proof({
  label: "prf:arrow-chains-five-letters",
  title: "Proof of the length and the uniqueness of the longest chains",
  of: "prop:arrow-chains-five-letters",
  tags: ["brings-surface", "combinatorics", "quadratic-form", "chain"],
  uses: ["prop:arrow-chains-five-letters"],
});
