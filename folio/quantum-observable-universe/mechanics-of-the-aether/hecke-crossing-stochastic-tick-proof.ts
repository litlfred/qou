import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-crossing-stochastic-tick",
  of: "prop:hecke-crossing-stochastic-tick",
  title: "Proof: The Hecke crossing as one step of an exclusion process",
  uses: ["prop:hecke-crossing-stochastic-tick"],
  lean: { ref: "qou:QOU.FluidDynamics.HeckeStochasticTick.hecke_crossing_stochastic_tick" },
});
