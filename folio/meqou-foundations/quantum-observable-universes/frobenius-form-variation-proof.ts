import { proof } from "../../schema/builders";

export default proof({
  label: "prf:frobenius-form-variation",
  of: "prop:frobenius-form-variation",
  title: "Proof that varying the Frobenius form gives no Einstein equation",
  uses: ["prop:frobenius-form-variation"],
});
