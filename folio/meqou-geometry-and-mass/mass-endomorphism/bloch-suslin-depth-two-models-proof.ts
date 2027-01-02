import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bloch-suslin-depth-two-models",
  renamedFrom: ["prf:depth-2-identification-bloch-suslin"],
  title: "Proof of the Bloch--Suslin identification for weight-two dilogarithm models",
  of: "prop:bloch-suslin-depth-two-models",
  uses: ["prop:bloch-suslin-depth-two-models", "thm:number-order-borel-rank"],
  cites: ["bloch2000", "suslin1991"],
});
