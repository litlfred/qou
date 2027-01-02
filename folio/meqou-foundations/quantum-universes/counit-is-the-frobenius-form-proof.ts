import { proof } from "../../schema/builders";

export default proof({
  label: "prf:counit-is-the-frobenius-form",
  of: "prop:counit-is-the-frobenius-form",
  title: "Proof: When the counit is the Frobenius form",
  uses: ["prop:counit-is-the-frobenius-form"],
  lean: { ref: "qou:QOU.MassTheory.CounitIsFrobeniusForm.counit_eq_frobeniusForm_of_coev" },
});
