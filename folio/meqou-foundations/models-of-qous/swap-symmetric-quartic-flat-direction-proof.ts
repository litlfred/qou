import { proof } from "../../schema/builders";

export default proof({
  label: "prf:swap-symmetric-quartic-flat-direction",
  title: "Proof of the exchange-symmetric degree-two elimination identities",
  of: "prop:swap-symmetric-quartic-flat-direction",
  uses: ["prop:swap-symmetric-quartic-flat-direction"],
});
