import { proof } from "../../schema/builders";

export default proof({
  label: "prf:dp-exponential-and-logarithm",
  renamedFrom: ["prf:divided-power-exp-log"],
  title: "Proof of the divided-power exponential and logarithm identities",
  of: "thm:dp-exponential-and-logarithm",
  uses: ["thm:dp-exponential-and-logarithm"],
});
