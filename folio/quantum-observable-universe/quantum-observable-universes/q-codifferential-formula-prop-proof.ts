import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-codifferential-formula",
  title: "Proof of the closed formula for the q-codifferential",
  uses: [
    "prop:q-codifferential-formula",
    "def:categorical-q-ext-deriv",
    "ex:reeb-decomposition",
  ],
});
