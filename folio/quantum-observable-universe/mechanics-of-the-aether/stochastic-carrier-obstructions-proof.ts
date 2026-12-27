import { proof } from "../../schema/builders";

export default proof({
  label: "prf:stochastic-carrier-obstructions",
  of: "prop:stochastic-carrier-obstructions",
  title: "Proof: Two carriers of the crossing that cannot be made stochastic",
  uses: ["prop:stochastic-carrier-obstructions"],
  lean: { ref: "qou:QOU.FluidDynamics.KMOThreeDRGauge.no_stochastic_gauge_of_opposite_diag" },
});
