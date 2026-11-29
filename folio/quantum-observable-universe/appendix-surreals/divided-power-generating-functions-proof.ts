import { proof } from "../../schema/builders";

export default proof({
  label: "prf:divided-power-generating-functions",
  of: "thm:divided-power-generating-functions",
  title: "Proof of the divided-power generating-function identities",
  uses: ["thm:divided-power-generating-functions", "thm:divided-power-exp-log"],
  cites: ["berthelot1974"],
});
