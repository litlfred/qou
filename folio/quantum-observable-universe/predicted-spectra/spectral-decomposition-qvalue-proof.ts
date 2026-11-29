import { proof } from "../../schema/builders";

export default proof({
  label: "prf:spectral-decomposition-qvalue",
  title: "Proof of Spectral decomposition of the $\\mathcal{Q}_q$-value over the torus knot basis of $\\Sigma_4$",
  uses: ["cor:spectral-decomposition-qvalue"],
});
