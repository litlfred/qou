import { proof } from "../../schema/builders";

export default proof({
  label: "prf:triple-coefficient-not-from-writhe",
  of: "prop:triple-coefficient-not-from-writhe",
  title: "Proof: A triple-linking coefficient of a braid word is not a function of its writhe",
  uses: ["prop:triple-coefficient-not-from-writhe"],
  lean: { ref: "qou:QOU.EightfoldWay.WritheIndependenceGluonObjectiveAndFreezeOutDichotomy.derived_writhe_and_magnusMuBar123_values" },
});
