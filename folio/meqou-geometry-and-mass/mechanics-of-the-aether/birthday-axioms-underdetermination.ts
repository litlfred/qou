import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:birthday-axioms-underdetermination",
  renamedFrom: ["thm:birthday-axioms-do-not-pin-the-birthday"],
  title: "The six birthday axioms admit a two-valued model and bound natural birthdays only from above",
  lean: { ref: "qou:QOU.AppendixSurreals.birthday_axioms_do_not_pin_the_birthday", validation: "leanok" },
  proofs: ["prf:birthday-axioms-underdetermination"],
  uses: [],
  cites: ["conway1976", "gonshor1986"],
  tags: ["surreals", "birthday", "axiom-audit", "independence", "hyperreals"],
});
