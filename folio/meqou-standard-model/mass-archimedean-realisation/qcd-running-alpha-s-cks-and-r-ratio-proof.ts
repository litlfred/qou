import { proof } from "../../schema/builders";

export default proof({
  label: "prf:qcd-running-alpha-s-cks-and-r-ratio",
  proves: "thm:qcd-running-alpha-s-cks-and-r-ratio",
  uses: ["thm:qcd-running-alpha-s-cks-and-r-ratio"],
  tags: ["qcd-running", "asymptotic-freedom", "r-ratio", "proof"],
});
