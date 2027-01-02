import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-weyl-element-of-the-rows-is-the-r-matrix-of-the-columns",
  of: "prop:quantum-weyl-element-of-the-rows-is-the-r-matrix-of-the-columns",
  title: "Proof: The quantum Weyl element of the rows is the R-matrix of the columns",
  uses: ["prop:quantum-weyl-element-of-the-rows-is-the-r-matrix-of-the-columns"],
  lean: { ref: "qou:QOU.Mass.QuantumSl2.Alg.weylOp_eq_columnR" },
});
