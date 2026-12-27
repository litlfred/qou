import { proof } from "../../schema/builders";

export default proof({
  label: "prf:euclidean-cole-hopf-viscosity",
  of: "prop:euclidean-cole-hopf-viscosity",
  title: "Proof: With the Euclidean sign, a quantum pressure is a viscosity",
  uses: ["prop:euclidean-cole-hopf-viscosity"],
  lean: { ref: "qou:QOU.FluidDynamics.EuclideanColeHopf.burgers_of_euclidean_madelung" },
});
