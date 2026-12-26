import { proof } from "../../schema/builders";

export default proof({
  label: "prf:drinfeld-rational-associator",
  title: "Proof: there is an associator with rational coefficients",
  uses: ["prop:drinfeld-rational-associator", "prop:kz-flat-every-n"],
  cites: ["drinfeld1991", "drinfeld1990"],
});
