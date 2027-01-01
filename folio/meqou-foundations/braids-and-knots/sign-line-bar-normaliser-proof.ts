import { proof } from "../../schema/builders";

export default proof({
  label: "prf:sign-line-bar-normaliser",
  of: "prop:sign-line-bar-normaliser",
  title: "Proof: The bar-invariant generator of the colour-singlet line has normaliser $[3]_q!$",
  uses: ["prop:sign-line-bar-normaliser"],
  lean: { ref: "qou:QOU.MassTheory.ProtonNormaliserBarSchur.bar_normaliser_vs_production" },
});
