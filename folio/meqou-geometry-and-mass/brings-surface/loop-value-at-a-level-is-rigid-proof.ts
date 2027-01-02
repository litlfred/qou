import { proof } from "../../schema/builders";

export default proof({
  label: "prf:loop-value-at-a-level-is-rigid",
  of: "prop:loop-value-at-a-level-is-rigid",
  title: "Proof: The loop value at level $k$ is a simple root, and its slope is the sum of the squared dimensions",
  uses: ["prop:loop-value-at-a-level-is-rigid"],
  lean: { ref: "qou:QOU.HeckeTemperleyLieb.TLLoopValueRigidity.boundary_derivative_eq_globalDim" },
});
