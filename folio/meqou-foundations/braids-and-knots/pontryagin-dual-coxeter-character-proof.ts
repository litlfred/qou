import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pontryagin-dual-coxeter-character",
  title: "Proof of Pontryagin self-duality on abelianised Coxeter group $S_n^{\\mathrm{ab}} \\cong \\mathbb{Z}/2$",
  uses: ["thm:pontryagin-dual-coxeter-character"],
});
