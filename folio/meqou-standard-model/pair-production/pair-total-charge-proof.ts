import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pair-total-charge",
  title: "Proof that the total charge is zero",
  uses: ["prop:pair-total-charge"],
});
