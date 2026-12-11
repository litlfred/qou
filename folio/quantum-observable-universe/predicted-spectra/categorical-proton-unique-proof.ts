import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-proton-unique",
  title: "Proof of uniqueness of the categorical proton",
  uses: ["prop:categorical-proton-unique", "def:categorical-proton", "prop:hadron-unique", "def:hecke-normal-form"],
});
