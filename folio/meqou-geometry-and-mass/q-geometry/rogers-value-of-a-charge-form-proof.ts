import { proof } from "../../schema/builders";

export default proof({
  label: "prf:rogers-value-of-a-charge-form",
  of: "prop:rogers-value-of-a-charge-form",
  title: "Proof: The Rogers value of a charge form is the critical value of its potential",
  uses: ["prop:rogers-value-of-a-charge-form", "prop:charge-form-gives-a-bloch-class"],
  lean: { ref: "qou:ExtendedBloch.critical_value_eq_rogers" },
});
