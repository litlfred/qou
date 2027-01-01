import { proof } from "../../schema/builders";

export default proof({
  label: "prf:chiral-sum-rules-leave-rho-mass-free",
  of: "prop:chiral-sum-rules-leave-rho-mass-free",
  title: "Proof that the chiral sum rules leave the $\\rho$ mass free",
  uses: ["prop:chiral-sum-rules-leave-rho-mass-free"],
  lean: { ref: "qou:QOU.StandardModel.RhoMassUndetermined.rho_mass_not_function_of_decay_constant" },
});
