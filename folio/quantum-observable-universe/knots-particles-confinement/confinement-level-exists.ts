import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:confinement-level-exists",
  title: "Existence of the confinement level",
  lean: { ref: "qou:QOU.BraidKnot.ConfinementLevel.nonempty",
    validation: "not_checked",
  },
  uses: ["def:hecke-normal-form"],
  tags: ["existence", "confinement", "filtration"],
});
