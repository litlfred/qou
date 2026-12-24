import { proof } from "../../schema/builders";

export default proof({
  label: "prf:photon-polarization",
  title: "Proof of the polarisation of a photon",
  of: "prop:photon-polarization",
  uses: ["prop:photon-polarization"],
});
