import { proof } from "../../schema/builders";

export default proof({
  label: "prf:chi-sym-alt-closed-form",
  of: "prop:chi-sym-alt-closed-form",
  title: "Proof of the closed form of the sym–alt character product",
  uses: ["prop:chi-sym-alt-closed-form"],
  lean: { ref: "qou:QOU.MassTheory.Backing.ChiSymAltClosedForm.chi_sym_alt_closed_form" },
});
