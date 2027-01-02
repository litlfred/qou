import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gravity-spectral-prefactor",
  renamedFrom: ["prf:gravity-spectral-prefactor-sketch", "rem:gravity-spectral-prefactor-sketch"],
  title: "Proof that the tail prefactor is not the Borromean energy scale",
  uses: ["prop:gravity-spectral-prefactor", "prop:plancherel-term-7-rescaling", "prop:molien-weight-probability", "thm:borromean-complement"],
});
