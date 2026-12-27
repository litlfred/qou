import { proof } from "../../schema/builders";

export default proof({
  label: "prf:viscosity-half-not-forced",
  of: "prop:viscosity-half-not-forced",
  title: "Proof: Conditions that do not single out the value of the viscosity",
  uses: ["prop:viscosity-half-not-forced"],
  lean: { ref: "qou:QOU.FluidDynamics.ViscosityRoutes.nu_eq_zero_of_stable_on_unbounded_ladder" },
});
