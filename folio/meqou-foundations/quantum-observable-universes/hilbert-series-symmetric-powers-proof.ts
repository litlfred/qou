import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hilbert-series-symmetric-powers",
  of: "prop:hilbert-series-symmetric-powers",
  title: "Proof of the generating function of the symmetric powers",
  uses: ["prop:hilbert-series-symmetric-powers"],
});
