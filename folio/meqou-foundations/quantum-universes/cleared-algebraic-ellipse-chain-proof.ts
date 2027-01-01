import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cleared-algebraic-ellipse-chain",
  renamedFrom: ["prf:kaplan-manohar-ellipse-chain"],
  title: "Proof: cleared algebraic ellipse factorisations and strict chain",
  uses: ["prop:cleared-algebraic-ellipse-chain"],
});
