import { proof } from "../../schema/builders";

export default proof({
  label: "prf:divided-power-exp-log",
  of: "thm:divided-power-exp-log",
  title: "Proof of the divided-power exponential and logarithm identities",
  uses: ["thm:divided-power-exp-log"],
  cites: ["berthelot1974"],
});
