import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gamma-gamma-endpoint-selection",
  title: "Proof of endpoint confinement and two-photon selection across baryon, lepton, and Hopf-meson channels",
  uses: ["prop:gamma-gamma-endpoint-selection"],
  lean: { ref: "qou:QOU.Confinement.gamma_gamma_endpoint_selection_full" },
});
