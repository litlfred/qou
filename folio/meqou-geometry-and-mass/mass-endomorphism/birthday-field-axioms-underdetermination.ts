import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:birthday-field-axioms-underdetermination",
  renamedFrom: ["thm:birthday-axioms-underdetermine"],
  title: "Underdetermination of the six birthday-field axioms by a two-valued hyperreal model",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.BirthdayAxiomsUnderdetermine.birthday_axioms_underdetermine",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:birthday-field-axioms-underdetermination"],
  cites: ["conway1976", "robinson1966"],
  tags: ["surreal-numbers", "hyperreals", "birthday-axioms"],
});
