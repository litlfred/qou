import { definition } from "../../schema/builders";

export default definition({
  label: "def:surreal-birthday-grading",
  renamedFrom: ["def:birthday-grading"],
  defines: ["birthday-grading"],
  title: "Birthday grading on a category linear over a birthday field",
  lean: {
    ref: "qou:QOU.AppendixSurreals.BirthdayGrading",
    validation: "not_checked",
  },
  uses: ["def:rigid-monoidal-category"],
  cites: ["conway1976", "gonshor1986"],
  tags: ["surreal-numbers", "birthday", "ordinal", "grading", "filtration"],
});
