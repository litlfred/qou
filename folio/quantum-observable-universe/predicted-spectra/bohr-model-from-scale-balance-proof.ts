import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bohr-model-from-scale-balance",
  title: "Proof of the Bohr model from the scale balance",
  uses: ["prop:bohr-model-from-scale-balance", "prop:rydberg-content-ladder", "prop:rydberg-scale-balance"],
});
