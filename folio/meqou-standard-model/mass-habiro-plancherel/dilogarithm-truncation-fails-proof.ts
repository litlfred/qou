import { proof } from "../../schema/builders";

export default proof({
  label: "prf:dilogarithm-truncation-fails",
  title: "Proof that no truncated $q$-product gives the trace of the quantum dilogarithm",
  uses: ["prop:dilogarithm-truncation-fails"],
});
