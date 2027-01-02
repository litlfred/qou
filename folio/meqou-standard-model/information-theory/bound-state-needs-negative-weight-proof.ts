import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bound-state-needs-negative-weight",
  of: "prop:bound-state-needs-negative-weight",
  title: "Proof: Necessary conditions for a knot gas to bind at zero pressure",
  uses: ["prop:bound-state-needs-negative-weight"],
  lean: { ref: "qou:QOU.FluidDynamics.BoundKnotWeightLinear.bound_state_needs_negative_weight" },
});
