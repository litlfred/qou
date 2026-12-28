import { proof } from "../../schema/builders";

export default proof({
  label: "prf:b1-figure-8-row-theorem",
  of: "prop:b1-figure-8-row-theorem",
  title: "Proof of the trace evaluation at the figure-8 row",
  lean: { ref: "qou:QOU.Transcendental.MassTheory.FigureEightTraceEvaluation.figure_eight_row_every_item" },
  uses: ["prop:b1-figure-8-row-theorem"],
});
