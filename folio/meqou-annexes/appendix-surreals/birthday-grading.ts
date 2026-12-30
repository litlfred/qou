import { definition } from "../../schema/builders";

export default definition({
  label: "def:birthday-grading",
  defines: ["birthday-grading"],
  lean: {
    ref: "qou:QOU.AppendixSurreals.birthdayStage",
  },
  title: "Birthday grading on a surreal-coefficient category",
  tags: [
    "surreal-numbers",
    "birthday",
    "ordinal",
    "grading",
    "filtration",
  ],
  uses: [
    "meqou-foundations:def:rigid-monoidal-category",
  ],
  cites: ["conway1976", "gonshor1986"],
});
