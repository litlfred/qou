import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-row-tableau-birthday-grading",
  renamedFrom: ["prop:tableau-birthday-grading"],
  title: "The birthday grading of a two-row tableau sum is concentrated in a single degree",
  lean: {
    ref: "qou:QOU.AppendixSurreals.tableau_birthday_grading",
    validation: "leanok",
  },
  proofs: ["prf:two-row-tableau-birthday-grading"],
  uses: ["def:braid-hecke-sign-sequence"],
  tags: ["surreals", "birthday", "tableaux", "jones-polynomial"],
});
