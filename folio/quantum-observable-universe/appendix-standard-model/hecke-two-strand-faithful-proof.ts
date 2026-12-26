import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-two-strand-faithful",
  of: "prop:hecke-two-strand-faithful",
  title: "Proof of the Hecke quotient of the two-strand braid group is faithful exactly when q is not a root of unity",
  lean: { ref: "qou:QOU.StandardModel.GaugeHeckeCanonical.exists_injective_of_faithfulVia" },
  uses: ["prop:hecke-two-strand-faithful"],
});
