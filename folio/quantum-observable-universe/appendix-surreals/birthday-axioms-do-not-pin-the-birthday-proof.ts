import { proof } from "../../schema/builders";

export default proof({
  label: "prf:birthday-axioms-do-not-pin-the-birthday",
  of: "thm:birthday-axioms-do-not-pin-the-birthday",
  title: "Proof that the birthday axioms bound birthday only from above",
  uses: ["thm:birthday-axioms-do-not-pin-the-birthday", "thm:hyperreal-limit-transfer"],
});
