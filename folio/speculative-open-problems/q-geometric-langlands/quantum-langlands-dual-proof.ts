import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-langlands-dual",
  title: "Proof of the three properties of quantum Langlands duality on Hecke algebras",
  uses: ["prop:quantum-langlands-dual"],
  lean: {
    ref: "qou:QOU.Conjectures.quantumLanglandsDualItem1Statement_holds",
    validation: "not_checked",
  },
});
