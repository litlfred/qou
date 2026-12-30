import { proof } from "../../schema/builders";

export default proof({
  label: "prf:genus-four-large-actions",
  title: "Proof of the genus-four classification of large branching data",
  uses: ["prop:genus-four-large-actions", "prop:triangle-signature-defect", "prop:hurwitz-bound-combinatorial-surface"],
});
