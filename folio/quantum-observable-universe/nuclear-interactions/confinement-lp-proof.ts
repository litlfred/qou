import { proof } from "../../schema/builders";

export default proof({
  label: "prf:confinement-lp",
  title: "Proof of what the confinement linear program decides",
  uses: ["prop:confinement-lp", "prop:frobenius-gram-matrix", "def:hecke-normal-form"],
});
