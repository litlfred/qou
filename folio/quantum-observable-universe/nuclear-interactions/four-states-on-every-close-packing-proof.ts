import { proof } from "../../schema/builders";

export default proof({
  label: "prf:four-states-on-every-close-packing",
  of: "prop:four-states-on-every-close-packing",
  title: "Proof: Every close packing can carry the four spin-isospin states",
  uses: ["prop:four-states-on-every-close-packing"],
});
