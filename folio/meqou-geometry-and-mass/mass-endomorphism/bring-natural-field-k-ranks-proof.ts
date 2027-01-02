import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-natural-field-k-ranks",
  renamedFrom: ["prf:borel-partial-resolution"],
  title: "Proof of the Borel $K$-group and unit ranks of the Bring-natural number fields",
  of: "prop:bring-natural-field-k-ranks",
  uses: ["prop:bring-natural-field-k-ranks", "thm:number-order-borel-rank"],
});
