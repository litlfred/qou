import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bohr-model-from-scale-balance",
  title: "Proof of the Bohr model from the scale balance",
  uses: ["prop:bohr-model-from-scale-balance", "meqou-standard-model:prop:rydberg-content-ladder", "meqou-standard-model:prop:rydberg-scale-balance"],
});
