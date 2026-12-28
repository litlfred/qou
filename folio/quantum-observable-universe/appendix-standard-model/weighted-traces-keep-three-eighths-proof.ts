import { proof } from "../../schema/builders";

export default proof({
  label: "prf:weighted-traces-keep-three-eighths",
  of: "prop:weighted-traces-keep-three-eighths",
  title: "Proof of weighted traces of the squared isospin and charge on one generation keep the ratio three eighths when the weights satisfy one linear balance",
  lean: { ref: "qou:QOU.StandardModel.WeinbergQTraceNoGo.deviation_eq" },
  uses: ["prop:weighted-traces-keep-three-eighths"],
});
