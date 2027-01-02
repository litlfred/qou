import { proof } from "../../schema/builders";

export default proof({
  label: "prf:charge-form-gives-a-bloch-class",
  of: "prop:charge-form-gives-a-bloch-class",
  title: "Proof: A symmetric form on charged lines gives an element of the Bloch group",
  uses: ["prop:charge-form-gives-a-bloch-class"],
  lean: { ref: "qou:QOU.Archimedean.ChargeFormBloch.charge_form_bloch_statement" },
});
