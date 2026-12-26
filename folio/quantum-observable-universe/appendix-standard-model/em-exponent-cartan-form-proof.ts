import { proof } from "../../schema/builders";

export default proof({
  label: "prf:em-exponent-cartan-form",
  of: "prop:em-exponent-cartan-form",
  title: "Proof that the electromagnetic exponent is forced by the braid parameters",
  lean: { ref: "qou:QOU.StandardModel.EmExponentTraceForm.projection_identity" },
  uses: ["prop:em-exponent-cartan-form"],
});
