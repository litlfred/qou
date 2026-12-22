import { proof } from "../../schema/builders";

export default proof({
  label: "prf:positive-word-degree",
  title: "Proof that the trace degree of a positive word is its length",
  uses: ["prop:positive-word-degree", "lem:degree-max-plus-homomorphism"],
});
