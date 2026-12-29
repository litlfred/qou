import { proof } from "../../schema/builders";

export default proof({
  label: "prf:discrete-self-similarity-factors",
  of: "prop:discrete-self-similarity-factors",
  title: "Proof: The scaling factors of a discretely self-similar field",
  uses: ["prop:discrete-self-similarity-factors"],
  lean: { ref: "qou:QOU.FluidDynamics.discrete_self_similarity_factors" },
});
