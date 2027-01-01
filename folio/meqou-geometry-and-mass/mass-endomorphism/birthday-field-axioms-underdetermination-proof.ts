import { proof } from "../../schema/builders";

export default proof({
  label: "prf:birthday-field-axioms-underdetermination",
  title: "Proof of thm:birthday-field-axioms-underdetermination",
  proves: "thm:birthday-field-axioms-underdetermination",
  uses: ["thm:birthday-field-axioms-underdetermination"],
  cites: ["conway1976"],
  tags: ["surreal-numbers", "hyperreals", "birthday-axioms"],
});
