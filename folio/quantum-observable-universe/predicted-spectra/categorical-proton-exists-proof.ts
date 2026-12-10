import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-proton-exists",
  title: "Proof of existence of the categorical proton",
  uses: ["prop:categorical-proton-exists", "def:categorical-proton", "def:hecke-normal-form"],
});
