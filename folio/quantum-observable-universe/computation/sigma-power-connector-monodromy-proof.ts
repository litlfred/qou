import { proof } from "../../schema/builders";

export default proof({
  label: "prf:sigma-power-connector-monodromy",
  title: "Proof that the words $\\sigma_0^n\\sigma_1^{-1}$ share one conjugator",
  of: "prop:sigma-power-connector-monodromy",
  uses: ["prop:sigma-power-connector-monodromy"],
  lean: { ref: "qou:QOU.Observations.TauConnectorMonodromy.rho_lep_connector" },
});
