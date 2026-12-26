import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mirror-self-pairing",
  title: "Proof of the mirror self-pairing of $\\sigma_1\\sigma_2^{-1}$",
  uses: ["prop:mirror-self-pairing"],
  cites: ["jones1987"],
});
