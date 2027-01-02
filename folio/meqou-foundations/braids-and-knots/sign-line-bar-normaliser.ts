import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sign-line-bar-normaliser",
  title: "The bar-invariant generator of the colour-singlet line has normaliser $[3]_q!$",
  lean: { ref: "qou:QOU.MassTheory.ProtonNormaliserBarSchur.bar_normaliser_vs_production" },
  proofs: ["prf:sign-line-bar-normaliser"],
  uses: ["def:f-bor-borromean-observable", "def:bar-involution"],
  cites: ["kazhdan-lusztig1979"],
  tags: ["proton", "schur-element", "kazhdan-lusztig", "bar-involution"],
});
