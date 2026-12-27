import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hurwitz-bound-combinatorial-surface",
  title: "Proof of Hurwitz's bound on combinatorial surfaces",
  uses: ["prop:hurwitz-bound-combinatorial-surface", "prop:triangle-signature-defect"],
});
