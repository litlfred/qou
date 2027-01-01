import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tableau-birthday-grading",
  title: "The birthday grading of a tableau sum has one degree",
  tags: ["surreals", "birthday", "tableaux", "jones-polynomial"],
  lean: {
    ref: "qou:QOU.AppendixSurreals.tableau_birthday_grading",
    validation: "leanok",
  },
  uses: ["meqou-foundations:prop:two-row-tableau-birthday-grading", "prop:hoefsmit-is-surreal-construction"],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "Replaces conj:jones-birthday (owner card 2026-12-24 00:40Z, verbatim \"Replace all three\"; bean qou-40n1). The conjectured strict refinement of the Jones polynomial by birthday does not hold: the grading has one degree, so it adds only the strand number." },
  ],
});
