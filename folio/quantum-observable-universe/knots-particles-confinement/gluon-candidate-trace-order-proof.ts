import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gluon-candidate-trace-order",
  of: "prop:gluon-candidate-trace-order",
  title: "Proof: Crossing number and trace size choose different stabiliser words",
  uses: ["prop:gluon-candidate-trace-order"],
  lean: { ref: "qou:QOU.EightfoldWay.WritheIndependenceGluonObjectiveAndFreezeOutDichotomy.gluon_candidates_cleared_convD_traces" },
});
