import { proof } from "../../schema/builders";

export default proof({
  label: "prf:haar-state-thermal-reflection-positivity",
  title: "Proof of reflection positivity for the Haar state of $\\mathcal{O}_q(\\mathrm{SU}(2))$",
  of: "prop:haar-state-thermal-reflection-positivity",
  uses: ["prop:haar-state-thermal-reflection-positivity"],
});
