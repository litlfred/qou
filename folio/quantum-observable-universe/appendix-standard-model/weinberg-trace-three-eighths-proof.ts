import { proof } from "../../schema/builders";

export default proof({
  label: "prf:weinberg-trace-three-eighths",
  of: "prop:weinberg-trace-three-eighths",
  title: "Proof of a weighted trace keeps sin²θ_W = 3/8 exactly when colour is normalised and the states are normalised",
  lean: { ref: "qou:QOU.StandardModel.WeinbergQTraceNoGo.normalised_states_three_eighths" },
  uses: ["prop:weinberg-trace-three-eighths"],
});
