import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lepton-connector-monodromy",
  title: "Proof that the lepton connectors share one conjugator",
  of: "prop:lepton-connector-monodromy",
  uses: ["prop:lepton-connector-monodromy", "prop:sigma-power-connector-monodromy"],
  lean: { ref: "qou:QOU.Observations.TauConnectorMonodromy.connector_conj" },
});
