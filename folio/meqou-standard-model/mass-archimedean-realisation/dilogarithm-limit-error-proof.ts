import { proof } from "../../schema/builders";

export default proof({
  label: "prf:dilogarithm-limit-error",
  of: "thm:dilogarithm-limit-error",
  title: "Proof of the explicit error",
  uses: ["thm:dilogarithm-limit-error", "def:q-pochhammer-partial-product"],
});
