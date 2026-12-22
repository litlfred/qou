import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-spectral-sunset-selection",
  title: "Proof of the selection rule for the typed spectral sunset",
  uses: ["prop:bring-spectral-sunset-selection", "prop:bring-reflection-parity"],
  cites: ["serre1977"],
});
