import { proof } from "../../schema/builders";

export default proof({
  label: "prf:exchange-parity",
  title: "Proof of the parity statement",
  uses: ["prop:exchange-parity", "prop:pair-carries-product", "meqou-foundations:prop:pairing-one-exchange"],
});
