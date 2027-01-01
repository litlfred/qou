import { proof } from "../../schema/builders";

export default proof({
  label: "prf:split-hecke-plancherel-weights",
  renamedFrom: ["prf:plancherel-weight-boundedness"],
  of: "prop:split-hecke-plancherel-weights",
  title: "Proof of Plancherel weights define a probability distribution: $\\sum_\\lambda w_\\lambda = 1$, $0 \\leq w_\\lambda \\leq 1$",
  uses: ["prop:split-hecke-plancherel-weights"],
});
