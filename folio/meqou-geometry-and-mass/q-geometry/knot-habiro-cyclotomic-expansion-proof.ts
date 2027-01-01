import { proof } from "../../schema/builders";

export default proof({
  label: "prf:knot-habiro-cyclotomic-expansion",
  renamedFrom: ["prf:knot-cyclotomic-expansion"],
  of: "thm:knot-habiro-cyclotomic-expansion",
  title: "Proof of Habiro's cyclotomic expansion for every knot",
  uses: ["thm:knot-habiro-cyclotomic-expansion"],
  lean: { ref: "qou:QOU.BraidKnot.HabiroEveryKnot.habiro_theorem" },
  cites: ["murakami-murakami2001"],
});
