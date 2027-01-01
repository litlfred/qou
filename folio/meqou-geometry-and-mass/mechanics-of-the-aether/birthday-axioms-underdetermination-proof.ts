import { proof } from "../../schema/builders";

export default proof({
  label: "prf:birthday-axioms-underdetermination",
  title: "Proof of the flat model and upper bound for the six birthday axioms",
  of: "thm:birthday-axioms-underdetermination",
  uses: ["thm:birthday-axioms-underdetermination"],
});
