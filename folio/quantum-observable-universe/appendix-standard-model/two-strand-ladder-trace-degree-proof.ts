import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-strand-ladder-trace-degree",
  of: "prop:two-strand-ladder-trace-degree",
  title: "Proof of for the two-strand ladder, the trace polynomial of the m-th power of the crossing has z-degree m, hence the Ocneanu trace has z-degree m - 1",
  lean: { ref: "qou:QOU.StandardModel.TwoStrandLadderTraceDegree.B_monic" },
  uses: ["prop:two-strand-ladder-trace-degree"],
});
