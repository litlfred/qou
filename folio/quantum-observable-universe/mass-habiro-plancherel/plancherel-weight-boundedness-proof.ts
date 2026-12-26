import { proof } from "../../schema/builders";

export default proof({
  label: "prf:plancherel-weight-boundedness",
  title: "Proof of Plancherel weights define a probability distribution: $\\sum_\\lambda w_\\lambda = 1$, $0 \\leq w_\\lambda \\leq 1$",
  uses: ["prop:plancherel-weight-boundedness"],
});
