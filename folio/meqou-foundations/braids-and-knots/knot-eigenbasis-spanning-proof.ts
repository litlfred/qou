import { proof } from "../../schema/builders";

export default proof({
  label: "prf:knot-eigenbasis-spanning",
  of: "prop:knot-eigenbasis-spanning",
  title: "Proof that the tensor-tower summands span the physical state space",
  uses: ["prop:knot-eigenbasis-spanning", "prop:knot-eigenbasis-complete", "prop:quantum-schur-weyl-duality"],
  cites: [],
  lean: { ref: "qou:QOU.SchurWeyl.TensorTower.tensor_tower_spans" },
});
