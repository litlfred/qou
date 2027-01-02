import { proof } from "../../schema/builders";

export default proof({
  label: "prf:b1-figure-eight-row",
  renamedFrom: ["prf:b1-figure-8-row-theorem"],
  title: "Proof of the Temperley--Lieb $e_{(2,2)}$ trace evaluation and figure-eight volume limit",
  of: "prop:b1-figure-eight-row",
  uses: ["prop:b1-figure-eight-row"],
  lean: { ref: "qou:QOU.Transcendental.MassTheory.FigureEightTraceEvaluation.figure_eight_row_every_item" },
});
