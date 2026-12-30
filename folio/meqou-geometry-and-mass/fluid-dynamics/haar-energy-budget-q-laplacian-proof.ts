import { proof } from "../../schema/builders";

export default proof({
  label: "prf:haar-energy-budget-q-laplacian",
  of: "prop:haar-energy-budget-q-laplacian",
  title: "Proof: The energy budget of the q-Laplacian on O_q(SU(2))",
  uses: ["prop:haar-energy-budget-q-laplacian", "meqou-foundations:prop:oq-su2-haar-positive"],
  lean: { ref: "qou:QOU.FluidDynamics.HaarBudgetFull.haar_energy_budget" },
});
