import { proof } from "../../schema/builders";

export default proof({
  label: "prf:chirality-self-pairing-values",
  of: "prop:chirality-self-pairing-values",
  title: "Proof of the values of the braid self-pairing",
  uses: ["prop:chirality-self-pairing-values"],
});
